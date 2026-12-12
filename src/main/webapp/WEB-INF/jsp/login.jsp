<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="navCurrent" value="login" />
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>LOGIN | Java//MySQL Blog</title>
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="header.jsp"%>

<main class="auth">
  <section class="auth-visual" aria-hidden="true">
    <p class="eyebrow">AUTH NODE / 07</p>
    <div class="display">Jack<br><span class="outline">Back In</span><span class="pink">.</span></div>
    <p>ネオンの向こうで、あなたのログが待っている。<br>ユーザーIDとパスワードで接続してください。</p>
  </section>

  <section class="auth-panel">
    <div class="auth-box reveal">
      <p class="eyebrow pink">// OPERATOR_LOGIN</p>
      <h1>Login</h1>
      <p class="lead">アカウントにログインして、記事を書きましょう。</p>

      <form class="form" id="loginForm" data-validate action="${ctx}/LoginServlet" method="post">
        <c:if test="${not empty errorMsg}">
          <p class="alert" role="alert"><c:out value="${errorMsg}" /></p>
        </c:if>
        <div class="field">
          <label for="userId">USER ID <span class="req">必須</span></label>
          <input class="input" id="userId" type="text" name="userId" value="${fn:escapeXml(param.userId)}" autocomplete="username" required>
          <p class="field-error">ユーザーIDを入力してください。</p>
        </div>
        <div class="field">
          <label for="pass">PASSWORD <span class="req">必須</span></label>
          <div class="pw-wrap">
            <input class="input" id="pass" type="password" name="pass" autocomplete="current-password" required>
            <button class="pw-toggle" type="button" aria-label="パスワードを表示">SHOW</button>
          </div>
          <p class="field-error">パスワードを入力してください。</p>
        </div>
        <button class="btn btn-primary btn-block" type="submit" name="bt" value="ログイン">LOGIN →</button>
      </form>

      <p class="auth-switch">アカウントがない場合は <a href="${ctx}/EntryServlet">新規登録</a> してください。</p>
    </div>
  </section>
</main>

<footer class="site-footer compact">
  <div class="footer-row">
    <span>JAVA BLOG // AUTHENTICATION</span>
    <span>ACCESS: <span class="pink">RESTRICTED</span></span>
  </div>
</footer>

<script src="${ctx}/js/main.js"></script>
</body>
</html>
