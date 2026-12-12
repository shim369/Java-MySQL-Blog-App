<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ログアーカイブ | Java Blog</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;600&family=Orbitron:wght@600;800&family=Share+Tech+Mono&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
	<%@ include file="header.jsp"%>
	<main class="main-container">
		<section class="hud-hero mech-hud-wrapper">
		<div class="mech-armor-outer">
		<div class="armor-vents-top"><span></span><span></span><span></span><span></span></div>
		<div class="armor-leds-bottom"><span></span><span></span><span></span><span></span><span></span><span></span></div>
		<div class="mech-screen-inner">
			<h1 class="hud-main-heading" id="hudHeading" data-text="WELCOME TO THE DIGITAL FRONTIER">WELCOME TO THE DIGITAL FRONTIER</h1>
			<p class="hud-subtitle">A Java &amp; MySQL powered environment for<br>documenting your virtual reality.</p>
			<div class="hud-actions">
				<c:choose>
					<c:when test="${empty sessionScope.userId}">
						<a class="btn" href="${pageContext.request.contextPath}/EntryServlet">SIGN UP</a>
						<a class="btn btn-primary" href="${pageContext.request.contextPath}/LoginServlet">LOGIN</a>
					</c:when>
					<c:otherwise>
						<a class="btn btn-primary" href="${pageContext.request.contextPath}/PostBlogServlet?userId=${sessionScope.userId}">＋ NEW TRANSMISSION</a>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
		</div>
		</section>

		<section aria-labelledby="archive-title">
			<div class="section-header">
				<h2 id="archive-title">// RECENT_TRANSMISSIONS</h2>
				<label class="filter-input-label">
					<span class="visually-hidden">記事を検索</span>
					<input type="search" id="searchInput" class="filter-input" placeholder="タイトル・ユーザーで検索...">
				</label>
			</div>
			<div class="post-list" id="postList">
				<c:choose>
					<c:when test="${empty blogList}">
						<p class="empty-state">アーカイブにログはありません。最初の投稿を作成してください。</p>
					</c:when>
					<c:otherwise>
						<c:forEach var="blog" items="${blogList}">
							<article class="post-card">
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
									<div>
										<h3 class="post-title"><c:out value="${blog.title}" /></h3>
										<div class="post-meta">
											<span>Author:</span> <b><c:out value="${blog.userId}" /></b>
											&nbsp;|&nbsp; <span>Posted:</span> <b><c:out value="${blog.createdAt}" /></b>
										</div>
										<p class="post-snippet"><c:out value="${blog.content}" /></p>
									</div>
									<div class="post-footer">
										<details class="post-details">
											<summary>READ MORE</summary>
											<p class="post-snippet"><c:out value="${blog.content}" /></p>
										</details>
										<c:if test="${sessionScope.userId eq blog.userId}">
											<div class="crud-actions">
												<a class="btn-mini edit" href="${pageContext.request.contextPath}/PostBlogServlet?userId=${sessionScope.userId}">EDIT IN MY POSTS</a>
											</div>
										</c:if>
									</div>
								</div>
							</article>
						</c:forEach>
					</c:otherwise>
				</c:choose>
			</div>
		</section>
		<footer>
			<span>English | 日本語 | About Us | Cyberlaw</span>
			<span>Database Status: <strong>OK</strong> &nbsp;|&nbsp; &copy; 2077 Java MySQL Blog App</span>
		</footer>
	</main>
	<script>
		const headline = document.getElementById("hudHeading");
		const baseText = headline.dataset.text;
		const glyphs = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/#@$%";
		setInterval(() => {
			if (Math.random() < 0.65) return;
			let step = 0;
			const timer = setInterval(() => {
				headline.textContent = baseText.split("").map((c, i) =>
					c === " " || i < step ? c : glyphs[Math.floor(Math.random() * glyphs.length)]).join("");
				step += 2;
				if (step > baseText.length) { headline.textContent = baseText; clearInterval(timer); }
			}, 30);
		}, 3200);
		const searchInput = document.getElementById("searchInput");
		searchInput.addEventListener("input", () => {
			const keyword = searchInput.value.trim().toLocaleLowerCase();
			document.querySelectorAll(".post-card").forEach((card) => {
				card.hidden = !card.textContent.toLocaleLowerCase().includes(keyword);
			});
		});
	</script>
</body>
</html>
