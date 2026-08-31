-- Campus Pizza


DROP DATABASE IF EXISTS campus_pizza;
CREATE DATABASE campus_pizza
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE campus_pizza;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Categorías de productos (Pizzas, Panzarottis, Bebidas, Postres, Combos, Otros)
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

-- Ingredientes disponibles para productos elaborados
CREATE TABLE ingredientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

-- Productos: pizzas, panzarottis, bebidas, postres, combos, etc.
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_id INT NOT NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    es_elaborado TINYINT(1) NOT NULL DEFAULT 0,
    es_combo TINYINT(1) NOT NULL DEFAULT 0,
    descripcion VARCHAR(255),
    disponible TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
) ENGINE=InnoDB;

-- Ingredientes que componen cada producto elaborado (N:M)
CREATE TABLE producto_ingredientes (
    producto_id INT NOT NULL,
    ingrediente_id INT NOT NULL,
    cantidad DECIMAL(6,2) DEFAULT 1,
    PRIMARY KEY (producto_id, ingrediente_id),
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE,
    FOREIGN KEY (ingrediente_id) REFERENCES ingredientes(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Adiciones / extras que se pueden agregar a un producto dentro de un pedido
CREATE TABLE adiciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

-- Composición de cada combo (un producto con es_combo=1 incluye otros productos)
CREATE TABLE combo_items (
    combo_producto_id INT NOT NULL,
    item_producto_id INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    PRIMARY KEY (combo_producto_id, item_producto_id),
    FOREIGN KEY (combo_producto_id) REFERENCES productos(id) ON DELETE CASCADE,
    FOREIGN KEY (item_producto_id) REFERENCES productos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Clientes registrados
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100)
) ENGINE=InnoDB;

-- Pedidos (consumo en el local o para recoger)
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    tipo_consumo ENUM('local', 'recoger') NOT NULL,
    fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
) ENGINE=InnoDB;

-- Líneas de detalle de cada pedido
CREATE TABLE pedido_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id)
) ENGINE=InnoDB;

-- Adiciones aplicadas a cada línea de pedido (personalización)
CREATE TABLE pedido_item_adiciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_item_id INT NOT NULL,
    adicion_id INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_item_id) REFERENCES pedido_items(id) ON DELETE CASCADE,
    FOREIGN KEY (adicion_id) REFERENCES adiciones(id)
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS = 1;
