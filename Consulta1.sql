-- Consultar todas las licencias que posee un ciudadano por su CUI
SELECT 
    p.cui,
    p.nombre || ' ' || p.apellido AS titular,
    l.numero_licencia,
    tl.descripcion AS tipo_licencia,
    l.fecha_emision,
    l.fecha_vencimiento,
    l.estado
FROM LICENCIA l
JOIN PERSONA p ON l.PERSONA_cui = p.cui
JOIN TIPO_LICENCIA tl ON l.TIPO_LICENCIA_codigo_tipo = tl.codigo_tipo
WHERE p.cui = '1234567890101';