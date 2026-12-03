--Rev.Calif 100
DECLARE

    -- Procedimiento local con validacion y condicionales (TIPO DE CUENTA)
    PROCEDURE ClasificarCuenta (

        -- Parametros que recibira el procedimiento.
        p_titular  IN VARCHAR2,
        p_deposito IN NUMBER

    )
    IS

        -- Variable local para almacenar el tipo de cuenta.
        v_tipo_cuenta VARCHAR2(40);

    BEGIN

        -- Validar que el deposito sea mayor a cero.
        IF p_deposito <= 0 THEN

            DBMS_OUTPUT.PUT_LINE(
                'Rechazado: ' || p_titular || ' - El deposito debe ser mayor a $0 pesos'
            );

        ELSE

            -- Primera condicion: 5,000 pesos o menos.
            IF p_deposito <= 5000 THEN

                v_tipo_cuenta := 'Cuenta de ahorro';

            -- Segunda condicion: mas de 5,000 y hasta 10,000 pesos.
            ELSIF p_deposito > 5000 AND p_deposito <= 10000 THEN

                v_tipo_cuenta := 'Cuenta de nomina';

            -- Tercera condicion: mayor a 10,000 pesos.
            ELSE

                v_tipo_cuenta := 'Cuenta empresarial / inversion';

            END IF;

            -- Mostrar resultado.
            DBMS_OUTPUT.PUT_LINE(
                'Titular: ' || p_titular ||
                ' | Deposito: $' || p_deposito || ' MXN' ||
                ' | Tipo: ' || v_tipo_cuenta
            );

        END IF;

    END ClasificarCuenta;

BEGIN

    -- Ejecutar las pruebas con distintos rangos de deposito.
    ClasificarCuenta('Carlos', 3500);
    ClasificarCuenta('Maria', 5000);
    ClasificarCuenta('Pedro', 7800);
    ClasificarCuenta('Ana', 15000);
    ClasificarCuenta('Luis', -200);

END;
/