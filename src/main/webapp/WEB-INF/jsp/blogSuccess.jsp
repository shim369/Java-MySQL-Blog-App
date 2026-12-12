<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>投稿完了 | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="page-panel">
			<h1 class="page-title">// TRANSMISSION_SAVED</h1>
			<div class="message-panel">
				<p>ブログの投稿が成功しました。</p>
				<div class="page-actions">
					<a class="btn btn-primary" href="${pageContext.request.contextPath}/PostBlogServlet?userId=${sessionScope.userId}">WRITE ANOTHER</a>
					<a class="btn" href="${pageContext.request.contextPath}/IndexServlet">BACK TO ARCHIVE</a>
				</div>
			</div>
		</section>
		<footer><span>Java Blog // Content Archive</span><span>STATUS: <strong>SAVED</strong></span></footer>
	</main>
</body>
</html>
