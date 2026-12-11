package org.app.Services;

import org.app.Repositories.CallbackRequestRepository;
import org.app.Repositories.ConsultationBookingRepository;
import org.app.Repositories.TestimonialConsentRepository;
import org.app.models.CallbackRequest;
import org.app.models.ConsultationBooking;
import org.app.models.TestimonialConsent;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Handles the public website forms: call-back requests, consultation
 * bookings and testimonial consents.
 */
@Service
@Transactional
public class EnquiryService {

    public static final String STATUS_NEW = "NEW";
    public static final String STATUS_DONE = "DONE";

    private final CallbackRequestRepository callbackRepo;
    private final ConsultationBookingRepository bookingRepo;
    private final TestimonialConsentRepository consentRepo;

    public EnquiryService(CallbackRequestRepository callbackRepo,
                          ConsultationBookingRepository bookingRepo,
                          TestimonialConsentRepository consentRepo) {
        this.callbackRepo = callbackRepo;
        this.bookingRepo = bookingRepo;
        this.consentRepo = consentRepo;
    }

    // ---------- save ----------

    public CallbackRequest saveCallback(CallbackRequest c) {
        c.setStatus(STATUS_NEW);
        return callbackRepo.save(c);
    }

    public ConsultationBooking saveBooking(ConsultationBooking b) {
        b.setStatus(STATUS_NEW);
        return bookingRepo.save(b);
    }

    public TestimonialConsent saveConsent(TestimonialConsent t) {
        t.setStatus(STATUS_NEW);
        return consentRepo.save(t);
    }

    // ---------- list ----------

    @Transactional(readOnly = true)
    public List<CallbackRequest> getCallbacks() {
        return callbackRepo.findAllByOrderByCreatedAtDesc();
    }

    @Transactional(readOnly = true)
    public List<ConsultationBooking> getBookings() {
        return bookingRepo.findAllByOrderByCreatedAtDesc();
    }

    @Transactional(readOnly = true)
    public List<TestimonialConsent> getConsents() {
        return consentRepo.findAllByOrderByCreatedAtDesc();
    }

    @Transactional(readOnly = true)
    public ConsultationBooking getBooking(Long id) {
        return bookingRepo.findById(id).orElse(null);
    }

    @Transactional(readOnly = true)
    public TestimonialConsent getConsent(Long id) {
        return consentRepo.findById(id).orElse(null);
    }

    // ---------- counts ----------

    @Transactional(readOnly = true)
    public long countOpenCallbacks() {
        return callbackRepo.findAll().stream()
                .filter(c -> STATUS_NEW.equals(c.getStatus())).count();
    }

    @Transactional(readOnly = true)
    public long countOpenBookings() {
        return bookingRepo.findAll().stream()
                .filter(b -> STATUS_NEW.equals(b.getStatus())).count();
    }

    // ---------- status ----------

    public void markCallbackDone(Long id) {
        callbackRepo.findById(id).ifPresent(c -> c.setStatus(STATUS_DONE));
    }

    public void markBookingDone(Long id) {
        bookingRepo.findById(id).ifPresent(b -> b.setStatus(STATUS_DONE));
    }

    public void markConsentDone(Long id) {
        consentRepo.findById(id).ifPresent(t -> t.setStatus(STATUS_DONE));
    }
}
