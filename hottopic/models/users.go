package models

import (
	"errors"
	"gorm.io/gorm"
	"time"
)

var (
	ErrNotFound       = errors.New("models: resource not found")
	ErrInvalidID      = errors.New("models: ID provided is invalid")
	ErrAlreadyExisted = errors.New("models: user already existed")
	ErrWrongPassword  = errors.New("models: login with wrong password")
)

type User struct {
	gorm.Model
	Name     string `gorm:"not null; unique_index"`
	Email    string `gorm:"not null; unique_index"`
	Portrait string
}

func (us *UserService) ByID(id uint) (*User, error) {
	var user User
	err := us.db.Where("id = ?", id).First(&user).Error
	return &user, err
}

func (us *UserService) ByIDs(ids []uint) ([]User, error) {
	var users []User
	err := us.db.Where("id IN ?", ids).Find(&users).Error
	return users, err
}
func (us *UserService) Create(user *User) error {
	return us.db.Create(user).Error
}

func (us *UserService) ByEmail(email string) (*User, error) {
	var user User
	err := us.db.Where("email = ?", email).First(&user).Error
	return &user, err
}

func (us *UserService) Update(user *User) error {
	return us.db.Save(user).Error
}

func (us *UserService) AutoMigrate() error {
	if err := us.db.AutoMigrate(&User{}); err != nil {
		return err
	}
	if err := us.db.AutoMigrate(&Verification{}); err != nil {
		return err
	}
	return nil
}

func (us *UserService) CreateAuthCode(verification *Verification) error {
	if us.db.Table("verifications").Where("email = ?", verification.Email).Updates(&verification).RowsAffected == 0 {
		err := us.db.Table("verifications").Create(&verification).Error
		if err != nil {
			panic(err)
		}
	}
	return nil
}

func (us *UserService) FindCodeByEmail(email string) (uint, error) {
	var auth Verification
	now := time.Now()
	lastMinute := now.Truncate(time.Minute).Add(-time.Second)
	err := us.db.Where("email = ?", email).Where("created_at > ? OR updated_at > ?", lastMinute, lastMinute).First(&auth).Error
	return auth.Code, err
}
