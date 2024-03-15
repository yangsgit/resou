package controllers

import (
	"encoding/json"
	"github.com/gorilla/mux"
	"hottopic/models"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strconv"
)

func CommentOfBlog(w http.ResponseWriter, r *http.Request) {
	TopicID := r.Header.Get("TopicID")
	ss, err := models.MainService()
	cs := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	comments := cs.SearchByBlogID(TopicID)
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(comments)
}

func CommentOfUser(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	ss, err := models.MainService()
	cs := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	comments := cs.SearchByUserID(userID)
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(comments)
}

func CreateComment(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	as := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var article models.Comment
	err = json.NewDecoder(r.Body).Decode(&article)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	err = as.Create(&article)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(article)
}

func DeleteComment(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	as := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var article models.Comment
	err = json.NewDecoder(r.Body).Decode(&article)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	err = as.Delete(article.ID)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(article)
}

func UpdateComment(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	ss, err := models.MainService()
	as := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var article models.Comment
	err = json.NewDecoder(r.Body).Decode(&article)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	authorized := strconv.FormatUint(uint64(article.ID), 7) == userID
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	err = as.Update(&article)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(article)
}

// upload multipule images
func UploadImage(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	urlUserID := mux.Vars(r)["userID"]
	authorized := urlUserID == userID
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	//images/{userID:[0-9]+}
	imageFolder := filepath.Join("images", userID)
	err := os.MkdirAll(imageFolder, os.ModePerm)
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

		imagePath := filepath.Join(imageFolder, f.Filename)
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
	userID := mux.Vars(r)["userID"]
	imageID := mux.Vars(r)["imageID"]
	file := filepath.Join("images", userID, imageID)
	fileBytes, err := os.ReadFile(file)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Write(fileBytes)
	w.WriteHeader(http.StatusOK)
	w.Header().Set("Content-Type", "application/octet-stream")
}

func handle(err error, w http.ResponseWriter) {
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
}
