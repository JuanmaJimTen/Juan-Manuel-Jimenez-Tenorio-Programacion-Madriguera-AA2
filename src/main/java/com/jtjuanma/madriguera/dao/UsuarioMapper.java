package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Usuario;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioMapper implements RowMapper<Usuario> {
    @Override
    public Usuario map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Usuario(
                rs.getInt("id"),
                rs.getString("nombre_completo"),
                rs.getString("email"),
                rs.getString("contrasena"),
                rs.getBoolean("activo"),
                rs.getString("rol"),
                rs.getFloat("saldo_cuenta"),
                rs.getInt("codigo_postal"),
                rs.getString("direccion"),
                rs.getDate("fecha_nacimiento")
        );
    }
}
