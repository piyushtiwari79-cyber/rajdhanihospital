<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Patient Testimonial Consent Form | Cancer Clinic, Gomti Nagar, Lucknow" />
<c:set var="pageDescription" value="Consent form for patients who wish to share a video, audio, photo or written testimonial about their care at the Cancer Clinic, Gomti Nagar. Sharing is completely your choice." />
<c:set var="navActive" value="patients" />
<%@ include file="/WEB-INF/Views/common/header.jspf" %>

<header class="page-hero">
  <div class="container">
    <div class="crumbs"><a href="${ctx}/">Home</a> / For Patients / Testimonial Consent</div>
    <span class="ribbon-pill"><i class="bi bi-chat-quote"></i> Video &bull; Audio &bull; Photo &bull; Written</span>
    <h1>Patient <span class="gold">Testimonial Consent</span> Form</h1>
    <p class="lead">Cancer Clinic &mdash; Dr. Nishee Srivastava, Senior Radiation Oncologist, 2/154 Viram Khand, Gomti Nagar, Lucknow. Thank you for thinking about sharing your experience. Your story may give hope and courage to other patients. Sharing is completely your choice.</p>
  </div>
</header>

<section class="block">
  <div class="container">
    <div class="row g-5">
      <div class="col-lg-8">
        <div class="form-card">
        <c:choose>
          <c:when test="${not empty successName}">
            <div class="success-box">
              <i class="bi bi-check-circle-fill big"></i>
              <h3 class="serif mt-3">Thank you, <c:out value="${successName}"/>.</h3>
              <p class="mb-3">Your consent has been recorded. You can change or withdraw it at any time by telling the clinic in person, by phone or WhatsApp on <a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a>. We will stop using your testimonial and remove it from the clinic&rsquo;s own pages within 7 days of your request.</p>
              <span class="ref-pill"><c:out value="${successRef}"/></span>
              <p class="small text-muted mt-3">Consent reference number &mdash; keep it for any future change.</p>
              <a href="${ctx}/" class="btn btn-outline-navy mt-2">Back to home</a>
            </div>
          </c:when>
          <c:otherwise>
            <p class="text-muted">Please read this form carefully and ask us anything before you sign. Fields marked * are required.</p>
            <c:if test="${not empty errors}"><div class="alert-err mb-4"><i class="bi bi-exclamation-triangle me-2"></i>Please fix the highlighted fields and submit again.</div></c:if>

            <form method="post" action="${ctx}/testimonial-consent" novalidate>
              <div class="hp" aria-hidden="true"><label>Leave this empty<input type="text" name="website" tabindex="-1" autocomplete="off"></label></div>

              <div class="form-section">
                <h4><span class="num">1</span> Patient Details</h4>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Full name *</label><input class="form-control ${not empty errors.patientName ? 'is-invalid' : ''}" name="patientName" maxlength="150" value="<c:out value='${f.patientName}'/>"><div class="err">${errors.patientName}</div></div>
                  <div class="col-md-6"><label class="form-label">Patient ID / Ref. no.</label><input class="form-control" name="patientRef" maxlength="60" value="<c:out value='${f.patientRef}'/>"></div>
                  <div class="col-md-4"><label class="form-label">Age</label><input class="form-control" name="age" maxlength="10" value="<c:out value='${f.age}'/>"></div>
                  <div class="col-md-8"><label class="form-label">Phone / WhatsApp *</label><input class="form-control ${not empty errors.phone ? 'is-invalid' : ''}" name="phone" type="tel" inputmode="numeric" maxlength="14" value="<c:out value='${f.phone}'/>"><div class="err">${errors.phone}</div></div>
                  <div class="col-md-6"><label class="form-label">Email</label><input class="form-control ${not empty errors.email ? 'is-invalid' : ''}" name="email" type="email" maxlength="150" value="<c:out value='${f.email}'/>"><div class="err">${errors.email}</div></div>
                  <div class="col-md-6"><label class="form-label">City</label><input class="form-control" name="city" maxlength="100" value="<c:out value='${f.city}'/>"></div>
                </div>
                <div class="form-check mt-3">
                  <input class="form-check-input" type="checkbox" id="guardianSigns" name="guardianSigns" ${f.guardianSigns == 'on' ? 'checked' : ''}>
                  <label class="form-check-label" for="guardianSigns">The patient is under 18 or cannot give consent alone &mdash; a parent / legal guardian will sign (Section 9).</label>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">2</span> What I Agree to Share *</h4>
                <div class="check-grid">
                  <c:forEach var="o" items="${['Video testimonial (my face and voice)','Audio-only testimonial (my voice only, no face)','Photograph(s)','Written review or quote','Updates and follow-up stories about my recovery']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="shareTypes" id="sh${s.index}" value="${o}" ${pShare.contains(o) ? 'checked' : ''}><label class="form-check-label" for="sh${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
                <p class="small text-muted mt-2 mb-0">For follow-up stories I may be asked again, and I can say no each time.</p>
                <div class="err">${errors.shareTypes}</div>
              </div>

              <div class="form-section">
                <h4><span class="num">3</span> How My Name Should Appear *</h4>
                <div class="check-grid">
                  <c:forEach var="o" items="${['My full name','My first name only','Initials only','Anonymous (no name; face blurred or voice-only if I wish)']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="radio" name="nameDisplay" id="nd${s.index}" value="${o}" ${f.nameDisplay == o ? 'checked' : ''}><label class="form-check-label" for="nd${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
                <div class="err">${errors.nameDisplay}</div>
              </div>

              <div class="form-section">
                <h4><span class="num">4</span> Where It May Be Published *</h4>
                <p class="small text-muted">Tick only the places you are comfortable with.</p>
                <div class="check-grid">
                  <c:forEach var="o" items="${['Clinic website','YouTube','Instagram','Facebook','Pinterest','LinkedIn','Google Business Profile / Google Maps','WhatsApp groups or broadcast lists run by the clinic','Doctor listing or review sites (for example Practo)','Printed material and screens inside the clinic']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="platforms" id="pl${s.index}" value="${o}" ${pPlatforms.contains(o) ? 'checked' : ''}><label class="form-check-label" for="pl${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
                <div class="mt-3"><label class="form-label">Other</label><input class="form-control" name="otherPlatform" maxlength="150" value="<c:out value='${f.otherPlatform}'/>"></div>
                <div class="err">${errors.platforms}</div>
              </div>

              <div class="form-section">
                <h4><span class="num">5</span> Health Information I Allow to be Mentioned</h4>
                <p class="small text-muted">Your health details are private. Tick only what you are happy to be shared publicly.</p>
                <div class="check-grid">
                  <c:forEach var="o" items="${['Type of cancer / condition','Type of treatment (for example radiotherapy)','My treatment experience and recovery','No health details; only my thoughts about the care and the team']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="healthInfo" id="he${s.index}" value="${o}" ${pHealth.contains(o) ? 'checked' : ''}><label class="form-check-label" for="he${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">6</span> How Long This Consent Lasts</h4>
                <div class="form-check"><input class="form-check-input" type="radio" name="durationType" id="d1" value="Until withdrawn" ${empty f.durationType || f.durationType == 'Until withdrawn' ? 'checked' : ''}><label class="form-check-label" for="d1">Until I withdraw it in writing</label></div>
                <div class="form-check d-flex align-items-center gap-2 mt-2">
                  <input class="form-check-input" type="radio" name="durationType" id="d2" value="Fixed years" ${f.durationType == 'Fixed years' ? 'checked' : ''}>
                  <label class="form-check-label" for="d2">For</label>
                  <input class="form-control form-control-sm" style="width:80px" name="durationYears" maxlength="3" value="<c:out value='${f.durationYears}'/>">
                  <span>year(s) from the date of signing, after which the clinic will stop using it</span>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">7</span> Please Read and Understand</h4>
                <ol class="small" style="line-height:1.7">
                  <li>My participation is voluntary. Saying no, or changing my mind, will not affect my treatment, care, fees or how I am treated by the doctor or the team in any way.</li>
                  <li>I have not been paid or promised any discount, gift, free service or other benefit for giving this testimonial. (If any benefit was given, it is written below.)</li>
                  <li>My testimonial is only my personal experience. Every patient and every cancer is different, and results can vary. It is not medical advice and is not a promise or guarantee of any result.</li>
                  <li>The words in the testimonial are my own, and what I say is true to the best of my knowledge. I will not be asked to say anything I do not believe.</li>
                  <li>I may watch or read the final version before it is published. The clinic may make small edits for length or clarity, but will not change the meaning of what I said.</li>
                  <li>Once something is shared on the internet, other people may copy or reshare it. The clinic can remove it from its own pages and accounts but cannot control copies made by others.</li>
                  <li>I give the clinic permission to use the content for educating and informing patients and the public, and not for any unrelated purpose or for sale to third parties.</li>
                </ol>
                <label class="form-label">If any benefit was given, write it here</label>
                <input class="form-control" name="benefitNote" maxlength="300" value="<c:out value='${f.benefitNote}'/>">
              </div>

              <div class="form-section">
                <h4><span class="num">8</span> My Right to Withdraw or Update My Consent</h4>
                <p class="small">I can change or cancel my consent at any time, by telling the clinic in person, by phone or WhatsApp at <a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a>. Once the clinic receives my request, it will stop using my testimonial and remove it from the clinic&rsquo;s own website and social media accounts within 7 days, and will tell me when this is done. Content already printed or already copied by others may not be recoverable.</p>
                <p class="small mb-0"><strong>Privacy:</strong> The clinic will keep my personal details and this form safely and confidentially. It will use my information only for the purposes in this form, as required by the Digital Personal Data Protection Act, 2023 and other applicable laws.</p>
              </div>

              <div class="form-section">
                <h4><span class="num">9</span> Signatures</h4>
                <div class="note-box mb-3">I have read this form (or it has been read and explained to me in a language I understand), I have had the chance to ask questions, and I freely give my consent as marked above.</div>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Patient signature (type your full name) *</label><input class="form-control ${not empty errors.signedName ? 'is-invalid' : ''}" name="signedName" maxlength="150" value="<c:out value='${f.signedName}'/>"><div class="err">${errors.signedName}</div></div>
                  <div class="col-md-3"><label class="form-label">Date</label><input class="form-control" value="${today}" disabled></div>
                  <div class="col-md-3"><label class="form-label">Place</label><input class="form-control" name="place" maxlength="100" value="<c:out value='${f.place}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Parent / guardian name <small class="text-muted">(only if the patient is a minor or cannot sign)</small></label><input class="form-control ${not empty errors.guardianName ? 'is-invalid' : ''}" name="guardianName" maxlength="150" value="<c:out value='${f.guardianName}'/>"><div class="err">${errors.guardianName}</div></div>
                  <div class="col-md-6"><label class="form-label">Relationship</label><input class="form-control" name="guardianRelation" maxlength="60" value="<c:out value='${f.guardianRelation}'/>"></div>
                  <div class="col-12"><div class="form-check">
                    <input class="form-check-input ${not empty errors.agreed ? 'is-invalid' : ''}" type="checkbox" id="agreed" name="agreed" ${f.agreed == 'on' ? 'checked' : ''}>
                    <label class="form-check-label" for="agreed">I have read and understood this form and I give my consent as marked above. *</label></div><div class="err">${errors.agreed}</div></div>
                </div>
                <p class="small text-muted mt-3 mb-0">The clinic staff witness signature and the &ldquo;for clinic use&rdquo; record are completed by the clinic after you submit.</p>
              </div>

              <button class="btn btn-gold btn-lg px-5" type="submit"><i class="bi bi-pen me-2"></i>Submit Consent</button>
            </form>
          </c:otherwise>
        </c:choose>
        </div>
      </div>

      <div class="col-lg-4">
        <div class="card-x mb-4">
          <h5><i class="bi bi-shield-check me-2 gold"></i>Your story, your choice</h5>
          <ul class="tick-list mt-2">
            <li>Saying no never affects your care.</li>
            <li>You choose the format, platforms and details.</li>
            <li>You can withdraw at any time.</li>
            <li>No payment or benefit is offered for a testimonial.</li>
          </ul>
        </div>
        <div class="contact-box">
          <h5 class="serif">Questions before you sign?</h5>
          <div class="c-row"><i class="bi bi-telephone"></i><div><a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a></div></div>
          <a href="${ctx}/request-callback" class="btn btn-gold mt-2">Request a Call Back</a>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/Views/common/footer.jspf" %>
</body>
</html>
