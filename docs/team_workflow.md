# Flujo de trabajo del equipo

1. **Descubrimiento con Tres Amigos:** negocio, desarrollo y QA acuerdan lenguaje,
   reglas y comportamientos antes de automatizar. Registrar preguntas y ejemplos.
2. **Identificar candidatos a smoke:** justificar la criticidad de cada flujo y
   mantener una selección breve que aporte señales rápidas sobre funciones esenciales.
3. **Acordar criterios de aceptación:** definir precondición, acción y resultado
   observable; resolver ambigüedades antes de escribir código.
4. **Formular escenarios en inglés.** Usar el estilo declarativo para expresar
   intención de negocio y el estilo imperativo cuando importe la interacción
   concreta, como pulsar «Continue Shopping». Mantener los selectores en los Page Objects.
5. **Revisar en equipo:** confirmar que negocio entiende el comportamiento y que
   desarrollo y QA comparten el criterio de éxito.
6. **Implementar steps y Page Objects:** reutilizar lenguaje con sentido de negocio,
   encapsular interacción por pantalla y utilizar RSpec Expectations para verificar.
7. **Ejecutar, revisar y mantener:** comenzar con dry-run para detectar pasos ausentes
   o ambiguos; ejecutar el perfil pertinente, investigar fallos y actualizar acuerdos.

## Convenciones

- Archivos y métodos Ruby en snake_case, clases en CamelCase e identificadores en inglés.
  Archivos Gherkin y escenarios en inglés; documentación del equipo en español.
- Usar `@smoke` solo cuando el equipo justifique criticidad, brevedad y estabilidad.
  No etiquetar diagnósticos técnicos como pruebas de la AUT.
- Cada escenario prepara su propio contexto; no depender del orden, de otra sesión
  o de datos creados por un escenario anterior. No guardar Page Objects en globales.
- `Background` expresa contexto de negocio compartido, no configuración de Chrome.
  Los hooks se reservan para necesidades técnicas transversales.
- `Scenario Outline` usa `Examples` y la parametrización nativa de Cucumber; evitar
  ciclos Ruby que oculten casos y resultados independientes.
- Preferir atributos estables acordados con desarrollo y semántica accesible.
  Evitar índices, rutas DOM frágiles y clases puramente visuales. Encapsular todos
  los localizadores en Page Objects y no incorporarlos al texto Gherkin.
- Sincronizar con búsquedas y matchers de Capybara; no utilizar sleeps fijos.
  No acumular utilidades genéricas sin una necesidad concreta.
- En revisión de código comprobar legibilidad, resultado observable, independencia,
  justificación de `@smoke`, ubicación de selectores y ausencia de datos sensibles.
  Revisar evidencias del fallo real, no solo el color del reporte. No aceptar una
  ejecución vacía como demostración de cobertura.

## Revisión de escenarios y pasos compartidos

Mantener un flujo Given–When–Then. Usar And para ampliar la misma fase.
Si hace falta otra acción después del resultado, separar los comportamientos
en escenarios independientes. Precisar el resultado con texto, cantidades
o controles visibles. Por ejemplo, tras iniciar sesión se esperan el título
`Products` y seis productos.

Crear el paso nuevo, migrar cada feature en su rama y retirar el anterior
solo al comprobar que ningún archivo Gherkin lo usa. Antes de cada PR,
ejecutar dry-run, smoke y los archivos propios con `-P`. Solicitar revisión
cruzada y volver a ejecutar la suite completa tras integrar las ramas.
Actualizar las cifras del README y de la demo con el reporte final.
