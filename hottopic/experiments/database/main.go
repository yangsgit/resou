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
	//code := ss.User.FindCodeByEmail("liyanghehe@gmail.com")
	//fmt.Printf(strconv.Itoa(int(code)))
}
