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

	// user
	r.HandleFunc("/get-user/{UserID}", controllers.GetUser)
	r.HandleFunc("/get-users", controllers.GetUsers)
	r.HandleFunc("/update-portrait/{PortraitID}", controllers.Authorize(controllers.UpdatePortrait))

	// topic
	r.HandleFunc("/create-topic", controllers.Authorize(controllers.CreateTopic))
	r.HandleFunc("/hot-topics", controllers.HotTopics)

	// blog & comment
	r.HandleFunc("/create-blog/{UserID}", controllers.Authorize(controllers.CreateBlog))
	r.HandleFunc("/delete-blog", controllers.Authorize(controllers.DeleteBlog))
	r.HandleFunc("/blog-of-topic/{TopicID}", controllers.BlogOfTopic)
	r.HandleFunc("/blog-of-user/{UserID}", controllers.BlogOfUser)
	r.HandleFunc("/create-comment", controllers.Authorize(controllers.CreateComment))
	r.HandleFunc("/delete-comment", controllers.Authorize(controllers.DeleteComment))
	r.HandleFunc("/comment-of-blog/{BlogID}", controllers.CommentOfBlog)
	r.HandleFunc("/images", controllers.Authorize(controllers.UploadImage))
	r.HandleFunc("/images/{imageID}", controllers.DownloadImage)
	r.HandleFunc("/subscribe", controllers.Authorize(controllers.Subscribe))
	r.HandleFunc("/unsubscribe", controllers.Authorize(controllers.UnSubscribe))

	http.ListenAndServe("localhost:3000", r)
}
