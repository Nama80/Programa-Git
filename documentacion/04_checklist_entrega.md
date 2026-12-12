# Checklist de entrega: dónde se evidencia cada criterio

## GA7-220501096-AA1-EV05 – Git instalado y configurado
| Indicador | Evidencia |
|---|---|
| Ejecuta correctamente las herramientas de versionamiento | `git --version`, `git config --list` en el video |
| Comandos básicos de git local y remoto | clone, add, commit, branch, merge, push, pull (`02_guia_git.md`) |
| Ejemplo funcional con git local y remoto | Proyecto en https://github.com/Nama80/Programa-Git |
| Presenta el video | Video según `03_guion_video.md` |

## GA7-220501096-AA2-EV01 – Codificación de módulos
| Indicador | Evidencia |
|---|---|
| Conexiones con bases de datos usando JDBC | `util/Conexion.java` + `db.properties` |
| Aplica el CRUD | `dao/ProductoDAO.java` |
| Utiliza herramientas de versionamiento | Repositorio en GitHub con historial |
| Utiliza un estándar de codificación definido | `01_estandar_de_codificacion.md` |

## GA7-220501096-AA2-EV02 – Módulos codificados y probados
| Indicador | Evidencia |
|---|---|
| Formularios HTML con servlets | `index.html`, `formulario.jsp` → `ProductoServlet` |
| Métodos GET y POST | GET: búsqueda `?q=` y `?accion=editar&id=`; POST: guardar y eliminar |
| Elementos de JSP | Directivas, declaración, scriptlet, expresión, EL y JSTL |
| Utiliza herramientas de versionamiento | Repositorio en GitHub |

## Antes de entregar
- [ ] Ejecuté `sisgetibar.sql` y las 6 tablas existen
- [ ] Puse mi clave de MySQL en `db.properties` (sin subirla a GitHub)
- [ ] La app abre en http://localhost:8080/sisgetibar/ y el CRUD funciona
- [ ] Capturas de la app y del historial de GitHub
- [ ] Enlace del repositorio y video listos
