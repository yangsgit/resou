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
	r.HandleFunc("/hot-topics/{page}/{page_size}", controllers.HotTopics)
	r.HandleFunc("/new-topics/{page}/{page_size}", controllers.NewTopics)
	r.HandleFunc("/topics-of-user/{UserID}", controllers.TopicOfUser)
	r.HandleFunc("/follow-topic", controllers.Authorize(controllers.FollowTopic))
	r.HandleFunc("/unfollow-topic", controllers.Authorize(controllers.UnFollowTopic))
	r.HandleFunc("/check-if-followed-topic", controllers.CheckIfFollowedTopic)
	r.HandleFunc("/search-by-keywords/{Keys}", controllers.SearchTopicsByKeyWords)
	r.HandleFunc("/my-followed-topics/{UserID}", controllers.MyFollowedTopics)

	// blog
	r.HandleFunc("/create-blog/{UserID}", controllers.Authorize(controllers.CreateBlog))
	r.HandleFunc("/delete-blog", controllers.Authorize(controllers.DeleteBlog))
	r.HandleFunc("/blog-of-topic/{TopicID}/{page}/{page_size}", controllers.BlogOfTopic)
	r.HandleFunc("/blogs-of-user/{UserID}", controllers.BlogOfUser)

	r.HandleFunc("/thumb-up-tapped", controllers.Authorize(controllers.ThumbUpTapped))
	r.HandleFunc("/thumb-up-add", controllers.Authorize(controllers.ThumbUpAdd))
	r.HandleFunc("/thumb-up-remove", controllers.Authorize(controllers.ThumbUpRemove))
	r.HandleFunc("/thumb-up-check", controllers.Authorize(controllers.ThumbUpCheck))
	r.HandleFunc("/thumb-up-count", controllers.Authorize(controllers.ThumbUpCount))

	// comment
	r.HandleFunc("/create-comment", controllers.Authorize(controllers.CreateComment))
	r.HandleFunc("/delete-comment", controllers.Authorize(controllers.DeleteComment))
	r.HandleFunc("/comment-of-blog/{BlogID}", controllers.CommentOfBlog)

	// image
	r.HandleFunc("/images", controllers.Authorize(controllers.UploadImage))
	r.HandleFunc("/images/{imageID}", controllers.DownloadImage)

	// subscribe
	r.HandleFunc("/subscribe", controllers.Authorize(controllers.Subscribe))
	r.HandleFunc("/unsubscribe", controllers.Authorize(controllers.UnSubscribe))

	http.ListenAndServe("localhost:3000", r)
}
