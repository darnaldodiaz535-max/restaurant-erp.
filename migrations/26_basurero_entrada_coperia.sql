-- Reubica la tarea de limpieza profunda "Basurero entrada" desde Cocina a Copería.
-- Actualiza solo la plantilla; los registros de semanas anteriores se conservan.

UPDATE APP_CHECKIN_PLANTILLA
SET AREA = 'COPERIA', POSICION = 28
WHERE CODIGO_REFERENCIA = 'KALI_LPS_11'
  AND AREA = 'COCINA';

COMMIT;

SELECT CODIGO_REFERENCIA, AREA, TAREA, FRECUENCIA, POSICION, ACTIVA
FROM APP_CHECKIN_PLANTILLA
WHERE CODIGO_REFERENCIA = 'KALI_LPS_11';
