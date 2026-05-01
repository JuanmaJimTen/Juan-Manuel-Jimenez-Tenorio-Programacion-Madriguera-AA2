package com.jtjuanma.madriguera.model;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.Date;

@Data
@AllArgsConstructor
public class Tienda {

    private int id;
    private String ciudad;
    private int codigoPostal;
    private String direccion;
    private boolean abiertoFindes;
    private Date fechaApertura;
    private float superficieM2;

}