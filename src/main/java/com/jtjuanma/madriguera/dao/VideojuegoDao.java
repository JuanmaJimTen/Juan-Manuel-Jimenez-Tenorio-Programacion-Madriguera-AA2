package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Videojuego;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;
import org.jdbi.v3.sqlobject.statement.UseRowMapper;

import java.util.Date;
import java.util.List;

public interface VideojuegoDao {

    @SqlUpdate("INSERT INTO videojuegos (nombre, descripcion, precio, stock, fecha_lanzamiento, novedad, imagen) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?)")
    void add(String nombre, String descripcion, float precio, int stock, Date fecha_lanzamiento, boolean novedad, String imagen);

    @SqlUpdate("DELETE FROM videojuegos WHERE id = ?")
    void delete(int id);

    @SqlUpdate("UPDATE videojuegos SET nombre = ?, descripcion = ?, precio = ?, stock = ?, fecha_lanzamiento = ?, " +
            "novedad = ?, imagen = ? WHERE id = ?")
    void modify(String nombre, String descripcion, float precio, int stock, Date fecha_lanzamiento, boolean novedad, String imagen, int id);

    @SqlQuery("SELECT * FROM videojuegos")
    @UseRowMapper(VideojuegoMapper.class)
    List<Videojuego> getAllVideojuegos();

    @SqlQuery("SELECT * FROM videojuegos WHERE id = ?")
    @UseRowMapper(VideojuegoMapper.class)
    Videojuego getByIdVideojuego(int id);

    @SqlQuery("SELECT * FROM videojuegos WHERE nombre LIKE ? AND precio <= ?")
    @UseRowMapper(VideojuegoMapper.class)
    List<Videojuego> getByNombreYPrecio(String nombre, float precio);

    @SqlQuery("SELECT * FROM videojuegos WHERE nombre = ?")
    @UseRowMapper(VideojuegoMapper.class)
    Videojuego getByNombreVideojuego(String nombre);
}
