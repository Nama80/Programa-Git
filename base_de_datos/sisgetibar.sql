-- =====================================================================
-- SISGETIBAR - Sistema de Gestión de Tienda de Barrio
-- Script de creación de la base de datos db_sisgetibar (MySQL 8.0.16+)
-- Las restricciones CHECK solo se aplican desde MySQL 8.0.16.
-- Ejecutar completo en MySQL Workbench (rayo = Execute script).
-- =====================================================================
CREATE DATABASE IF NOT EXISTS db_sisgetibar
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_sisgetibar;

-- Para volver a ejecutar el script desde cero
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS detalle_venta;
DROP TABLE IF EXISTS venta;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS proveedor;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS rol;
SET FOREIGN_KEY_CHECKS = 1;

-- 3.1 rol ---------------------------------------------------------------
CREATE TABLE rol (
  id_rol      INT          NOT NULL AUTO_INCREMENT,
  nombre_rol  VARCHAR(50)  NOT NULL,
  descripcion TEXT         NULL,
  CONSTRAINT pk_rol PRIMARY KEY (id_rol),
  CONSTRAINT uq_rol_nombre UNIQUE (nombre_rol)
) ENGINE = InnoDB;

-- 3.2 usuario -----------------------------------------------------------
CREATE TABLE usuario (
  id_usuario       INT          NOT NULL AUTO_INCREMENT,
  nombres          VARCHAR(60)  NOT NULL,
  apellidos        VARCHAR(60)  NOT NULL,
  cedula           VARCHAR(12)  NOT NULL,
  fecha_nacimiento DATE         NOT NULL,
  correo           VARCHAR(100) NOT NULL,
  password         VARCHAR(255) NOT NULL,
  id_rol           INT          NOT NULL,
  CONSTRAINT pk_usuario PRIMARY KEY (id_usuario),
  CONSTRAINT uq_usuario_cedula UNIQUE (cedula),
  CONSTRAINT uq_usuario_correo UNIQUE (correo),
  CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol) REFERENCES rol (id_rol)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 3.3 proveedor ---------------------------------------------------------
CREATE TABLE proveedor (
  id_proveedor   INT          NOT NULL AUTO_INCREMENT,
  nombre_empresa VARCHAR(100) NOT NULL,
  contacto       VARCHAR(100) NULL,
  telefono       VARCHAR(15)  NOT NULL,
  direccion      TEXT         NULL,
  CONSTRAINT pk_proveedor PRIMARY KEY (id_proveedor)
) ENGINE = InnoDB;

-- 3.4 producto ----------------------------------------------------------
CREATE TABLE producto (
  id_producto     INT           NOT NULL AUTO_INCREMENT,
  codigo_barras   VARCHAR(50)   NOT NULL,
  nombre_producto VARCHAR(100)  NOT NULL,
  precio_compra   DECIMAL(10,2) NOT NULL,
  precio_venta    DECIMAL(10,2) NOT NULL,
  stock_actual    INT           NOT NULL,
  stock_minimo    INT           NOT NULL,
  id_proveedor    INT           NOT NULL,
  CONSTRAINT pk_producto PRIMARY KEY (id_producto),
  CONSTRAINT uq_producto_codigo UNIQUE (codigo_barras),
  CONSTRAINT ck_producto_pcompra CHECK (precio_compra > 0),
  CONSTRAINT ck_producto_pventa  CHECK (precio_venta > 0),
  CONSTRAINT ck_producto_stock   CHECK (stock_actual >= 0),
  CONSTRAINT ck_producto_stockmin CHECK (stock_minimo >= 0),
  CONSTRAINT fk_producto_proveedor FOREIGN KEY (id_proveedor)
    REFERENCES proveedor (id_proveedor)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 3.5 venta -------------------------------------------------------------
CREATE TABLE venta (
  id_venta    INT           NOT NULL AUTO_INCREMENT,
  fecha_hora  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  total_venta DECIMAL(10,2) NOT NULL,
  id_usuario  INT           NOT NULL,
  CONSTRAINT pk_venta PRIMARY KEY (id_venta),
  CONSTRAINT ck_venta_total CHECK (total_venta >= 0),
  CONSTRAINT fk_venta_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id_usuario)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 3.6 detalle_venta -----------------------------------------------------
CREATE TABLE detalle_venta (
  id_detalle_venta INT           NOT NULL AUTO_INCREMENT,
  id_venta         INT           NOT NULL,
  id_producto      INT           NOT NULL,
  cantidad         INT           NOT NULL,
  precio_unitario  DECIMAL(10,2) NOT NULL,
  subtotal         DECIMAL(10,2) NOT NULL,
  CONSTRAINT pk_detalle_venta PRIMARY KEY (id_detalle_venta),
  CONSTRAINT ck_detalle_cantidad CHECK (cantidad > 0),
  CONSTRAINT ck_detalle_precio   CHECK (precio_unitario > 0),
  CONSTRAINT ck_detalle_subtotal CHECK (subtotal >= 0),
  CONSTRAINT fk_detalle_venta FOREIGN KEY (id_venta)
    REFERENCES venta (id_venta)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
    REFERENCES producto (id_producto)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

-- =====================================================================
-- Datos de ejemplo (para probar el CRUD)
-- =====================================================================
INSERT INTO rol (nombre_rol, descripcion) VALUES
  ('Administrador', 'Acceso total al sistema'),
  ('Cajero',        'Registra ventas en caja'),
  ('Propietario',   'Consulta reportes e inventario');

INSERT INTO usuario (nombres, apellidos, cedula, fecha_nacimiento, correo, password, id_rol) VALUES
  ('Administrador', 'del Sistema', '1000000001', '1990-05-12', 'admin@sisgetibar.com', SHA2('Admin123', 256), 1),
  ('Carlos',        'Gómez Ruiz',    '1000000002', '1995-08-30', 'cajero@sisgetibar.com', SHA2('Cajero123', 256), 2);

INSERT INTO proveedor (nombre_empresa, contacto, telefono, direccion) VALUES
  ('Distribuciones El Sol',  'Marta Rojas',  '3001112233', 'Calle 10 # 20-30, Medellín'),
  ('Lácteos del Valle',      'Jorge Pérez',  '3104445566', 'Carrera 50 # 45-12, Medellín'),
  ('Aseo y Hogar SAS',       'Luisa Mejía',  '3157778899', 'Avenida 80 # 30-15, Medellín');

INSERT INTO producto (codigo_barras, nombre_producto, precio_compra, precio_venta, stock_actual, stock_minimo, id_proveedor) VALUES
  ('7701234500011', 'Arroz 500 g',          1800.00,  2300.00, 60, 10, 1),
  ('7701234500028', 'Aceite 1 L',           7500.00,  9200.00, 25,  5, 1),
  ('7701234500035', 'Leche entera 1 L',     3100.00,  3900.00, 40, 12, 2),
  ('7701234500042', 'Queso campesino 500 g',8200.00, 10500.00, 15,  4, 2),
  ('7701234500059', 'Jabón de loza',        2600.00,  3400.00, 30,  8, 3),
  ('7701234500066', 'Detergente 1 kg',      6900.00,  8800.00, 18,  6, 3);

INSERT INTO venta (total_venta, id_usuario) VALUES (11500.00, 2);
INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
  (1, 1, 2, 2300.00, 4600.00),
  (1, 3, 1, 3900.00, 3900.00),
  (1, 5, 1, 3400.00, 3400.00);
