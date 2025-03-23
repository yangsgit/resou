package main

import (
	"hottopic/models"
)

func main() {
	ss, err := models.MainService()
	if err != nil {
		panic(err)
	}
	defer ss.Close()

	ss.AutoMigrateAll()
}
