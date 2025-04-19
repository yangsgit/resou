package models

import (
	"fmt"
	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

type Services struct {
	User          UserService
	Blog          BlogService
	Comment       CommentService
	Topic         TopicService
	FollowedTopic FollowedTopicService
	Subscribe     SubscribeService
	ThumbUp       ThumbUpService
}

type TopicService struct {
	db *gorm.DB
}

type FollowedTopicService struct {
	db *gorm.DB
}

type UserService struct {
	db *gorm.DB
}

type BlogService struct {
	db *gorm.DB
}

type ThumbUpService struct {
	db *gorm.DB
}

type CommentService struct {
	db *gorm.DB
}

type SubscribeService struct {
	db *gorm.DB
}

func MainService() (*Services, error) {
	const (
		host     = "localhost"
		port     = 5432
		user     = "yangli"
		password = "any_password"
		dbname   = "resou"
	)
	psqlInfo := fmt.Sprintf("host=%s user=%s password=%s dbname=%s port=%d sslmode=disable",
		host, user, password, dbname, port)
	db, err := gorm.Open(postgres.Open(psqlInfo), &gorm.Config{})
	if err != nil {
		return nil, err
	}

	dbServices := &Services{
		User:          UserService{db},
		Comment:       CommentService{db},
		Blog:          BlogService{db},
		Topic:         TopicService{db},
		Subscribe:     SubscribeService{db},
		FollowedTopic: FollowedTopicService{db},
		ThumbUp:       ThumbUpService{db},
	}

	return dbServices, err
}

func (ss *Services) Close() error {
	db, err := ss.Blog.db.DB()
	err = db.Close()
	if err != nil {
		panic(err)
	}
	return nil
}

func (ss *Services) AutoMigrateAll() error {
	fmt.Println("start to migrate...")

	err := ss.User.AutoMigrate()
	if err != nil {
		return err
	}
	err = ss.Blog.AutoMigrateBlog()
	if err != nil {
		return err
	}
	err = ss.Subscribe.AutoMigrateSubscribe()
	if err != nil {
		return err
	}
	err = ss.Comment.AutoMigrateComment()
	if err != nil {
		return err
	}
	err = ss.Topic.AutoMigrateTopic()
	if err != nil {
		return err
	}
	err = ss.FollowedTopic.AutoMigrateTopic()
	if err != nil {
		return err
	}
	err = ss.ThumbUp.AutoMigrateBlog()
	if err != nil {
		return err
	}
	fmt.Println("All migration is done")
	fmt.Print("Sucessfully Migrated!")
	return nil
}
