# Evidencia GA7-220501096-AA2-EV02

**Nombre de la evidencia:** Módulos de software codificados y probados  
**Módulo desarrollado:** Gestión de productos e inventario (versión web)  
**Tecnología:** Java 21, Maven, Servlets, JSP, JSTL, HTML, CSS, JDBC y SQLite  
**Servidor:** Apache Tomcat 7 embebido (tomcat7-maven-plugin)  
**Aprendiz:** Diego Parra

---

## 1. Descripción del proyecto

Este proyecto implementa un **módulo web** para la gestión de productos de inventario. A diferencia de la EV01 (aplicación de consola), esta versión funciona completamente en navegador usando **Servlets, JSP y HTML**, con peticiones **GET y POST**.

La aplicación permite:

- **Registrar** productos con nombre, descripción, precio y cantidad.
- **Listar** todos los productos en una tabla con formato.
- **Consultar** un producto por ID para edición.
- **Actualizar** productos existentes.
- **Eliminar** productos con confirmación previa.

### Arquitectura por capas

| Capa | Paquete | Responsabilidad |
|------|---------|----------------|
| Modelo | `modelo` | Entidad `Producto` |
| Datos | `dao` | `ProductoDAO` (interfaz) + `ProductoDAOImpl` (JDBC) |
| Config | `config` | `ConexionBD` (SQLite) |
| Servicio | `servicio` | `ProductoServicio` (validaciones + lógica) |
| Web | `web` | `ProductoServlet` (controlador GET/POST) |
| Vista | `webapp/` | JSPs con HTML + CSS |

---

## 2. Flujo de navegación

```
index.jsp
  ├── 📋 Listar Productos → GET /productos?accion=listar → listar.jsp
  │     ├── [Editar] → GET /productos?accion=editar&id=X → editar.jsp
  │     │     └── [Actualizar] → POST /productos?accion=actualizar → mensaje.jsp
  │     └── [Eliminar] → GET /productos?accion=eliminar&id=X → mensaje.jsp
  └── ➕ Registrar Producto → registrar.jsp
        └── [Guardar] → POST /productos?accion=registrar → mensaje.jsp
```

### Uso de GET y POST

- **GET**: listar productos, mostrar formulario de edición, eliminar producto.
- **POST**: registrar nuevo producto, actualizar producto existente.

---

## 3. Requisitos previos

- Java JDK 21 o superior.
- Apache Maven 3.9+.
- Git 

---

## 4. Cómo ejecutar el proyecto

```bash
# Compilar y desplegar en Tomcat embebido
mvn clean compile tomcat7:run
```

Abrir en el navegador:

```
http://localhost:9090/DIEGOPARRA_AA2_EV02
```

La base de datos SQLite se crea automáticamente en la carpeta `database/` al iniciar la aplicación.

---

## 5. Evidencias de ejecución

A continuación se documenta el flujo completo del módulo web mediante capturas reales tomadas durante la ejecución.  
Todas las imágenes están almacenadas en la carpeta `img/`.

---

### 5.1. Pantalla de inicio

Menú principal con dos opciones: listar productos y registrar un nuevo producto. Desde aquí se accede a todo el módulo.

![Pantalla de inicio](img/pagina%20de%20inicio.png)

---

### 5.2. Registro del primer producto

Formulario de registro con los campos nombre, descripción, precio y cantidad. Se diligencia para agregar el primer producto al inventario.

![Inserción de un producto](img/inserci%C3%B3n%20de%20un%20producto.png)

---

### 5.3. Confirmación de inserción exitosa

Mensaje que confirma que los datos del producto se insertaron correctamente en la base de datos.

![Inserción de datos exitosa](img/inserci%C3%B3n%20de%20datos%20exitosa.png)

---

### 5.4. Registro del segundo producto

Se repite el proceso de registro para agregar un segundo producto al inventario.

![Inserción de segundo producto](img/insercion%20de%20segundo%20producto.png)

---

### 5.5. Primer listado de productos

Tabla que muestra todos los productos registrados hasta el momento, con los botones para editar y eliminar cada registro.

![Listar productos](img/listar%20productos.png)

---

### 5.6. Segundo listado de productos

Al listar nuevamente se visualizan ambos productos registrados, confirmando que la inserción del segundo producto fue exitosa.

![Segunda vez que se lista productos](img/segunda%20vez%20que%20se%20lista%20productos.png)

---

### 5.7. Edición de un producto

Formulario precargado con los datos del producto seleccionado para editar. Se modifican los valores necesarios.

![Editar un producto](img/editar%20un%20producto%20.png)

---

### 5.8. Confirmación de actualización

Mensaje que indica que la actualización del producto se realizó correctamente.

![Pantalla cuando se actualiza un producto exitosamente](img/pantalla%20de%20cuanso%20se%20actualiza%20un%20producto%20exitosamente.png)

---

### 5.9. Tercer listado después de editar

Listado de productos después de la edición, donde se reflejan los cambios realizados al producto modificado.

![Tercer listado de productos después de editar](img/tercer%20listado%20de%20productos%20despues%20de%20editar.png)

---

### 5.10. Eliminación de un producto

Se accede a la eliminación de un producto. El sistema procesa la solicitud y elimina el registro seleccionado.

![Eliminar un producto](img/eliminar%20un%20producto.png)

---

### 5.11. Confirmación de eliminación

Mensaje que confirma que el producto fue eliminado correctamente de la base de datos.

![Pantalla después de eliminar un producto](img/pantalla%20despues%20de%20eliminar%20un%20producto.png)

---

### 5.12. Listado final después de eliminar

Listado de productos final donde se verifica que el producto eliminado ya no aparece en la tabla.

![Listar productos después de eliminar](img/listar%20productos%20despues%20de%20eliminar.png)

---

## 6. Estructura del proyecto

```
DIEGOPARRA_AA2_EV02/
├── pom.xml
├── .gitignore
├── ENLACE_REPOSITORIO.txt
├── README.md
├── database/                  ← se crea automáticamente
│   └── inventario.db
├── img/                       ← capturas de pantalla
├── src/main/
│   ├── java/com/sena/inventarioweb/
│   │   ├── config/ConexionBD.java
│   │   ├── modelo/Producto.java
│   │   ├── dao/ProductoDAO.java
│   │   ├── dao/ProductoDAOImpl.java
│   │   ├── servicio/ProductoServicio.java
│   │   └── web/ProductoServlet.java
│   └── webapp/
│       ├── WEB-INF/web.xml
│       ├── index.jsp
│       ├── listar.jsp
│       ├── registrar.jsp
│       ├── editar.jsp
│       └── mensaje.jsp
```

---

## 7. Comandos para versionamiento

```bash
git init
git add .
git commit -m "Entrega evidencia GA7-220501096-AA2-EV02 modulo web con Servlets y JSP"
git branch -M main
git remote add origin https://github.com/Diego-debian/DIEGOPARRA_AA2_EV02.git
git push -u origin main
```

---

## 8. Checklist de cumplimiento

- [x] El proyecto se despliega en Apache Tomcat (embebido con Maven).
- [x] El sistema abre en navegador.
- [x] Existe al menos un formulario HTML funcional (`registrar.jsp`, `editar.jsp`).
- [x] Hay uno o más Servlets que procesan las peticiones (`ProductoServlet`).
- [x] Se usan métodos GET y POST.
- [x] Hay uno o más JSP para mostrar datos o mensajes.
- [x] La base de datos está conectada por JDBC (SQLite).
- [x] El módulo permite insertar, consultar, actualizar y eliminar.
- [x] Existen capturas reales en la carpeta `img/`.
- [x] El `README.md` explica el proyecto y las evidencias.
- [x] El archivo `ENLACE_REPOSITORIO.txt` contiene el enlace correcto.