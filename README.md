# Campus Pizza - Proyecto de base de datos MySQL

El propósito de este examen es diseñar una base de datos que permita gestionar eficientemente los productos, combos, pedidos y clientes de una pizzería. El sistema debe almacenar información sobre pizzas, panzarottis, otros productos no elaborados (bebidas, postres, etc.), adiciones y el menú disponible. Además, se deberán registrar los pedidos de los clientes, que pueden ser para consumir en el lugar o para recoger.


---

## ¿Qué hace esta base de datos?

Con esta base de datos puedes:

- Registrar productos: pizzas, panzarottis, bebidas, postres y combos.
- Guardar los ingredientes de cada producto elaborado.
- Crear combos que agrupan varios productos.
- Agregar adiciones (por ejemplo, extra queso) a los pedidos.
- Registrar pedidos para comer en el local o para recoger.
- Calcular totales y ver reportes de ventas.

---

## Tablas principales

| Tabla | Para qué sirve |
|-------|----------------|
| `categorias` | Clasifica los productos (Pizzas, Bebidas, etc.). |
| `ingredientes` | Guarda los ingredientes disponibles. |
| `productos` | Guarda todos los productos del menú. |
| `producto_ingredientes` | Relaciona productos con sus ingredientes. |
| `adiciones` | Guarda los extras que se pueden pedir. |
| `combo_items` | Indica qué productos forman parte de un combo. |
| `clientes` | Guarda la información de los clientes. |
| `pedidos` | Guarda cada pedido: cliente, tipo y fecha. |
| `pedido_items` | Guarda los productos incluidos en cada pedido. |
| `pedido_item_adiciones` | Guarda las adiciones de cada producto en el pedido. |

---

## Relaciones entre tablas

- Una **categoría** puede tener muchos **productos**.
- Un **producto** puede tener muchos **ingredientes**, y un ingrediente puede estar en varios productos.
- Un **producto** puede ser un **combo** e incluir otros productos.
- Un **cliente** puede hacer muchos **pedidos**.
- Un **pedido** puede tener varias **líneas de pedido**.
- Cada **línea de pedido** puede tener varias **adiciones**.


### Diagrama


![Diagrama](./img/Diagrama.png)

---

### Diagrama MySQL Workbench

![Diagrama](./img/Diagrama_MySQLWorkbench.png)

---

### Evidencia en Draw.io

![Evidencia - Diagrama](./img/evidencia.png)

---

## ¿Cómo ejecutar los archivos?

### 1. Tener MySQL instalado

Puedes usar MySQL Workbench.

### 2. Crear la base de datos y las tablas

Abre una terminal y ejecuta:

```bash
mysql -u root -p < schema.sql
```

Esto crea la base de datos `campus_pizza` y todas sus tablas.

### 3. Insertar los datos de prueba

```bash
mysql -u root -p < data.sql
```

Esto llena las tablas con datos de ejemplo.

### 4. Conectarte y probar

```bash
mysql -u root -p campus_pizza
```

Ya dentro puedes escribir consultas, por ejemplo:

```sql
SELECT * FROM categorias;
```

## Consultas del examen

A continuación se dan 20 consultas pedidas en el examen. Cada una tiene una pequeña explicación de lo que hace.

---

### 1. Productos más vendidos

Muestra los productos ordenados de mayor a menor según la cantidad total vendida.

```sql
SELECT p.nombre AS producto, c.nombre AS categoria, SUM(pi.cantidad) AS total_vendido
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
JOIN categorias c ON c.id = p.categoria_id
GROUP BY p.id, p.nombre, c.nombre
ORDER BY total_vendido DESC;
```

**Explicación:** Se une `pedido_items` con `productos` y `categorias` para saber el nombre y tipo de cada producto. `SUM(pi.cantidad)` suma las unidades vendidas y `ORDER BY` las ordena.

---

### 2. Total de ingresos generados por cada combo

Suma el dinero que ha generado cada combo.

```sql
SELECT p.nombre AS combo, SUM(pi.subtotal) AS ingresos_totales
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
WHERE p.es_combo = 1
GROUP BY p.id, p.nombre
ORDER BY ingresos_totales DESC;
```

**Explicación:** Se filtran solo los productos marcados como combo (`es_combo = 1`) y se suma el campo `subtotal` de cada línea.

---

### 3. Pedidos para recoger vs. comer en el lugar

Cuenta cuántos pedidos son de cada tipo.

```sql
SELECT tipo_consumo, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY tipo_consumo;
```

**Explicación:** `tipo_consumo` puede ser `local` o `recoger`. `COUNT(*)` cuenta cuántos hay de cada uno.

---

### 4. Adiciones más solicitadas

Muestra las adiciones más pedidas.

```sql
SELECT a.nombre, SUM(pia.cantidad) AS total_solicitada
FROM pedido_item_adiciones pia
JOIN adiciones a ON a.id = pia.adicion_id
GROUP BY a.id, a.nombre
ORDER BY total_solicitada DESC;
```

**Explicación:** Se une `pedido_item_adiciones` con `adiciones` para obtener los nombres y se suman las cantidades.

---

### 5. Cantidad total de productos vendidos por categoría

Agrupa las ventas según la categoría del producto.

```sql
SELECT c.nombre AS categoria, SUM(pi.cantidad) AS total_vendido
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
JOIN categorias c ON c.id = p.categoria_id
GROUP BY c.id, c.nombre
ORDER BY total_vendido DESC;
```

**Explicación:** Se agrupa por categoría y se suman las cantidades vendidas de todos los productos de esa categoría.

---

### 6. Promedio de pizzas pedidas por cliente

Calcula, en promedio, cuántas pizzas pide cada cliente.

```sql
SELECT AVG(total_pizzas) AS promedio_pizzas_por_cliente
FROM (
    SELECT c.id, SUM(pi.cantidad) AS total_pizzas
    FROM clientes c
    JOIN pedidos pe ON pe.cliente_id = c.id
    JOIN pedido_items pi ON pi.pedido_id = pe.id
    JOIN productos p ON p.id = pi.producto_id
    JOIN categorias ca ON ca.id = p.categoria_id
    WHERE ca.nombre = 'Pizzas'
    GROUP BY c.id
) sub;
```

**Explicación:** Primero se suman las pizzas que ha pedido cada cliente, y luego se calcula el promedio de esos totales.

---

### 7. Total de ventas por día de la semana

Muestra cuánto se ha vendido cada día de la semana.

```sql
SELECT 
    CASE DAYOFWEEK(fecha_pedido)
        WHEN 1 THEN 'Domingo' WHEN 2 THEN 'Lunes' WHEN 3 THEN 'Martes' WHEN 4 THEN 'Miércoles'
        WHEN 5 THEN 'Jueves' WHEN 6 THEN 'Viernes' WHEN 7 THEN 'Sábado'
    END AS dia,
    SUM(total) AS total_ventas
FROM pedidos
GROUP BY DAYOFWEEK(fecha_pedido), dia
ORDER BY DAYOFWEEK(fecha_pedido);
```

**Explicación:** `DAYOFWEEK` obtiene el día de la fecha. `CASE` convierte el número en nombre. Se suman los totales por día.

---

### 8. Cantidad de panzarottis vendidos con extra queso

Cuenta cuántos panzarottis se han pedido con la adición de extra queso.

```sql
SELECT SUM(pi.cantidad) AS panzarottis_con_extra_queso
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
JOIN categorias c ON c.id = p.categoria_id
JOIN pedido_item_adiciones pia ON pia.pedido_item_id = pi.id
JOIN adiciones a ON a.id = pia.adicion_id
WHERE c.nombre = 'Panzarottis' AND a.nombre = 'Extra queso';
```

**Explicación:** Se buscan líneas de pedido de la categoría Panzarottis que tengan la adición "Extra queso".

---

### 9. Pedidos que incluyen bebidas como parte de un combo

Encuentra los pedidos donde un combo incluye una bebida.

```sql
SELECT DISTINCT p.id AS pedido_id, p.fecha_pedido, p.tipo_consumo
FROM pedidos p
JOIN pedido_items pi ON pi.pedido_id = p.id
JOIN productos combo ON combo.id = pi.producto_id AND combo.es_combo = 1
JOIN combo_items ci ON ci.combo_producto_id = combo.id
JOIN productos beb ON beb.id = ci.item_producto_id
JOIN categorias c ON c.id = beb.categoria_id
WHERE c.nombre = 'Bebidas';
```

**Explicación:** Se revisa la composición de cada combo para ver si alguno contiene un producto de la categoría Bebidas.

---

### 10. Clientes con más de 5 pedidos en el último mes

Muestra los clientes que han hecho más de 5 pedidos recientemente.

```sql
SELECT c.id, c.nombre, COUNT(p.id) AS total_pedidos
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
WHERE p.fecha_pedido >= DATE_SUB(NOW(), INTERVAL 1 MONTH)
GROUP BY c.id, c.nombre
HAVING COUNT(p.id) > 5
ORDER BY total_pedidos DESC;
```

**Explicación:** `DATE_SUB(NOW(), INTERVAL 1 MONTH)` obtiene la fecha de hace un mes. `HAVING` filtra los clientes con más de 5 pedidos.

---

### 11. Ingresos por productos no elaborados

Suma el dinero generado por bebidas, postres y otros productos no elaborados.

```sql
SELECT SUM(pi.subtotal) AS ingresos_no_elaborados
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
WHERE p.es_elaborado = 0 AND p.es_combo = 0;
```

**Explicación:** `es_elaborado = 0` indica que no se cocina en el momento (bebidas, postres). `es_combo = 0` evita contar combos.

---

### 12. Promedio de adiciones por pedido

Calcula cuántas adiciones se piden en promedio por cada pedido.

```sql
SELECT 
    (SELECT COUNT(*) FROM pedido_item_adiciones) 
    / 
    (SELECT COUNT(*) FROM pedidos) AS promedio_adiciones_por_pedido;
```

**Explicación:** Se divide la cantidad total de adiciones entre la cantidad total de pedidos.

---

### 13. Total de combos vendidos en el último mes

Cuenta cuántos combos se vendieron en el último mes.

```sql
SELECT SUM(pi.cantidad) AS combos_vendidos
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id
JOIN pedidos pe ON pe.id = pi.pedido_id
WHERE p.es_combo = 1 AND pe.fecha_pedido >= DATE_SUB(NOW(), INTERVAL 1 MONTH);
```

**Explicación:** Se suman las cantidades de productos que son combos y cuyo pedido fue hecho hace menos de un mes.

---

### 14. Clientes que han pedido para recoger y para comer en el lugar

Muestra clientes que han usado ambos tipos de pedido.

```sql
SELECT c.id, c.nombre
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
GROUP BY c.id, c.nombre
HAVING COUNT(DISTINCT p.tipo_consumo) = 2;
```

**Explicación:** Si un cliente tiene pedidos `local` y `recoger`, `COUNT(DISTINCT p.tipo_consumo)` dará 2.

---

### 15. Total de productos personalizados con adiciones

Cuenta cuántos productos en pedidos llevaron al menos una adición.

```sql
SELECT COUNT(DISTINCT pi.id) AS productos_personalizados
FROM pedido_items pi
JOIN pedido_item_adiciones pia ON pia.pedido_item_id = pi.id;
```

**Explicación:** `DISTINCT` evita contar el mismo producto varias veces si tiene más de una adición.

---

### 16. Pedidos con más de 3 productos diferentes

Muestra los pedidos que incluyen más de 3 productos distintos.

```sql
SELECT p.id AS pedido_id, c.nombre AS cliente, COUNT(DISTINCT pi.producto_id) AS productos_diferentes
FROM pedidos p
JOIN pedido_items pi ON pi.pedido_id = p.id
JOIN clientes c ON c.id = p.cliente_id
GROUP BY p.id, c.nombre
HAVING COUNT(DISTINCT pi.producto_id) > 3;
```

**Explicación:** Se cuentan los `producto_id` distintos de cada pedido y se filtran los que son más de 3.

---

### 17. Promedio de ingresos por día

Calcula el promedio de ventas diarias.

```sql
SELECT AVG(total_dia) AS promedio_ingresos_diarios
FROM (
    SELECT DATE(fecha_pedido) AS dia, SUM(total) AS total_dia
    FROM pedidos
    GROUP BY DATE(fecha_pedido)
) sub;
```

**Explicación:** Primero se suma el total de cada día y luego se saca el promedio de esos días.

---

### 18. Clientes que pidieron pizzas con adiciones en más del 50% de sus pedidos

Muestra clientes donde más de la mitad de sus pedidos incluyeron una pizza con adiciones.

```sql
SELECT c.id, c.nombre
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
LEFT JOIN (
    SELECT DISTINCT pe.id AS pedido_id
    FROM pedidos pe
    JOIN pedido_items pi ON pi.pedido_id = pe.id
    JOIN productos pr ON pr.id = pi.producto_id
    JOIN categorias ca ON ca.id = pr.categoria_id
    JOIN pedido_item_adiciones pia ON pia.pedido_item_id = pi.id
    WHERE ca.nombre = 'Pizzas'
) pizza_ad ON pizza_ad.pedido_id = p.id
GROUP BY c.id, c.nombre
HAVING COUNT(pizza_ad.pedido_id) / COUNT(p.id) > 0.5;
```

**Explicación:** Se identifican los pedidos con pizza y adiciones, se comparan con el total de pedidos del cliente y se filtran los que superan el 50%.

---

### 19. Porcentaje de ventas de productos no elaborados

Calcula qué porcentaje del dinero total viene de productos no elaborados.

```sql
SELECT 
    (SUM(CASE WHEN p.es_elaborado = 0 AND p.es_combo = 0 THEN pi.subtotal ELSE 0 END)
     / (SELECT SUM(total) FROM pedidos)) * 100 AS porcentaje_no_elaborados
FROM pedido_items pi
JOIN productos p ON p.id = pi.producto_id;
```

**Explicación:** Se suma lo generado por productos no elaborados y se divide entre el total de ventas, multiplicando por 100 para obtener el porcentaje.

---

### 20. Día de la semana con más pedidos para recoger

Muestra el día en que más se pidieron pedidos para recoger.

```sql
SELECT 
    CASE DAYOFWEEK(fecha_pedido)
        WHEN 1 THEN 'Domingo' WHEN 2 THEN 'Lunes' WHEN 3 THEN 'Martes' WHEN 4 THEN 'Miércoles'
        WHEN 5 THEN 'Jueves' WHEN 6 THEN 'Viernes' WHEN 7 THEN 'Sábado'
    END AS dia,
    COUNT(*) AS pedidos_recoger
FROM pedidos
WHERE tipo_consumo = 'recoger'
GROUP BY DAYOFWEEK(fecha_pedido), dia
ORDER BY pedidos_recoger DESC
LIMIT 1;
```

**Explicación:** Se filtran los pedidos `recoger`, se cuentan por día de la semana y `LIMIT 1` devuelve el que tiene más.

---
## Archivos que entrega este proyecto

- `schema.sql`: crea la base de datos y todas las tablas con sus claves primarias y foráneas.
- `data.sql`: inserta datos de prueba y recalcula los totales de los pedidos.
- `README.md`: explicacion de examen y de las consultas realizadas.

---
 ## Autor

 Henry Morales