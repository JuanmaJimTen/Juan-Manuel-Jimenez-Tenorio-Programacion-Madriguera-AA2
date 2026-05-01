package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Carrito;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;
import org.jdbi.v3.sqlobject.statement.UseRowMapper;

import java.util.Date;
import java.util.List;

public interface CarritoDao {

    @SqlUpdate("INSERT INTO carritos (codigo_factura, id_usuario, id_producto, precio_total, cantidad, fecha_venta, enviado) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?)")
    void add(String codigo_factura, int id_usuario, int id_producto, float precio_total, int cantidad, Date fecha_venta,
             boolean enviado);

    @SqlUpdate("UPDATE carritos SET codigo_factura = ?, precio_total = ?, cantidad = ?, enviado = ? WHERE id = ?")
    void modify(String codigo_factura, float precio_total, int cantidad, boolean enviado, int id);

    @SqlUpdate("DELETE FROM carritos WHERE id = ?")
    void delete(int id);

    @SqlQuery("SELECT * FROM carritos")
    @UseRowMapper(CarritoMapper.class)
    List<Carrito> getAllVentas();

    @SqlQuery("SELECT * FROM carritos WHERE id = ?")
    @UseRowMapper(CarritoMapper.class)
    Carrito getByIdCarrito(int id);

    @SqlQuery("SELECT * FROM carritos WHERE id_usuario = ?")
    @UseRowMapper(CarritoMapper.class)
    List<Carrito> getCarritosByUsuario(int id_usuario);

    @SqlUpdate("UPDATE carritos SET enviado = ? WHERE id = ?")
    void marcarComoEnviado(boolean enviado, int id);

    @SqlQuery("SELECT * FROM carritos WHERE codigo_factura = ? AND enviado = ?")
    @UseRowMapper(CarritoMapper.class)
    List<Carrito> getByFacturaYEstado(String codigo_factura, boolean enviado);
}
