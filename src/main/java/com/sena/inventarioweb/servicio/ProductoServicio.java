package com.sena.inventarioweb.servicio;

import com.sena.inventarioweb.dao.ProductoDAO;
import com.sena.inventarioweb.dao.ProductoDAOImpl;
import com.sena.inventarioweb.modelo.Producto;

import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

/**
 * Capa de servicio. Centraliza reglas basicas de negocio antes de acceder a la base de datos.
 */
public class ProductoServicio {

    private final ProductoDAO productoDAO;

    public ProductoServicio() {
        this.productoDAO = new ProductoDAOImpl();
    }

    public Producto registrarProducto(String nombre, String descripcion, double precio, int cantidad) throws SQLException {
        validarDatosProducto(nombre, descripcion, precio, cantidad);
        Producto producto = new Producto(nombre.trim(), descripcion.trim(), precio, cantidad);
        return productoDAO.insertar(producto);
    }

    public List<Producto> listarProductos() throws SQLException {
        return productoDAO.consultarTodos();
    }

    public Optional<Producto> buscarProductoPorId(int id) throws SQLException {
        validarId(id);
        return productoDAO.consultarPorId(id);
    }

    public boolean modificarProducto(int id, String nombre, String descripcion, double precio, int cantidad, boolean activo) throws SQLException {
        validarId(id);
        validarDatosProducto(nombre, descripcion, precio, cantidad);
        Producto producto = new Producto(id, nombre.trim(), descripcion.trim(), precio, cantidad, activo);
        return productoDAO.actualizar(producto);
    }

    public boolean eliminarProducto(int id) throws SQLException {
        validarId(id);
        return productoDAO.eliminar(id);
    }

    private void validarDatosProducto(String nombre, String descripcion, double precio, int cantidad) {
        if (nombre == null || nombre.trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre del producto es obligatorio.");
        }
        if (descripcion == null || descripcion.trim().isEmpty()) {
            throw new IllegalArgumentException("La descripcion del producto es obligatoria.");
        }
        if (precio < 0) {
            throw new IllegalArgumentException("El precio no puede ser negativo.");
        }
        if (cantidad < 0) {
            throw new IllegalArgumentException("La cantidad no puede ser negativa.");
        }
    }

    private void validarId(int id) {
        if (id <= 0) {
            throw new IllegalArgumentException("El id debe ser mayor que cero.");
        }
    }
}