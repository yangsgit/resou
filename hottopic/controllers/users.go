package controllers

import (
	"crypto/tls"
	"encoding/json"
	"fmt"
	"github.com/golang-jwt/jwt"
	"github.com/gorilla/mux"
	gomail "gopkg.in/gomail.v2"
	"hottopic/models"
	"math/rand"
	"net/http"
	"strconv"
	"strings"
	"time"
)

var (
	secretKey string = "secretJwtKey"
)

func GetUser(w http.ResponseWriter, r *http.Request) {
	vars := mux.Vars(r)
	userID, _ := vars["UserID"]
	ss, err := models.MainService()
	us := ss.User
	if err != nil {
		panic(err)
	}
	defer ss.Close()
	uID, err := strconv.ParseUint(userID, 10, 32)
	user, err := us.ByID(uint(uID))
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(user)
}

func GetUsers(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	us := ss.User
	if err != nil {
		panic(err)
	}
	defer ss.Close()

	var uIDs map[string][]uint
	err = json.NewDecoder(r.Body).Decode(&uIDs)
	if err != nil {
		http.Error(w, "Invalid request body", http.StatusBadRequest)
	}

	users, err := us.ByIDs(uIDs["UsersID"])
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(users)
}

func UpdatePortrait(w http.ResponseWriter, r *http.Request) {
	userID := r.Header.Get("UserID")
	vars := mux.Vars(r)
	portraitID, _ := vars["PortraitID"]
	ss, err := models.MainService()
	us := ss.User
	if err != nil {
		panic(err)
	}
	defer ss.Close()
	numParseInt, errParseInt := strconv.ParseUint(userID, 10, 32) // base 10, 64-bit
	if errParseInt != nil {
		panic(errParseInt)
	}
	user, error := us.ByID(uint(numParseInt))
	if error != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	user.Portrait = portraitID
	err = us.Update(user)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(user)
}

func Subscribe(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	sus := ss.Subscribe
	if err != nil {
		panic(err)
	}
	defer ss.Close()

	var sub models.Subscribe

	err = json.NewDecoder(r.Body).Decode(&sub)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}

	err = sus.Create(&sub)

	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(sub)
}

func UnSubscribe(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	sus := ss.Subscribe
	if err != nil {
		panic(err)
	}
	defer ss.Close()

	var sub models.Subscribe

	err = json.NewDecoder(r.Body).Decode(&sub)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}

	err = sus.Delete(&sub)

	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(sub)
}

func SignUp(w http.ResponseWriter, r *http.Request) {
	ss, err := models.MainService()
	us := ss.User
	if err != nil {
		panic(err)
	}
	defer ss.Close()

	var user models.User

	err = json.NewDecoder(r.Body).Decode(&user)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}

	//TODO: need to check the error
	existedUser, _ := us.ByEmail(user.Email)

	if existedUser.Email == user.Email {
		http.Error(w, ErrMsgSignUpExistedUser, http.StatusBadRequest)
		return
	}

	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	code := mux.Vars(r)["code"]
	vcode, err := strconv.Atoi(code)
	if err != nil {
		panic(err)
	}

	foundcode, e := us.FindCodeByEmail(user.Email)
	if e != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	if vcode == int(foundcode) {
		us.Create(&user)
		w.Header().Set("Content-Type", "application/json")
		json.NewEncoder(w).Encode(user)
	} else {
		http.Error(w, ErrMsgNoAuthorized, http.StatusForbidden)
		return
	}
}

func SignIn(w http.ResponseWriter, r *http.Request) {
	var authdetails models.Verification
	err := json.NewDecoder(r.Body).Decode(&authdetails)
	if err != nil {
		fmt.Printf("sign in error is %s\n", err)
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	ss, err := models.MainService()
	us := ss.User
	if err != nil {
		w.Header().Set("Content-Type", "application/json")
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer ss.Close()

	code, e := us.FindCodeByEmail(authdetails.Email)
	if e != nil {
		http.Error(w, e.Error(), http.StatusNotFound)
		return
	}
	authUser, err1 := us.ByEmail(authdetails.Email)
	if err1 != nil {
		http.Error(w, err1.Error(), http.StatusNotFound)
		return
	}
	if code != authdetails.Code {
		http.Error(w, "Not Authorized", http.StatusInternalServerError)
		return
	}

	validToken, err2 := GenerateJWT(authUser.ID, authdetails.Email)

	if err2 != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}

	token := models.Token{
		Role:        "User",
		TokenString: validToken,
		User:        *authUser,
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(token)
}

func Authorize(handler http.HandlerFunc) http.HandlerFunc {

	return func(w http.ResponseWriter, r *http.Request) {
		if r.Header["Authorization"] == nil {
			http.Error(w, "token is empty", http.StatusBadRequest)
			return
		}
		var mySigningKey = []byte(secretKey)
		reqToken := r.Header.Get("Authorization")
		tokenString := strings.Split(reqToken, "Bearer ")[1]
		fmt.Printf("token string %s", tokenString)
		token, err := jwt.Parse(tokenString, func(token *jwt.Token) (interface{}, error) {
			if _, ok := token.Method.(*jwt.SigningMethodHMAC); !ok {
				return nil, ErrNotAuthorized
			}
			return mySigningKey, nil
		})
		if err != nil {
			http.Error(w, err.Error(), http.StatusForbidden)
			return
		}
		if claims, ok := token.Claims.(jwt.MapClaims); ok && token.Valid {
			fmt.Printf("claims[UserID]: %s", claims["UserID"])
			fmt.Printf("claims[email]: %s", claims["email"])

			id, ok := claims["UserID"].(string)
			if ok {
				r.Header.Set("UserID", id)
				handler.ServeHTTP(w, r)
				return
			} else {
				http.Error(w, "Failed to parse jwt token", http.StatusForbidden)
			}
		} else {
			http.Error(w, "Invalid Token", http.StatusForbidden)
		}
	}
}

func GenerateJWT(id uint, email string) (string, error) {
	var mySigningKey = []byte(secretKey)
	token := jwt.New(jwt.SigningMethodHS256)
	claims := token.Claims.(jwt.MapClaims)

	claims["authorized"] = true
	claims["email"] = email
	claims["UserID"] = strconv.FormatUint(uint64(id), 10)
	claims["issuedAt"] = time.Now()

	token.Claims = claims
	tokenString, err := token.SignedString(mySigningKey)
	if err != nil {
		return "", err
	}
	return tokenString, nil
}

func SendVerificationEmail(w http.ResponseWriter, r *http.Request) {
	err := r.ParseForm()
	email := r.Form.Get("email")
	code, _ := generateEmailCode(email)

	m := gomail.NewMessage()
	m.SetHeader("From", "resoutopic@gmail.com")
	m.SetHeader("To", email)
	m.SetHeader("Subject", "Resou邮箱验证码")

	if err != nil || code <= 0 {
		http.Error(w, "Failed to generate code", http.StatusBadRequest)
		return
	}
	m.SetBody("text/plain", fmt.Sprintf("验证码：%d", code))

	// Settings for SMTP server
	d := gomail.NewDialer("smtp.gmail.com", 587, "resoutopic@gmail.com", "ooghapldhaqwxycw")

	// This is only needed when SSL/TLS certificate is not valid on server.
	// In production this should be set to false.
	d.TLSConfig = &tls.Config{InsecureSkipVerify: true}

	// Now send E-Mail
	if err := d.DialAndSend(m); err != nil {
		fmt.Println(err)
		http.Error(w, err.Error(), http.StatusInternalServerError)
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(code)
}

func generateEmailCode(email string) (uint, error) {
	rand.Seed(time.Now().UnixNano())
	code := uint(rand.Intn(9999) + 1000)
	ss, err := models.MainService()
	if err != nil {
		return 0, err
	}
	us := ss.User
	authCode := &models.Verification{
		Email: email,
		Code:  code,
	}

	err = us.CreateAuthCode(authCode)
	if err != nil {
		panic(err)
	}
	return code, nil
}

//func hash(code uint) uint {
//	h := fnv.New32a()
//	str := strconv.FormatUint(uint64(code), 10)
//	h.Write([]byte(str))
//	return uint(h.Sum32())
//}
