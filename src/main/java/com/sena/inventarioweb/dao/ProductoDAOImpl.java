package com.sena.inventarioweb.dao;

import com.sena.inventarioweb.config.ConexionBD;
import com.sena.inventarioweb.modelo.Producto;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * Implementacion del acceso a datos usando JDBC.
 */
public class ProductoDAOImpl implements ProductoDAO {

    @Override
    public Producto insertar(Producto producto) throws SQLException {
        String sql = """
                INSERT INTO productos (nombre, descripcion, precio, cantidad, activo)
                VALUES (?, ?, ?, ?, ?)
                """;

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement sentencia = conexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            sentencia.setString(1, producto.getNombre());
            sentencia.setString(2, producto.getDescripcion());
            sentencia.setDouble(3, producto.getPrecio());
            sentencia.setInt(4, producto.getCantidad());
            sentencia.setInt(5, producto.isActivo() ? 1 : 0);
            sentencia.executeUpdate();

            try (ResultSet resultado = sentencia.getGeneratedKeys()) {
                if (resultado.next()) {
                    producto.setId(resultado.getInt(1));
                }
            }
            return producto;
        }
    }

    @Override
    public List<Producto> consultarTodos() throws SQLException {
        String sql = """
                SELECT id, nombre, descripcion, precio, cantidad, activo
                FROM productos
                ORDER BY id DESC
                """;

        List<Producto> productos = new ArrayList<>();

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement sentencia = conexion.prepareStatement(sql);
             ResultSet resultado = sentencia.executeQuery()) {

            while (resultado.next()) {
                productos.add(mapearProducto(resultado));
            }
        }
        return productos;
    }

    @Override
    public Optional<Producto> consultarPorId(int id) throws SQLException {
        String sql = """
                SELECT id, nombre, descripcion, precio, cantidad, activo
                FROM productos
                WHERE id = ?
                """;

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setInt(1, id);

            try (ResultSet resultado = sentencia.executeQuery()) {
                if (resultado.next()) {
                    return Optional.of(mapearProducto(resultado));
                }
            }
        }
        return Optional.empty();
    }

    @Override
    public boolean actualizar(Producto producto) throws SQLException {
        String sql = """
                UPDATE productos
                SET nombre = ?, descripcion = ?, precio = ?, cantidad = ?, activo = ?
                WHERE id = ?
                """;

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setString(1, producto.getNombre());
            sentencia.setString(2, producto.getDescripcion());
            sentencia.setDouble(3, producto.getPrecio());
            sentencia.setInt(4, producto.getCantidad());
            sentencia.setInt(5, producto.isActivo() ? 1 : 0);
            sentencia.setInt(6, producto.getId());

            return sentencia.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws SQLException {
        String sql = "DELETE FROM productos WHERE id = ?";

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setInt(1, id);
            return sentencia.executeUpdate() > 0;
        }
    }

    private Producto mapearProducto(ResultSet resultado) throws SQLException {
        return new Producto(
                resultado.getInt("id"),
                resultado.getString("nombre"),
                resultado.getString("descripcion"),
                resultado.getDouble("precio"),
                resultado.getInt("cantidad"),
                resultado.getInt("activo") == 1
        );
    }
}