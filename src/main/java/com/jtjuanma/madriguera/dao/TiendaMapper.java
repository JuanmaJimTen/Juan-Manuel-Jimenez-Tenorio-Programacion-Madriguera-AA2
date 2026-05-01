package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Tienda;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class TiendaMapper implements RowMapper<Tienda> {
    @Override
    public Tienda map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Tienda(
                rs.getInt("id"),
                rs.getString("ciudad"),
                rs.getInt("codigo_postal"),
                rs.getString("direccion"),
                rs.getBoolean("abierto_findes"),
                rs.getDate("fecha_apertura"),
                rs.getFloat("superficie_m2")
        );
    }
}
