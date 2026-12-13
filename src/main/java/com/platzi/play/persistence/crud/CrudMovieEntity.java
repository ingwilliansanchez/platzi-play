package com.platzi.play.persistence.crud;

import org.springframework.data.repository.CrudRepository;

import com.platzi.play.persistence.entity.MovieEntity;

//Repositorio que nos permite realizar operaciones CRUD sobre la entidad MovieEntity
public interface CrudMovieEntity extends CrudRepository<MovieEntity, Long> {
}
