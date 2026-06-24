<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listado de Productos</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
            position: relative;
            overflow-x: hidden;
        }
        body::before {
            content: "💻 📱 ⌨️ 🖥️ 🔌 🖱️ 📡 💾 🖨️ 🎮";
            position: fixed;
            top: -10%;
            left: -10%;
            width: 120%;
            height: 120%;
            font-size: 70px;
            letter-spacing: 140px;
            line-height: 2.5;
            color: rgba(255,255,255,0.07);
            pointer-events: none;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
            transform: rotate(-8deg) scale(1.1);
            z-index: 0;
            user-select: none;
        }
        .container {
            background: white;
            border-radius: 16px;
            padding: 32px;
            max-width: 1100px;
            margin: 0 auto;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }
        h1 {
            color: #333;
            margin-bottom: 8px;
            font-size: 26px;
        }
        .nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 12px;
        }
        .nav a {
            display: inline-block;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .nav a:hover {
            background: #5a67d8;
            transform: translateY(-1px);
        }
        .nav a.green {
            background: #48bb78;
        }
        .nav a.green:hover {
            background: #38a169;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }
        th, td {
            padding: 12px 16px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }
        th {
            background: #f7f8fc;
            color: #555;
            font-weight: 600;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        tr:hover {
            background: #f0f4ff;
        }
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge.activo {
            background: #c6f6d5;
            color: #276749;
        }
        .badge.inactivo {
            background: #fed7d7;
            color: #9b2c2c;
        }
        .actions {
            display: flex;
            gap: 8px;
        }
        .actions a, .actions button {
            padding: 6px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-edit {
            background: #ecc94b;
            color: #744210;
        }
        .btn-edit:hover {
            background: #d69e2e;
        }
        .btn-delete {
            background: #fc8181;
            color: #742a2a;
        }
        .btn-delete:hover {
            background: #f56565;
        }
        .empty {
            text-align: center;
            padding: 40px;
            color: #888;
            font-size: 16px;
        }
        .back-link {
            display: inline-block;
            margin-top: 24px;
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="nav">
            <div>
                <h1>📋 Productos</h1>
            </div>
            <div>
                <a href="registrar.jsp" class="green">+ Nuevo Producto</a>
                <a href="${pageContext.request.contextPath}/">Inicio</a>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty productos}">
                <div class="empty">
                    <p>No hay productos registrados.</p>
                    <p><a href="registrar.jsp" style="color:#667eea;">Registrar el primer producto</a></p>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Descripci&oacute;n</th>
                            <th>Precio</th>
                            <th>Cantidad</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${productos}">
                            <tr>
                                <td><strong>${p.id}</strong></td>
                                <td>${p.nombre}</td>
                                <td>${p.descripcion}</td>
                                <td>$ <fmt:formatNumber value="${p.precio}" pattern="#,##0.00"/></td>
                                <td>${p.cantidad}</td>
                                <td>
                                    <span class="badge ${p.activo ? 'activo' : 'inactivo'}">
                                        ${p.activo ? 'Activo' : 'Inactivo'}
                                    </span>
                                </td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/productos?accion=editar&id=${p.id}" class="btn-edit">Editar</a>
                                    <a href="${pageContext.request.contextPath}/productos?accion=eliminar&id=${p.id}"
                                       class="btn-delete"
                                       onclick="return confirm('¿Eliminar el producto ${p.nombre}?')">Eliminar</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/" class="back-link">&larr; Volver al inicio</a>
    </div>
</body>
</html>