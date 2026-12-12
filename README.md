# Java × MySQL Blog App

**English** | [日本語](README.ja.md)

A blog app built with Java Servlets, JSP and MySQL, following the MVC pattern with DAOs.
Users create an account, log in, and write, edit and delete their own posts.

| | Stack |
|---|---|
| Server | Java 21 / Jakarta Servlet 6 / JSP + JSTL / Tomcat |
| Database | MySQL (JDBC, MySQL Connector/J 8.0) |
| Front end | Custom CSS / JavaScript / Three.js (3D effects on the top page) |

![Top page (before login)](docs/top.png)

## Features

- Account registration and login / logout (session)
- All users' posts, newest first, with search by title, body or user name
- Post count, author count and last update date
- Create, edit and delete posts (title, body, image upload); deleting asks for confirmation first
- List of the logged-in user's posts

## Structure

| Layer | Files |
|---|---|
| Controller | `src/main/java/controller/` — `IndexServlet`, `EntryServlet`, `LoginServlet`, `LogoutServlet`, `PostBlogServlet`, `UpdateBlogServlet`, `DeleteBlogServlet` |
| Model | `src/main/java/model/` — `LoginLogic`, `EntryLogic` |
| DAO | `src/main/java/dao/` — `AccountsDAO`, `BlogDAO`, `DbConfig` (connection settings) |
| Bean | `src/main/java/beans/` — `Account`, `Blog`, `Login` |
| View | `src/main/webapp/WEB-INF/jsp/*.jsp` (`header.jsp` is the shared header) |
| Assets | `src/main/webapp/` — `css/style.css`, `js/main.js`, `js/three-scene.min.js`, `images/` |
| Three.js source | `frontend/three-scene.js` (built into `js/three-scene.min.js`) |

## Getting started

1. Create the database and tables.

   ```sql
   CREATE DATABASE javablog CHARACTER SET utf8mb4;
   USE javablog;
   CREATE TABLE accounts (
     user_id VARCHAR(50) PRIMARY KEY,
     pass VARCHAR(255) NOT NULL,
     mail VARCHAR(255),
     name VARCHAR(100),
     age INT
   );
   CREATE TABLE blogs (
     id INT AUTO_INCREMENT PRIMARY KEY,
     user_id VARCHAR(50) NOT NULL,
     title VARCHAR(255) NOT NULL,
     content TEXT,
     image_url VARCHAR(255),
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   ```

2. Copy `.env.example` to `.env` and set your MySQL connection details.
   `.env` is ignored by Git. Load it in the shell that starts Tomcat:

   ```sh
   cp .env.example .env
   # Replace DB_PASS in .env with your local MySQL password first.
   set -a
   . ./.env
   set +a
   ```

   Start Tomcat from that shell. You can also set `DB_URL`, `DB_USER` and `DB_PASS` directly.
   If unset, the app defaults to `jdbc:mysql://localhost/javablog?...`, `root` and an empty password.

3. Import the project into Eclipse (Dynamic Web Project), run it on Tomcat 10.1 or later, and open `/IndexServlet`.

## Editing the top page's 3D effects

After editing `frontend/three-scene.js`, rebuild `src/main/webapp/js/three-scene.min.js` with the commands below (requires Node.js). You don't need this step just to run the app.

```sh
cd frontend
npm install
npm run build:three
```

When the OS "reduce motion" setting is on, animations are turned off. Where WebGL is unavailable, the page is shown without the 3D effects.
