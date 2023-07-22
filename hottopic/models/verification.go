package models

import "gorm.io/gorm"

type Verification struct {
	gorm.Model
	Email string `gorm:"unique" json:"email"`
	Code  uint   `json:"code"`
}

type Token struct {
	Role        string `json:"role"`
	TokenString string `json:"token"`
	UserID      uint   `json:"userID"`
}
