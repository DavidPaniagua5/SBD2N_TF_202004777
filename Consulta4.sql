-- Total de ingresos recaudados por Tipo de Licencia
SELECT 
    tl.codigo_tipo,
    tl.descripcion,
    COUNT(pr.id_pago) AS total_pagos_realizados,
    SUM(pr.monto_pagado) AS total_recaudado
FROM PAGO_RENOVACION pr
JOIN LICENCIA l ON pr.LICENCIA_numero_licencia = l.numero_licencia
JOIN TIPO_LICENCIA tl ON l.TIPO_LICENCIA_codigo_tipo = tl.codigo_tipo
GROUP BY tl.codigo_tipo, tl.descripcion
ORDER BY total_recaudado DESC;