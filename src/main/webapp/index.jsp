<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario Web - EV02</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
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
            width: 90%;
            max-width: 600px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 8px;
            font-size: 28px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 32px;
            font-size: 14px;
        }
        .menu {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        .menu a {
            display: block;
            text-align: center;
            padding: 16px 24px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .menu a:hover {
            background: #5a67d8;
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }
        .menu a.secondary {
            background: #48bb78;
        }
        .menu a.secondary:hover {
            background: #38a169;
            box-shadow: 0 8px 25px rgba(72, 187, 120, 0.4);
        }
        .footer {
            text-align: center;
            margin-top: 32px;
            color: #999;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📦 Gesti&oacute;n de Inventario</h1>
        <p class="subtitle">M&oacute;dulo web - GA7-220501096-AA2-EV02</p>
        <div class="menu">
            <a href="${pageContext.request.contextPath}/productos?accion=listar">📋 Listar Productos</a>
            <a href="registrar.jsp" class="secondary">➕ Registrar Producto</a>
        </div>
        <div class="footer">
            Aprendiz: Diego Parra &bull; SENA 2026
        </div>
    </div>
</body>
</html>