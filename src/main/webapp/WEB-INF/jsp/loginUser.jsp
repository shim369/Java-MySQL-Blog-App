<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>マイログ | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="page-panel" id="new-post">
			<h1 class="page-title">// NEW_TRANSMISSION</h1>
			<c:if test="${not empty errorMsg}">
				<p class="form-error"><c:out value="${errorMsg}" /></p>
			</c:if>
			<form class="form-grid" action="${pageContext.request.contextPath}/PostBlogServlet"
				method="post" enctype="multipart/form-data">
				<div class="form-group">
					<label for="new-title">タイトル</label>
					<input class="form-control" id="new-title" type="text" name="title" required>
				</div>
				<div class="form-group">
					<label for="new-content">内容</label>
					<textarea class="form-control" id="new-content" name="content" required></textarea>
				</div>
				<div class="form-group">
					<label for="new-image">画像</label>
					<input class="form-control" id="new-image" type="file" name="image_url" accept="image/*">
				</div>
				<button class="btn btn-primary" type="submit">SAVE TRANSMISSION</button>
			</form>
		</section>

		<section class="my-posts" aria-labelledby="my-posts-title">
			<div class="section-header">
				<h2 id="my-posts-title">// MY_ARCHIVE: <c:out value="${userId}" /></h2>
			</div>
			<div class="post-list">
				<c:choose>
					<c:when test="${empty blogList}">
						<p class="empty-state">まだ投稿がありません。上のフォームから最初のログを作成してください。</p>
					</c:when>
					<c:otherwise>
						<c:forEach var="blog" items="${blogList}">
							<article class="post-card my-post-card">
								<div class="post-thumb">
									<c:choose>
										<c:when test="${empty blog.imageUrl}">
											<img src="${pageContext.request.contextPath}/images/default-log.jpg" alt="">
										</c:when>
										<c:otherwise>
											<img src="${pageContext.request.contextPath}/${blog.imageUrl}" alt=""
												onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/default-log.jpg'">
										</c:otherwise>
									</c:choose>
								</div>
								<div class="post-body">
									<h3 class="post-title"><c:out value="${blog.title}" /></h3>
									<div class="post-meta"><span>CREATED_AT:</span> <c:out value="${blog.createdAt}" /></div>
									<p class="post-snippet"><c:out value="${blog.content}" /></p>
									<div class="post-footer">
										<details>
											<summary>EDIT TRANSMISSION</summary>
											<form class="form-grid" action="${pageContext.request.contextPath}/UpdateBlogServlet"
												method="post" enctype="multipart/form-data">
												<input type="hidden" name="id" value="${blog.id}">
												<input type="hidden" name="userId" value="${fn:escapeXml(blog.userId)}">
												<input type="hidden" name="existingImageUrl" value="${fn:escapeXml(blog.imageUrl)}">
												<div class="form-group">
													<label for="title-${blog.id}">タイトル</label>
													<input class="form-control" id="title-${blog.id}" type="text" name="title" value="${fn:escapeXml(blog.title)}" required>
												</div>
												<div class="form-group">
													<label for="content-${blog.id}">内容</label>
													<textarea class="form-control" id="content-${blog.id}" name="content" required><c:out value="${blog.content}" /></textarea>
												</div>
												<div class="form-group">
													<label for="image-${blog.id}">画像（変更する場合のみ選択）</label>
													<input class="form-control" id="image-${blog.id}" type="file" name="image_url" accept="image/*">
													<c:choose>
														<c:when test="${empty blog.imageUrl}">
															<img class="preview-image" src="${pageContext.request.contextPath}/images/default-log.jpg" alt="">
														</c:when>
														<c:otherwise>
															<img class="preview-image" src="${pageContext.request.contextPath}/${blog.imageUrl}" alt=""
																onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/default-log.jpg'">
														</c:otherwise>
													</c:choose>
												</div>
												<button class="btn" type="submit">UPDATE</button>
											</form>
										</details>
										<div class="crud-actions">
											<button class="btn-mini delete" type="button"
												data-delete-url="${pageContext.request.contextPath}/DeleteBlogServlet?blogId=${blog.id}">DELETE</button>
										</div>
									</div>
								</div>
							</article>
						</c:forEach>
					</c:otherwise>
				</c:choose>
			</div>
		</section>
		<footer><span>Java Blog // Personal Archive</span><span>USER: <strong><c:out value="${userId}" /></strong></span></footer>
	</main>
	<script>
		document.querySelectorAll("[data-delete-url]").forEach((button) => {
			button.addEventListener("click", async () => {
				if (!window.confirm("このログを削除しますか？")) return;
				try {
					const response = await fetch(button.dataset.deleteUrl, { method: "DELETE" });
					if (!response.ok) throw new Error("Delete request failed: " + response.status);
					window.location.reload();
				} catch (error) {
					console.error(error);
					window.alert("削除に失敗しました。時間をおいて再度お試しください。");
				}
			});
		});
	</script>
</body>
</html>
