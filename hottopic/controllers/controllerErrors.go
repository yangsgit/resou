package controllers

import "errors"

var (
	ErrNotAuthenticated     = errors.New("controllers: not authenticated")
	ErrMsgNotAuthenticated  = "Not authenticated"
	ErrNotAuthorized        = errors.New("controllers: not authorized")
	ErrMsgNoAuthorized      = "Not authorized"
	ErrSignUpExistedUser    = errors.New("controller: user is already existed ")
	ErrMsgSignUpExistedUser = "User is already existed"
	ErrParameterOfUrl       = errors.New("controller: parameter is missing or invalid")
	ErrMsgParameterOfUrl    = "parameter is missing or invalid"
)
