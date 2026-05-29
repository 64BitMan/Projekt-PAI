#  MovieLibrary

MovieLibrary to aplikacja webowa do zarządzania bazą filmów. Umożliwia użytkownikom rejestrację, logowanie oraz przeglądanie filmów, a administratorom dodawanie i usuwanie filmów.

##  Opis projektu

Aplikacja została zbudowana w oparciu o Node.js, Express oraz MySQL. Komunikacja odbywa się przez REST API, a logowanie użytkowników realizowane jest za pomocą sesji.

System posiada dwie role:
- user
- admin

##  Funkcje

- Rejestracja i logowanie użytkowników
- Hashowanie haseł (bcrypt)
- Sesje użytkowników
- Role (user/admin)
- Przeglądanie filmów
- Wyszukiwanie filmów
- Dodawanie filmów (admin)
- Usuwanie filmów (admin)
- Integracja z API OMDB

## Struktura projektu

client/ – frontend (HTML, CSS, JavaScript)  
server/ – backend (Node.js, Express, MySQL)

##  Wymagania

- Node.js
- MySQL
- npm

##  Instalacja

1. Zainstaluj zależności:
npm install

2. Utwórz bazę danych MySQL:
movielibrary

3. Zaimportuj plik:
schema.sql

4. Utwórz plik .env:
PORT=5000  
SESSION_SECRET=secret123  
OMDB_API_KEY=twoj_klucz_api  
DB_HOST=localhost  
DB_USER=root  
DB_PASSWORD=  
DB_NAME=movielibrary  

##  Uruchomienie backendu

node server.js

lub:
npm run dev

##  Uruchomienie frontend

Otwórz plik:
client/index.html

lub użyj Live Server.

##  Role użytkowników

user:
- przeglądanie filmów
- wyszukiwanie filmów

admin:
- dodawanie filmów
- usuwanie filmów

##  API

Auth:
- POST /api/auth/register
- POST /api/auth/login
- POST /api/auth/logout

Movies:
- GET /api/movies
- POST /api/movies (admin)
- DELETE /api/movies/:id (admin)
- GET /api/movies/search/:title

Reviews:
- POST /api/reviews

##  Baza danych

Tabele:
- users
- movies
- reviews

Relacje:
- movies.created_by → users.id
- reviews.user_id → users.id
- reviews.movie_id → movies.id


Node.js, Express, MySQL, bcrypt, express-session, JavaScript, HTML5, CSS3


