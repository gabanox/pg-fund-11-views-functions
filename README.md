# Vistas y Funciones

## Descripcion
Crea vistas para simplificar consultas y funciones PL/pgSQL para logica reutilizable.

## Instrucciones

### Conexion a PostgreSQL
```bash
psql -U postgres -h localhost -d lab_views_funcs
# Password: postgres
```

### Ejercicios

Abre el archivo `src/views_functions.sql` y completa los 5 ejercicios:

1. **Vista resumen_productos**: Crea una vista que muestre nombre, categoria, precio, margen de ganancia (precio - costo) y stock de los productos activos.
2. **Vista ventas_mensuales**: Crea una vista que agrupe las ventas por mes y anio, mostrando totales y cantidades vendidas.
3. **Funcion calcular_descuento**: Crea una funcion que reciba un precio y un porcentaje de descuento, y retorne el precio final.
4. **Funcion productos_bajo_stock**: Crea una funcion que retorne una tabla con los productos cuyo stock es menor o igual a un limite dado.
5. **Funcion registrar_venta**: Crea una funcion completa que registre una venta, valide stock disponible, y actualice el inventario automaticamente.

### Datos disponibles

- **productos**: 25 productos en 9 categorias (Computadoras, Monitores, Perifericos, Audio, Almacenamiento, Componentes, Mobiliario, Accesorios, Redes, Energia)
- **ventas**: 100 registros distribuidos a lo largo de 2024

### Conceptos clave

- **Vista (VIEW)**: Consulta almacenada que se comporta como una tabla virtual
- **Funcion (FUNCTION)**: Bloque de codigo PL/pgSQL reutilizable que puede recibir parametros y retornar valores
- **RETURNS TABLE**: Permite que una funcion retorne multiples filas como una tabla
- **RAISE EXCEPTION**: Lanza un error controlado cuando una condicion no se cumple
- **PL/pgSQL**: Lenguaje procedural de PostgreSQL para escribir funciones con logica de control (IF, LOOP, etc.)

## Validacion
```bash
./validate.sh
```
