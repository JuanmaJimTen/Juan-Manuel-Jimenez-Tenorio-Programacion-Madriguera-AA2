package com.jtjuanma.madriguera.model;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.Date;

@Data
@AllArgsConstructor
public class Carrito {

    private int id;
    private String codigoFactura;
    private int idUsuario;
    private int idProducto;
    private float precioTotal;
    private int cantidad;
    private Date fechaVenta;
    private boolean enviado;

}
