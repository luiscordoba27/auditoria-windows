# AuditLab Windows — Microsecuencia multimedia con IA
**Proyecto final:** Diseño de Recursos Multimedia en Entornos Virtuales  
Tema: auditoría básica de sistemas Windows utilizando PowerShell y el Visor de eventos  
Autor/equipo: Luis Córdoba (añadir integrantes si corresponde).  
Duración: 25 minutos. Público: estudiantes administración de redes y sistemas, técnicos de soporte y personal TIC.

## Contenido
- index.html: portal de archivo único, CSS/JS embebidos, progreso local, laboratorio simulado y seis pantallas con retroalimentación.
- assets/pdf/guia-auditoria-windows.pdf: ficha técnica de dos páginas.
- assets/video/capsula-auditoria-windows.mp4: cápsula visual de 3:35, sin locución; material de apoyo para grabación ScreenPal.
- assets/video/subtitulos.vtt: subtítulos.
- assets/lab/eventos-ejemplo.csv: seis eventos ficticios, sin información personal.
- assets/lab/consulta-auditoria.ps1: script de lectura de Security con exportación opcional.
- docs/guion-screenpal.md: escaleta, locución y proceso de grabación.
- docs/guion-genially.md: seis pantallas con retos y feedback.
- docs/guia-ia-prompt.md: diseño didáctico y referencias.
- docs/foro-moodle.md: reflexión de menos de 200 palabras y réplica adaptable.
- docs/verificacion.md: estado de pruebas y entregas pendientes.

## Probar localmente
Extrae el ZIP y abre index.html en navegador. Opcional: desde la raíz, ejecuta python -m http.server 8000 y abre http://localhost:8000. El laboratorio y la evaluación funcionan sin conexión ni Windows. Para prácticas reales, usa solo Windows autorizado; el script no ha sido ejecutado sobre Windows en la preparación de este paquete.

### Práctica en un equipo autorizado
Abrir Visor de eventos con eventvwr.msc; Registros de Windows > Seguridad > Filtrar registro actual: 4625, últimas 24 h. Abrir PowerShell con acceso autorizado al registro y ejecutar la consulta indicada en la ficha. Comparar el mismo equipo, registro e intervalo. Si no hay resultados, no generes resultados ficticios como si fuesen reales; usa el CSV de práctica y declara que es simulado.

## Completar recursos
1. Grabar en ScreenPal con webcam y pantalla siguiendo docs/guion-screenpal.md. Revisar subtítulos y duración.
2. Subir video a ScreenPal Cloud o YouTube no listado. Copiar enlace embed real en VIDEO_EMBED_URL de index.html.
3. Construir y publicar Genially con docs/guion-genially.md; pegar URL pública en GENIALLY_PUBLIC_URL.
4. Actualizar transcripción si cambió locución. Mantener prototipo web como alternativa funcional.
5. Personalizar autor/equipo según matrícula y verificar todos los recursos.

## GitHub Pages (solo cuando estés listo)
Crear un repositorio público nuevo auditoria-windows. Subir el contenido de la carpeta extraída, con index.html en la raíz junto con assets/ y docs/. Si usas GitHub web: Add file > Upload files y Commit changes. En Settings > Pages, Source: Deploy from a branch, main, /(root), Save. Esperar la URL pública real y abrirla en incógnito. Probar en móvil, escritorio, consola y red; recargar Ctrl+F5. Comprobar que los iframes, PDF, simulador y evaluación funcionan. Enviar a Moodle enlaces de sitio y repositorio, captura/código real y reflexión.

Documentación GitHub: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

Esta primera versión del proyecto se prepara para publicación en GitHub por solicitud del autor. La cápsula visual sin locución y el prototipo web son provisionales hasta integrar las versiones definitivas de ScreenPal y Genially; la publicación del repositorio no acredita esas actividades.
