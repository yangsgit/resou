package models

import "gorm.io/gorm"

type Blog struct {
	gorm.Model
	UserID  uint `gorm:"not_null,index"`
	Title   string
	Content string `gorm:"not_null"`
	TopicID uint
	Images  string
	ThumbUp uint
}

func (bs *BlogService) Create(blog *Blog) error {
	return bs.db.Create(blog).Error
}

func (bs *BlogService) Delete(id uint) error {
	blog := Blog{Model: gorm.Model{ID: id}}
	return bs.db.Unscoped().Delete(blog).Error
}

func (bs *BlogService) FindByID(id string) (*Blog, error) {
	var blog Blog
	err := bs.db.Where("ID = ?", id).First(&blog).Error
	return &blog, err
}

func (bs *BlogService) FindByUser(id string) []Blog {
	var blogs []Blog
	bs.db.Where("user_id = ?", id).Find(&blogs)
	return blogs
}

func (bs *BlogService) FindByTopic(id string) []Blog {
	var blogs []Blog
	bs.db.Where("topic_id = ?", id).Find(&blogs)
	return blogs
}

func (bs *BlogService) BlogsOfUser(userID string) []Blog {
	var blogs []Blog
	bs.db.Where("user_id = ?", userID).Find(&blogs)
	return blogs
}

func (bs *BlogService) AutoMigrateBlog() error {
	err := bs.db.AutoMigrate(&Blog{})
	return err
}
