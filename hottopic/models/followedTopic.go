package models

import (
	"gorm.io/gorm"
)

type FollowedTopic struct {
	gorm.Model
	UserID  uint `gorm:"not_null"`
	TopicID uint `gorm:"not_null"`
}

func (fts *FollowedTopicService) Create(topic *FollowedTopic) error {
	return fts.db.Create(FollowedTopic{}).Error
}

func (fts *FollowedTopicService) Delete(topicID uint, userID uint) error {
	ft, err := fts.FindFollowedTopic(userID, topicID)
	if err != nil {
		return err
	}
	return fts.db.Unscoped().Delete(ft).Error
}

func (fts *FollowedTopicService) FindFollowedTopic(userID uint, topicID uint) (*FollowedTopic, error) {
	var ft FollowedTopic
	err := fts.db.Where("UserID = ? AND TopicID = ?", userID, topicID).First(&ft).Error
	return &ft, err
}

func (fts *FollowedTopicService) FindAllTopicsFollowedByUser(userID uint) ([]FollowedTopic, error) {
	var ft []FollowedTopic
	err := fts.db.Where("user_id = ?").Find(&ft).Error
	return ft, err
}
