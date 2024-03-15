package main

import (
	"fmt"
	"hottopic/models"
	"strconv"
)

func main() {
	ss, err := models.MainService()
	if err != nil {
		panic(err)
	}
	defer ss.Close()
	ss.AutoMigrateAll()
	code := ss.User.FindCodeByEmail("li@gmail.com")
	fmt.Printf(strconv.Itoa(int(code)))
}
