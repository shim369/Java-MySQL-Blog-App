# Java × MySQL Blog App

[English](README.md) | **日本語**

Java のサーブレット・JSP・MySQL で、DAO を使った MVC の形で作ったブログアプリです。
アカウントを作ってログインし、自分の記事を書いて編集・削除できます。

| | 技術 |
|---|---|
| サーバー | Java 21 / Jakarta Servlet 6 / JSP + JSTL / Tomcat |
| データベース | MySQL(JDBC・MySQL Connector/J 8.0) |

![トップページ(ログイン前)](docs/top.png)

## 機能

- アカウント登録とログイン・ログアウト(セッション)
- 記事の作成・編集・削除(タイトル・本文・画像の URL)
- ログイン中のユーザーの記事一覧

## 構成

| 層 | ファイル |
|---|---|
| コントローラー | `src/main/java/controller/` — `IndexServlet`・`EntryServlet`・`LoginServlet`・`LogoutServlet`・`PostBlogServlet`・`UpdateBlogServlet`・`DeleteBlogServlet` |
| モデル | `src/main/java/model/` — `LoginLogic`・`EntryLogic` |
| DAO | `src/main/java/dao/` — `AccountsDAO`・`BlogDAO`・`DbConfig`(接続設定) |
| Bean | `src/main/java/beans/` — `Account`・`Blog`・`Login` |
| ビュー | `src/main/webapp/WEB-INF/jsp/*.jsp` |

## 起動方法

1. データベースとテーブルを作ります。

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

2. `.env.example` を `.env` にコピーし、MySQL の接続情報を設定します。
   `.env` は Git の追跡対象外です。Tomcat を起動するシェルで環境変数を読み込んでください。

   ```sh
   cp .env.example .env
   # .env の DB_PASS を自分の MySQL パスワードに変更してから実行
   set -a
   . ./.env
   set +a
   ```

   このシェルから Tomcat を起動します。環境変数を直接設定する場合は `DB_URL`・`DB_USER`・`DB_PASS` を使用してください。
   未設定時は `jdbc:mysql://localhost/javablog?...`・`root`・空のパスワードが使われます。

3. Eclipse に動的 Web プロジェクトとして取り込み、Tomcat 10.1 以降で起動して `/IndexServlet` を開きます。
