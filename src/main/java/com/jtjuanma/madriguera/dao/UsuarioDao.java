package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Usuario;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;
import org.jdbi.v3.sqlobject.statement.UseRowMapper;

import java.util.Date;
import java.util.List;

public interface UsuarioDao {

    @SqlUpdate("INSERT INTO usuarios (nombre_completo, email, contrasena, activo, rol, saldo_cuenta, codigo_postal, " +
            "direccion, fecha_nacimiento) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)")
    void add(String nombre_completo, String email, String contrasena, boolean activo, String rol, float saldo_cuenta,
             int codigo_postal, String direccion, Date fecha_nacimiento);

    @SqlUpdate("DELETE FROM usuarios WHERE id = ?")
    void delete(int id);

    @SqlUpdate("UPDATE usuarios SET nombre_completo = ?, email = ?, contrasena = ?, activo = ?, rol = ?, saldo_cuenta = ?, " +
            "codigo_postal = ?, direccion = ?, fecha_nacimiento = ? WHERE id = ?")
    void modify(String nombre_completo, String email, String contrasena, boolean activo, String rol, float saldo_cuenta,
                int codigo_postal, String direccion, Date fecha_nacimiento, int id);

    //Banear o readmitir
    @SqlUpdate("UPDATE usuarios SET activo = ? WHERE id = ?")
    void setActivo(boolean activo, int id);

    @SqlQuery("SELECT * FROM usuarios")
    @UseRowMapper(UsuarioMapper.class)
    List<Usuario> getAllUsuarios();

    @SqlQuery("SELECT * FROM usuarios WHERE id = ?")
    @UseRowMapper(UsuarioMapper.class)
    Usuario getByIdUsuario(int id);

    @SqlQuery("SELECT * FROM usuarios WHERE nombre_completo LIKE ?")
    @UseRowMapper(UsuarioMapper.class)
    List<Usuario> getByNombreCompleto(String nombreCompleto);

    @SqlQuery("SELECT * FROM usuarios WHERE email LIKE ? AND rol LIKE ?")
    @UseRowMapper(UsuarioMapper.class)
    List<Usuario> getByEmailYRol(String email, String rol);

    //Búsqueda para el Login de user o admin
    @SqlQuery("SELECT * FROM usuarios WHERE email = ? AND contrasena = ?")
    @UseRowMapper(UsuarioMapper.class)
    Usuario login(String email, String contrasena);

}
