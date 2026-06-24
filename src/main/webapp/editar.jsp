<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Producto</title>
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
            max-width: 520px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }
        h1 {
            color: #333;
            margin-bottom: 24px;
            font-size: 24px;
            text-align: center;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 6px;
            color: #555;
            font-weight: 500;
            font-size: 14px;
        }
        input, textarea {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s;
            font-family: inherit;
        }
        input:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
        }
        textarea {
            resize: vertical;
            min-height: 80px;
        }
        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .checkbox-group input {
            width: auto;
        }
        .btn-submit {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #ecc94b 0%, #d69e2e 100%);
            color: #744210;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-submit:hover {
            transform: translateY(-1px);
            box-shadow: 0 8px 25px rgba(236, 201, 75, 0.4);
        }
        .back-link {
            display: block;
            text-align: center;
            margin-top: 16px;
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
        <h1>✏️ Editar Producto</h1>
        <form action="${pageContext.request.contextPath}/productos?accion=actualizar" method="post">
            <input type="hidden" name="id" value="${producto.id}">

            <div class="form-group">
                <label for="nombre">Nombre del producto</label>
                <input type="text" id="nombre" name="nombre" value="${producto.nombre}" required placeholder="Ej: Laptop HP">
            </div>
            <div class="form-group">
                <label for="descripcion">Descripci&oacute;n</label>
                <textarea id="descripcion" name="descripcion" required placeholder="Descripci&oacute;n del producto">${producto.descripcion}</textarea>
            </div>
            <div class="form-group">
                <label for="precio">Precio</label>
                <input type="number" id="precio" name="precio" step="0.01" min="0" value="${producto.precio}" required placeholder="0.00">
            </div>
            <div class="form-group">
                <label for="cantidad">Cantidad</label>
                <input type="number" id="cantidad" name="cantidad" min="0" value="${producto.cantidad}" required placeholder="0">
            </div>
            <div class="form-group">
                <label>Estado</label>
                <div class="checkbox-group">
                    <input type="checkbox" id="activo" name="activo" ${producto.activo ? 'checked' : ''}>
                    <label for="activo" style="margin:0;">Producto activo</label>
                </div>
            </div>
            <button type="submit" class="btn-submit">Actualizar Producto</button>
        </form>
        <a href="${pageContext.request.contextPath}/productos?accion=listar" class="back-link">&larr; Volver al listado</a>
    </div>
</body>
</html>