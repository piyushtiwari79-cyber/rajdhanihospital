<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Consent Detail" />
<%@ include file="/WEB-INF/Views/common/admin-head.jspf" %>
<div class="main-content">
  <c:if test="${empty t}"><div class="alert alert-warning">Consent not found.</div></c:if>
  <c:if test="${not empty t}">
  <div class="topbar">
    <div><h4 class="mb-0">Consent ${t.reference} &ndash; <c:out value="${t.patientName}"/></h4><small class="text-muted">Signed ${t.signedDate}</small></div>
    <div class="no-print"><button class="btn btn-outline-secondary btn-sm" onclick="window.print()"><i class="bi bi-printer"></i> Print</button>
      <a class="btn btn-primary btn-sm" href="${ctx}/admin/enquiries#consents">Back</a></div>
  </div>
  <div class="table-container">
    <table class="table kv mb-0">
      <tr><td>Patient ID / Age</td><td><c:out value="${t.patientRef}"/> / <c:out value="${t.age}"/></td></tr>
      <tr><td>Phone / Email / City</td><td><c:out value="${t.phone}"/> / <c:out value="${t.email}"/> / <c:out value="${t.city}"/></td></tr>
      <tr><td>Agrees to share</td><td><c:out value="${t.shareTypes}"/></td></tr>
      <tr><td>Name appears as</td><td><c:out value="${t.nameDisplay}"/></td></tr>
      <tr><td>Platforms</td><td><c:out value="${t.platforms}"/> <c:if test="${not empty t.otherPlatform}">; other: <c:out value="${t.otherPlatform}"/></c:if></td></tr>
      <tr><td>Health information allowed</td><td><c:out value="${t.healthInfo}"/></td></tr>
      <tr><td>Duration</td><td><c:out value="${t.durationType}"/> <c:out value="${t.durationYears}"/></td></tr>
      <tr><td>Benefit declared</td><td><c:out value="${t.benefitNote}"/></td></tr>
      <tr><td>E-signature</td><td><c:out value="${t.signedName}"/> &ndash; <c:out value="${t.place}"/> &ndash; ${t.signedDate}</td></tr>
      <tr><td>Guardian</td><td><c:out value="${t.guardianName}"/> <c:out value="${t.guardianRelation}"/></td></tr>
      <tr><td>Status</td><td>${t.status}</td></tr>
    </table>
  </div>
  <p class="small text-muted">Witness signature, publication links and renewal date are recorded by the clinic against this reference number.</p>
  </c:if>
</div>
</body>
</html>
