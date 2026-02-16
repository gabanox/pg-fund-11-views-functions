#!/bin/bash
# Validacion - Lab 11: Vistas y Funciones

PASS=0
FAIL=0
TOTAL=5

DB="lab_views_funcs"
PSQL="psql -U postgres -h localhost -d $DB -t -A"

echo "==========================================="
echo " Lab 11: Vistas y Funciones - Validacion"
echo "==========================================="
echo ""

SQL_FILE="src/views_functions.sql"

if [ ! -f "$SQL_FILE" ]; then
    echo "ERROR: No se encuentra $SQL_FILE"
    exit 1
fi

# Ejecutar el archivo SQL para crear vistas y funciones
$PSQL -f "$SQL_FILE" > /dev/null 2>&1

# -------------------------------------------
# Ejercicio 1: Vista resumen_productos
# -------------------------------------------
echo -n "Ejercicio 1 - Vista resumen_productos: "
VIEW_EXISTS=$(echo "SELECT COUNT(*) FROM information_schema.views WHERE table_name = 'resumen_productos';" | $PSQL 2>/dev/null)

if [ "$VIEW_EXISTS" = "1" ]; then
    # Verificar que la vista tiene las columnas esperadas
    COLS=$(echo "SELECT column_name FROM information_schema.columns WHERE table_name = 'resumen_productos' ORDER BY ordinal_position;" | $PSQL 2>/dev/null)
    ROW_COUNT=$(echo "SELECT COUNT(*) FROM resumen_productos;" | $PSQL 2>/dev/null)
    if [ "$ROW_COUNT" -gt "0" ] 2>/dev/null; then
        echo "PASS (Vista creada con $ROW_COUNT filas)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (Vista existe pero no retorna datos)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (No se encontro la vista resumen_productos)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 2: Vista ventas_mensuales
# -------------------------------------------
echo -n "Ejercicio 2 - Vista ventas_mensuales: "
VIEW_EXISTS=$(echo "SELECT COUNT(*) FROM information_schema.views WHERE table_name = 'ventas_mensuales';" | $PSQL 2>/dev/null)

if [ "$VIEW_EXISTS" = "1" ]; then
    ROW_COUNT=$(echo "SELECT COUNT(*) FROM ventas_mensuales;" | $PSQL 2>/dev/null)
    if [ "$ROW_COUNT" -gt "0" ] 2>/dev/null; then
        echo "PASS (Vista creada con $ROW_COUNT meses de datos)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (Vista existe pero no retorna datos)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (No se encontro la vista ventas_mensuales)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 3: Funcion calcular_descuento
# -------------------------------------------
echo -n "Ejercicio 3 - Funcion calcular_descuento: "
FUNC_EXISTS=$(echo "SELECT COUNT(*) FROM information_schema.routines WHERE routine_name = 'calcular_descuento';" | $PSQL 2>/dev/null)

if [ "$FUNC_EXISTS" -ge "1" ] 2>/dev/null; then
    # Probar la funcion: 1000 con 10% descuento = 900
    RESULT=$(echo "SELECT calcular_descuento(1000.00, 10.00);" | $PSQL 2>/dev/null)
    if [ "$RESULT" = "900.00" ]; then
        echo "PASS (calcular_descuento(1000, 10) = 900.00)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (calcular_descuento(1000, 10) deberia retornar 900.00, obtuvo: $RESULT)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (No se encontro la funcion calcular_descuento)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 4: Funcion productos_bajo_stock
# -------------------------------------------
echo -n "Ejercicio 4 - Funcion productos_bajo_stock: "
FUNC_EXISTS=$(echo "SELECT COUNT(*) FROM information_schema.routines WHERE routine_name = 'productos_bajo_stock';" | $PSQL 2>/dev/null)

if [ "$FUNC_EXISTS" -ge "1" ] 2>/dev/null; then
    # Probar con limite 10 (deberia retornar algunos productos)
    ROW_COUNT=$(echo "SELECT COUNT(*) FROM productos_bajo_stock(10);" | $PSQL 2>/dev/null)
    if [ "$ROW_COUNT" -gt "0" ] 2>/dev/null; then
        echo "PASS (productos_bajo_stock(10) retorna $ROW_COUNT productos)"
        PASS=$((PASS + 1))
    else
        echo "FAIL (productos_bajo_stock(10) deberia retornar productos con stock <= 10)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (No se encontro la funcion productos_bajo_stock)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Ejercicio 5: Funcion registrar_venta
# -------------------------------------------
echo -n "Ejercicio 5 - Funcion registrar_venta: "
FUNC_EXISTS=$(echo "SELECT COUNT(*) FROM information_schema.routines WHERE routine_name = 'registrar_venta';" | $PSQL 2>/dev/null)

if [ "$FUNC_EXISTS" -ge "1" ] 2>/dev/null; then
    # Obtener stock actual del producto 1
    STOCK_ANTES=$(echo "SELECT stock FROM productos WHERE id = 1;" | $PSQL 2>/dev/null)

    # Registrar una venta
    VENTA_ID=$(echo "SELECT registrar_venta(1, 1);" | $PSQL 2>/dev/null)

    if [ -n "$VENTA_ID" ] && [ "$VENTA_ID" -gt "0" ] 2>/dev/null; then
        # Verificar que el stock se actualizo
        STOCK_DESPUES=$(echo "SELECT stock FROM productos WHERE id = 1;" | $PSQL 2>/dev/null)
        EXPECTED=$((STOCK_ANTES - 1))
        if [ "$STOCK_DESPUES" = "$EXPECTED" ]; then
            echo "PASS (Venta registrada ID=$VENTA_ID, stock actualizado $STOCK_ANTES -> $STOCK_DESPUES)"
            PASS=$((PASS + 1))
        else
            echo "FAIL (Venta creada pero stock no se actualizo correctamente)"
            FAIL=$((FAIL + 1))
        fi
    else
        echo "FAIL (La funcion no retorno un ID de venta valido)"
        FAIL=$((FAIL + 1))
    fi
else
    echo "FAIL (No se encontro la funcion registrar_venta)"
    FAIL=$((FAIL + 1))
fi

# -------------------------------------------
# Resumen
# -------------------------------------------
echo ""
echo "==========================================="
echo " Resultado: $PASS/$TOTAL ejercicios correctos"
echo "==========================================="

if [ $PASS -eq $TOTAL ]; then
    echo " *** LABORATORIO COMPLETADO ***"
    exit 0
else
    echo " Revisa los ejercicios marcados como FAIL"
    exit 1
fi
