<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Cancer Care Articles | Dr. Manoj Kumar Srivastava, Lucknow" />
<c:set var="pageDescription" value="Ten patient-friendly articles on cancer surgery, second opinions, breast, oral, head and neck, thyroid, stomach and colorectal cancers from Dr. Manoj Kumar Srivastava, Lucknow." />
<c:set var="navActive" value="blog" />
<%@ include file="/WEB-INF/Views/common/header.jspf" %>

<header class="page-hero">
  <div class="container">
    <div class="crumbs"><a href="${ctx}/">Home</a> / Health Articles</div>
    <span class="ribbon-pill"><i class="bi bi-journal-richtext"></i> Thought-Leadership Series</span>
    <h1>Cancer care, <span class="gold">explained plainly</span></h1>
    <p class="lead">Ten articles by Dr. Manoj Kumar Srivastava&rsquo;s practice on choosing a surgeon, understanding your options and what to expect at each step.</p>
  </div>
</header>

<section class="block">
  <div class="container">
    <div class="row g-4">
      <c:forEach var="p" items="${posts}">
        <div class="col-md-6 col-lg-4 reveal">
          <div class="card-x post-card">
            <span class="post-num">${p.number}</span>
            <div class="icon-sq"><i class="bi ${p.icon}"></i></div>
            <div class="meta mb-2"><c:out value="${p.category}"/> &bull; ${p.readMinutes} min read</div>
            <h5><a href="${ctx}/blog/${p.slug}"><c:out value="${p.title}"/></a></h5>
            <p class="mb-3"><c:out value="${p.summary}"/></p>
            <a class="mt-auto fw-semibold text-decoration-none" href="${ctx}/blog/${p.slug}">Read article <i class="bi bi-arrow-right"></i></a>
          </div>
        </div>
      </c:forEach>
    </div>
    <p class="disclaimer mt-5">These articles are for general education and do not replace an in-person medical consultation.</p>
  </div>
</section>

<section class="cta">
  <div class="container">
    <h2 class="serif">Have a question about your diagnosis?</h2>
    <p class="mb-4">Leave your number and our team will call you back. No pressure, only clear and caring answers.</p>
    <a href="${ctx}/request-callback" class="btn btn-gold btn-lg">Request a Call Back</a>
  </div>
</section>

<%@ include file="/WEB-INF/Views/common/footer.jspf" %>
</body>
</html>
