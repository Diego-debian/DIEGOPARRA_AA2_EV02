package com.sena.inventarioweb.dao;

import com.sena.inventarioweb.modelo.Producto;

import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

/**
 * Contrato de operaciones CRUD para productos.
 */
public interface ProductoDAO {

    Producto insertar(Producto producto) throws SQLException;

    List<Producto> consultarTodos() throws SQLException;

    Optional<Producto> consultarPorId(int id) throws SQLException;

    boolean actualizar(Producto producto) throws SQLException;

    boolean eliminar(int id) throws SQLException;
}