# Commits sugeridos para el repositorio Programa-Git

Estructura dentro del repositorio: `sisgetibar/` (proyecto), `base_de_datos/`, `documentacion/`.
Ejecuta desde la raíz del repositorio clonado (`~/Desktop/Programa-Git`):

```
git add sisgetibar/pom.xml sisgetibar/.gitignore sisgetibar/src/main/webapp/META-INF sisgetibar/src/main/webapp/WEB-INF/web.xml
git commit -m "chore: estructura base Maven y .gitignore"

git add base_de_datos
git commit -m "feat: script SQL de db_sisgetibar"

git add sisgetibar/src/main/java/co/edu/sena/sisgetibar/util sisgetibar/src/main/java/co/edu/sena/sisgetibar/modelo sisgetibar/src/main/resources
git commit -m "feat: conexion JDBC y modelo de producto"

git add sisgetibar/src/main/java/co/edu/sena/sisgetibar/dao
git commit -m "feat: DAO con CRUD de producto"

git add sisgetibar/src/main/java/co/edu/sena/sisgetibar/servlet
git commit -m "feat: ProductoServlet con GET y POST"

git add sisgetibar/src/main/webapp
git commit -m "feat: vistas JSP y formularios HTML"

git add documentacion README.md
git commit -m "docs: estandar de codificacion y guias"

git log --oneline
git push origin main
```
