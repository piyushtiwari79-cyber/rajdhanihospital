<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Website Enquiries" />
<%@ include file="/WEB-INF/Views/common/admin-head.jspf" %>
<div class="main-content">
  <div class="topbar">
    <div><h4 class="mb-0">Website Enquiries</h4><small class="text-muted">Call-back requests, consultation bookings and testimonial consents</small></div>
    <div><span class="badge bg-warning text-dark me-1">${openCallbacks} open call-backs</span><span class="badge bg-primary">${openBookings} open bookings</span></div>
  </div>

  <ul class="nav nav-tabs mb-3 no-print" id="tabs">
    <li class="nav-item"><a class="nav-link active" data-bs-toggle="tab" href="#callbacks">Call-backs (${callbacks.size()})</a></li>
    <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#bookings">Consultation bookings (${bookings.size()})</a></li>
    <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#consents">Testimonial consents (${consents.size()})</a></li>
  </ul>

  <div class="tab-content">
    <div class="tab-pane fade show active" id="callbacks">
      <div class="table-container table-responsive">
        <table class="table table-hover align-middle">
          <thead><tr><th>Ref</th><th>Received</th><th>Name</th><th>Mobile</th><th>Best time</th><th>Topic</th><th>Message</th><th>Status</th><th></th></tr></thead>
          <tbody>
          <c:forEach var="r" items="${callbacks}">
            <tr>
              <td>${r.reference}</td>
              <td><small>${r.createdAt.toLocalDate()} ${r.createdAt.toLocalTime().withNano(0)}</small></td>
              <td><c:out value="${r.fullName}"/></td>
              <td><a href="tel:${r.mobile}">${r.mobile}</a></td>
              <td><c:out value="${r.preferredTime}"/></td>
              <td><c:out value="${r.topic}"/></td>
              <td style="max-width:260px"><c:out value="${r.message}"/></td>
              <td><span class="badge ${r.status == 'NEW' ? 'bg-warning text-dark' : 'bg-success'}">${r.status == 'NEW' ? 'To call' : 'Called'}</span></td>
              <td><c:if test="${r.status == 'NEW'}"><form method="post" action="${ctx}/admin/enquiries/callback/${r.id}/done"><button class="btn btn-sm btn-outline-success">Mark called</button></form></c:if></td>
            </tr>
          </c:forEach>
          <c:if test="${empty callbacks}"><tr><td colspan="9" class="text-center text-muted py-4">No call-back requests yet.</td></tr></c:if>
          </tbody>
        </table>
      </div>
    </div>

    <div class="tab-pane fade" id="bookings">
      <div class="table-container table-responsive">
        <table class="table table-hover align-middle">
          <thead><tr><th>Booking ID</th><th>Received</th><th>Patient</th><th>Mobile</th><th>Type</th><th>Preferred</th><th>Status</th><th></th></tr></thead>
          <tbody>
          <c:forEach var="b" items="${bookings}">
            <tr>
              <td>${b.reference}</td>
              <td><small>${b.createdAt.toLocalDate()}</small></td>
              <td><c:out value="${b.patientName}"/><br><small class="text-muted"><c:out value="${b.city}"/></small></td>
              <td><a href="tel:${b.mobile}">${b.mobile}</a></td>
              <td><c:out value="${b.consultationType}"/></td>
              <td><c:out value="${b.preferredDate}"/> <small><c:out value="${b.preferredTime}"/></small></td>
              <td><span class="badge ${b.status == 'NEW' ? 'bg-warning text-dark' : 'bg-success'}">${b.status == 'NEW' ? 'To confirm' : 'Handled'}</span></td>
              <td class="text-nowrap">
                <a class="btn btn-sm btn-outline-primary" href="${ctx}/admin/enquiries/booking/${b.id}">View</a>
                <c:if test="${b.status == 'NEW'}"><form class="d-inline" method="post" action="${ctx}/admin/enquiries/booking/${b.id}/done"><button class="btn btn-sm btn-outline-success">Mark handled</button></form></c:if>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty bookings}"><tr><td colspan="8" class="text-center text-muted py-4">No bookings yet.</td></tr></c:if>
          </tbody>
        </table>
      </div>
    </div>

    <div class="tab-pane fade" id="consents">
      <div class="table-container table-responsive">
        <table class="table table-hover align-middle">
          <thead><tr><th>Ref</th><th>Received</th><th>Patient</th><th>Phone</th><th>Shares</th><th>Name shown as</th><th>Status</th><th></th></tr></thead>
          <tbody>
          <c:forEach var="t" items="${consents}">
            <tr>
              <td>${t.reference}</td>
              <td><small>${t.createdAt.toLocalDate()}</small></td>
              <td><c:out value="${t.patientName}"/></td>
              <td><a href="tel:${t.phone}">${t.phone}</a></td>
              <td style="max-width:260px"><small><c:out value="${t.shareTypes}"/></small></td>
              <td><c:out value="${t.nameDisplay}"/></td>
              <td><span class="badge ${t.status == 'NEW' ? 'bg-warning text-dark' : 'bg-success'}">${t.status == 'NEW' ? 'To countersign' : 'Recorded'}</span></td>
              <td class="text-nowrap">
                <a class="btn btn-sm btn-outline-primary" href="${ctx}/admin/enquiries/consent/${t.id}">View</a>
                <c:if test="${t.status == 'NEW'}"><form class="d-inline" method="post" action="${ctx}/admin/enquiries/consent/${t.id}/done"><button class="btn btn-sm btn-outline-success">Mark recorded</button></form></c:if>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty consents}"><tr><td colspan="8" class="text-center text-muted py-4">No consents yet.</td></tr></c:if>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // open the tab named in the URL hash (used after "mark done" redirects)
  var h = location.hash && document.querySelector('#tabs a[href="' + location.hash + '"]');
  if (h) new bootstrap.Tab(h).show();
</script>
</body>
</html>
