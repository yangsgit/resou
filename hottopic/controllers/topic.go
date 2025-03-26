package controllers

import (
	"encoding/json"
	"fmt"
	"github.com/gorilla/mux"
	"hottopic/models"
	"net/http"
	"strconv"
)

func HotTopics(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	ts := ss.Topic
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	topics, err := ts.HotTopics()
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(topics)
}

// create-topic
func CreateTopic(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	ss, err := models.MainService()
	ts := ss.Topic
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var topic models.Topic
	err = json.NewDecoder(r.Body).Decode(&topic)
	if err != nil {

		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	authorized := strconv.FormatUint(uint64(topic.UserID), 10) == userID
	fmt.Printf("userID from token %s", userID)
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	err = ts.Create(&topic)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	fmt.Printf("%+v\n", topic)
	json.NewEncoder(w).Encode(topic)
}

func TopicOfUser(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	userID := vars["UserID"]

	ss, err := models.MainService()
	ts := ss.Topic
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	topics := ts.TopicsOfUser(userID)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(topics)
}

func DeleteTopic(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	ss, err := models.MainService()
	ts := ss.Topic
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	var topic models.Topic
	err = json.NewDecoder(r.Body).Decode(&topic)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	authorized := ToString(topic.UserID) == userID
	if !authorized {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
	err = ts.Delete(topic.ID)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(topic)
}
