<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Consultation Booking Form | Dr. Manoj Kumar Srivastava, Surgical Oncology, Lucknow" />
<c:set var="pageDescription" value="Book a new-patient consultation, second opinion, follow-up or pre-operative evaluation with Dr. Manoj Kumar Srivastava, surgical oncologist in Lucknow. Our team will confirm your appointment." />
<c:set var="navActive" value="patients" />
<%@ include file="/WEB-INF/Views/common/header.jspf" %>

<header class="page-hero">
  <div class="container">
    <div class="crumbs"><a href="${ctx}/">Home</a> / For Patients / Consultation Booking</div>
    <span class="ribbon-pill"><i class="bi bi-calendar2-heart"></i> Surgical Oncology &bull; Cancer Surgery &bull; Lucknow</span>
    <h1>Consultation <span class="gold">Booking Form</span></h1>
    <p class="lead">Dr. Manoj Kumar Srivastava &mdash; MS, MCh (Surgical Oncology) &bull; Ex-Assistant Professor, Oncology, KGMU &bull; 20+ years of experience. Trained at Tata Memorial Hospital, Mumbai and Rajiv Gandhi Cancer Institute &amp; Research Centre, Delhi.</p>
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
              <h3 class="serif mt-3">Request received for <c:out value="${successName}"/></h3>
              <p class="mb-3">Our team will review your details and contact you to confirm the appointment. Please send reports by WhatsApp to <a href="https://wa.me/${clinicPhoneRaw}">${clinicPhone}</a> or bring them to the clinic.</p>
              <span class="ref-pill"><c:out value="${successRef}"/></span>
              <p class="small text-muted mt-3">Quote this booking ID when you call or send reports. This form does not replace a clinical examination.</p>
              <a href="${ctx}/" class="btn btn-outline-navy mt-2">Back to home</a>
            </div>
          </c:when>
          <c:otherwise>
            <p class="text-muted">Please complete this form and send your reports by WhatsApp or email, or hand them over at the clinic. Our team will confirm your appointment. Fields marked * are required.</p>
            <c:if test="${not empty errors}"><div class="alert-err mb-4"><i class="bi bi-exclamation-triangle me-2"></i>Please fix the highlighted fields and submit again.</div></c:if>

            <form method="post" action="${ctx}/consultation-booking" novalidate>
              <div class="hp" aria-hidden="true"><label>Leave this empty<input type="text" name="website" tabindex="-1" autocomplete="off"></label></div>

              <div class="form-section">
                <h4><span class="num">1</span> Type of Consultation *</h4>
                <div class="check-grid">
                  <c:forEach var="o" items="${['New patient consultation','Second opinion on diagnosis / treatment','Follow-up visit','Referral by a doctor','Review of reports only (without visit)','Pre-operative evaluation']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="radio" name="consultationType" id="ct${s.index}" value="${o}" ${f.consultationType == o ? 'checked' : ''}><label class="form-check-label" for="ct${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
                <div class="err">${errors.consultationType}</div>
              </div>

              <div class="form-section">
                <h4><span class="num">2</span> Patient Details</h4>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Patient name *</label><input class="form-control ${not empty errors.patientName ? 'is-invalid' : ''}" name="patientName" maxlength="150" value="<c:out value='${f.patientName}'/>"><div class="err">${errors.patientName}</div></div>
                  <div class="col-md-6"><label class="form-label">Age / Sex</label><input class="form-control" name="ageSex" maxlength="30" placeholder="e.g. 52 / F" value="<c:out value='${f.ageSex}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Date of birth</label><input class="form-control" type="date" name="dateOfBirth" max="${today}" value="<c:out value='${f.dateOfBirth}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Marital status</label>
                    <select class="form-select" name="maritalStatus"><option value="">Select</option>
                      <c:forEach var="o" items="${['Single','Married','Widowed','Other']}"><option ${f.maritalStatus == o ? 'selected' : ''}>${o}</option></c:forEach></select></div>
                  <div class="col-md-6"><label class="form-label">Mobile no. *</label><input class="form-control ${not empty errors.mobile ? 'is-invalid' : ''}" name="mobile" type="tel" inputmode="numeric" maxlength="14" value="<c:out value='${f.mobile}'/>"><div class="err">${errors.mobile}</div></div>
                  <div class="col-md-6"><label class="form-label">Alternate no.</label><input class="form-control" name="alternateMobile" type="tel" maxlength="20" value="<c:out value='${f.alternateMobile}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Email</label><input class="form-control ${not empty errors.email ? 'is-invalid' : ''}" name="email" type="email" maxlength="150" value="<c:out value='${f.email}'/>"><div class="err">${errors.email}</div></div>
                  <div class="col-md-6"><label class="form-label">City / District</label><input class="form-control" name="city" maxlength="100" value="<c:out value='${f.city}'/>"></div>
                  <div class="col-12"><label class="form-label">Full address</label><textarea class="form-control" name="address" rows="2" maxlength="500"><c:out value="${f.address}"/></textarea></div>
                  <div class="col-md-6"><label class="form-label">Occupation</label><input class="form-control" name="occupation" maxlength="100" value="<c:out value='${f.occupation}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Government ID (optional)</label><input class="form-control" name="governmentId" maxlength="60" value="<c:out value='${f.governmentId}'/>"></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">3</span> Attendant / Emergency Contact</h4>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Name</label><input class="form-control" name="attendantName" maxlength="150" value="<c:out value='${f.attendantName}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Relationship</label><input class="form-control" name="attendantRelation" maxlength="60" value="<c:out value='${f.attendantRelation}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Mobile no.</label><input class="form-control" name="attendantMobile" type="tel" maxlength="20" value="<c:out value='${f.attendantMobile}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Accompanying?</label>
                    <select class="form-select" name="attendantAccompanying"><option value="">Select</option><option ${f.attendantAccompanying == 'Yes' ? 'selected' : ''}>Yes</option><option ${f.attendantAccompanying == 'No' ? 'selected' : ''}>No</option></select></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">4</span> Referring Doctor (if any)</h4>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Doctor name</label><input class="form-control" name="referringDoctor" maxlength="150" value="<c:out value='${f.referringDoctor}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Speciality</label><input class="form-control" name="referringSpeciality" maxlength="100" value="<c:out value='${f.referringSpeciality}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Hospital / Clinic</label><input class="form-control" name="referringHospital" maxlength="150" value="<c:out value='${f.referringHospital}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Contact no.</label><input class="form-control" name="referringContact" maxlength="30" value="<c:out value='${f.referringContact}'/>"></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">5</span> Reason for Consultation</h4>
                <div class="row g-3">
                  <div class="col-12"><label class="form-label">Main complaint / diagnosis * <span class="text-muted fw-normal">(e.g., lump in breast, non-healing ulcer, biopsy-proven cancer)</span></label>
                    <textarea class="form-control ${not empty errors.mainComplaint ? 'is-invalid' : ''}" name="mainComplaint" rows="3" maxlength="1500"><c:out value="${f.mainComplaint}"/></textarea><div class="err">${errors.mainComplaint}</div></div>
                  <div class="col-md-6"><label class="form-label">Duration of symptoms</label><input class="form-control" name="symptomDuration" maxlength="80" value="<c:out value='${f.symptomDuration}'/>"></div>
                  <div class="col-md-3"><label class="form-label">Biopsy done?</label>
                    <select class="form-select" name="biopsyDone"><option value="">Select</option><option ${f.biopsyDone == 'Yes' ? 'selected' : ''}>Yes</option><option ${f.biopsyDone == 'No' ? 'selected' : ''}>No</option></select></div>
                  <div class="col-md-3"><label class="form-label">Date of biopsy</label><input class="form-control" type="date" name="biopsyDate" max="${today}" value="<c:out value='${f.biopsyDate}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Diagnosis (if known)</label><input class="form-control" name="diagnosis" maxlength="300" value="<c:out value='${f.diagnosis}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Any previous surgery</label><input class="form-control" name="previousSurgery" maxlength="300" value="<c:out value='${f.previousSurgery}'/>"></div>
                  <div class="col-12"><label class="form-label">Chemo / radiation taken</label><input class="form-control" name="chemoRadiation" maxlength="300" value="<c:out value='${f.chemoRadiation}'/>"></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">6</span> Site of Concern <small class="text-muted fw-normal fs-6">(tick all that apply)</small></h4>
                <div class="check-grid">
                  <c:forEach var="o" items="${['Mouth / Tongue / Oral cavity','Throat / Larynx','Thyroid / Neck swelling','Breast','Oesophagus / Stomach','Liver / Pancreas / Gallbladder','Colon / Rectum','Ovary / Cervix / Uterus','Kidney / Bladder / Prostate','Skin / Sarcoma / Soft tissue','Recurrent / Advanced disease','Other']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="sites" id="si${s.index}" value="${o}" ${pSites.contains(o) ? 'checked' : ''}><label class="form-check-label" for="si${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">7</span> Medical History</h4>
                <div class="check-grid mb-3">
                  <c:forEach var="o" items="${['Diabetes','Hypertension','Heart disease','Thyroid disorder','Asthma / Lung disease','Kidney disease','Previous cancer','Family history of cancer']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="history" id="hi${s.index}" value="${o}" ${pHistory.contains(o) ? 'checked' : ''}><label class="form-check-label" for="hi${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Current medicines</label><textarea class="form-control" name="currentMedicines" rows="2" maxlength="500"><c:out value="${f.currentMedicines}"/></textarea></div>
                  <div class="col-md-6"><label class="form-label">Known allergies</label><textarea class="form-control" name="allergies" rows="2" maxlength="300"><c:out value="${f.allergies}"/></textarea></div>
                  <div class="col-12"><label class="form-label">Smoking / Tobacco / Alcohol</label><input class="form-control" name="tobaccoAlcohol" maxlength="200" value="<c:out value='${f.tobaccoAlcohol}'/>"></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">8</span> Reports Being Submitted <small class="text-muted fw-normal fs-6">(tick and send by WhatsApp / email, or bring)</small></h4>
                <div class="check-grid">
                  <c:forEach var="o" items="${['Biopsy / Histopathology report','FNAC / Cytology','CT scan','MRI','PET-CT','Ultrasound / Mammography','Blood tests / Tumour markers','Endoscopy / Colonoscopy report','Previous discharge summary','Other']}" varStatus="s">
                    <div class="form-check"><input class="form-check-input" type="checkbox" name="reports" id="re${s.index}" value="${o}" ${pReports.contains(o) ? 'checked' : ''}><label class="form-check-label" for="re${s.index}">${o}</label></div>
                  </c:forEach>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">9</span> Preferred Appointment</h4>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Preferred date</label><input class="form-control" type="date" name="preferredDate" min="${today}" value="<c:out value='${f.preferredDate}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Alternate date</label><input class="form-control" type="date" name="alternateDate" min="${today}" value="<c:out value='${f.alternateDate}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Preferred time</label>
                    <select class="form-select" name="preferredTime"><option value="">Any time in OPD hours</option>
                      <c:forEach var="o" items="${['Morning (11 AM - 1 PM)','Afternoon (1 PM - 3 PM)','Late afternoon (3 PM - 5 PM)']}"><option ${f.preferredTime == o ? 'selected' : ''}>${o}</option></c:forEach></select></div>
                  <div class="col-md-6"><label class="form-label">Mode</label>
                    <select class="form-select" name="mode">
                      <c:forEach var="o" items="${['In-person','Report review','Teleconsultation (if available)']}"><option ${f.mode == o ? 'selected' : ''}>${o}</option></c:forEach></select></div>
                </div>
              </div>

              <div class="form-section">
                <h4><span class="num">10</span> Patient Consent</h4>
                <div class="note-box mb-3">I confirm that the information given above is correct to the best of my knowledge. I consent to the clinic reviewing my medical records and contacting me or my referring doctor regarding my care. I understand that this booking form does not replace a clinical examination and that any treatment advice will follow a complete evaluation.</div>
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Name (patient / attendant)</label><input class="form-control" name="signedName" maxlength="150" value="<c:out value='${f.signedName}'/>"></div>
                  <div class="col-md-6"><label class="form-label">Relationship to patient</label><input class="form-control" name="relationshipToPatient" maxlength="60" value="<c:out value='${f.relationshipToPatient}'/>"></div>
                  <div class="col-12"><div class="form-check">
                    <input class="form-check-input ${not empty errors.consent ? 'is-invalid' : ''}" type="checkbox" id="consent" name="consent" ${f.consent == 'on' ? 'checked' : ''}>
                    <label class="form-check-label" for="consent">I agree with the statement above. *</label></div><div class="err">${errors.consent}</div></div>
                </div>
              </div>

              <button class="btn btn-gold btn-lg px-5" type="submit"><i class="bi bi-send me-2"></i>Submit Booking Request</button>
              <p class="small text-muted mt-3 mb-0"><i class="bi bi-shield-lock me-1"></i>Your information is kept confidential and used only for your care.</p>
            </form>
          </c:otherwise>
        </c:choose>
        </div>
      </div>

      <div class="col-lg-4">
        <div class="contact-box mb-4" style="position:sticky;top:90px">
          <h4 class="serif mb-3">Contact to book / send reports</h4>
          <div class="c-row"><i class="bi bi-telephone"></i><div><strong>Phone / WhatsApp</strong><br><a href="tel:+${clinicPhoneRaw}">${clinicPhone}</a></div></div>
          <div class="c-row"><i class="bi bi-geo-alt"></i><div><strong>Cancer Department, Rajdhani Hospital</strong><br>Raebareli Road, Telibagh, Lucknow, Uttar Pradesh</div></div>
          <div class="c-row"><i class="bi bi-clock"></i><div><strong>OPD timings</strong><br>11:00 AM &ndash; 5:00 PM<br><small>24&times;7 emergency support</small></div></div>
          <hr style="border-color:rgba(255,255,255,.25)">
          <p class="small mb-2">Prefer a phone call? We will call you back.</p>
          <a href="${ctx}/request-callback" class="btn btn-ghost w-100">Request a Call Back</a>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/Views/common/footer.jspf" %>
</body>
</html>
