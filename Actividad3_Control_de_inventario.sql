--Revisado Calif.100

DECLARE

    -- Procedimiento local con validacion y condicionales (CONTROL DE INVENTARIO)
    PROCEDURE RegistrarProducto (

        -- Parametros que recibira el procedimiento.
        p_nombre     IN VARCHAR2,
        p_precio     IN NUMBER,
        p_existencia IN NUMBER

    )
    IS

        -- Variable local para almacenar el estado del producto.
     
        v_estado VARCHAR2(30);

    BEGIN

        -- Validar que el precio no sea negativo.
        IF p_precio < 0 THEN

            -- Rechazar registro.
            DBMS_OUTPUT.PUT_LINE(
                'Rechazado: ' || p_nombre || ' tiene precio negativo (' || p_precio || ')'
            );

        ELSE

            -- Evaluar existencia igual a cero.
            IF p_existencia = 0 THEN

                v_estado := 'Agotado';

            -- Evaluar existencia de 1 a 10.
            ELSIF p_existencia >= 1 AND p_existencia <= 10 THEN

                v_estado := 'Stock bajo';

            -- Evaluar existencia mayor a 10.
            ELSE

                v_estado := 'Disponible';

            END IF;

            -- Mostrar resultado del registro evaluado.
            DBMS_OUTPUT.PUT_LINE(
                p_nombre || ' | Precio: ' || p_precio || ' | Existencia: ' || p_existencia || ' | Estado: ' || v_estado
            );

        END IF;

    END RegistrarProducto;

BEGIN

    -- Ejecutar las pruebas de control de inventario.
    RegistrarProducto('Teclado', 450, 0);
    RegistrarProducto('Mouse', 250, 5);
    RegistrarProducto('Monitor', 3200, 18);
    RegistrarProducto('Cable HDMI', -150, 10);

END;
/