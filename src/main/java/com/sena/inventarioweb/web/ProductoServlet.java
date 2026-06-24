package com.sena.inventarioweb.web;

import com.sena.inventarioweb.config.ConexionBD;
import com.sena.inventarioweb.modelo.Producto;
import com.sena.inventarioweb.servicio.ProductoServicio;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Optional;

/**
 * Servlet que maneja las operaciones del modulo de inventario.
 * Usa doGet para consultas y doPost para insercion/actualizacion.
 */
@WebServlet("/productos")
public class ProductoServlet extends HttpServlet {

    private ProductoServicio productoServicio;

    @Override
    public void init() {
        productoServicio = new ProductoServicio();
        ConexionBD.inicializarBaseDatos();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if (accion == null) {
            accion = "listar";
        }

        try {
            switch (accion) {
                case "editar":
                    mostrarFormularioEdicion(req, resp);
                    break;
                case "eliminar":
                    eliminarProducto(req, resp);
                    break;
                default:
                    listarProductos(req, resp);
                    break;
            }
        } catch (SQLException e) {
            req.setAttribute("error", "Error de base de datos: " + e.getMessage());
            req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if (accion == null) {
            accion = "registrar";
        }

        try {
            switch (accion) {
                case "actualizar":
                    actualizarProducto(req, resp);
                    break;
                default:
                    registrarProducto(req, resp);
                    break;
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
        } catch (SQLException e) {
            req.setAttribute("error", "Error de base de datos: " + e.getMessage());
            req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
        }
    }

    private void listarProductos(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, SQLException {

        req.setAttribute("productos", productoServicio.listarProductos());
        req.getRequestDispatcher("listar.jsp").forward(req, resp);
    }

    private void mostrarFormularioEdicion(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, SQLException {

        int id = Integer.parseInt(req.getParameter("id"));
        Optional<Producto> producto = productoServicio.buscarProductoPorId(id);

        if (producto.isPresent()) {
            req.setAttribute("producto", producto.get());
            req.getRequestDispatcher("editar.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Producto con id " + id + " no encontrado.");
            req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
        }
    }

    private void registrarProducto(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, SQLException {

        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        double precio = Double.parseDouble(req.getParameter("precio"));
        int cantidad = Integer.parseInt(req.getParameter("cantidad"));

        Producto producto = productoServicio.registrarProducto(nombre, descripcion, precio, cantidad);

        req.setAttribute("exito", "Producto registrado exitosamente con id " + producto.getId() + ".");
        req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
    }

    private void actualizarProducto(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, SQLException {

        int id = Integer.parseInt(req.getParameter("id"));
        String nombre = req.getParameter("nombre");
        String descripcion = req.getParameter("descripcion");
        double precio = Double.parseDouble(req.getParameter("precio"));
        int cantidad = Integer.parseInt(req.getParameter("cantidad"));
        String activoParam = req.getParameter("activo");
        boolean activo = "true".equals(activoParam) || "on".equals(activoParam);

        boolean actualizado = productoServicio.modificarProducto(id, nombre, descripcion, precio, cantidad, activo);

        if (actualizado) {
            req.setAttribute("exito", "Producto actualizado exitosamente.");
        } else {
            req.setAttribute("error", "No se pudo actualizar el producto.");
        }
        req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
    }

    private void eliminarProducto(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, SQLException {

        int id = Integer.parseInt(req.getParameter("id"));
        boolean eliminado = productoServicio.eliminarProducto(id);

        if (eliminado) {
            req.setAttribute("exito", "Producto eliminado exitosamente.");
        } else {
            req.setAttribute("error", "No se pudo eliminar el producto.");
        }
        req.getRequestDispatcher("mensaje.jsp").forward(req, resp);
    }
}