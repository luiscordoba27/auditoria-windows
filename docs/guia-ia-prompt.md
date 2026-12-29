# Diseño instruccional y registro de uso de IA
**Proyecto:** AuditLab Windows | Auditoría básica de sistemas Windows utilizando PowerShell y el Visor de eventos  
**Autor/equipo:** Luis Córdoba (añadir integrantes si corresponde)  
**Asignatura:** Diseño de Recursos Multimedia en Entornos Virtuales · Posgrado TIC  
**Público:** estudiantes de administración de redes y sistemas, técnicos de soporte y personal TIC con conocimientos básicos de Windows.  
**Duración:** 25 minutos (inicio 5, desarrollo 8, cierre 12).  
**Síntesis:** aprender a obtener e interpretar evidencias de inicios de sesión con el Visor de eventos y PowerShell, utilizando un caso simulado y un procedimiento de lectura responsable.

## Objetivo y evidencias
Identificar los registros de Windows, consultar eventos de inicio de sesión fallidos mediante Get-WinEvent y contrastar los resultados con el Visor de eventos, interpretando patrones con prudencia y resolviendo tres retos y un caso final correctamente.

| Momento | Medio y actividad | Evidencia |
|---|---|---|
| Inicio | Predicción y cápsula audiovisual de 3:35. | Reconocer el registro, los IDs y el alcance. |
| Desarrollo | Ficha PDF, comandos y pequeño laboratorio simulado con filtro por ID/periodo. | Obtener tres coincidencias y contrastar con el registro. |
| Cierre | Tres retos graduados y caso integrador. | Retroalimentación, reintentos y código local de cierre. |

## Fundamentación pedagógica
La propuesta aplica la teoría cognitiva del aprendizaje multimedia de Mayer (2020, 2021): se coordinan representaciones visuales y verbales, se segmenta el procedimiento para gestionar la capacidad limitada de la memoria de trabajo y se promueve el procesamiento activo con práctica y feedback. La ficha descargable favorece la consulta autónoma. El caso simulado reduce riesgos de exponer información privada y permite practicar sin permisos de administración. El diseño incluye transcripción, textos legibles, teclado, foco, reintentos y navegación adaptable; no afirma certificación WCAG.

## Prompt utilizado (reconstrucción explícita del encargo de diseño, no conversación textual)
> Actúa como diseñador instruccional y especialista en recursos multimedia educativos. Crea una microsecuencia autoinstruccional de 25 minutos sobre auditoría básica de sistemas Windows con PowerShell y el Visor de eventos, dirigida a estudiantes de administración de redes y técnicos TIC. Formula un objetivo observable, guion ScreenPal de 2–5 minutos, ficha ejecutiva de dos páginas con tres conceptos, procedimiento y matriz de errores, laboratorio con datos ficticios, tres retos graduados y un caso integrador en seis pantallas. Usa Get-WinEvent con FilterHashtable, Security, ID 4625 y StartTime; contrasta con 4624 y RecordId. Emplea exclusivamente consultas autorizadas de lectura, protege datos, evita conclusiones de intrusión sin contexto y distingue los resultados simulados de una ejecución real. Integra HTML5/CSS3/JS, progreso local, ventanas con feedback, reintentos, código de evidencia, fuentes oficiales verificables y reflexión Moodle de máximo 200 palabras. Documenta las limitaciones y los pasos pendientes de publicación.

## Prompt para Genially (Generate with AI)
> Diseña un recurso microlearning de seis pantallas llamado Misión AuditLab Windows. Usa la interfaz de laboratorio tecnológico azul oscuro con acentos celestes. Pantalla 1: pregunta de predicción. Pantallas 2 a 4: retos sobre ID 4625, FilterHashtable y comparación de seis registros ficticios. Pantalla 5: interpretación del caso de tres fallos y un inicio correcto sin afirmar intrusión. Pantalla 6: evidencia gráfica de cierre. En las cuatro evaluaciones, respuesta incorrecta muestra feedback específico y permite reintentar; correcta habilita avanzar. Incluye tabla y opciones del guion-genially.md, navegación controlada y letras legibles. No pidas datos reales.

## Tutor IA opcional
> Eres un tutor de auditoría defensiva Windows. Apoya a diagnosticar registros y filtros de lectura, formula preguntas breves y proporciona retroalimentación. Usa solo escenarios ficticios o autorizados; no indiques cómo desactivar auditoría, borrar evidencia ni acceder a sistemas ajenos. Preguntas guía: ¿qué evento buscas y en qué registro?, ¿cómo comprobarías el mismo intervalo?, ¿qué limitaciones impiden afirmar una intrusión?

## Validación humana
Confirmar nombre de los integrantes; verificar comandos en un Windows autorizado; validar permisos y condiciones reales. Grabar demostración ScreenPal con webcam, publicar Genially, adaptar reflexión a la experiencia propia y verificar GitHub Pages en incógnito y móvil.

## Referencias APA
- Microsoft. (s. f.). *Get-WinEvent*. Microsoft Learn. https://learn.microsoft.com/es-es/powershell/module/microsoft.powershell.diagnostics/get-winevent
- Microsoft. (s. f.). *Creating Get-WinEvent queries with FilterHashtable*. Microsoft Learn. https://learn.microsoft.com/en-us/powershell/scripting/samples/creating-get-winevent-queries-with-filterhashtable
- Microsoft. (s. f.). *4625(F): An account failed to log on*. Microsoft Learn. https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625
- Microsoft. (2021). *Audit logon events*. Microsoft Learn. https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/basic-audit-logon-events
- Mayer, R. E. (2020). *Multimedia learning* (3rd ed.). Cambridge University Press. https://doi.org/10.1017/9781316941355
- Mayer, R. E. (2021). Cognitive theory of multimedia learning. En R. E. Mayer & L. Fiorella (Eds.), *The Cambridge handbook of multimedia learning* (3rd ed., pp. 57–72). Cambridge University Press. https://doi.org/10.1017/9781108894333.008
- GitHub. (s. f.). *Configuring a publishing source for your GitHub Pages site*. https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

Material visual, guiones, código y registros de laboratorio creados con asistencia de ChatGPT para este proyecto. Sin imágenes ni música de terceros. Los registros son ficticios; el script real debe probarse únicamente en Windows autorizado.
