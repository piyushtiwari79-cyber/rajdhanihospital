<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Request a Call Back | Dr. Nishee Srivastava's Cancer Clinic, Gomti Nagar, Lucknow" />
<c:set var="pageDescription" value="Have a question about cancer care? Leave your number and our team will call you back. No pressure, only clear and caring answers." />
<c:set var="navActive" value="patients" />
<%@ include file="/WEB-INF/Views/common/header.jspf" %>

<header class="page-hero">
  <div class="container">
    <div class="crumbs"><a href="${ctx}/">Home</a> / For Patients / Request a Call Back</div>
    <span class="ribbon-pill"><i class="bi bi-telephone-inbound"></i> We call you</span>
    <h1>Request a <span class="gold">Call Back</span></h1>
    <p class="lead">Have a question about cancer care? Leave your number and our team will call you back. No pressure, only clear and caring answers.</p>
  </div>
</header>

<section class="block">
  <div class="container">
    <div class="row g-5">
      <div class="col-lg-7">
        <div class="form-card">
        <c:choose>
          <c:when test="${not empty successName}">
            <div class="success-box">
              <i class="bi bi-check-circle-fill big"></i>
              <h3 class="serif mt-3">Thank you, <c:out value="${successName}"/>.</h3>
              <p class="mb-3">Your request has been received. Our team will call you back at your preferred time. If you need us sooner, call <a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a>.</p>
              <span class="ref-pill"><c:out value="${successRef}"/></span>
              <p class="small text-muted mt-3">Please keep this reference number handy when we call.</p>
              <a href="${ctx}/" class="btn btn-outline-navy mt-2">Back to home</a>
            </div>
          </c:when>
          <c:otherwise>
            <h3 class="serif mb-4">Tell us how to reach you</h3>
            <c:if test="${not empty errors}"><div class="alert-err mb-4"><i class="bi bi-exclamation-triangle me-2"></i>Please fix the highlighted fields and try again.</div></c:if>
            <form method="post" action="${ctx}/request-callback" novalidate>
              <div class="hp" aria-hidden="true"><label>Leave this empty<input type="text" name="website" tabindex="-1" autocomplete="off"></label></div>
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="form-label" for="fullName">Full name *</label>
                  <input class="form-control ${not empty errors.fullName ? 'is-invalid' : ''}" id="fullName" name="fullName" maxlength="150" placeholder="Enter your name" value="<c:out value='${f.fullName}'/>" required>
                  <div class="err">${errors.fullName}</div>
                </div>
                <div class="col-md-6">
                  <label class="form-label" for="mobile">Mobile / WhatsApp number *</label>
                  <div class="input-group">
                    <span class="input-group-text" style="border-radius:12px 0 0 12px">+91</span>
                    <input class="form-control ${not empty errors.mobile ? 'is-invalid' : ''}" id="mobile" name="mobile" type="tel" inputmode="numeric" maxlength="14" placeholder="10-digit number" value="<c:out value='${f.mobile}'/>" required>
                  </div>
                  <div class="err">${errors.mobile}</div>
                </div>
                <div class="col-md-6">
                  <label class="form-label" for="preferredTime">Preferred time to call</label>
                  <select class="form-select" id="preferredTime" name="preferredTime">
                    <option value="Morning (9 to 12)" ${f.preferredTime == 'Morning (9 to 12)' ? 'selected' : ''}>Morning (9 to 12)</option>
                    <option value="Afternoon (12 to 4)" ${f.preferredTime == 'Afternoon (12 to 4)' ? 'selected' : ''}>Afternoon (12 to 4)</option>
                    <option value="Evening (4 to 7)" ${f.preferredTime == 'Evening (4 to 7)' ? 'selected' : ''}>Evening (4 to 7)</option>
                  </select>
                </div>
                <div class="col-md-6">
                  <label class="form-label" for="topic">I want to talk about</label>
                  <select class="form-select" id="topic" name="topic">
                    <c:forEach var="o" items="${['Book a consultation','Second opinion','Radiation therapy','Report review','Other']}">
                      <option value="${o}" ${f.topic == o ? 'selected' : ''}>${o}</option>
                    </c:forEach>
                  </select>
                </div>
                <div class="col-12">
                  <label class="form-label" for="message">Message (optional)</label>
                  <textarea class="form-control" id="message" name="message" rows="3" maxlength="1000" placeholder="Tell us briefly how we can help"><c:out value="${f.message}"/></textarea>
                </div>
                <div class="col-12">
                  <div class="form-check">
                    <input class="form-check-input ${not empty errors.consent ? 'is-invalid' : ''}" type="checkbox" id="consent" name="consent" ${f.consent == 'on' ? 'checked' : ''}>
                    <label class="form-check-label" for="consent">I agree to be contacted by Dr. Nishee Srivastava&rsquo;s clinic on this number about my request. *</label>
                  </div>
                  <div class="err">${errors.consent}</div>
                </div>
                <div class="col-12 d-grid d-md-block">
                  <button class="btn btn-gold btn-lg px-5" type="submit"><i class="bi bi-telephone-inbound me-2"></i>Request Call Back</button>
                </div>
              </div>
              <p class="small text-muted mt-3 mb-1">We usually call within 2 working hours. For urgent help, please call <a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a>.</p>
              <p class="small text-muted mb-0"><i class="bi bi-shield-lock me-1"></i>Your details are kept private and used only to respond to your request.</p>
            </form>
          </c:otherwise>
        </c:choose>
        </div>
      </div>

      <div class="col-lg-5">
        <div class="card-x mb-4">
          <h5 class="mb-3"><i class="bi bi-list-check me-2 gold"></i>What happens next</h5>
          <ul class="tick-list">
            <li>Our team calls you at your preferred time.</li>
            <li>We listen first and note your concern and any existing reports.</li>
            <li>We help you book a consultation and tell you what to bring &mdash; all reports and scans.</li>
            <li>We share the clinic address and timings.</li>
          </ul>
          <p class="small text-muted mt-3 mb-0">Our staff do not give medical advice or a treatment opinion over the phone &mdash; that happens at your consultation with the doctor.</p>
        </div>
        <div class="contact-box">
          <h5 class="serif">Prefer to talk right now?</h5>
          <div class="c-row"><i class="bi bi-telephone"></i><div><a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a></div></div>
          <div class="c-row"><i class="bi bi-geo-alt"></i><div>Cancer Clinic, 2/154 Viram Khand, Gomti Nagar, Lucknow</div></div>
          <a href="${ctx}/consultation-booking" class="btn btn-gold mt-2">Book a consultation instead</a>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/Views/common/footer.jspf" %>
</body>
</html>
