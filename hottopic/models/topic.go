package models

import (
	"bytes"
	"gorm.io/gorm"
	"net/http"
	"sort"
)

type Topic struct {
	gorm.Model
	UserID  uint   `gorm:"not_null,index"`
	Title   string `gorm:"not_null,unique"`
	Content string `gorm:"not_null"`
	Images  string
}

func (ts *TopicService) Create(topic *Topic) error {
	return ts.db.Create(topic).Error
}

func (ts *TopicService) Delete(id uint) error {
	topic := Topic{Model: gorm.Model{ID: id}}
	return ts.db.Unscoped().Delete(topic).Error
}

func (ts *TopicService) FindByID(id uint) (*Topic, error) {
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
	err := ts.db.Find(&topics).Error
	return topics, err
}

func (ts *TopicService) NewTopics(r *http.Request) ([]Topic, error) {
	var topics []Topic
	err := ts.db.Scopes(Paginate(r)).Find(&topics).Error
	if err != nil {
		return topics, err
	}
	return topics, nil
}

func (ts *TopicService) HotTopics() ([]Topic, error) {
	var topics []Topic
	//currentTime := time.Now()
	//sevenDaysAgo := currentTime.AddDate(0, 0, -7)
	err := ts.db.Find(&topics).Error
	if err != nil {
		return topics, err
	}
	TopicAndblogsCount := make(map[Topic]int64)
	for i := range topics {
		topicID := topics[i].ID
		var count int64
		ts.db.Model(&Blog{}).Where("topic_id = ?", topicID).Count(&count)
		TopicAndblogsCount[topics[i]] = count
	}
	sort.SliceStable(topics, func(i, j int) bool {
		return TopicAndblogsCount[topics[i]] > TopicAndblogsCount[topics[j]]
	})

	return topics, nil
}

func (ts *TopicService) TopicsOfUser(user string) []Topic {
	var topics []Topic
	ts.db.Where("user_id = ?", user).Find(&topics)
	return topics
}

func (ts *TopicService) TopicsByKeyWords(keys string) []Topic {
	var topics []Topic

	var buffer bytes.Buffer
	buffer.WriteString("%")
	buffer.WriteString(string(keys))
	buffer.WriteString("%")

	ts.db.Where("title LIKE ?", buffer.String()).Find(&topics)
	return topics
}

func (ts *TopicService) AutoMigrateTopic() error {
	err := ts.db.AutoMigrate(&Topic{})
	return err
}
