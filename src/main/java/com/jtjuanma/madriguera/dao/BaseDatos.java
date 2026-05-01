package com.jtjuanma.madriguera.dao;


import org.jdbi.v3.core.Handle;
import org.jdbi.v3.core.Jdbi;
import org.jdbi.v3.sqlobject.SqlObjectPlugin;


public class BaseDatos {

    public static Jdbi jdbi;
    public static Handle db;

    public static void conectar() throws ClassNotFoundException {
        Class.forName("org.mariadb.jdbc.Driver");
        jdbi = Jdbi.create("jdbc:mariadb://localhost:3306/madriguera", "madrigueraUser", "juanma");
        jdbi.installPlugin(new SqlObjectPlugin());
        db = jdbi.open();
    }

    public static void desconectar() {
        db.close();
    }
}
