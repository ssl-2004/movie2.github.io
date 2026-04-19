package com.movie.bean;

public class Movie {
    private int id;
    private String title;
    private String genre;
    private String description;
    private String poster;
    private double rating;

    // 无参构造方法
    public Movie() {}

    // 全参构造方法
    public Movie(int id, String title, String genre, String description, String poster, double rating) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        this.description = description;
        this.poster = poster;
        this.rating = rating;
    }

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPoster() {
        return poster;
    }

    public void setPoster(String poster) {
        this.poster = poster;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }
}