--Rev.Calif 100
DECLARE

    -- Procedimiento local con IF, ELSIF Y ELSE (SISTEMA DE BECAS)
    PROCEDURE DeterminarBeca (

        -- Parametros que recibira el procedimiento.
        p_nombre       IN VARCHAR2,
        p_calificacion IN NUMBER

    )
    IS

        -- Variable local para almacenar el tipo de beca.
        v_beca VARCHAR2(30);

    BEGIN

        -- Primera condicion: calificacion de 95 a 100.
        IF p_calificacion >= 95 THEN

            v_beca := 'Beca completa';

        -- Segunda condicion: calificacion de 90 a 94.99.
        ELSIF p_calificacion >= 90 THEN

            v_beca := 'Media beca';

        -- Tercera condicion: menor a 90.
        ELSE

            v_beca := 'Sin beca';

        END IF;

        -- Mostrar resultado.
        DBMS_OUTPUT.PUT_LINE(
            p_nombre || ' - Calificacion: ' || p_calificacion || ' - ' || v_beca
        );

    END DeterminarBeca;

BEGIN

    -- Ejecutar las pruebas de becas.
    DeterminarBeca('Carlos', 98);
    DeterminarBeca('Maria', 92.5);
    DeterminarBeca('Pedro', 85);

END;
/