package controllers

import (
	"encoding/json"
	"github.com/gorilla/mux"
	"hottopic/models"
	"net/http"
	"strconv"
)

func CommentOfBlog(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	blogID, ok := vars["BlogID"]
	if !ok {
		http.Error(w, ErrMsgParameterOfUrl, http.StatusInternalServerError)
		return
	}
	ss, err := models.MainService()
	cs := ss.Comment
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	comments := cs.SearchByBlogID(blogID)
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

func handle(err error, w http.ResponseWriter) {
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
}
