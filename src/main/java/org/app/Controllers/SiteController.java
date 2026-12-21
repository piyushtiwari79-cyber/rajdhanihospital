package org.app.Controllers;

import org.app.Services.BlogService;
import org.app.dto.BlogPost;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** Public, content-only pages of the website (profiles, centres, articles). */
@Controller
public class SiteController {

    private final BlogService blogService;

    public SiteController(BlogService blogService) {
        this.blogService = blogService;
    }

    /** About the hospital and its oncology department. */
    @GetMapping("/about-us")
    public String aboutUs() {
        return "about-us";
    }

    /** Document 6 - Dr. Manoj Kumar Srivastava, profile and referral guide. */
    @GetMapping("/dr-manoj-kumar-srivastava-cancer-surgeon-lucknow")
    public String drManoj() {
        return "dr-manoj-profile";
    }

    /** Document 2 - Dr. Nishee Srivastava, website profile. */
    @GetMapping("/dr-nishee-srivastava-radiation-oncologist-lucknow")
    public String drNishee() {
        return "dr-nishee-profile";
    }

    /** Document 1 - Dr. Nishee Srivastava, professional / LinkedIn profile. */
    @GetMapping("/dr-nishee-srivastava/professional-profile")
    public String drNisheeProfessional() {
        return "dr-nishee-professional";
    }

    /** Document 7 - centres, OPD timings, schemes and outreach campaign copy. */
    @GetMapping("/centres-and-schemes")
    public String centres() {
        return "centres-schemes";
    }

    /** Document 8 - article list. */
    @GetMapping("/blog")
    public String blog(Model model) {
        model.addAttribute("posts", blogService.getAll());
        return "blog-list";
    }

    /** Document 8 - single article. */
    @GetMapping("/blog/{slug}")
    public String blogPost(@PathVariable String slug, Model model,
                           HttpServletResponse response) throws IOException {
        BlogPost post = blogService.getBySlug(slug);
        if (post == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return null;
        }
        model.addAttribute("post", post);
        model.addAttribute("prev", blogService.getNeighbour(post, -1));
        model.addAttribute("next", blogService.getNeighbour(post, 1));
        return "blog-post";
    }
}
