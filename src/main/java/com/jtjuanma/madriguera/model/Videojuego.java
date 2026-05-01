package com.jtjuanma.madriguera.model;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.Date;

@Data
@AllArgsConstructor
public class Videojuego {

    private int id;
    private String nombre;
    private String descripcion;
    private float precio;
    private int stock;
    private Date fechaLanzamiento;
    private boolean novedad;
    private String imagen;

}
