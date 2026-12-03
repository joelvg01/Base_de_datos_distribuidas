
DECLARE

    --Rev.Calif 100
    -- Procedimiento local con IF, ELSIF Y ELSE (CLASIFICACION POR EDAD)
    PROCEDURE ClasificarEdad (

        -- Parametros que recibira el procedimiento.
        p_nombre IN VARCHAR2,
        p_edad   IN NUMBER

    )
    IS

        -- Variable local para almacenar la clasificacion.
        v_clasificacion VARCHAR2(30);

    BEGIN

        -- Primera condicion: menor de 18.
        IF p_edad < 18 THEN

            v_clasificacion := 'Menor de edad';

        -- Segunda condicion: entre 18 y 59.
        ELSIF p_edad >= 18 AND p_edad <= 59 THEN

            v_clasificacion := 'Adulto';

        -- Tercera condicion: 60 o mas.
        ELSE

            v_clasificacion := 'Adulto mayor';

        END IF;

        -- Mostrar resultado.
        DBMS_OUTPUT.PUT_LINE(
            p_nombre || ' - ' || p_edad || ' anos - ' || v_clasificacion
        );

    END ClasificarEdad;

BEGIN

    -- Ejecutar las pruebas de clasificacion.
    ClasificarEdad('Carlos', 15);
    ClasificarEdad('Maria', 25);
    ClasificarEdad('Pedro', 60);

END;
/