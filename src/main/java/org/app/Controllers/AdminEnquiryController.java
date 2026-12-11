package org.app.Controllers;

import org.app.Services.EnquiryService;
import org.app.models.User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpSession;

/** Admin-only view of everything submitted through the public website forms. */
@Controller
public class AdminEnquiryController {

    private final EnquiryService enquiryService;

    public AdminEnquiryController(EnquiryService enquiryService) {
        this.enquiryService = enquiryService;
    }

    private boolean isAdmin(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "ADMIN".equalsIgnoreCase(user.getRole());
    }

    @GetMapping("/admin/enquiries")
    public String enquiries(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        model.addAttribute("callbacks", enquiryService.getCallbacks());
        model.addAttribute("bookings", enquiryService.getBookings());
        model.addAttribute("consents", enquiryService.getConsents());
        model.addAttribute("openCallbacks", enquiryService.countOpenCallbacks());
        model.addAttribute("openBookings", enquiryService.countOpenBookings());
        return "admin-enquiries";
    }

    @GetMapping("/admin/enquiries/booking/{id}")
    public String bookingDetail(@PathVariable Long id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("b", enquiryService.getBooking(id));
        return "admin-booking-detail";
    }

    @GetMapping("/admin/enquiries/consent/{id}")
    public String consentDetail(@PathVariable Long id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("t", enquiryService.getConsent(id));
        return "admin-consent-detail";
    }

    @PostMapping("/admin/enquiries/callback/{id}/done")
    public String callbackDone(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        enquiryService.markCallbackDone(id);
        return "redirect:/admin/enquiries#callbacks";
    }

    @PostMapping("/admin/enquiries/booking/{id}/done")
    public String bookingDone(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        enquiryService.markBookingDone(id);
        return "redirect:/admin/enquiries#bookings";
    }

    @PostMapping("/admin/enquiries/consent/{id}/done")
    public String consentDone(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        enquiryService.markConsentDone(id);
        return "redirect:/admin/enquiries#consents";
    }
}
