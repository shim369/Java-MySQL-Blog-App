<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="navCurrent" value="signup" />
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>SIGN UP | Java//MySQL Blog</title>
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="header.jsp"%>

<main class="auth">
  <section class="auth-visual" aria-hidden="true">
    <p class="eyebrow">NEW OPERATOR / REGISTRATION</p>
    <div class="display">Join<br><span class="outline">The Grid</span><span class="pink">.</span></div>
    <p>アカウントを作れば、この街のアーカイブにあなたの記録を残せます。</p>
  </section>

  <section class="auth-panel">
    <div class="auth-box reveal">
      <p class="eyebrow pink">// CREATE_OPERATOR</p>
      <h1>Sign Up</h1>
      <p class="lead">必要事項を入力して、アカウントを登録してください。</p>

      <form class="form" data-validate action="${ctx}/EntryServlet" method="post">
        <c:if test="${not empty errorMsg}">
          <p class="alert" role="alert"><c:out value="${errorMsg}" /></p>
        </c:if>
        <div class="field">
          <label for="userId">USER ID <span class="req">必須</span></label>
          <input class="input" id="userId" type="text" name="userId" value="${fn:escapeXml(param.userId)}" autocomplete="username" required minlength="3" maxlength="50" pattern="[A-Za-z0-9_\-]+">
          <p class="field-hint">半角英数字・_・- で3〜50文字</p>
          <p class="field-error">半角英数字・_・- を使って3文字以上で入力してください。</p>
        </div>
        <div class="field">
          <label for="pass">PASSWORD <span class="req">必須</span></label>
          <div class="pw-wrap">
            <input class="input" id="pass" type="password" name="pass" autocomplete="new-password" required minlength="8">
            <button class="pw-toggle" type="button" aria-label="パスワードを表示">SHOW</button>
          </div>
          <div class="strength" data-strength-for="pass" data-level="0" aria-hidden="true"><i></i><i></i><i></i><i></i></div>
          <p class="field-error">8文字以上で入力してください。</p>
        </div>
        <div class="field">
          <label for="mail">EMAIL <span class="req">必須</span></label>
          <input class="input" id="mail" type="email" name="mail" value="${fn:escapeXml(param.mail)}" autocomplete="email" required maxlength="255">
          <p class="field-error">メールアドレスの形式で入力してください。</p>
        </div>
        <div class="form-row">
          <div class="field">
            <label for="name">NAME</label>
            <input class="input" id="name" type="text" name="name" value="${fn:escapeXml(param.name)}" autocomplete="name" maxlength="100">
          </div>
          <div class="field">
            <label for="age">AGE <span class="req">必須</span></label>
            <input class="input" id="age" type="number" name="age" value="${fn:escapeXml(param.age)}" min="0" max="150" inputmode="numeric" required>
            <p class="field-error">0〜150 の数字で入力してください。</p>
          </div>
        </div>
        <button class="btn btn-primary btn-block" type="submit" name="bt" value="エントリー">CREATE ACCOUNT →</button>
      </form>

      <p class="auth-switch">すでにアカウントがある場合は <a href="${ctx}/LoginServlet">ログイン</a> してください。</p>
    </div>
  </section>
</main>

<footer class="site-footer compact">
  <div class="footer-row">
    <span>JAVA BLOG // ACCOUNT REGISTRATION</span>
    <span>NEW_USER: <span class="cyan">READY</span></span>
  </div>
</footer>

<script src="${ctx}/js/main.js"></script>
</body>
</html>
