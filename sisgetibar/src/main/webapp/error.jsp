<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error - SISGETIBAR</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/encabezado.jspf" %>
<main>
    <h2>Ocurrió un error</h2>
    <p class="msg error">No fue posible completar la operación. Verifica que MySQL esté
        encendido y que db.properties tenga el usuario y la clave correctos.</p>
    <p class="nota">Detalle técnico: <c:out value="${pageContext.exception.cause.message}"/></p>
    <p><a class="boton" href="${pageContext.request.contextPath}/index.html">Volver al inicio</a></p>
</main>
<%@ include file="/WEB-INF/jspf/pie.jspf" %>
</body>
</html>
