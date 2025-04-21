package controllers

import (
	"encoding/json"
	"fmt"
	"github.com/gorilla/mux"
	"hottopic/models"
	"net/http"
	"strconv"
)

func BlogOfTopic(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	topid, ok := vars["TopicID"]
	if !ok {
		http.Error(w, "No Topic", http.StatusInternalServerError)
		return
	}
	ss, err := models.MainService()
	bs := ss.Blog
	if err != nil {
		http.Error(w, ErrMsgParameterOfUrl, http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	blogs := bs.FindByTopic(topid)
	pagedBlogs, e := paginate(blogs, r)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(pagedBlogs)
}

func BlogOfUser(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	userID, ok := vars["UserID"]
	if !ok {
		http.Error(w, ErrMsgParameterOfUrl, http.StatusInternalServerError)
		return
	}
	ss, err := models.MainService()
	bs := ss.Blog
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	blogs := bs.FindByUser(userID)
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(blogs)
}

// create-blog
func CreateBlog(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID") // this ID is extracted from jwt
	ss, err := models.MainService()
	bs := ss.Blog
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var blog models.Blog
	err = json.NewDecoder(r.Body).Decode(&blog)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	authorized := strconv.FormatUint(uint64(blog.UserID), 10) == userID
	fmt.Printf("userID from token %s", userID)
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	err = bs.Create(&blog)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	fmt.Printf("%+v\n", blog)
	json.NewEncoder(w).Encode(blog)
}

func DeleteBlog(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	ss, err := models.MainService()
	bs := ss.Blog
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var blog models.Blog
	err = json.NewDecoder(r.Body).Decode(&blog)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	authorized := ToString(blog.UserID) == userID
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	err = bs.Delete(blog.ID)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(blog)
}
