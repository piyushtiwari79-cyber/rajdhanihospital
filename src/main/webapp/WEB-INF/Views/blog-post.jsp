<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${post.title} | Dr. Manoj Kumar Srivastava, Lucknow" />
<c:set var="pageDescription" value="${post.metaDescription}" />
<c:set var="pageKeywords" value="${post.keywords}" />
<c:set var="navActive" value="blog" />
<%@ include file="/WEB-INF/Views/common/header.jspf" %>

<header class="page-hero">
  <div class="container">
    <div class="article-wrap">
      <div class="crumbs"><a href="${ctx}/">Home</a> / <a href="${ctx}/blog">Health Articles</a> / Article ${post.number}</div>
      <span class="ribbon-pill"><i class="bi ${post.icon}"></i> <c:out value="${post.category}"/> &bull; ${post.readMinutes} min read</span>
      <h1 style="font-size:clamp(28px,3.6vw,44px)"><c:out value="${post.title}"/></h1>
      <p class="lead mb-0">By Dr. Manoj Kumar Srivastava &mdash; Cancer Surgeon, Lucknow</p>
    </div>
  </div>
</header>

<section class="block" style="padding-top:60px">
  <div class="container">
    <article class="article-wrap article">
      <c:forEach var="b" items="${post.blocks}">
        <c:choose>
          <c:when test="${b.type == 'h'}"><h2><c:out value="${b.text}"/></h2></c:when>
          <c:when test="${b.type == 'ul'}"><ul><c:forEach var="i" items="${b.items}"><li><c:out value="${i}"/></li></c:forEach></ul></c:when>
          <c:when test="${b.type == 'ol'}"><ol><c:forEach var="i" items="${b.items}"><li><c:out value="${i}"/></li></c:forEach></ol></c:when>
          <c:otherwise><p><c:out value="${b.text}"/></p></c:otherwise>
        </c:choose>
      </c:forEach>

      <div class="cta-strip">
        <h5 class="mb-2">Consult Dr. Manoj Kumar Srivastava</h5>
        <p class="mb-2" style="color:#c9d3ec;font-size:.95rem;line-height:1.6">Cancer Department, Rajdhani Hospital, Raebareli Road, Telibagh, Lucknow &nbsp;|&nbsp; 11:00 AM &ndash; 5:00 PM<br>
          Clinic: 2/154 Viram Khand, Gomti Nagar, Lucknow &ndash; 226010 &nbsp;|&nbsp; Phone: <a href="tel:+${clinicPhoneRaw}" class="text-white">${clinicPhone}</a></p>
        <div class="d-flex flex-wrap gap-2 mt-3">
          <a href="${ctx}/consultation-booking" class="btn btn-gold btn-sm">Book an appointment</a>
          <a href="${ctx}/consultation-booking" class="btn btn-ghost btn-sm">Request a cancer second opinion</a>
          <a href="${ctx}/request-callback" class="btn btn-ghost btn-sm">Request a call back</a>
        </div>
      </div>
      <p class="disclaimer">This article is for general education and does not replace an in-person medical consultation.</p>

      <div class="d-flex justify-content-between gap-3 mt-5 flex-wrap">
        <c:if test="${not empty prev}"><a class="btn btn-outline-navy" href="${ctx}/blog/${prev.slug}"><i class="bi bi-arrow-left me-1"></i> Previous</a></c:if>
        <a class="btn btn-outline-navy" href="${ctx}/blog">All articles</a>
        <c:if test="${not empty next}"><a class="btn btn-outline-navy" href="${ctx}/blog/${next.slug}">Next <i class="bi bi-arrow-right ms-1"></i></a></c:if>
      </div>
    </article>
  </div>
</section>

<%@ include file="/WEB-INF/Views/common/footer.jspf" %>
</body>
</html>
