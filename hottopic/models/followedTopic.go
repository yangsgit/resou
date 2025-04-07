package models

import (
	"gorm.io/gorm"
)

type FollowedTopic struct {
	gorm.Model
	UserID  uint `gorm:"not_null"`
	TopicID uint `gorm:"not_null"`
}

func (fts *FollowedTopicService) Create(followedTopic *FollowedTopic) error {
	var ft FollowedTopic
	fts.db.Find(&ft, followedTopic)
	if ft.TopicID == followedTopic.TopicID && ft.UserID == followedTopic.UserID {
		return nil
	}
	return fts.db.Create(followedTopic).Error
}

func (fts *FollowedTopicService) Delete(followedTopic *FollowedTopic) error {
	return fts.db.Delete(followedTopic).Error
}

func (fts *FollowedTopicService) FindFollowedTopic(followedTopic *FollowedTopic) (*FollowedTopic, error) {
	var ft FollowedTopic
	err := fts.db.Where(&followedTopic).First(&ft).Error
	return &ft, err
}

func (fts *FollowedTopicService) FindAllTopicsFollowedByUser(userID uint) ([]FollowedTopic, error) {
	var ft []FollowedTopic
	err := fts.db.Where("user_id = ?", userID).Find(&ft).Error
	return ft, err
}

func (fts *FollowedTopicService) AutoMigrateTopic() error {
	err := fts.db.AutoMigrate(&FollowedTopic{})
	return err
}
