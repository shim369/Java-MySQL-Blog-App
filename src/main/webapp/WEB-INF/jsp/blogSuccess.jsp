<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>SAVED | Java//MySQL Blog</title>
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="header.jsp"%>

<main class="result">
  <div class="result-box">
    <p class="result-code">STATUS 200 // TRANSMISSION_SAVED</p>
    <h1 class="result-title"><span class="glitch" data-text="Signal">Signal</span><br><span class="outline">Sent</span><span class="pink">.</span></h1>
    <p class="result-msg">ブログの投稿が成功しました。<br>あなたの記録はアーカイブに保存されています。</p>
    <div class="progress" aria-hidden="true"><span></span></div>
    <p class="log" aria-hidden="true">&gt; upload image ........... <span>OK</span><br>&gt; insert into blogs ...... <span>OK</span><br>&gt; broadcast to archive ... <span>OK</span></p>
    <div class="actions">
      <a class="btn btn-primary" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}#composer">WRITE ANOTHER →</a>
      <a class="btn" href="${ctx}/IndexServlet">BACK TO ARCHIVE</a>
    </div>
  </div>
</main>

<script src="${ctx}/js/main.js"></script>
</body>
</html>
