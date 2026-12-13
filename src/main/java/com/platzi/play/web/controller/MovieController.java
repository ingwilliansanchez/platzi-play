package com.platzi.play.web.controller;

import java.util.List;

import org.springframework.web.bind.annotation.RestController;

import com.platzi.play.persistence.crud.CrudMovieEntity;
import com.platzi.play.persistence.entity.MovieEntity;

import org.springframework.web.bind.annotation.GetMapping;


@RestController
public class MovieController {
    private final CrudMovieEntity crudMovieEntity;

    public MovieController(CrudMovieEntity crudMovieEntity) {
        this.crudMovieEntity = crudMovieEntity;
    }
    
    @GetMapping("/movies")
    public List<MovieEntity> getAllMovies() {
        return (List<MovieEntity>) crudMovieEntity.findAll();
    }
}
