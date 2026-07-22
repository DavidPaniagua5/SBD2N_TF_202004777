-- Consultar trámites de menores de edad con los datos de la Carta del Padre
SELECT 
    t.id_tramite,
    p.nombre || ' ' || p.apellido AS menor_edad,
    p.fecha_nacimiento,
    c.nombre_tutor,
    c.cui_tutor
FROM TRAMITE t
JOIN PERSONA p ON t.PERSONA_cui = p.cui
JOIN CARTA_PADRE c ON t.CARTA_PADRE_id_carta = c.id_carta;