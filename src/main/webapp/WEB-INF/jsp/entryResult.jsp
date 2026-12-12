<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>登録結果 | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="page-panel">
			<h1 class="page-title">// ACCOUNT_REGISTRATION</h1>
			<div class="message-panel">
				<c:choose>
					<c:when test="${account != null}">
						<p>アカウントの登録が完了しました。</p>
						<a class="btn btn-primary" href="${pageContext.request.contextPath}/PostBlogServlet?userId=${sessionScope.userId}">MY POSTS</a>
					</c:when>
					<c:otherwise>
						<p class="form-error">アカウントを登録できませんでした。</p>
						<a class="btn" href="${pageContext.request.contextPath}/EntryServlet">TRY AGAIN</a>
					</c:otherwise>
				</c:choose>
			</div>
		</section>
		<footer><span>Java Blog // Account Registration</span><span>STATUS: <strong>COMPLETE</strong></span></footer>
	</main>
</body>
</html>
