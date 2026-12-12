# SISGETIBAR – Carpeta de entrega GA7-220501096

```
SISGETIBAR_GA7/
├─ 01_base_de_datos/        sisgetibar.sql  (crea db_sisgetibar con datos de ejemplo)
├─ 02_proyecto_netbeans/
│   └─ sisgetibar/          proyecto Maven web (Servlets + JSP + JDBC)
└─ 03_documentacion/        estándar de codificación, guía de Git, guion de video, checklist, commits
```

## Puesta en marcha (NetBeans)
1. **MySQL:** ejecuta `01_base_de_datos/sisgetibar.sql` completo en MySQL Workbench.
2. **Clave:** edita `src/main/resources/db.properties` con tu usuario y clave de MySQL.
3. **Tomcat 9:** en NetBeans → Services → Servers → Add Server → Apache Tomcat (versión **9**, no 10).
4. **Abrir:** File → Open Project → carpeta `sisgetibar`. NetBeans descarga las dependencias de Maven.
5. **Ejecutar:** clic derecho en el proyecto → Run. Abre http://localhost:8080/sisgetibar/

Requisitos: JDK 11 o superior, NetBeans, Tomcat 9, MySQL 8.0.16 o superior.
Autora: Nancy Muñoz - SENA, Análisis y Desarrollo de Software
