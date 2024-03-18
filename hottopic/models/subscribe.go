package models

import "gorm.io/gorm"

type Subscribe struct {
	gorm.Model
	Author uint `gorm:"index:relation_index, unique"`
	Reader uint `gorm:"index:relation_index, unique"`
}

func (ss *SubscribeService) Create(subscribe *Subscribe) error {
	return ss.db.Create(subscribe).Error
}

func (ss *SubscribeService) Delete(subscribe *Subscribe) error {
	var subscription Subscribe
	result := ss.db.Where("author = ?", subscribe.Author).Where("reader = ?", subscribe.Reader).First(&subscription)
	if result.Error != nil {
		return result.Error
	}
	result = ss.db.Unscoped().Delete(&subscription)
	if result.Error != nil {
		return result.Error
	}
	return nil
}

func (ss *SubscribeService) FindAllReaders(author uint) []Subscribe {
	var relations []Subscribe
	ss.db.Where("author = ?", author).Find(&relations)
	return relations
}

func (ss *SubscribeService) AutoMigrateSubscribe() error {
	err := ss.db.AutoMigrate(&Subscribe{})
	return err
}
