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
	pagedTopics, e := paginate(topics, r)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(pagedTopics)
}

func NewTopics(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	ts := ss.Topic
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()
	topics, err := ts.NewTopics(r)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	pagedTopics, e := paginate(topics, r)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(pagedTopics)
}

// CreateTopic create-topic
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

func FollowTopic(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	fts := ss.FollowedTopic
	defer ss.Close()
	var followedTopic models.FollowedTopic
	err = json.NewDecoder(r.Body).Decode(&followedTopic)
	err = fts.Create(&followedTopic)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(followedTopic)
}

func UnFollowTopic(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	fts := ss.FollowedTopic
	defer ss.Close()
	var followedTopic models.FollowedTopic
	err = json.NewDecoder(r.Body).Decode(&followedTopic)
	found, e := fts.FindFollowedTopic(&followedTopic)
	if e != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	err = fts.Delete(found)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(followedTopic)
}

func MyFollowedTopics(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	userID := vars["UserID"]
	id, error := strconv.ParseInt(userID, 10, 64)
	if error != nil {
		http.Error(w, error.Error(), http.StatusBadRequest)
		return
	}
	ss, err := models.MainService()
	if err != nil {
		http.Error(w, error.Error(), http.StatusBadRequest)
		return
	}
	fts := ss.FollowedTopic
	ts := ss.Topic

	defer ss.Close()

	foundFt, er := fts.FindAllTopicsFollowedByUser(uint(id))
	if er != nil {
		return
	}

	var topics []models.Topic
	for _, ft := range foundFt {
		t, _ := ts.FindByID(ft.TopicID)
		if t != nil {
			topics = append(topics, *t)
		}
	}

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(topics)
}

func CheckIfFollowedTopic(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	fts := ss.FollowedTopic
	defer ss.Close()
	var followedTopic models.FollowedTopic
	err = json.NewDecoder(r.Body).Decode(&followedTopic)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	foundFt, error := fts.FindFollowedTopic(&followedTopic)
	if error != nil {
		http.Error(w, error.Error(), http.StatusBadRequest)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(foundFt)
}

func SearchTopicsByKeyWords(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	keys := vars["Keys"]
	ss, err := models.MainService()
	ts := ss.Topic
	defer ss.Close()
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	topics := ts.TopicsByKeyWords(keys)
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(topics)
}
