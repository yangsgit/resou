package models

import "gorm.io/gorm"

type BlogThumbUp struct {
	gorm.Model
	UserID uint
	BlogID uint
}

func (bs *ThumbUpService) AddThumbUp(thumbUp BlogThumbUp) error {
	var blogThumbUp BlogThumbUp
	bs.db.Where(thumbUp).First(&blogThumbUp)
	if blogThumbUp.BlogID == thumbUp.BlogID {
		return nil
	}
	return bs.db.Create(&thumbUp).Error
}

func (bs *ThumbUpService) RemoveThumbUp(thumbUp BlogThumbUp) error {
	var blogThumbUp BlogThumbUp
	err := bs.db.Unscoped().Where(thumbUp).First(&blogThumbUp).Error
	if blogThumbUp.BlogID == thumbUp.BlogID {
		err = bs.db.Unscoped().Delete(&blogThumbUp).Error
	}
	return err
}

func (bs *ThumbUpService) CheckThumbCount(blogID uint) uint {
	var count int64
	err := bs.db.Table("blog_thumb_ups").Where("blog_id = ?", blogID).Count(&count).Error
	if err != nil {
		return 0
	}
	return uint(count)
}

func (bs *ThumbUpService) CheckThumbUpExists(thumbUp BlogThumbUp) bool {
	var blogThumbUp BlogThumbUp
	err := bs.db.Unscoped().Where(thumbUp).First(&blogThumbUp).Error
	if err != nil {
		return false
	}
	if blogThumbUp.BlogID == thumbUp.BlogID {
		return true
	}
	return false
}

func (bs *ThumbUpService) AutoMigrateBlog() error {
	err := bs.db.AutoMigrate(&BlogThumbUp{})
	return err
}
