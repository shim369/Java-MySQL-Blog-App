<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%-- 読み込む前に navCurrent(archive / login / signup / myposts)と、必要なら headerClass を c:set しておく --%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="loggedIn" value="${not empty sessionScope.userId}" />
<header class="site-header ${headerClass}">
  <a class="logo" href="${ctx}/IndexServlet"><b>JAVA<span>//</span>MYSQL</b><small>BLOG</small></a>
  <button class="menu-toggle" type="button" aria-label="メニューを開く" aria-expanded="false" aria-controls="gnav">
    <svg viewBox="0 0 24 24" aria-hidden="true"><line x1="3" y1="7" x2="21" y2="7"/><line x1="3" y1="17" x2="21" y2="17"/></svg>
  </button>
  <nav class="gnav" id="gnav" aria-label="メインナビゲーション">
    <a href="${ctx}/IndexServlet"${navCurrent eq 'archive' ? ' aria-current="page"' : ''}><span>01</span>ARCHIVE</a>
    <c:choose>
      <c:when test="${loggedIn}">
        <a href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}"${navCurrent eq 'myposts' ? ' aria-current="page"' : ''}><span>02</span>MY POSTS</a>
        <a href="${ctx}/PostBlogServlet?userId=${sessionScope.userId}#composer"><span>03</span>NEW POST</a>
      </c:when>
      <c:otherwise>
        <a href="${ctx}/LoginServlet"${navCurrent eq 'login' ? ' aria-current="page"' : ''}><span>02</span>LOGIN</a>
        <a href="${ctx}/EntryServlet"${navCurrent eq 'signup' ? ' aria-current="page"' : ''}><span>03</span>SIGN UP</a>
      </c:otherwise>
    </c:choose>
  </nav>
  <div class="header-actions">
    <c:choose>
      <c:when test="${loggedIn}">
        <span class="user-chip"><i aria-hidden="true"></i><c:out value="${sessionScope.userId}" /> / ONLINE</span>
        <a class="btn btn-ghost btn-sm" href="${ctx}/LogoutServlet">LOG OUT</a>
      </c:when>
      <c:otherwise>
        <span class="user-chip off"><i aria-hidden="true"></i>GUEST / OFFLINE</span>
        <c:if test="${navCurrent eq 'archive'}">
          <a class="btn btn-ghost btn-sm" href="${ctx}/LoginServlet">LOGIN <span class="cyan" aria-hidden="true">→</span></a>
        </c:if>
      </c:otherwise>
    </c:choose>
  </div>
</header>
