package com.platzi.play.web.controller;

import java.util.List;

import org.springframework.web.bind.annotation.RestController;

import com.platzi.play.domain.dto.MovieDto;
import com.platzi.play.domain.service.MovieService;

import org.springframework.web.bind.annotation.GetMapping;


@RestController
public class MovieController {
    private final MovieService movieService;

    public MovieController(MovieService movieService) {
        this.movieService = movieService;
    }
    
    @GetMapping("/movies")
    public List<MovieDto> getAllMovies() {
        return this.movieService.getAllMovies();
    }
    
}
