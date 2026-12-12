<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:set var="navCurrent" value="myposts" />
<c:set var="headerClass" value="solid" />
<c:set var="postCount" value="${fn:length(blogList)}" />
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>MY POSTS | Java//MySQL Blog</title>
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="header.jsp"%>

<section class="page-head">
  <div>
    <p class="eyebrow pink">// MY_ARCHIVE : <c:out value="${sessionScope.userId}" /></p>
    <h1 class="page-title">My<br><span class="outline">Transmissions</span></h1>
    <dl class="stats">
      <div><dt>POSTS</dt><dd id="postCount">${postCount < 10 ? '0' : ''}${postCount}</dd></div>
      <div><dt>LAST POST</dt><dd>
        <c:choose>
          <c:when test="${postCount > 0}">${fn:replace(fn:substring(blogList[0].createdAt, 5, 10), '/', '.')}</c:when>
          <c:otherwise>--.--</c:otherwise>
        </c:choose>
      </dd></div>
      <div><dt>STATUS</dt><dd class="cyan">ONLINE</dd></div>
    </dl>
  </div>
</section>

<main class="section container">
  <div class="dash">

    <section class="composer" id="composer" aria-labelledby="composer-title">
      <h2 class="panel-title" id="composer-title">New Transmission <small>CREATE</small></h2>
      <form class="form" data-validate action="${ctx}/PostBlogServlet" method="post" enctype="multipart/form-data">
        <c:if test="${not empty errorMsg}">
          <p class="alert" role="alert"><c:out value="${errorMsg}" /></p>
        </c:if>
        <div class="field">
          <label for="new-title">TITLE <span class="req">必須</span></label>
          <input class="input" id="new-title" type="text" name="title" maxlength="255" required>
          <p class="counter" data-count-for="new-title" aria-hidden="true"></p>
          <p class="field-error">タイトルを入力してください。</p>
        </div>
        <div class="field">
          <label for="new-content">CONTENT <span class="req">必須</span></label>
          <textarea class="input" id="new-content" name="content" required></textarea>
          <p class="counter" data-count-for="new-content" aria-hidden="true"></p>
          <p class="field-error">内容を入力してください。</p>
        </div>
        <div class="field">
          <span class="mono" style="font-size:12px;letter-spacing:.16em;color:var(--muted)">IMAGE</span>
          <label class="dropzone" for="new-image">
            <img class="dz-preview" src="${ctx}/images/default-log.jpg" alt="">
            <span class="dz-text"><b>DROP OR SELECT</b><span class="dz-name">画像をドラッグ、またはクリックして選択</span></span>
            <input id="new-image" type="file" name="image_url" accept="image/*">
          </label>
        </div>
        <button class="btn btn-primary btn-block" type="submit">SAVE TRANSMISSION →</button>
      </form>
    </section>

    <section aria-labelledby="list-title">
      <h2 class="panel-title" id="list-title">Archive <small>EDIT / DELETE</small></h2>
      <div class="my-list">
        <c:if test="${postCount == 0}">
          <p class="empty show">NO SIGNAL — まだ投稿がありません。左のフォームから最初のログを書きましょう</p>
        </c:if>
        <c:forEach var="blog" items="${blogList}" varStatus="st">
          <c:set var="num" value="${st.count < 10 ? '0' : ''}${st.count}" />
          <c:choose>
            <c:when test="${empty blog.imageUrl}"><c:set var="imgSrc" value="${ctx}/images/default-log.jpg" /></c:when>
            <c:otherwise><c:set var="imgSrc" value="${ctx}/${blog.imageUrl}" /></c:otherwise>
          </c:choose>
          <c:set var="fallback" value="this.onerror=null;this.src='${ctx}/images/default-log.jpg'" />

          <article class="my-item post" data-delete-url="${ctx}/DeleteBlogServlet?blogId=${blog.id}">
            <div class="media${st.index % 2 == 1 ? ' cyan' : ''}"><img src="${fn:escapeXml(imgSrc)}" alt="" onerror="${fallback}"></div>
            <div class="post-text">
              <p class="meta">TX—${num} / CREATED_AT ${fn:replace(blog.createdAt, '/', '.')}</p>
              <h3 class="post-title"><c:out value="${blog.title}" /></h3>
              <p class="excerpt"><c:out value="${blog.content}" /></p>
              <div class="item-actions">
                <button class="btn btn-sm" type="button" data-edit aria-expanded="false" aria-controls="edit-${blog.id}">EDIT</button>
                <button class="btn btn-sm btn-danger" type="button" data-delete>DELETE</button>
              </div>
            </div>
            <div class="edit-panel" id="edit-${blog.id}">
              <form class="form edit-form" data-validate action="${ctx}/UpdateBlogServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${blog.id}">
                <input type="hidden" name="userId" value="${fn:escapeXml(blog.userId)}">
                <input type="hidden" name="existingImageUrl" value="${fn:escapeXml(blog.imageUrl)}">
                <div class="field">
                  <label for="title-${blog.id}">TITLE <span class="req">必須</span></label>
                  <input class="input" id="title-${blog.id}" type="text" name="title" value="${fn:escapeXml(blog.title)}" maxlength="255" required>
                  <p class="field-error">タイトルを入力してください。</p>
                </div>
                <div class="field">
                  <label for="content-${blog.id}">CONTENT <span class="req">必須</span></label>
                  <textarea class="input" id="content-${blog.id}" name="content" required><c:out value="${blog.content}" /></textarea>
                  <p class="field-error">内容を入力してください。</p>
                </div>
                <label class="dropzone" for="image-${blog.id}">
                  <img class="dz-preview" src="${fn:escapeXml(imgSrc)}" alt="" onerror="${fallback}">
                  <span class="dz-text"><b>REPLACE IMAGE</b><span class="dz-name">変更する場合のみ選択</span></span>
                  <input id="image-${blog.id}" type="file" name="image_url" accept="image/*">
                </label>
                <div class="actions" style="margin:0"><button class="btn btn-primary" type="submit">UPDATE →</button></div>
              </form>
            </div>
          </article>
        </c:forEach>
      </div>
    </section>
  </div>
</main>

<div class="modal" id="deleteModal" role="dialog" aria-modal="true" aria-labelledby="deleteHeading">
  <div class="modal-box">
    <h2 id="deleteHeading">Delete Log?</h2>
    <p><span id="deleteTitle"></span>を削除します。この操作は取り消せません。</p>
    <div class="actions">
      <button class="btn" type="button" data-cancel>CANCEL</button>
      <button class="btn btn-danger" type="button" data-confirm>DELETE</button>
    </div>
  </div>
</div>

<footer class="site-footer compact">
  <div class="footer-row">
    <span>JAVA BLOG // PERSONAL ARCHIVE</span>
    <span>USER: <span class="cyan"><c:out value="${sessionScope.userId}" /></span></span>
  </div>
</footer>

<script src="${ctx}/js/main.js"></script>
</body>
</html>
