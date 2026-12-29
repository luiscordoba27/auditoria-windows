# Guion de grabación ScreenPal | AuditLab Windows

**Tema:** Auditoría básica de sistemas Windows utilizando PowerShell y el Visor de eventos.  
**Duración propuesta:** 3:35 (215 s), en el rango de 2 a 5 minutos.  
**Formato:** 16:9, MP4, grabación de pantalla y webcam, locución y subtítulos en español.  
**Propósito:** demostrar una consulta de lectura de eventos de inicio de sesión, contrastarla e interpretar hallazgos.

## Preparación
Usa Windows 10/11 o Windows Server de laboratorio autorizado, con Windows PowerShell 5.1 o PowerShell en Windows. Abre el Visor de eventos y PowerShell antes de grabar. Accede a Security solo si cuentas con permiso; puede requerir una cuenta autorizada con elevación. Si el registro no contiene eventos 4625 o no tienes acceso, demuestra las instrucciones y usa el simulador CSV en lugar de inventar resultados. No realices intentos de acceso fallidos para forzar eventos, ni modifiques políticas, ni muestres cuentas o información real. Prepara los ejemplos de la cápsula visual de referencia y cubre información privada antes de grabar.

## Escaleta y locución

| Tiempo | Visuales / acción en pantalla | Locución |
|---|---|---|
| 0:00–0:35 | Webcam, portada y pregunta detonadora. | Bienvenidos a AuditLab Windows. En esta microsecuencia aprenderemos a realizar una auditoría básica utilizando PowerShell y el Visor de eventos de Windows. Supongamos que se reportan problemas de acceso a un equipo. ¿Cómo podemos revisar la evidencia sin alterar el sistema? Lo primero es definir un equipo autorizado, el registro de seguridad y un intervalo de análisis. |
| 0:35–1:15 | Mostrar Ejecutar, eventvwr.msc, Registros de Windows, Seguridad y Filtrar registro actual. | Para comenzar, presiono Windows más R, escribo eventvwr.msc y abro el Visor de eventos. En Registros de Windows selecciono Seguridad. Desde Filtrar registro actual, establezco el ID 4625 y las últimas veinticuatro horas. Este ID indica que un inicio de sesión falló, mientras que el 4624 corresponde a un inicio correcto. La existencia de estos eventos depende de la configuración de auditoría y de los permisos de lectura. |
| 1:15–2:05 | Abrir PowerShell y escribir/pegar el comando del laboratorio. Señalar sus parámetros y mostrar si hubo resultados. | A continuación, utilizo PowerShell. Primero guardo en una variable la fecha de hace veinticuatro horas. Con Get-WinEvent y el parámetro FilterHashtable selecciono el registro Security, el evento 4625 y la fecha de inicio. Luego utilizo Select-Object para mostrar la fecha, el identificador, el proveedor y el RecordId. Este procedimiento consulta la información sin eliminar o cambiar registros. Si aparece acceso denegado, solicito permiso; si no aparecen eventos, reviso el alcance, la retención y la auditoría. |
| 2:05–2:50 | Mostrar tabla y simulador de eventos ficticios. Filtrar 4625 y últimas 24 h; comparar horas y RecordId. | Para comprobar la información, debemos contrastar el resultado con el Visor de eventos usando el mismo equipo, registro, identificador e intervalo. En el laboratorio ficticio observamos seis registros. Cuatro corresponden a inicios fallidos, pero uno está fuera de las veinticuatro horas. Por tanto, el filtro devuelve tres coincidencias. Aunque los tres fallos ocurren en ocho minutos y luego aparece un inicio correcto, no podemos asegurar una intrusión ni que pertenezcan a la misma cuenta. |
| 2:50–3:35 | Síntesis de pasos, ficha PDF y botones del portal. | Para concluir, una auditoría responsable necesita trazabilidad. Debemos registrar el equipo autorizado, el periodo, el identificador, la cantidad de eventos y las limitaciones del análisis. Si es necesario, exportamos únicamente los campos pertinentes a un archivo CSV protegido y reportamos el hallazgo según el procedimiento institucional. Te invito a consultar la ficha de referencia, utilizar el simulador de PowerShell y resolver los tres retos y el caso final. Obtendrás un código formativo de culminación para Moodle. |

## Comando
```powershell
$desde = (Get-Date).AddHours(-24)
Get-WinEvent -FilterHashtable @{
  LogName = 'Security'
  Id = 4625
  StartTime = $desde
} | Select-Object TimeCreated, Id, ProviderName, RecordId
```

La consulta del script descargable añade un límite superior al intervalo y exportación opcional. Si aparecen eventos reales evita mostrar datos personales; usa la simulación en la presentación.

## Exportación y publicación
1. Abre ScreenPal, configura grabación de pantalla y cámara, micrófono y encuadre. 
2. Graba la demostración real en un Windows autorizado, complementándola con la cápsula visual (que no incluye narración). Coloca webcam sin tapar texto.
3. Revisa la grabación, corrige subtítulos y duración (2–5 min). Exporta MP4.
4. Súbela a ScreenPal Cloud o YouTube no listado con permiso de reproducción. Copia la URL embed oficial.
5. Pega el enlace en VIDEO_EMBED_URL de index.html; actualiza la transcripción si cambió el discurso.
6. Prueba en ventana de incógnito y móvil. No publiques datos privados de eventos ni credenciales.
