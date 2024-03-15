package models

import "gorm.io/gorm"

type Topic struct {
	gorm.Model
	UserID  uint   `gorm:"not_null,index"`
	Title   string `gorm:"not_null,unique"`
	Content string `gorm:"not_null"`
}

func (ts *TopicService) Create(topic *Topic) error {
	return ts.db.Create(topic).Error
}

func (ts *TopicService) Delete(id uint) error {
	topic := Topic{Model: gorm.Model{ID: id}}
	return ts.db.Unscoped().Delete(topic).Error
}

func (ts *TopicService) FindByID(id string) (*Topic, error) {
	var topic Topic
	err := ts.db.Where("ID = ?", id).First(&topic).Error
	return &topic, err
}

func (ts *TopicService) FindByName(name string) (*Topic, error) {
	var topic Topic
	err := ts.db.Where("name = ?", name).First(&topic).Error
	return &topic, err
}

func (ts *TopicService) TodayTopics() ([]Topic, error) {
	var topics []Topic
	err := ts.db.Limit(10).Find(&topics).Error
	return topics, err
}

func (ts *TopicService) AutoMigrateTopic() error {
	err := ts.db.AutoMigrate(&Topic{})
	return err
}
