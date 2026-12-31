# Novedades

- **Ve los conflictos antes de fusionar.** Mergelio ahora averigua si una fusión tendría conflictos, sin tocar tu árbol de trabajo ni el índice.
  - En la barra lateral, una rama local que tendría conflictos al fusionarse en la actual lleva un icono de fusión. Pasa el cursor por encima para ver los archivos en conflicto (hasta cinco, y luego cuántos más).
  - Cuando tu rama y su upstream han avanzado los dos, el botón **Pull** muestra un aviso si hacer pull tendría conflictos. Pasa el cursor por el botón para ver qué archivos. No hay aviso cuando el pull haría rebase, ya sea porque elegiste **Rebase** en Mergelio o porque `pull.rebase` o `branch.<nombre>.rebase` se lo indican a git. Un cambio en ese ajuste se aplica en la siguiente actualización.
  - Una pull request abierta para revisión indica si se fusiona limpiamente en su destino o qué archivos tendrían conflictos. Se comprueba localmente, con los commits que la revisión ya ha descargado.
  - Se comprueban hasta 50 ramas a la vez, y de nuevo solo cuando una rama se mueve. Requiere git 2.40 o posterior. Con un git más antiguo no se muestra nada.
- **Comprobaciones de CI en los detalles del commit.** En GitHub y GitLab, los detalles de un commit seleccionado tienen ahora una sección **Comprobaciones** con sus ejecuciones de CI y sus trabajos, el estado de cada trabajo y cuánto tardó. Haz clic en un trabajo para leer su registro en Mergelio: con colores, en vivo mientras se ejecuta, o el final de un registro muy largo con un enlace al completo. Un trabajo de otro servicio abre su página en el navegador. GitHub solo muestra los registros a una cuenta conectada, así que sin token Mergelio te pide conectar una en **Preferencias → Credenciales**. Los trabajos se ordenan por nombre, de modo que `Tests (2/4)` va antes que `Tests (10/12)`.
- **Vuelve a ejecutar la CI desde Mergelio.** Con **Permitir acciones en la forja** activado y un token que lo permita, la cabecera de **Comprobaciones** tiene **Reejecutar fallidas** cuando falló la CI propia de la forja, y un registro abierto tiene **Volver a ejecutar el trabajo** cuando el trabajo ha terminado. Ninguno pide confirmación, porque no se pierde nada. Tras volver a ejecutar, Mergelio revisa la CI del commit cada pocos segundos durante un minuto, y un registro abierto sigue el nuevo intento del trabajo. Mientras las acciones están desactivadas, los botones aparecen deshabilitados y su información emergente explica por qué.
- **Insignias de CI en el grafo.** Un pequeño icono junto al mensaje de un commit indica si su CI pasó, falló, sigue en curso o terminó con resultados mixtos. Pasa el cursor por encima para leer el resultado en palabras. Las insignias salen de la CI que Mergelio ya ha leído: los commits cuyas comprobaciones abriste y las pull requests abiertas. Con token, Mergelio lee además hasta 20 puntas de rama en `origin`. Sin token no pide nada más.
- **La revisión de una pull request lista su CI como la sección Comprobaciones**, agrupada por ejecución, y sus trabajos también abren el registro en Mergelio.
- **Haz clic en una etiqueta para encontrar su commit.** Al hacer clic en una etiqueta de la barra lateral se selecciona en el grafo el commit que marca, y la etiqueta sigue resaltada mientras ese commit esté seleccionado. Con doble clic se hace checkout de la etiqueta como HEAD separado.

# Cambios

- **Más rápido con historiales grandes.** Medido en el repositorio del SDK de Flutter, unos 100 000 commits:
  - Desplazarse a la siguiente página del historial ya no vuelve a leer todas las anteriores, así que cada página tarda más o menos lo mismo por mucho que bajes.
  - El grafo ya no lee la descripción completa de cada commit. Las descripciones se cargan al seleccionar un commit, y **Editar mensaje…** lee la descripción antes de abrirse. Si no puede leer el mensaje, lo dice en lugar de abrirse con la descripción vacía. La primera página carga ahora en unos dos tercios del tiempo.
  - El historial, los diffs y el blame ya no se procesan en el hilo que dibuja la ventana, así que los grandes no la hacen trabarse.
  - En macOS y Windows, guardar un archivo en tu editor solo actualiza la lista de cambios: un comando de git en lugar de más de una docena. El foco de la ventana, el atajo de actualizar, tus propias acciones y los comandos del terminal siguen actualizándolo todo.

# Corregido

- En GitHub, un commit con muchas comprobaciones ahora las lista todas, no solo la primera página.
