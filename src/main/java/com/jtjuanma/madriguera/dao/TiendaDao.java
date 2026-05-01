package com.jtjuanma.madriguera.dao;

import com.jtjuanma.madriguera.model.Tienda;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;
import org.jdbi.v3.sqlobject.statement.UseRowMapper;

import java.util.Date;
import java.util.List;

public interface TiendaDao {

    @SqlUpdate("INSERT INTO tiendas (ciudad, codigo_postal, direccion, abierto_findes, fecha_apertura, superficie_m2) " +
            "VALUES (?, ?, ?, ?, ?, ?)")
    void add(String ciudad, int codigo_postal, String direccion, boolean abierto_findes, Date fecha_apertura, float superficie_m2);

    @SqlUpdate("DELETE FROM tiendas WHERE id = ?")
    void delete(int id);

    @SqlUpdate("UPDATE tiendas SET ciudad = ?, codigo_postal = ?, direccion = ?, abierto_findes = ?, fecha_apertura = ?," +
            " superficie_m2 = ? WHERE id = ?")
    void modify(String ciudad, int codigo_postal, String direccion, boolean abierto_findes, Date fecha_apertura,
                float superficie_m2, int id);

    @SqlQuery("SELECT * FROM tiendas")
    @UseRowMapper(TiendaMapper.class)
    List<Tienda> getAllTiendas();

    @SqlQuery("SELECT * FROM tiendas WHERE id = ?")
    @UseRowMapper(TiendaMapper.class)
    Tienda getByIdTienda(int id);

    @SqlQuery("SELECT * FROM tiendas WHERE ciudad LIKE ? AND direccion LIKE ?")
    @UseRowMapper(TiendaMapper.class)
    List<Tienda> getByCiudadYDireccion(String ciudad, String direccion);
}
