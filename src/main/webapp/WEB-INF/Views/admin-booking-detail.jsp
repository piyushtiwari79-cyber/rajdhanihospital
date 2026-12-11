<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Booking Detail" />
<%@ include file="/WEB-INF/Views/common/admin-head.jspf" %>
<div class="main-content">
  <c:if test="${empty b}"><div class="alert alert-warning">Booking not found.</div></c:if>
  <c:if test="${not empty b}">
  <div class="topbar">
    <div><h4 class="mb-0">Booking ${b.reference} &ndash; <c:out value="${b.patientName}"/></h4><small class="text-muted">Received ${b.createdAt.toLocalDate()} ${b.createdAt.toLocalTime().withNano(0)}</small></div>
    <div class="no-print"><button class="btn btn-outline-secondary btn-sm" onclick="window.print()"><i class="bi bi-printer"></i> Print</button>
      <a class="btn btn-primary btn-sm" href="${ctx}/admin/enquiries#bookings">Back</a></div>
  </div>
  <div class="table-container">
    <table class="table kv mb-0">
      <tr><td>Consultation type</td><td><c:out value="${b.consultationType}"/></td></tr>
      <tr><td>Age / Sex</td><td><c:out value="${b.ageSex}"/></td></tr>
      <tr><td>Date of birth / Marital status</td><td><c:out value="${b.dateOfBirth}"/> / <c:out value="${b.maritalStatus}"/></td></tr>
      <tr><td>Mobile / Alternate</td><td><c:out value="${b.mobile}"/> / <c:out value="${b.alternateMobile}"/></td></tr>
      <tr><td>Email</td><td><c:out value="${b.email}"/></td></tr>
      <tr><td>City / Address</td><td><c:out value="${b.city}"/> &ndash; <c:out value="${b.address}"/></td></tr>
      <tr><td>Occupation / Govt ID</td><td><c:out value="${b.occupation}"/> / <c:out value="${b.governmentId}"/></td></tr>
      <tr><td>Attendant</td><td><c:out value="${b.attendantName}"/> (<c:out value="${b.attendantRelation}"/>) <c:out value="${b.attendantMobile}"/> &ndash; accompanying: <c:out value="${b.attendantAccompanying}"/></td></tr>
      <tr><td>Referring doctor</td><td><c:out value="${b.referringDoctor}"/> <c:out value="${b.referringSpeciality}"/> <c:out value="${b.referringHospital}"/> <c:out value="${b.referringContact}"/></td></tr>
      <tr><td>Main complaint</td><td style="white-space:pre-wrap"><c:out value="${b.mainComplaint}"/></td></tr>
      <tr><td>Duration / Biopsy / Diagnosis</td><td><c:out value="${b.symptomDuration}"/> / <c:out value="${b.biopsyDone}"/> <c:out value="${b.biopsyDate}"/> / <c:out value="${b.diagnosis}"/></td></tr>
      <tr><td>Previous surgery / Chemo-radiation</td><td><c:out value="${b.previousSurgery}"/> / <c:out value="${b.chemoRadiation}"/></td></tr>
      <tr><td>Site of concern</td><td><c:out value="${b.sitesOfConcern}"/></td></tr>
      <tr><td>Medical history</td><td><c:out value="${b.medicalHistory}"/></td></tr>
      <tr><td>Medicines / Allergies / Tobacco-alcohol</td><td><c:out value="${b.currentMedicines}"/> / <c:out value="${b.allergies}"/> / <c:out value="${b.tobaccoAlcohol}"/></td></tr>
      <tr><td>Reports submitted</td><td><c:out value="${b.reportsSubmitted}"/></td></tr>
      <tr><td>Preferred / Alternate date</td><td><c:out value="${b.preferredDate}"/> / <c:out value="${b.alternateDate}"/> &ndash; <c:out value="${b.preferredTime}"/> &ndash; <c:out value="${b.mode}"/></td></tr>
      <tr><td>Consent given by</td><td><c:out value="${b.signedName}"/> (<c:out value="${b.relationshipToPatient}"/>)</td></tr>
      <tr><td>Status</td><td>${b.status}</td></tr>
    </table>
  </div>
  </c:if>
</div>
</body>
</html>
