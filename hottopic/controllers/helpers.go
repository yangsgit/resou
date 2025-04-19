package controllers

import (
	"fmt"
	"github.com/gorilla/mux"
	"gorm.io/gorm"
	"net/http"
	"reflect"
	"strconv"
)

func ToString(number uint) string {
	return strconv.FormatUint(uint64(number), 10)
}

func ToUint(str string) uint {
	result64, err := strconv.ParseUint(str, 10, 64) // base 10, 64-bit unsigned integer
	if err != nil {
		fmt.Println("Error:", err)
		return 0
	}
	resultUint := uint(result64)
	return resultUint
}

// Paginate function takes a slice of structs, page number, and items per page,
// and returns a paginated slice and the total number of items.
func paginate(data interface{}, r *http.Request) (interface{}, error) {
	vars := mux.Vars(r)

	page, _ := strconv.Atoi(vars["page"])
	itemsPerPage, _ := strconv.Atoi(vars["page_size"])

	// Check if data is a slice
	dataType := reflect.TypeOf(data)
	if dataType.Kind() != reflect.Slice {
		return nil, fmt.Errorf("data must be a slice")
	}

	dataValue := reflect.ValueOf(data)
	totalItems := dataValue.Len()

	// Calculate start and end indices for pagination
	startIndex := page * itemsPerPage
	if startIndex >= totalItems {
		return reflect.MakeSlice(dataType, 0, 0).Interface(), nil // Return empty slice if page out of range
	}

	endIndex := startIndex + itemsPerPage
	if endIndex > totalItems {
		endIndex = totalItems
	}

	// Extract the paginated slice
	paginatedSlice := dataValue.Slice(startIndex, endIndex).Interface()

	return paginatedSlice, nil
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
