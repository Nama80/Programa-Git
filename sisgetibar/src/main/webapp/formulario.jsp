<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${producto.idProducto == 0 ? 'Nuevo' : 'Editar'} producto - SISGETIBAR</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/encabezado.jspf" %>
<main>
    <h2>${producto.idProducto == 0 ? 'Nuevo producto' : 'Editar producto'}</h2>

    <c:if test="${not empty errores}">
        <div class="msg error">
            <ul>
                <c:forEach var="e" items="${errores}"><li><c:out value="${e}"/></li></c:forEach>
            </ul>
        </div>
    </c:if>

    <%-- Formulario HTML enviado con POST al servlet --%>
    <form action="${pageContext.request.contextPath}/productos" method="post" class="formulario">
        <input type="hidden" name="accion" value="guardar">
        <input type="hidden" name="idProducto" value="${producto.idProducto}">

        <label>Código de barras
            <input type="text" name="codigoBarras" maxlength="50" required
                   value="<c:out value='${producto.codigoBarras}'/>">
        </label>
        <label>Nombre del producto
            <input type="text" name="nombreProducto" maxlength="100" required
                   value="<c:out value='${producto.nombreProducto}'/>">
        </label>
        <label>Precio de compra
            <input type="number" name="precioCompra" step="0.01" min="0.01" required
                   value="${producto.precioCompra}">
        </label>
        <label>Precio de venta
            <input type="number" name="precioVenta" step="0.01" min="0.01" required
                   value="${producto.precioVenta}">
        </label>
        <label>Stock actual
            <input type="number" name="stockActual" min="0" required
                   value="${producto.stockActual < 0 ? '' : producto.stockActual}">
        </label>
        <label>Stock mínimo
            <input type="number" name="stockMinimo" min="0" required
                   value="${producto.stockMinimo < 0 ? '' : producto.stockMinimo}">
        </label>
        <label>Proveedor
            <select name="idProveedor" required>
                <option value="">-- Seleccione --</option>
                <c:forEach var="pr" items="${proveedores}">
                    <option value="${pr.idProveedor}" ${pr.idProveedor == producto.idProveedor ? 'selected' : ''}>
                        <c:out value="${pr.nombreEmpresa}"/>
                    </option>
                </c:forEach>
            </select>
        </label>

        <div class="botones">
            <button type="submit">Guardar</button>
            <a class="boton secundario" href="${pageContext.request.contextPath}/productos">Cancelar</a>
        </div>
    </form>
</main>
<%@ include file="/WEB-INF/jspf/pie.jspf" %>
</body>
</html>
