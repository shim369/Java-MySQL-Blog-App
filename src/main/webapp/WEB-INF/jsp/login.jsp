<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ログイン | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="page-panel">
			<h1 class="page-title">// OPERATOR_LOGIN</h1>
			<form class="account-form form-grid" action="${pageContext.request.contextPath}/LoginServlet" method="post">
				<div class="form-group">
					<label for="userId">ユーザーID</label>
					<input class="form-control" id="userId" type="text" name="userId" autocomplete="username" required>
				</div>
				<div class="form-group">
					<label for="pass">パスワード</label>
					<input class="form-control" id="pass" type="password" name="pass" autocomplete="current-password" required>
				</div>
				<button class="btn btn-primary" type="submit" name="bt" value="ログイン">LOGIN</button>
				<p class="form-note">アカウントがない場合は <a href="${pageContext.request.contextPath}/EntryServlet">新規登録</a> してください。</p>
			</form>
		</section>
		<footer><span>Java Blog // Authentication</span><span>ACCESS: <strong>RESTRICTED</strong></span></footer>
	</main>
</body>
</html>
