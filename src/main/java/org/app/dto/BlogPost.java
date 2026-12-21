package org.app.dto;

import java.util.List;

/** One article of the blog series, loaded from blog-posts.json. */
public class BlogPost {

    /** A content block: type is p (paragraph), h (sub-heading), ul or ol (list). */
    public static class Block {
        private String type;
        private String text;
        private List<String> items;

        public String getType() { return type; }
        public void setType(String type) { this.type = type; }
        public String getText() { return text; }
        public void setText(String text) { this.text = text; }
        public List<String> getItems() { return items; }
        public void setItems(List<String> items) { this.items = items; }
    }

    private int number;
    private String slug;
    private String title;
    private String category;
    private String icon;
    private int readMinutes;
    private String metaDescription;
    private String keywords;
    private String summary;
    private List<Block> blocks;

    public int getNumber() { return number; }
    public void setNumber(int number) { this.number = number; }
    public String getSlug() { return slug; }
    public void setSlug(String slug) { this.slug = slug; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }
    public int getReadMinutes() { return readMinutes; }
    public void setReadMinutes(int readMinutes) { this.readMinutes = readMinutes; }
    public String getMetaDescription() { return metaDescription; }
    public void setMetaDescription(String metaDescription) { this.metaDescription = metaDescription; }
    public String getKeywords() { return keywords; }
    public void setKeywords(String keywords) { this.keywords = keywords; }
    public String getSummary() { return summary; }
    public void setSummary(String summary) { this.summary = summary; }
    public List<Block> getBlocks() { return blocks; }
    public void setBlocks(List<Block> blocks) { this.blocks = blocks; }
}
