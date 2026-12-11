package org.app.Services;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.app.dto.BlogPost;
import org.springframework.beans.factory.InitializingBean;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Serves the article series from classpath:blog-posts.json. */
@Service
public class BlogService implements InitializingBean {

    private List<BlogPost> posts = Collections.emptyList();

    @Override
    public void afterPropertiesSet() throws IOException {
        try (InputStream in = getClass().getResourceAsStream("/blog-posts.json")) {
            if (in == null) {
                throw new IOException("blog-posts.json not found on classpath");
            }
            posts = Arrays.asList(new ObjectMapper().readValue(in, BlogPost[].class));
        }
    }

    public List<BlogPost> getAll() {
        return posts;
    }

    public List<BlogPost> getLatest(int n) {
        return posts.subList(0, Math.min(n, posts.size()));
    }

    public BlogPost getBySlug(String slug) {
        return posts.stream().filter(p -> p.getSlug().equals(slug)).findFirst().orElse(null);
    }

    public BlogPost getNeighbour(BlogPost post, int offset) {
        int i = posts.indexOf(post) + offset;
        return (i >= 0 && i < posts.size()) ? posts.get(i) : null;
    }
}
