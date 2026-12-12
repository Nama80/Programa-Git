<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Productos - SISGETIBAR</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/encabezado.jspf" %>
<main>
    <h2>Productos</h2>

    <c:if test="${param.ok == 'creado'}"><p class="msg ok">Producto creado correctamente.</p></c:if>
    <c:if test="${param.ok == 'actualizado'}"><p class="msg ok">Producto actualizado correctamente.</p></c:if>
    <c:if test="${param.ok == 'eliminado'}"><p class="msg ok">Producto eliminado correctamente.</p></c:if>
    <c:if test="${param.error == 'conventas'}"><p class="msg error">No se puede eliminar: el producto ya tiene ventas registradas.</p></c:if>
    <c:if test="${param.error == 'noexiste'}"><p class="msg error">El producto no existe.</p></c:if>

    <%-- Búsqueda con método GET --%>
    <form action="${pageContext.request.contextPath}/productos" method="get" class="busqueda">
        <input type="text" name="q" value="<c:out value='${q}'/>" placeholder="Buscar por nombre o código de barras">
        <button type="submit">Buscar</button>
        <a class="boton" href="${pageContext.request.contextPath}/productos?accion=nuevo">+ Nuevo producto</a>
    </form>

    <fmt:setLocale value="es_CO"/>
    <table>
        <thead>
        <tr>
            <th>Código</th><th>Producto</th><th>Proveedor</th>
            <th>P. compra</th><th>P. venta</th><th>Stock</th><th>Mín.</th><th>Acciones</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${productos}">
            <tr class="${p.stockBajo ? 'alerta' : ''}">
                <td><c:out value="${p.codigoBarras}"/></td>
                <td><c:out value="${p.nombreProducto}"/></td>
                <td><c:out value="${p.nombreProveedor}"/></td>
                <td>$ <fmt:formatNumber value="${p.precioCompra}" maxFractionDigits="0"/></td>
                <td>$ <fmt:formatNumber value="${p.precioVenta}" maxFractionDigits="0"/></td>
                <td><c:out value="${p.stockActual}"/></td>
                <td><c:out value="${p.stockMinimo}"/></td>
                <td class="acciones">
                    <a href="${pageContext.request.contextPath}/productos?accion=editar&id=${p.idProducto}">Editar</a>
                    <%-- Eliminación con método POST --%>
                    <form action="${pageContext.request.contextPath}/productos" method="post"
                          onsubmit="return confirm('¿Eliminar este producto?');">
                        <input type="hidden" name="accion" value="eliminar">
                        <input type="hidden" name="idProducto" value="${p.idProducto}">
                        <button type="submit" class="peligro">Eliminar</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty productos}">
            <tr><td colspan="8">No hay productos para mostrar.</td></tr>
        </c:if>
        </tbody>
    </table>
    <p class="nota">Las filas resaltadas tienen stock igual o menor al mínimo.</p>
</main>
<%@ include file="/WEB-INF/jspf/pie.jspf" %>
</body>
</html>
