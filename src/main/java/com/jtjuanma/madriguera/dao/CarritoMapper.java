package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Carrito;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class CarritoMapper implements RowMapper<Carrito> {
    @Override
    public Carrito map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Carrito(
                rs.getInt("id"),
                rs.getString("codigo_factura"),
                rs.getInt("id_usuario"),
                rs.getInt("id_producto"),
                rs.getFloat("precio_total"),
                rs.getInt("cantidad"),
                rs.getDate("fecha_venta"),
                rs.getBoolean("enviado")
        );
    }
}
