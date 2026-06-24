<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mensaje</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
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
            padding: 40px;
            width: 100%;
            max-width: 500px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }
        .icon {
            font-size: 64px;
            margin-bottom: 16px;
        }
        h1 {
            color: #333;
            margin-bottom: 12px;
            font-size: 22px;
        }
        .message {
            padding: 16px;
            border-radius: 8px;
            margin: 20px 0;
            font-size: 16px;
            line-height: 1.5;
        }
        .message.success {
            background: #c6f6d5;
            color: #276749;
            border-left: 4px solid #48bb78;
        }
        .message.error {
            background: #fed7d7;
            color: #9b2c2c;
            border-left: 4px solid #fc8181;
        }
        .actions {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-top: 24px;
        }
        .actions a {
            display: block;
            padding: 12px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s;
        }
        .actions a:hover {
            background: #5a67d8;
            transform: translateY(-1px);
        }
        .actions a.secondary {
            background: #a0aec0;
        }
        .actions a.secondary:hover {
            background: #718096;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="icon">
            ${not empty exito ? '✅' : '❌'}
        </div>
        <h1>${not empty exito ? 'Operaci&oacute;n exitosa' : 'Error'}</h1>

        <c:if test="${not empty exito}">
            <div class="message success">${exito}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="message error">${error}</div>
        </c:if>

        <div class="actions">
            <a href="${pageContext.request.contextPath}/productos?accion=listar">📋 Ver listado de productos</a>
            <a href="registrar.jsp" class="secondary">➕ Registrar otro producto</a>
            <a href="${pageContext.request.contextPath}/" class="secondary">🏠 Ir al inicio</a>
        </div>
    </div>
</body>
</html>