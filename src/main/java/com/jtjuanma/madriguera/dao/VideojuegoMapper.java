package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Videojuego;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class VideojuegoMapper implements RowMapper<Videojuego> {
    @Override
    public Videojuego map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Videojuego(
                rs.getInt("id"),
                rs.getString("nombre"),
                rs.getString("descripcion"),
                rs.getFloat("precio"),
                rs.getInt("stock"),
                rs.getDate("fecha_lanzamiento"),
                rs.getBoolean("novedad"),
                rs.getString("imagen")
        );
    }
}
