# Estándar de codificación – SISGETIBAR

Proyecto: SISGETIBAR (Sistema de Gestión de Tienda de Barrio)
Lenguaje: Java 11 (Servlets, JSP, JDBC) · Referencia: *Java Code Conventions* de Oracle y *Google Java Style Guide* (adaptado).

## 1. Nombres
| Elemento | Regla | Ejemplo en el proyecto |
|---|---|---|
| Paquetes | minúsculas, dominio invertido | `co.edu.sena.sisgetibar.dao` |
| Clases | PascalCase, sustantivos | `ProductoDAO`, `Conexion` |
| Métodos | camelCase, verbo + objeto | `obtenerPorId`, `listar` |
| Variables | camelCase, significativas | `precioCompra`, `idProveedor` |
| Constantes | MAYÚSCULAS_CON_GUION_BAJO | `SQL_INSERT` |
| Tablas y columnas SQL | minúsculas_con_guion_bajo | `detalle_venta`, `id_producto` |
| Archivos JSP/HTML/CSS | minúsculas | `listado.jsp`, `estilos.css` |

## 2. Estructura del proyecto (capas)
- `util`: utilidades (conexión JDBC).
- `modelo`: clases que representan las tablas (POJO con getters y setters).
- `dao`: acceso a datos con JDBC; contiene el CRUD.
- `servlet`: controladores que reciben las peticiones HTTP.
- `webapp`: vistas (HTML, JSP, CSS).

## 3. Formato
- Sangría de 4 espacios, sin tabuladores.
- Una instrucción por línea; llaves siempre, incluso en `if` de una línea.
- Líneas de máximo 100 caracteres.
- Orden dentro de la clase: constantes, atributos, constructores, métodos públicos, métodos privados.
- Codificación de archivos UTF-8.

## 4. Documentación
- Javadoc (`/** ... */`) en cada clase y en cada método público.
- Comentarios en español, explicando el *por qué*, no lo obvio.

## 5. Buenas prácticas aplicadas
- JDBC con `PreparedStatement` (evita inyección SQL) y `try-with-resources` (cierra conexiones).
- Credenciales fuera del código, en `db.properties`.
- Validación de datos en el servlet antes de llegar a la base de datos.
- Salida en JSP con `<c:out>` (evita XSS).
- Operaciones que modifican datos solo por POST; consultas por GET.
- Patrón Post-Redirect-Get tras guardar o eliminar.
