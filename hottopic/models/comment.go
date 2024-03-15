package models

import "gorm.io/gorm"

type Comment struct {
	gorm.Model
	BlogID  uint   `gorm:"not_null"`
	UserID  uint   `gorm:"not_null"`
	Content string `gorm:"not_null"`
}

func (cs *CommentService) Create(comment *Comment) error {
	return cs.db.Create(comment).Error
}

func (cs *CommentService) Delete(id uint) error {
	comment := Comment{Model: gorm.Model{ID: id}}
	return cs.db.Unscoped().Delete(comment).Error
}

func (cs *CommentService) Update(comment *Comment) error {
	return cs.db.Save(comment).Error
}

func (cs *CommentService) SearchByID(ID uint) (*Comment, error) {
	var comment Comment
	err := cs.db.Where("ID = ?", ID).First(&comment).Error
	return &comment, err
}

func (cs *CommentService) SearchByUserID(id string) []Comment {
	var comments []Comment
	cs.db.Where("UserID = ?", id).Find(&comments)
	return comments
}

func (cs *CommentService) SearchByBlogID(id string) []Comment {
	var comments []Comment
	cs.db.Where("BlogID = ?", id).Find(&comments)
	return comments
}

func (cs *CommentService) AutoMigrateComment() error {
	err := cs.db.AutoMigrate(&Comment{})
	return err
}
