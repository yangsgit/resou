package controllers

import (
	"encoding/json"
	"hottopic/models"
	"net/http"
)

func ThumbUpTapped(w http.ResponseWriter, r *http.Request) {
	var thumbUp models.BlogThumbUp
	err := json.NewDecoder(r.Body).Decode(&thumbUp)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, e := models.MainService()
	defer ss.Close()
	bs := ss.ThumbUp

	added := bs.CheckThumbUpExists(thumbUp)
	var isUp bool
	if added {
		e = bs.RemoveThumbUp(thumbUp)
		isUp = false
	} else {
		e = bs.AddThumbUp(thumbUp)
		isUp = true
	}
	if e != nil {
		http.Error(w, e.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(isUp)
}

func ThumbUpAdd(w http.ResponseWriter, r *http.Request) {
	var thumbUp models.BlogThumbUp
	err := json.NewDecoder(r.Body).Decode(&thumbUp)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, e := models.MainService()
	bs := ss.ThumbUp
	defer ss.Close()
	e = bs.AddThumbUp(thumbUp)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(thumbUp)
}

func ThumbUpRemove(w http.ResponseWriter, r *http.Request) {
	var thumbUp models.BlogThumbUp
	err := json.NewDecoder(r.Body).Decode(&thumbUp)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, e := models.MainService()
	bs := ss.ThumbUp
	defer ss.Close()

	e = bs.RemoveThumbUp(thumbUp)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(thumbUp)
}

func ThumbUpCount(w http.ResponseWriter, r *http.Request) {
	var blogIDs map[string][]uint
	err := json.NewDecoder(r.Body).Decode(&blogIDs)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, e := models.MainService()
	bs := ss.ThumbUp
	defer ss.Close()

	blogThumbUpCount := make(map[uint]uint)
	for _, blogID := range blogIDs["BlogsID"] {
		count := bs.CheckThumbCount(blogID)
		blogThumbUpCount[blogID] = count
	}

	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(blogThumbUpCount)
}

func ThumbUpCheck(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	var blogIDs map[string][]uint
	err := json.NewDecoder(r.Body).Decode(&blogIDs)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, e := models.MainService()
	bs := ss.ThumbUp
	defer ss.Close()

	var thumbUpArray []models.BlogThumbUp
	for _, blogID := range blogIDs["BlogsID"] {
		newThumbUp := models.BlogThumbUp{BlogID: blogID, UserID: ToUint(userID)}
		exist := bs.CheckThumbUpExists(newThumbUp)
		if exist {
			thumbUpArray = append(thumbUpArray, newThumbUp)
		}
	}

	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(thumbUpArray)
}
