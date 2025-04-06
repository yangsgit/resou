package controllers

import (
	"fmt"
	"github.com/gorilla/mux"
	"gorm.io/gorm"
	"net/http"
	"strconv"
)

func ToString(number uint) string {
	return strconv.FormatUint(uint64(number), 10)
}

func paginate(arr interface{}, r *http.Request) (interface{}, error) {
	vars := mux.Vars(r)
	page, e := strconv.Atoi(vars["page"])
	pageSize, err := strconv.Atoi(vars["page_size"])
	if e != nil {
		return arr, e
	}
	if err != nil {
		return arr, err
	}
	s, ok := arr.([]interface{})
	if !ok {
		return nil, fmt.Errorf("input is not a slice of interface{}")
	}

	if page < 1 {
		page = 1
	}

	startIndex := (page - 1) * pageSize
	if startIndex >= len(s) {
		return []interface{}{}, nil // Return empty slice if start index is out of bounds
	}

	endIndex := startIndex + pageSize
	if endIndex > len(s) {
		endIndex = len(s)
	}
	return s[startIndex:endIndex], nil
}

// Paginate db.Scopes(Paginate(r)).Find(&users)
// db.Scopes(Paginate(r)).Find(&articles)
func Paginate(r *http.Request) func(db *gorm.DB) *gorm.DB {
	return func(db *gorm.DB) *gorm.DB {
		q := r.URL.Query()
		page, _ := strconv.Atoi(q.Get("page"))
		if page <= 0 {
			page = 1
		}

		pageSize, _ := strconv.Atoi(q.Get("page_size"))
		switch {
		case pageSize > 100:
			pageSize = 100
		case pageSize <= 0:
			pageSize = 10
		}

		offset := (page - 1) * pageSize
		return db.Offset(offset).Limit(pageSize)
	}
}
