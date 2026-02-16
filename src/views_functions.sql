-- Lab 11: Vistas y Funciones
-- Conectate a la base de datos: \c lab_views_funcs
-- Completa cada ejercicio reemplazando los comentarios con tu codigo SQL

-- =============================================================================
-- EJERCICIO 1: Vista resumen_productos
-- Crea una vista llamada 'resumen_productos' que muestre:
--   nombre, categoria, precio, margen (precio - costo), stock
-- Solo incluye productos activos (activo = true).
-- =============================================================================

-- Escribe tu codigo aqui:


-- =============================================================================
-- EJERCICIO 2: Vista ventas_mensuales
-- Crea una vista llamada 'ventas_mensuales' que muestre:
--   mes (extraido de fecha como numero), anio, total_ventas (suma de
--   cantidad * precio del producto), cantidad_vendida (suma de cantidades)
-- Agrupa por mes y anio. Ordena por anio y mes.
-- Hint: Haz JOIN con la tabla productos para obtener el precio.
-- =============================================================================

-- Escribe tu codigo aqui:


-- =============================================================================
-- EJERCICIO 3: Funcion calcular_descuento
-- Crea una funcion llamada 'calcular_descuento' que reciba:
--   - precio DECIMAL(10,2)
--   - porcentaje DECIMAL(5,2)
-- Y retorne el precio con el descuento aplicado (precio - precio * porcentaje / 100).
-- Tipo de retorno: DECIMAL(10,2)
-- =============================================================================

-- Escribe tu codigo aqui:


-- =============================================================================
-- EJERCICIO 4: Funcion productos_bajo_stock
-- Crea una funcion llamada 'productos_bajo_stock' que reciba:
--   - limite INT (cantidad minima de stock)
-- Y retorne una tabla con: id, nombre, categoria, stock
-- de los productos cuyo stock sea menor o igual al limite dado.
-- Usa RETURNS TABLE.
-- =============================================================================

-- Escribe tu codigo aqui:


-- =============================================================================
-- EJERCICIO 5: Funcion registrar_venta
-- Crea una funcion llamada 'registrar_venta' que reciba:
--   - p_producto_id INT
--   - p_cantidad INT
-- La funcion debe:
--   1. Verificar que el producto exista y este activo
--   2. Verificar que haya suficiente stock
--   3. Insertar la venta en la tabla ventas (fecha = CURRENT_DATE, descuento = 0)
--   4. Actualizar el stock del producto (restar la cantidad vendida)
--   5. Retornar el ID de la nueva venta
-- Si el producto no existe o no hay stock suficiente, lanzar una excepcion con RAISE EXCEPTION.
-- Tipo de retorno: INT
-- =============================================================================

-- Escribe tu codigo aqui:

