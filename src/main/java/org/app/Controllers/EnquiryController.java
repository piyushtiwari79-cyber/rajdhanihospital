package org.app.Controllers;

import org.app.Services.EnquiryService;
import org.app.models.CallbackRequest;
import org.app.models.ConsultationBooking;
import org.app.models.TestimonialConsent;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * Public forms: request a call back (doc 5), consultation booking (doc 4)
 * and patient testimonial consent (doc 3). No login required.
 *
 * Each form has a hidden honeypot field called "website"; real visitors
 * never fill it, bots usually do.
 */
@Controller
public class EnquiryController {

    private static final Pattern MOBILE = Pattern.compile("^[6-9]\\d{9}$");
    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    private final EnquiryService enquiryService;

    public EnquiryController(EnquiryService enquiryService) {
        this.enquiryService = enquiryService;
    }

    // =====================================================
    //  REQUEST A CALL BACK
    // =====================================================

    @GetMapping("/request-callback")
    public String callbackPage() {
        return "request-callback";
    }

    @PostMapping("/request-callback")
    public String callbackSubmit(@RequestParam Map<String, String> p,
                                 Model model,
                                 RedirectAttributes ra) {

        if (isBot(p)) return "redirect:/request-callback";

        Map<String, String> errors = new LinkedHashMap<>();
        String name = clean(p.get("fullName"), 150);
        String mobile = normaliseMobile(p.get("mobile"));

        if (name.isEmpty()) errors.put("fullName", "Please enter your name.");
        if (!MOBILE.matcher(mobile).matches())
            errors.put("mobile", "Please enter a valid 10-digit mobile number.");
        if (!"on".equals(p.get("consent")) && !"true".equals(p.get("consent")))
            errors.put("consent", "Please tick the consent box so we can call you.");

        if (!errors.isEmpty()) {
            model.addAttribute("errors", errors);
            model.addAttribute("f", p);
            return "request-callback";
        }

        CallbackRequest c = new CallbackRequest();
        c.setFullName(name);
        c.setMobile(mobile);
        c.setPreferredTime(clean(p.get("preferredTime"), 40));
        c.setTopic(clean(p.get("topic"), 60));
        c.setMessage(clean(p.get("message"), 1000));
        c.setConsent(true);
        c = enquiryService.saveCallback(c);

        ra.addFlashAttribute("successName", name);
        ra.addFlashAttribute("successRef", c.getReference());
        return "redirect:/request-callback";
    }

    // =====================================================
    //  CONSULTATION BOOKING
    // =====================================================

    @GetMapping("/consultation-booking")
    public String bookingPage(Model model) {
        model.addAttribute("today", LocalDate.now().toString());
        return "consultation-booking";
    }

    @PostMapping("/consultation-booking")
    public String bookingSubmit(@RequestParam Map<String, String> p,
                                @RequestParam(required = false) String[] sites,
                                @RequestParam(required = false) String[] history,
                                @RequestParam(required = false) String[] reports,
                                Model model,
                                RedirectAttributes ra) {

        if (isBot(p)) return "redirect:/consultation-booking";

        Map<String, String> errors = new LinkedHashMap<>();
        String patientName = clean(p.get("patientName"), 150);
        String mobile = normaliseMobile(p.get("mobile"));
        String email = clean(p.get("email"), 150);

        if (patientName.isEmpty()) errors.put("patientName", "Patient name is required.");
        if (!MOBILE.matcher(mobile).matches())
            errors.put("mobile", "Please enter a valid 10-digit mobile number.");
        if (!email.isEmpty() && !EMAIL.matcher(email).matches())
            errors.put("email", "That email address does not look right.");
        if (clean(p.get("consultationType"), 60).isEmpty())
            errors.put("consultationType", "Please choose a type of consultation.");
        if (clean(p.get("mainComplaint"), 1500).isEmpty())
            errors.put("mainComplaint", "Please tell us the main complaint or diagnosis.");
        if (!"on".equals(p.get("consent")))
            errors.put("consent", "Please confirm the patient consent to continue.");

        if (!errors.isEmpty()) {
            model.addAttribute("errors", errors);
            model.addAttribute("f", p);
            model.addAttribute("pSites", asList(sites));
            model.addAttribute("pHistory", asList(history));
            model.addAttribute("pReports", asList(reports));
            model.addAttribute("today", LocalDate.now().toString());
            return "consultation-booking";
        }

        ConsultationBooking b = new ConsultationBooking();
        b.setConsultationType(clean(p.get("consultationType"), 60));
        b.setPatientName(patientName);
        b.setAgeSex(clean(p.get("ageSex"), 30));
        b.setDateOfBirth(clean(p.get("dateOfBirth"), 20));
        b.setMaritalStatus(clean(p.get("maritalStatus"), 30));
        b.setMobile(mobile);
        b.setAlternateMobile(clean(p.get("alternateMobile"), 20));
        b.setEmail(email);
        b.setCity(clean(p.get("city"), 100));
        b.setAddress(clean(p.get("address"), 500));
        b.setOccupation(clean(p.get("occupation"), 100));
        b.setGovernmentId(clean(p.get("governmentId"), 60));
        b.setAttendantName(clean(p.get("attendantName"), 150));
        b.setAttendantRelation(clean(p.get("attendantRelation"), 60));
        b.setAttendantMobile(clean(p.get("attendantMobile"), 20));
        b.setAttendantAccompanying(clean(p.get("attendantAccompanying"), 10));
        b.setReferringDoctor(clean(p.get("referringDoctor"), 150));
        b.setReferringSpeciality(clean(p.get("referringSpeciality"), 100));
        b.setReferringHospital(clean(p.get("referringHospital"), 150));
        b.setReferringContact(clean(p.get("referringContact"), 30));
        b.setMainComplaint(clean(p.get("mainComplaint"), 1500));
        b.setSymptomDuration(clean(p.get("symptomDuration"), 80));
        b.setBiopsyDone(clean(p.get("biopsyDone"), 10));
        b.setBiopsyDate(clean(p.get("biopsyDate"), 20));
        b.setDiagnosis(clean(p.get("diagnosis"), 300));
        b.setPreviousSurgery(clean(p.get("previousSurgery"), 300));
        b.setChemoRadiation(clean(p.get("chemoRadiation"), 300));
        b.setSitesOfConcern(join(sites, 500));
        b.setMedicalHistory(join(history, 500));
        b.setCurrentMedicines(clean(p.get("currentMedicines"), 500));
        b.setAllergies(clean(p.get("allergies"), 300));
        b.setTobaccoAlcohol(clean(p.get("tobaccoAlcohol"), 200));
        b.setReportsSubmitted(join(reports, 500));
        b.setPreferredDate(clean(p.get("preferredDate"), 20));
        b.setAlternateDate(clean(p.get("alternateDate"), 20));
        b.setPreferredTime(clean(p.get("preferredTime"), 40));
        b.setMode(clean(p.get("mode"), 40));
        b.setConsent(true);
        b.setSignedName(clean(p.get("signedName"), 150));
        b.setRelationshipToPatient(clean(p.get("relationshipToPatient"), 60));
        b = enquiryService.saveBooking(b);

        ra.addFlashAttribute("successName", patientName);
        ra.addFlashAttribute("successRef", b.getReference());
        return "redirect:/consultation-booking";
    }

    // =====================================================
    //  TESTIMONIAL CONSENT
    // =====================================================

    @GetMapping("/testimonial-consent")
    public String consentPage(Model model) {
        model.addAttribute("today", LocalDate.now().toString());
        return "testimonial-consent";
    }

    @PostMapping("/testimonial-consent")
    public String consentSubmit(@RequestParam Map<String, String> p,
                                @RequestParam(required = false) String[] shareTypes,
                                @RequestParam(required = false) String[] platforms,
                                @RequestParam(required = false) String[] healthInfo,
                                Model model,
                                RedirectAttributes ra) {

        if (isBot(p)) return "redirect:/testimonial-consent";

        Map<String, String> errors = new LinkedHashMap<>();
        String name = clean(p.get("patientName"), 150);
        String phone = normaliseMobile(p.get("phone"));
        String email = clean(p.get("email"), 150);
        boolean guardianSigns = "on".equals(p.get("guardianSigns"));

        if (name.isEmpty()) errors.put("patientName", "Patient name is required.");
        if (!MOBILE.matcher(phone).matches())
            errors.put("phone", "Please enter a valid 10-digit phone / WhatsApp number.");
        if (!email.isEmpty() && !EMAIL.matcher(email).matches())
            errors.put("email", "That email address does not look right.");
        if (shareTypes == null || shareTypes.length == 0)
            errors.put("shareTypes", "Please tick at least one thing you agree to share.");
        if (clean(p.get("nameDisplay"), 30).isEmpty())
            errors.put("nameDisplay", "Please choose how your name should appear.");
        if (platforms == null || platforms.length == 0)
            errors.put("platforms", "Please tick at least one place, or leave this form without submitting.");
        if (clean(p.get("signedName"), 150).isEmpty())
            errors.put("signedName", "Please type your full name as your signature.");
        if (guardianSigns && clean(p.get("guardianName"), 150).isEmpty())
            errors.put("guardianName", "Guardian name is required when a guardian signs.");
        if (!"on".equals(p.get("agreed")))
            errors.put("agreed", "Please confirm that you have read and understood the form.");

        if (!errors.isEmpty()) {
            model.addAttribute("errors", errors);
            model.addAttribute("f", p);
            model.addAttribute("pShare", asList(shareTypes));
            model.addAttribute("pPlatforms", asList(platforms));
            model.addAttribute("pHealth", asList(healthInfo));
            model.addAttribute("today", LocalDate.now().toString());
            return "testimonial-consent";
        }

        TestimonialConsent t = new TestimonialConsent();
        t.setPatientName(name);
        t.setPatientRef(clean(p.get("patientRef"), 60));
        t.setAge(clean(p.get("age"), 10));
        t.setPhone(phone);
        t.setEmail(email);
        t.setCity(clean(p.get("city"), 100));
        t.setShareTypes(join(shareTypes, 300));
        t.setNameDisplay(clean(p.get("nameDisplay"), 30));
        t.setPlatforms(join(platforms, 500));
        t.setOtherPlatform(clean(p.get("otherPlatform"), 150));
        t.setHealthInfo(join(healthInfo, 300));
        t.setDurationType(clean(p.get("durationType"), 20));
        t.setDurationYears(clean(p.get("durationYears"), 10));
        t.setBenefitNote(clean(p.get("benefitNote"), 300));
        t.setAgreed(true);
        t.setSignedName(clean(p.get("signedName"), 150));
        t.setPlace(clean(p.get("place"), 100));
        t.setSignedDate(LocalDate.now().toString());
        if (guardianSigns) {
            t.setGuardianName(clean(p.get("guardianName"), 150));
            t.setGuardianRelation(clean(p.get("guardianRelation"), 60));
        }
        t = enquiryService.saveConsent(t);

        ra.addFlashAttribute("successName", name);
        ra.addFlashAttribute("successRef", t.getReference());
        return "redirect:/testimonial-consent";
    }

    // =====================================================
    //  helpers
    // =====================================================

    private boolean isBot(Map<String, String> p) {
        String trap = p.get("website");
        return trap != null && !trap.trim().isEmpty();
    }

    private String clean(String s, int max) {
        if (s == null) return "";
        s = s.trim().replaceAll("[\\p{Cntrl}&&[^\r\n\t]]", "");
        return s.length() > max ? s.substring(0, max) : s;
    }

    /** Keeps the last 10 digits, so +91 98xxxx, 098xxxx and 98xxxx all match. */
    private String normaliseMobile(String s) {
        if (s == null) return "";
        String digits = s.replaceAll("\\D", "");
        return digits.length() > 10 ? digits.substring(digits.length() - 10) : digits;
    }

    private String join(String[] values, int max) {
        if (values == null) return "";
        return clean(String.join(", ", values), max);
    }

    private java.util.List<String> asList(String[] values) {
        return values == null ? java.util.Collections.<String>emptyList() : Arrays.asList(values);
    }
}
