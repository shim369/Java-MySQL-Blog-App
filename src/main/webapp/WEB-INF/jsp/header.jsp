<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<canvas id="rainCityCanvas" aria-hidden="true"></canvas>
<div class="scanline-layer" aria-hidden="true"></div>
<aside class="sidebar" id="sidebar">
	<div>
		<div class="sidebar-head">
		<a class="app-logo" href="${ctx}/IndexServlet">
			<span class="logo-line-1">Java MySQL</span>
			<span class="logo-line-2">Blog App</span>
		</a>
		<button type="button" class="menu-toggle" id="menuToggle" aria-label="メニューを開く" aria-expanded="false" aria-controls="mainNav">
			<svg class="line-icon" viewBox="0 0 24 24"><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/></svg>
		</button>
		</div>
		<nav id="mainNav" aria-label="メインナビゲーション">
			<ul class="nav-list">
				<li><a class="nav-link" href="${ctx}/IndexServlet">
					<svg class="line-icon" viewBox="0 0 24 24"><circle cx="12" cy="12" r="8"/><circle cx="12" cy="12" r="2.5"/></svg>
					Dashboard</a></li>
				<c:choose>
					<c:when test="${empty sessionScope.userId}">
						<li><a class="nav-link" href="${ctx}/LoginServlet">
							<svg class="line-icon" viewBox="0 0 24 24"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
							Login</a></li>
						<li><a class="nav-link" href="${ctx}/EntryServlet">
							<svg class="line-icon" viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21v-1a6 6 0 0 1 6-6h4a6 6 0 0 1 6 6v1"/></svg>
							Sign Up</a></li>
					</c:when>
					<c:otherwise>
						<li><a class="nav-link" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}">
							<svg class="line-icon" viewBox="0 0 24 24"><rect x="4" y="3" width="16" height="18" rx="2"/><line x1="8" y1="8" x2="16" y2="8"/><line x1="8" y1="12" x2="16" y2="12"/><line x1="8" y1="16" x2="13" y2="16"/></svg>
							My Posts</a></li>
						<li><a class="nav-link" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}#new-post">
							<svg class="line-icon" viewBox="0 0 24 24"><path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/></svg>
							Create Post</a></li>
						<li class="logout-row"><a class="nav-link logout" href="${ctx}/LogoutServlet">
							<svg class="line-icon" viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
							Log Out</a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</nav>
	</div>
	<div class="session-box">
		<div class="user-line">USER:
			<span><c:choose>
				<c:when test="${empty sessionScope.userId}">[Guest]</c:when>
				<c:otherwise>[<c:out value="${sessionScope.userId}" />]</c:otherwise>
			</c:choose></span>
		</div>
		<div class="mini-status">
			<i class="m-dot c"></i><i class="m-dot p"></i><i class="m-dot g"></i>
			<span><c:choose><c:when test="${empty sessionScope.userId}">OFFLINE</c:when><c:otherwise>ONLINE</c:otherwise></c:choose></span>
		</div>
	</div>
</aside>
<script>
	(function () {
		const menuToggle = document.getElementById("menuToggle");
		const sidebar = document.getElementById("sidebar");
		menuToggle.addEventListener("click", () => {
			const open = sidebar.classList.toggle("is-open");
			menuToggle.setAttribute("aria-expanded", open);
			menuToggle.setAttribute("aria-label", open ? "メニューを閉じる" : "メニューを開く");
		});
		window.matchMedia("(min-width: 821px)").addEventListener("change", (e) => {
			if (e.matches) { sidebar.classList.remove("is-open"); menuToggle.setAttribute("aria-expanded", "false"); }
		});
		const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

		const rain = document.getElementById("rainCityCanvas");
		const rctx = rain.getContext("2d");
		let bw = 0, bh = 0;
		const drops = [];
		const setupRain = () => {
			bw = rain.width = window.innerWidth;
			bh = rain.height = window.innerHeight;
			drops.length = 0;
			for (let i = 0; i < 120; i++) {
				drops.push({ x: Math.random() * bw, y: Math.random() * bh, len: 10 + Math.random() * 18, spd: 8 + Math.random() * 9 });
			}
		};
		window.addEventListener("resize", setupRain);
		setupRain();
		const drawRain = () => {
			rctx.clearRect(0, 0, bw, bh);
			rctx.strokeStyle = "rgba(170, 235, 255, 0.18)";
			rctx.lineWidth = 1;
			drops.forEach((d) => {
				rctx.beginPath();
				rctx.moveTo(d.x, d.y);
				rctx.lineTo(d.x - 1.5, d.y + d.len);
				rctx.stroke();
				d.y += d.spd;
				d.x -= 0.6;
				if (d.y > bh) { d.y = -d.len; d.x = Math.random() * bw; }
			});
			if (!reduce) requestAnimationFrame(drawRain);
		};
		drawRain();
	})();
</script>
