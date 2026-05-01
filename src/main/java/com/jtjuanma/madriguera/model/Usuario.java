package com.jtjuanma.madriguera.model;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.Date;

@Data
@AllArgsConstructor
public class Usuario {

    private int id;
    private String nombreCompleto;
    private String email;
    private String contrasena;
    private boolean activo;
    private String rol; //ADMIN o USER
    private float saldoCuenta;
    private int codigoPostal;
    private String direccion;
    private Date fechaNacimiento;

}
