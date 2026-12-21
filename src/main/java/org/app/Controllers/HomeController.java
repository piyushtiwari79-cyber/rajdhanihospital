package org.app.Controllers;

import org.app.Services.BlogService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final BlogService blogService;

    public HomeController(BlogService blogService) {
        this.blogService = blogService;
    }

    @GetMapping("/")
    public String Home(Model model){

        model.addAttribute("latestPosts", blogService.getLatest(3));

        return "Home";
    }

}
