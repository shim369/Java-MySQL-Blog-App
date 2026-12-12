<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="navCurrent" value="archive" />
<c:set var="excerptLength" value="80" />
<c:set var="postCount" value="${fn:length(blogList)}" />
<c:if test="${postCount > 0}"><c:set var="latest" value="${blogList[0]}" /></c:if>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ARCHIVE | Java//MySQL Blog</title>
<meta name="description" content="Java と MySQL で動く、あなたの仮想現実のためのブログ・アーカイブ。">
<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="home">
<div class="scroll-progress" aria-hidden="true"><span></span></div>

<%@ include file="header.jsp"%>

<main>
  <section class="hero" aria-labelledby="hero-title">
    <div class="hero-bg" aria-hidden="true" data-hero-speed="0.35"></div>
    <canvas class="hero-canvas" id="heroCanvas" aria-hidden="true"></canvas>
    <div class="hero-frame" aria-hidden="true"><i></i><i></i><i></i><i></i></div>

    <div class="hud-bar" aria-hidden="true">
      <div class="hud"><span class="rec">REC</span><span class="sep"></span><b>NODE 07</b><span class="sep coords"></span><span class="coords">35.6762°N / 139.6503°E</span></div>
      <div class="hud hud-right">ARCHIVE <b>VOL.2077</b><span class="sep"></span>RAIN <b>92%</b></div>
    </div>

    <div class="neon-plate" aria-hidden="true" data-hero-speed="-0.12"><span>電脳記録庫</span><small>EST. 2077</small></div>

    <div class="hero-body" data-hero-speed="-0.1" data-hero-fade>
      <p class="hero-kicker">WELCOME TO THE</p>
      <h1 class="hero-title" id="hero-title">
        <span class="line"><span class="glitch solid" data-text="Digital">Digital</span></span>
        <span class="line"><span><span class="outline">Frontier</span><span class="dot">.</span></span></span>
      </h1>
      <div class="hero-foot">
        <div class="hero-card glass">
          <p><span class="lead-strong">雨の街に、日々の記録を残そう。</span>Java と MySQL で動く、<span class="nowrap">あなたの仮想現実のための</span><span class="nowrap">ブログ・アーカイブ。</span></p>
          <div class="actions">
            <c:choose>
              <c:when test="${loggedIn}">
                <a class="btn btn-primary" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}#composer">NEW POST — 記事を書く</a>
                <a class="btn" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}">MY POSTS</a>
              </c:when>
              <c:otherwise>
                <a class="btn btn-primary" href="${ctx}/EntryServlet">SIGN UP — 登録する</a>
                <a class="btn" href="${ctx}/LoginServlet">LOGIN</a>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
        <c:if test="${not empty latest}">
          <a class="latest glass" href="#archive">
            <span class="latest-media">
              <c:choose>
                <c:when test="${empty latest.imageUrl}"><img src="${ctx}/images/default-log.jpg" alt=""></c:when>
                <c:otherwise><img src="${ctx}/${latest.imageUrl}" alt="" onerror="this.onerror=null;this.src='${ctx}/images/default-log.jpg'"></c:otherwise>
              </c:choose>
            </span>
            <span class="latest-label">● LATEST SIGNAL <span>TX—01</span></span>
            <span class="latest-title"><c:out value="${latest.title}" /></span>
            <span class="latest-meta"><span>BY <b><c:out value="${latest.userId}" /></b></span><span>${fn:replace(latest.createdAt, '/', '.')}</span></span>
          </a>
        </c:if>
        <a class="scroll-cue" href="#archive">SCROLL</a>
      </div>
    </div>
  </section>

  <section class="system container" aria-labelledby="system-title">
    <h2 class="visually-hidden" id="system-title">アーカイブの状態と仕組み</h2>
    <div class="system-inner reveal">
      <div class="stats-grid">
        <p class="sys-label">ARCHIVE STATUS <b>● LIVE</b></p>
        <dl>
        <div class="stat"><dt>ENTRIES<span> / 記事</span></dt><dd><span data-count="${postCount}">${postCount < 10 ? '0' : ''}${postCount}</span> <small>POSTS</small></dd></div>
        <div class="stat"><dt>OPERATORS<span> / 投稿者</span></dt><dd><span data-count="${authorCount}">${authorCount < 10 ? '0' : ''}${authorCount}</span> <small>USERS</small></dd></div>
        <div class="stat"><dt>LAST SIGNAL<span> / 最終更新</span></dt><dd>
          <c:choose>
            <c:when test="${not empty latest}">${fn:replace(fn:substring(latest.createdAt, 5, 10), '/', '.')} <small>${fn:substring(latest.createdAt, 0, 4)}</small></c:when>
            <c:otherwise>--.-- <small>NO DATA</small></c:otherwise>
          </c:choose>
        </dd></div>
        <div class="stat"><dt>DATABASE<span> / 接続</span></dt><dd class="live"><i aria-hidden="true"></i>ONLINE</dd></div>
        </dl>
      </div>
      <div class="pipeline">
        <p class="sys-label">HOW THIS ARCHIVE RUNS <b>MVC / JAVA 21</b></p>
        <ol class="flow">
          <li style="--i:0">
            <span class="node"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="4" width="18" height="13"/><path d="M8 21h8M12 17v4"/></svg></span>
            <span class="meta-wrap"><span class="role">REQUEST</span><span class="name">Browser</span><span class="desc">記事の閲覧・投稿</span></span>
          </li>
          <li style="--i:1">
            <span class="node"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h10M4 17h16"/><circle cx="18" cy="12" r="2"/></svg></span>
            <span class="meta-wrap"><span class="role">CONTROLLER</span><span class="name">Servlet</span><span class="desc">処理を振り分け</span></span>
          </li>
          <li style="--i:2">
            <span class="node"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3l8 4.5v9L12 21l-8-4.5v-9z"/><path d="M12 12l8-4.5M12 12v9M12 12L4 7.5"/></svg></span>
            <span class="meta-wrap"><span class="role">MODEL</span><span class="name">DAO</span><span class="desc">データの読み書き</span></span>
          </li>
          <li style="--i:3">
            <span class="node"><svg viewBox="0 0 24 24" aria-hidden="true"><ellipse cx="12" cy="5.5" rx="7" ry="2.5"/><path d="M5 5.5v13c0 1.4 3.1 2.5 7 2.5s7-1.1 7-2.5v-13M5 12c0 1.4 3.1 2.5 7 2.5s7-1.1 7-2.5"/></svg></span>
            <span class="meta-wrap"><span class="role">STORAGE</span><span class="name">MySQL 8</span><span class="desc">accounts / blogs</span></span>
          </li>
          <li style="--i:4">
            <span class="node"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 8l-5 4 5 4M15 8l5 4-5 4"/></svg></span>
            <span class="meta-wrap"><span class="role">VIEW</span><span class="name">JSP</span><span class="desc">JSTL で画面を描画</span></span>
          </li>
        </ol>
      </div>
    </div>
  </section>

  <section class="manifesto" aria-labelledby="mf-title">
    <div class="mf-bg" aria-hidden="true" data-parallax="0.25"></div>
    <p class="mf-back" aria-hidden="true" data-scroll-x="-0.35">RECORD // OR // DISSOLVE // RECORD // OR // DISSOLVE</p>
    <div class="mf-inner container">
      <p class="eyebrow pink reveal">MANIFESTO / 記録の理由</p>
      <h2 class="mf-copy reveal" id="mf-title"><span class="line"><span>記録しなければ、</span></span><span class="line"><span>すべては<em>雨</em>に消える。</span></span></h2>
      <p class="mf-sub reveal">書いた日々は、MySQL のテーブルに静かに積もっていく。<br>ここは、あなたの雨の夜を保存するアーカイブです。</p>
    </div>
    <div class="mf-ticks" aria-hidden="true" data-parallax="-0.15"><span>INSERT INTO blogs</span><span>COMMIT;</span><span>ROWS AFFECTED: 1</span></div>
  </section>

  <section class="section container" id="archive" aria-labelledby="archive-title">
    <div class="section-head reveal">
      <div>
        <p class="eyebrow pink">ARCHIVE / 最新の通信</p>
        <h2 class="section-title" id="archive-title"><span class="line"><span>Recent</span></span><span class="line"><span>Transmissions</span></span></h2>
      </div>
      <label class="cmd-search">
        <span aria-hidden="true">&gt;_</span>
        <span class="visually-hidden">記事を検索</span>
        <input type="search" id="searchInput" placeholder="search_archive — タイトル・ユーザー" autocomplete="off">
        <kbd aria-hidden="true">/</kbd>
      </label>
    </div>
    <p class="result-count" id="resultCount" aria-live="polite">${postCount < 10 ? '0' : ''}${postCount} ENTRIES</p>

    <div class="post-grid">
      <%-- 3件ずつ「大・中・横長」のレイアウトを繰り返す --%>
      <c:forEach var="blog" items="${blogList}" varStatus="st">
        <c:set var="num" value="${st.count < 10 ? '0' : ''}${st.count}" />
        <c:set var="layout" value="${st.index % 3}" />
        <c:set var="hasMore" value="${fn:length(blog.content) > excerptLength}" />
        <c:choose>
          <c:when test="${empty blog.imageUrl}"><c:set var="imgSrc" value="${ctx}/images/default-log.jpg" /></c:when>
          <c:otherwise><c:set var="imgSrc" value="${ctx}/${blog.imageUrl}" /></c:otherwise>
        </c:choose>
        <c:set var="fallback" value="this.onerror=null;this.src='${ctx}/images/default-log.jpg'" />

        <article class="post ${layout == 0 ? 'post-lg' : (layout == 1 ? 'post-md' : 'post-wide')} reveal" data-post>
          <c:if test="${layout == 0}">
            <div class="media wipe ratio-16-10">
              <img src="${fn:escapeXml(imgSrc)}" alt="" loading="lazy" data-parallax="0.12" onerror="${fallback}">
              <span class="media-tag">TX—${num}${st.first ? ' / LATEST' : ''}</span>
            </div>
            <div class="post-row">
              <div class="num" aria-hidden="true" data-parallax="-0.1">${num}</div>
          </c:if>
          <c:if test="${layout == 1}">
            <div class="media wipe cyan ratio-4-5">
              <img src="${fn:escapeXml(imgSrc)}" alt="" loading="lazy" data-parallax="0.12" onerror="${fallback}">
              <span class="media-tag">TX—${num}</span>
            </div>
            <div class="post-row">
              <div class="num" aria-hidden="true" data-parallax="-0.1">${num}</div>
          </c:if>
          <c:if test="${layout == 2}">
            <div class="num" aria-hidden="true" data-parallax="-0.1">${num}</div>
          </c:if>

          <div class="post-text">
            <p class="meta">${fn:replace(blog.createdAt, '/', '.')} — BY <b><c:out value="${blog.userId}" /></b></p>
            <h3 class="post-title"><c:out value="${blog.title}" /></h3>
            <c:choose>
              <c:when test="${hasMore}">
                <p class="excerpt"><c:out value="${fn:substring(blog.content, 0, excerptLength)}" /></p>
                <p class="post-full" id="full-${blog.id}"><c:out value="${fn:substring(blog.content, excerptLength, fn:length(blog.content))}" /></p>
                <button class="read-more" type="button" aria-expanded="false" aria-controls="full-${blog.id}">READ MORE →</button>
              </c:when>
              <c:otherwise>
                <p class="excerpt"><c:out value="${blog.content}" /></p>
              </c:otherwise>
            </c:choose>
            <c:if test="${loggedIn and sessionScope.userId eq blog.userId}">
              <a class="read-more" href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}">EDIT IN MY POSTS →</a>
            </c:if>
          </div>

          <c:if test="${layout != 2}">
            </div>
          </c:if>
          <c:if test="${layout == 2}">
            <div class="media wipe">
              <img src="${fn:escapeXml(imgSrc)}" alt="" loading="lazy" data-parallax="0.1" onerror="${fallback}">
            </div>
          </c:if>
        </article>
      </c:forEach>
    </div>
    <p class="empty" id="emptyState">
      <c:choose>
        <c:when test="${postCount == 0}">NO SIGNAL — まだ記事がありません。最初のログを書いてみましょう</c:when>
        <c:otherwise>NO SIGNAL — 該当するログはありません</c:otherwise>
      </c:choose>
    </p>
  </section>
</main>

<footer class="site-footer has-grid">
  <canvas class="grid-canvas" id="gridCanvas" aria-hidden="true"></canvas>
  <div class="footer-row">
    <nav aria-label="フッター"><a href="#">ENGLISH / 日本語</a><a href="#">ABOUT US</a><a href="#">CYBERLAW</a></nav>
    <p style="margin:0">DATABASE STATUS: <span class="cyan">● OK</span> / © 2077 JAVA MYSQL BLOG APP</p>
  </div>
  <div class="footer-mark" aria-hidden="true" data-scroll-x="0.25">JAVA//MYSQL</div>
</footer>

<script src="${ctx}/js/main.js"></script>
<script src="${ctx}/js/three-scene.min.js" defer></script>
</body>
</html>
