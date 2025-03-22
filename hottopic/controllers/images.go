package controllers

import (
	"encoding/json"
	"github.com/gorilla/mux"
	"io"
	"net/http"
	"os"
	"path/filepath"
)

// upload multipule images
func UploadImage(w http.ResponseWriter, r *http.Request) {
	//images/{imageID: string}

	err := os.MkdirAll("images", os.ModePerm)
	handle(err, w)
	if err := r.ParseMultipartForm(32 << 20); err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	files := r.MultipartForm.File["images"]
	var imagePaths = []string{}
	for _, f := range files {
		file, err := f.Open()
		handle(err, w)
		defer file.Close()

		imagePath := filepath.Join("images", f.Filename)
		imagePaths = append(imagePaths, imagePath)
		dst, err := os.Create(imagePath)
		handle(err, w)
		defer dst.Close()
		_, err = io.Copy(dst, file)
		handle(err, w)
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(imagePaths)
}

func DownloadImage(w http.ResponseWriter, r *http.Request) {
	imageID := mux.Vars(r)["imageID"]
	file := filepath.Join("images", imageID)
	fileBytes, err := os.ReadFile(file)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Write(fileBytes)
	w.WriteHeader(http.StatusOK)
	w.Header().Set("Content-Type", "application/octet-stream")
}
