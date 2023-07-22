package main

import (
	"fmt"
	"github.com/gorilla/mux"
	"hottopic/controllers"
	"net/http"
)

func main() {
	r := mux.NewRouter()
	fmt.Print("the server is running")
	r.HandleFunc("/sendEmailCode", controllers.SendVerificationEmail)
	r.HandleFunc("/signin", controllers.SignIn)
	r.HandleFunc("/signup/{code:[0-9]+}", controllers.SignUp)
	r.HandleFunc("/create-topic", controllers.Authorize(controllers.CreateTopic))
	r.HandleFunc("/create-blog", controllers.Authorize(controllers.CreateBlog))
	r.HandleFunc("/delete-blog", controllers.Authorize(controllers.DeleteBlog))
	r.HandleFunc("/create-comment", controllers.Authorize(controllers.CreateComment))
	r.HandleFunc("/delete-comment", controllers.Authorize(controllers.DeleteComment))
	r.HandleFunc("/images/{userID:[0-9]+}", controllers.Authorize(controllers.UploadImage))
	r.HandleFunc("/images/{userID}/{imageID}", controllers.DownloadImage)
	http.ListenAndServe("localhost:3000", r)
}
