<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>REGISTERED | Java//MySQL Blog</title>
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="header.jsp"%>

<main class="result">
  <div class="result-box">
    <c:choose>
      <c:when test="${account != null}">
        <p class="result-code">STATUS 201 // ACCOUNT_REGISTRATION COMPLETE</p>
        <h1 class="result-title"><span class="glitch" data-text="Access">Access</span><br><span class="outline">Granted</span><span class="pink">.</span></h1>
        <p class="result-msg">アカウントの登録が完了しました。<br>さっそく最初の記事を書いてみましょう。</p>
        <div class="progress" aria-hidden="true"><span></span></div>
        <p class="log" aria-hidden="true">&gt; create operator ........ <span>OK</span><br>&gt; allocate archive ....... <span>OK</span><br>&gt; open session ........... <span>OK</span></p>
        <div class="actions">
          <a class="btn btn-primary" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}#composer">MY POSTS →</a>
          <a class="btn" href="${ctx}/IndexServlet">BACK TO ARCHIVE</a>
        </div>
      </c:when>
      <c:otherwise>
        <p class="result-code">STATUS 400 // ACCOUNT_REGISTRATION FAILED</p>
        <h1 class="result-title"><span class="glitch" data-text="Access">Access</span><br><span class="outline">Denied</span><span class="pink">.</span></h1>
        <p class="result-msg">アカウントを登録できませんでした。<br>入力内容を確認して、もう一度お試しください。</p>
        <div class="actions">
          <a class="btn btn-primary" href="${ctx}/EntryServlet">TRY AGAIN →</a>
          <a class="btn" href="${ctx}/IndexServlet">BACK TO ARCHIVE</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</main>

<script src="${ctx}/js/main.js"></script>
</body>
</html>
