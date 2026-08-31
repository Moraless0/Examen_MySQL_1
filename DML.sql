-- Campus Pizza - Datos de prueba
USE campus_pizza;

SET FOREIGN_KEY_CHECKS = 0;
SET NAMES utf8mb4;

-- Categorías
INSERT INTO categorias (id, nombre, descripcion) VALUES
(1, 'Pizzas', 'Pizzas elaboradas al horno'),
(2, 'Panzarottis', 'Panzarottis rellenos y fritos/horneados'),
(3, 'Bebidas', 'Bebidas no elaboradas'),
(4, 'Postres', 'Postres y dulces'),
(5, 'Combos', 'Combinaciones de productos con precio especial'),
(6, 'Otros', 'Otros productos elaborados o acompañamientos');

-- Ingredientes
INSERT INTO ingredientes (id, nombre, descripcion) VALUES
(1, 'Salsa de tomate', 'Salsa base de tomate'),
(2, 'Queso mozzarella', 'Queso mozzarella rallado'),
(3, 'Pepperoni', 'Rodajas de pepperoni'),
(4, 'Jamón', 'Jamón cocido'),
(5, 'Piña', 'Trozos de piña'),
(6, 'Champiñones', 'Champiñones laminados'),
(7, 'Masa de pizza', 'Masa para pizza'),
(8, 'Masa de panzarotti', 'Masa para panzarotti'),
(9, 'Orégano', 'Orégano seco'),
(10, 'Ajo', 'Ajo fresco');

-- Productos
INSERT INTO productos (id, nombre, categoria_id, precio_base, es_elaborado, es_combo, descripcion, disponible) VALUES
(1, 'Pizza Hawaiana', 1, 8.50, 1, 0, 'Pizza con salsa, queso, jamón y piña', 1),
(2, 'Pizza Pepperoni', 1, 9.00, 1, 0, 'Pizza con salsa, queso y pepperoni', 1),
(3, 'Pizza Margarita', 1, 7.50, 1, 0, 'Pizza con salsa y queso mozzarella', 1),
(4, 'Panzarotti de Queso', 2, 6.00, 1, 0, 'Panzarotti relleno de queso mozzarella', 1),
(5, 'Panzarotti Jamón y Queso', 2, 6.50, 1, 0, 'Panzarotti con jamón y queso', 1),
(6, 'Coca-Cola 1.5L', 3, 2.50, 0, 0, 'Gaseosa de 1.5 litros', 1),
(7, 'Agua mineral 500ml', 3, 1.00, 0, 0, 'Agua sin gas de 500 ml', 1),
(8, 'Tiramisú', 4, 4.00, 0, 0, 'Postre italiano', 1),
(9, 'Combo Familiar', 5, 22.00, 0, 1, '2 pizzas medianas + bebida', 1),
(10, 'Combo Personal', 5, 12.00, 0, 1, '1 pizza + bebida', 1),
(11, 'Palitos de ajo', 6, 3.50, 1, 0, 'Palitos de masa con ajo', 1);

-- Ingredientes por producto
INSERT INTO producto_ingredientes (producto_id, ingrediente_id, cantidad) VALUES
(1, 1, 1), (1, 2, 1), (1, 4, 1), (1, 5, 1),
(2, 1, 1), (2, 2, 1), (2, 3, 1),
(3, 1, 1), (3, 2, 1),
(4, 8, 1), (4, 2, 1),
(5, 8, 1), (5, 2, 1), (5, 4, 1),
(11, 7, 1), (11, 10, 0.5);

-- Adiciones disponibles
INSERT INTO adiciones (id, nombre, precio) VALUES
(1, 'Extra queso', 1.00),
(2, 'Extra salsa', 0.50),
(3, 'Extra pepperoni', 1.50),
(4, 'Champiñones extra', 1.00);

-- Composición de combos
INSERT INTO combo_items (combo_producto_id, item_producto_id, cantidad) VALUES
(9, 1, 1),  -- Combo Familiar: Pizza Hawaiana
(9, 2, 1),  -- Combo Familiar: Pizza Pepperoni
(9, 6, 1),  -- Combo Familiar: Coca-Cola
(10, 3, 1), -- Combo Personal: Pizza Margarita
(10, 7, 1); -- Combo Personal: Agua

-- Clientes
INSERT INTO clientes (id, nombre, telefono, email) VALUES
(1, 'Ana López', '555-1001', 'ana@example.com'),
(2, 'Carlos Ruiz', '555-1002', 'carlos@example.com'),
(3, 'María García', '555-1003', 'maria@example.com'),
(4, 'José Martínez', '555-1004', 'jose@example.com'),
(5, 'Laura Fernández', '555-1005', 'laura@example.com');

-- Pedidos (distribuidos entre el último mes y meses anteriores)
INSERT INTO pedidos (id, cliente_id, tipo_consumo, fecha_pedido, total) VALUES
(1, 1, 'recoger', DATE_SUB(NOW(), INTERVAL 2 DAY), 0),
(2, 2, 'local', DATE_SUB(NOW(), INTERVAL 5 DAY), 0),
(3, 1, 'local', DATE_SUB(NOW(), INTERVAL 8 DAY), 0),
(4, 3, 'recoger', DATE_SUB(NOW(), INTERVAL 12 DAY), 0),
(5, 2, 'recoger', DATE_SUB(NOW(), INTERVAL 15 DAY), 0),
(6, 4, 'local', DATE_SUB(NOW(), INTERVAL 18 DAY), 0),
(7, 5, 'recoger', DATE_SUB(NOW(), INTERVAL 22 DAY), 0),
(8, 1, 'recoger', DATE_SUB(NOW(), INTERVAL 25 DAY), 0),
(9, 3, 'local', DATE_SUB(NOW(), INTERVAL 28 DAY), 0),
(10, 2, 'recoger', DATE_SUB(NOW(), INTERVAL 35 DAY), 0),
(11, 4, 'local', DATE_SUB(NOW(), INTERVAL 45 DAY), 0),
(12, 5, 'recoger', DATE_SUB(NOW(), INTERVAL 60 DAY), 0),
(13, 1, 'local', DATE_SUB(NOW(), INTERVAL 1 DAY), 0),
(14, 1, 'recoger', DATE_SUB(NOW(), INTERVAL 3 DAY), 0),
(15, 1, 'local', DATE_SUB(NOW(), INTERVAL 6 DAY), 0),
(16, 1, 'recoger', DATE_SUB(NOW(), INTERVAL 10 DAY), 0),
(17, 1, 'local', DATE_SUB(NOW(), INTERVAL 14 DAY), 0),
(18, 1, 'recoger', DATE_SUB(NOW(), INTERVAL 20 DAY), 0);

-- Líneas de pedido
INSERT INTO pedido_items (id, pedido_id, producto_id, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 9, 1, 22.00, 22.00),
(2, 1, 8, 1, 4.00, 4.00),
(3, 2, 1, 1, 8.50, 8.50),
(4, 3, 2, 1, 9.00, 9.00),
(5, 3, 6, 1, 2.50, 2.50),
(6, 4, 4, 2, 6.00, 12.00),
(7, 5, 10, 1, 12.00, 12.00),
(8, 5, 5, 1, 6.50, 6.50),
(9, 6, 3, 1, 7.50, 7.50),
(10, 6, 7, 1, 1.00, 1.00),
(11, 7, 2, 1, 9.00, 9.00),
(12, 7, 6, 1, 2.50, 2.50),
(13, 8, 9, 1, 22.00, 22.00),
(14, 8, 1, 1, 8.50, 8.50),
(15, 9, 5, 1, 6.50, 6.50),
(16, 9, 7, 1, 1.00, 1.00),
(17, 10, 1, 1, 8.50, 8.50),
(18, 11, 4, 1, 6.00, 6.00),
(19, 11, 6, 1, 2.50, 2.50),
(20, 12, 10, 1, 12.00, 12.00),
(21, 13, 2, 1, 9.00, 9.00),
(22, 13, 6, 1, 2.50, 2.50),
(23, 14, 3, 2, 7.50, 15.00),
(24, 14, 8, 1, 4.00, 4.00),
(25, 15, 1, 1, 8.50, 8.50),
(26, 15, 4, 1, 6.00, 6.00),
(27, 15, 7, 1, 1.00, 1.00),
(28, 16, 9, 1, 22.00, 22.00),
(29, 16, 6, 1, 2.50, 2.50),
(30, 17, 5, 1, 6.50, 6.50),
(31, 17, 2, 1, 9.00, 9.00),
(32, 18, 3, 1, 7.50, 7.50),
(33, 18, 6, 1, 2.50, 2.50),
(34, 18, 8, 1, 4.00, 4.00);

-- Adiciones aplicadas a cada línea de pedido
INSERT INTO pedido_item_adiciones (id, pedido_item_id, adicion_id, cantidad, precio_unitario) VALUES
(1, 3, 1, 1, 1.00),   -- pedido 2: Pizza Hawaiana + Extra queso
(2, 4, 3, 1, 1.50),   -- pedido 3: Pizza Pepperoni + Extra pepperoni
(3, 6, 1, 2, 1.00),   -- pedido 4: 2 Panzarottis de Queso + Extra queso (2)
(4, 8, 1, 1, 1.00),   -- pedido 5: Panzarotti J y Q + Extra queso
(5, 11, 2, 1, 0.50),  -- pedido 7: Pizza Pepperoni + Extra salsa
(6, 15, 4, 1, 1.00),  -- pedido 9: Panzarotti J y Q + Champiñones extra
(7, 18, 1, 1, 1.00),  -- pedido 11: Panzarotti de Queso + Extra queso
(8, 21, 3, 1, 1.50),  -- pedido 13: Pizza Pepperoni + Extra pepperoni
(9, 23, 1, 2, 1.00),  -- pedido 14: 2 Pizzas Margarita + Extra queso (2)
(10, 25, 2, 1, 0.50), -- pedido 15: Pizza Hawaiana + Extra salsa
(11, 26, 1, 1, 1.00), -- pedido 15: Panzarotti de Queso + Extra queso
(12, 30, 4, 1, 1.00); -- pedido 17: Panzarotti J y Q + Champiñones extra

-- Recalcular el total de cada pedido (subtotal de productos + adiciones)
UPDATE pedidos o
SET total = (
    SELECT COALESCE(SUM(pi.subtotal), 0)
    FROM pedido_items pi
    WHERE pi.pedido_id = o.id
) + (
    SELECT COALESCE(SUM(pia.cantidad * pia.precio_unitario), 0)
    FROM pedido_items pi
    JOIN pedido_item_adiciones pia ON pia.pedido_item_id = pi.id
    WHERE pi.pedido_id = o.id
);

SET FOREIGN_KEY_CHECKS = 1;
