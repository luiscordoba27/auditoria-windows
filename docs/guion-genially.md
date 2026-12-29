# Guion de producción en Genially: Misión AuditLab Windows
**Formato:** Microlearning o Quiz, seis pantallas en español, interfaz original de laboratorio tecnológico azul oscuro y celeste, tamaño de letra legible. Ventanas emergentes con feedback por opción, navegación secuencial y reintentos.

El prototipo web HTML ya funciona de forma independiente; recrea estas pantallas en Genially para cumplir el taller específico. No se ha publicado externamente.

## Pantalla 1 — Predicción: ¿qué revisar primero?
Caso: se reportan problemas de acceso a un equipo.
- A. Historial de navegación de todas las personas. Feedback: no es la evidencia primaria; limita el alcance.
- B. Registro de Seguridad e intervalo de tiempo. Feedback: buena decisión; el registro contiene auditorías de acceso.
- C. Borrar los registros. Feedback: destruye evidencia; la auditoría debe ser de lectura.
Todos avanzan, sin puntuación.

## Pantalla 2 — Reto 1: identifica el evento
¿Qué ID registra inicios fallidos en Security?
- A. 4624. Error: registra inicios correctos.
- B. 4625. Correcto: registra fallos de inicio de sesión.
- C. Cualquier ID. Error: se perdería el foco de la consulta.
Solo B permite avanzar.

## Pantalla 3 — Reto 2: construye el filtro
¿Qué parámetros consultan fallos en las últimas 24 horas?
- A. LogName='System'; Id=4625; StartTime=(Get-Date).AddHours(-24). Error: registro incorrecto.
- B. LogName='Security'; Id=4624; StartTime=(Get-Date).AddHours(-24). Error: busca inicios correctos.
- C. LogName='Security'; Id=4625; StartTime=(Get-Date).AddHours(-24). Correcto: registro, ID y comienzo del intervalo adecuados.
Solo C permite avanzar.

## Pantalla 4 — Reto 3: contrasta resultados
Simulación: reloj de referencia 18/12/2026, 10:00.
| Fecha/hora | ID | RecordId |
|---|---:|---:|
| 16/12 15:30 | 4625 | 101 |
| 18/12 07:58 | 4624 | 102 |
| 18/12 08:11 | 4625 | 103 |
| 18/12 08:13 | 4625 | 104 |
| 18/12 08:19 | 4625 | 105 |
| 18/12 08:22 | 4624 | 106 |

¿Cuántos eventos 4625 coinciden con las últimas 24 h y cómo los verificas?
- A. Tres, cotejando horas y RecordId con el filtro equivalente del Visor. Correcto: 103, 104 y 105.
- B. Cuatro sin tener en cuenta el intervalo. Error: el 101 queda fuera del periodo.
- C. Seis. Error: hay también inicios correctos.
Solo A permite avanzar.

## Pantalla 5 — Caso final: interpreta el hallazgo
Tres 4625 en ocho minutos y después un 4624. No conoces la causa ni si pertenecen a la misma cuenta.
- A. Confirmar intrusión. Error: fallos de inicio pueden ser legítimos.
- B. Borrar registro y reiniciar. Error: elimina trazabilidad.
- C. Documentar patrón, revisar contexto autorizado y escalar si corresponde. Correcto: distinguir hallazgo de conclusión.
Solo C permite avanzar.

## Pantalla 6 — Evidencia
Mensaje: «¡Auditoría completada! Resolvió tres retos y un caso integrador. Toma una captura para Moodle: código AUDIT-GEN26».
Es un código gráfico formativo fijo. La versión web genera un código local alfanumérico distinto; ninguno certifica identidad. Botón volver al caso y botón regresar al portal.

## Producción e integración
En Genially, crear proyecto de seis páginas. Añadir interactividad por opciones: ventana de retroalimentación diferenciada por cada respuesta, cerrar/reintentar en errores, avanzar solo si es una respuesta válida. Evitar texto excesivo, animaciones innecesarias y audio indispensable. Publicar en modo visualización, copiar URL pública y pegarla en GENIALLY_PUBLIC_URL de index.html. Conservar el simulador web como alternativa. Validar todas las opciones en incógnito.
