<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>アカウント登録 | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="page-panel">
			<h1 class="page-title">// CREATE_OPERATOR</h1>
			<form class="account-form form-grid" action="${pageContext.request.contextPath}/EntryServlet" method="post">
				<div class="form-group">
					<label for="userId">ユーザーID</label>
					<input class="form-control" id="userId" type="text" name="userId" autocomplete="username" required>
				</div>
				<div class="form-group">
					<label for="pass">パスワード</label>
					<input class="form-control" id="pass" type="password" name="pass" autocomplete="new-password" required>
				</div>
				<div class="form-group">
					<label for="mail">メールアドレス</label>
					<input class="form-control" id="mail" type="email" name="mail" autocomplete="email">
				</div>
				<div class="form-group">
					<label for="name">名前</label>
					<input class="form-control" id="name" type="text" name="name" autocomplete="name">
				</div>
				<div class="form-group">
					<label for="age">年齢</label>
					<input class="form-control" id="age" type="number" name="age" min="0">
				</div>
				<button class="btn btn-primary" type="submit" name="bt" value="エントリー">CREATE ACCOUNT</button>
				<c:if test="${not empty errorMsg}">
					<p class="form-error"><c:out value="${errorMsg}" /></p>
				</c:if>
			</form>
		</section>
		<footer><span>Java Blog // Account Registration</span><span>NEW_USER: <strong>READY</strong></span></footer>
	</main>
</body>
</html>
