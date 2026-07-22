-- Verifica que el trámitetiene aprobadas las 3 pruebas necesarias
SELECT 
    t.id_tramite,
    p.nombre || ' ' || p.apellido AS solicitante,
    t.tipo_trmite,
    COUNT(CASE WHEN e.resultado = 'APROBADO' THEN 1 END) AS examenes_aprobados,
    CASE 
        WHEN COUNT(CASE WHEN e.resultado = 'APROBADO' THEN 1 END) = 3 THEN 'LISTO PARA EMISIÓN'
        ELSE 'EN PROCESO / REPROBADO'
    END AS estado_tramite
FROM TRAMITE t
JOIN PERSONA p ON t.PERSONA_cui = p.cui
JOIN EVALUACION e ON e.TRAMITE_id_tramite = t.id_tramite
WHERE t.id_tramite = 101
GROUP BY t.id_tramite, p.nombre, p.apellido, t.tipo_trmite;