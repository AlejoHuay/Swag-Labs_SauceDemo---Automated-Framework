# Criterios de aceptación de Checkout y Logout

## Responsable y alcance

**Responsable:** Persona C — Checkout y Logout.

Esta cobertura verifica el cierre exitoso de sesión, el rechazo de acceso al inventario después de Logout, la finalización de una compra, la revisión del pedido, la validación de campos obligatorios, la cancelación de Checkout, la revisión de múltiples productos y el retorno al catálogo después de completar una compra.

Los escenarios están escritos en inglés con estilo declarativo. Las interacciones y los localizadores se encapsulan mediante Page Object Model.

## Escenarios y criterios de aceptación

### 1. Cierre exitoso de sesión

**Etiquetas:** `@smoke @logout_success`

**Precondición:** el usuario estándar ha iniciado sesión correctamente.

**Acción:** cierra su sesión.

**Resultados esperados:**

- La aplicación retorna a la ruta `/`.
- Se muestra el campo de usuario.
- Se muestra el campo de contraseña.
- Se muestra el botón de inicio de sesión.

**Justificación de smoke:** cerrar sesión es una operación esencial para finalizar correctamente el acceso del usuario.

### 2. Rechazo de acceso después de cerrar sesión

**Etiquetas:** `@regression @logout_protected_access`

**Precondición:** el usuario estándar ha iniciado sesión correctamente.

**Acción:** cierra sesión e intenta acceder directamente a `/inventory.html`.

**Resultados esperados:**

- La aplicación redirige a la página de login.
- El formulario de autenticación está visible.
- Se muestra el mensaje exacto que solicita iniciar sesión para acceder al inventario.
- Los productos individuales del catálogo no están visibles.

**Justificación de prueba complementaria:** comprueba que el acceso al inventario se rechaza después de finalizar una sesión autenticada, sin ampliar la suite smoke.

Este escenario es diferente del acceso directo realizado desde una sesión que nunca fue autenticada.

No constituye una auditoría integral de seguridad.

### 3. Compra completada exitosamente

**Etiquetas:** `@smoke @checkout_success`

**Precondición:** el usuario estándar ha iniciado sesión y tiene Sauce Labs Backpack en su carrito.

**Acción:** inicia Checkout, proporciona información válida y confirma la compra.

**Resultados esperados:**

- La aplicación se encuentra en `/checkout-complete.html`.
- Se muestra el título `Checkout: Complete!`.
- Se muestra el mensaje exacto `Thank you for your order!`.

**Justificación de smoke:** completar una compra representa uno de los flujos principales de SauceDemo. Un fallo impediría completar el objetivo principal del comprador.

### 4. Validación de información obligatoria de Checkout

**Etiquetas:** `@regression @checkout_required_information`

**Precondición:** el usuario estándar ha iniciado sesión, tiene un producto en el carrito y accede al formulario de Checkout.

**Acción:** proporciona información dejando vacío únicamente uno de los campos obligatorios e intenta continuar.

**Resultados esperados:**

- La aplicación permanece en la página de información de Checkout.
- Se muestra el mensaje exacto correspondiente al campo obligatorio.

| First Name | Last Name | Postal Code | Mensaje esperado |
| --- | --- | --- | --- |
| Vacío | Perez | 12345 | Error: First Name is required |
| Juan | Vacío | 12345 | Error: Last Name is required |
| Juan | Perez | Vacío | Error: Postal Code is required |

**Justificación de prueba complementaria:** amplía la cobertura funcional de Checkout mediante Scenario Outline y Examples sin incrementar la suite smoke.

Este Scenario Outline genera tres casos de prueba independientes.

No cubre todas las combinaciones de datos inválidos, múltiples campos vacíos ni formatos postales específicos.

### 5. Revisión del pedido antes de confirmar

**Etiquetas:** `@regression @checkout_review`

**Precondición:** el usuario estándar ha iniciado sesión y tiene Sauce Labs Backpack en su carrito.

**Acción:** inicia Checkout y proporciona información válida.

**Resultados esperados:** se muestra el resumen `Checkout: Overview` y este contiene el producto seleccionado.

**Justificación de prueba complementaria:** conserva la comprobación del resumen del pedido en un escenario independiente, sin ampliar la suite smoke.

Ambos escenarios siguen un único flujo Given → When → Then. El escenario smoke confirma la compra antes de comprobar su resultado final; el complementario termina en la revisión del pedido.

### 6. Cancelación de Checkout Information

**Etiquetas:** `@regression @checkout_information_cancel`

**Precondición:** el usuario estándar ha iniciado sesión, tiene Sauce Labs Backpack en su carrito y ha accedido a Checkout Information.

**Acción:** selecciona Cancel antes de continuar con el pedido.

**Resultados esperados:**

- La aplicación retorna a la página del carrito.
- Sauce Labs Backpack permanece en la lista del carrito.

**Justificación de prueba complementaria:** verifica que cancelar el ingreso de información no elimine el producto seleccionado.

### 7. Cancelación de Checkout Overview

**Etiquetas:** `@regression @checkout_overview_cancel`

**Precondición:** el usuario estándar ha iniciado sesión, tiene Sauce Labs Backpack en su carrito y ha proporcionado información válida de Checkout.

**Acción:** cancela el pedido desde Checkout Overview.

**Resultados esperados:**

- La aplicación retorna al catálogo.
- El botón Remove de Sauce Labs Backpack permanece visible.
- El contador del carrito muestra el número 1.

**Justificación de prueba complementaria:** verifica que cancelar el resumen del pedido conserve el producto seleccionado.

### 8. Revisión de múltiples productos mediante Data Tables

**Etiquetas:** `@regression @checkout_multiple_products`

**Precondición:** el usuario estándar ha iniciado sesión y agrega los siguientes productos:

| Producto |
| --- |
| Sauce Labs Backpack |
| Sauce Labs Bike Light |
| Sauce Labs Onesie |

**Acción:** accede al carrito, inicia Checkout y proporciona información válida.

**Resultados esperados:**

- Se muestra Checkout Overview.
- Sauce Labs Backpack está presente en el resumen.
- Sauce Labs Bike Light está presente en el resumen.
- Sauce Labs Onesie está presente en el resumen.

Se utilizan dos Data Tables de Gherkin: una para agregar los productos y otra para comprobar su presencia en el resumen.

El Step Definition de verificación recorre las filas mediante table.hashes.each y reutiliza el método includes_product? de CheckoutOverviewPage.

**Justificación de prueba complementaria:** comprueba la revisión de varios productos dentro de un mismo pedido sin duplicar escenarios.

La prueba verifica la presencia de los productos especificados, no sus cantidades, precios ni importes totales.

### 9. Retorno al catálogo después de completar una compra

**Etiquetas:** `@regression @checkout_back_home`

**Precondición:** el usuario estándar ha iniciado sesión y ha completado una compra de Sauce Labs Backpack.

**Acción:** selecciona Back Home desde Checkout Complete.

**Resultados esperados:**

- La aplicación retorna al catálogo de productos.
- El contador del carrito deja de mostrarse.
- El botón Add to cart de Sauce Labs Backpack vuelve a estar visible.

**Justificación de prueba complementaria:** verifica el comportamiento posterior a la compra y el estado observable del carrito al regresar al catálogo.


## Datos de prueba

Las credenciales de autenticación se proporcionan mediante variables de entorno, de acuerdo con la documentación de autenticación del equipo.

Consultar [criterios de autenticación](authentication_acceptance.md).

| Dato | Valor o procedencia |
| --- | --- |
| Usuario estándar | TEST_USERNAME |
| Contraseña | TEST_PASSWORD |
| Producto principal | Sauce Labs Backpack |
| Producto adicional | Sauce Labs Bike Light |
| Producto adicional | Sauce Labs Onesie |
| First Name válido | Juan |
| Last Name válido | Perez |
| Postal Code válido | 12345 |

Los datos de Checkout son ficticios y se utilizan exclusivamente para las pruebas de demostración.

## Reutilización de componentes

Se reutilizan los siguientes componentes compartidos:

- El Given I am logged in as a standard user, incorporado mediante Background en Checkout y Logout.
- LoginPage para verificar la pantalla de autenticación.
- InventoryWorld e InventoryPage para acceder al catálogo.
- CartPage para las operaciones sobre el carrito.
- El paso compartido I should be asked to sign in.

CheckoutWorld centraliza la secuencia de ingreso de información del comprador para evitar implementaciones duplicadas.

ProtectedAccessPage conserva exclusivamente la comprobación específica de ausencia de productos individuales. Esta verificación no es idéntica a comprobar que el contenedor de productos esté oculto.

Cada escenario prepara su propio estado y no depende de la ejecución previa de otro escenario. Los Hooks compartidos administran las sesiones y la captura automática de evidencias ante fallos.

## Comandos de ejecución

Ejecutar desde la raíz del proyecto con las dependencias y variables de entorno configuradas.

### Comprobar correspondencia de pasos

```powershell
bundle exec cucumber -p dry_run
```

El Dry Run comprueba la correspondencia de los pasos sin ejecutar las acciones funcionales en el navegador.

### Ejecutar Logout

```powershell
bundle exec cucumber -p default features/smoke/logout.feature
```

### Ejecutar Checkout

```powershell
bundle exec cucumber -p default features/smoke/checkout.feature
```

### Ejecutar todos los escenarios de Checkout y Logout

```powershell
bundle exec cucumber -p default features/smoke/checkout.feature features/smoke/logout.feature
```

### Ejecutar las pruebas complementarias propias

```powershell
bundle exec cucumber -p default features/smoke/checkout.feature features/smoke/logout.feature --tags '@regression'
```

### Ejecutar nuestros casos Smoke

```powershell
bundle exec cucumber -p smoke --tags '@logout_success or @checkout_success'
```

### Ejecutar la suite completa

```powershell
bundle exec cucumber -p default
```

### Ejecutar la suite Smoke del equipo

```powershell
bundle exec cucumber -p smoke
```

## Resultados y evidencias

### Validación final del Checkpoint 2 — 2 de diciembre de 2026

**Rama evaluada:** feature/checkout.

**Commit funcional evaluado:** 69072bc.

**Commit base de integración:** f43bcc4.

Se realizó una auditoría estática final y posteriormente se ejecutaron las pruebas funcionales del framework completo.

#### Resultados de validación

| Ejecución | Escenarios | Pasos | Resultado | Duración |
| --- | ---: | ---: | --- | --- |
| Dry Run general | 30 | 147 | Reconocidos sin ejecución | - |
| Smoke Test general | 9 | 36 | 100 % Passed | 54,208 s |
| Suite funcional completa | 30 | 147 | 100 % Passed | 2 min 27,531 s |
| Checkout individual (C15) | 9 | 60 | 100 % Passed | 45,314 s |

El Dry Run, el Smoke Test y la suite funcional completa finalizaron con código de salida 0.

#### Cobertura funcional actual

| Módulo | Escenarios | Smoke | Complementarios |
| --- | ---: | ---: | ---: |
| Login | 5 | 3 | 2 |
| Inventory y Cart | 13 | 3 | 10 |
| Access Control | 1 | 1 | 0 |
| Checkout | 9 | 1 | 8 |
| Logout | 2 | 1 | 1 |
| Total general | 30 | 9 | 21 |
| Persona C: Checkout y Logout | 11 | 2 | 9 |

Cada fila de Examples se contabiliza como una ejecución independiente.

La cobertura individual comprende 11 escenarios y 68 pasos, aprobados como parte de la suite funcional completa.

#### Comparación entre Checkpoints

| Indicador | Checkpoint 1 | Checkpoint 2 |
| --- | ---: | ---: |
| Escenarios generales | 24 | 30 |
| Pasos generales | 111 | 147 |
| Escenarios propios | 6 | 11 |
| Escenarios Smoke generales | 9 | 9 |

El número de escenarios propios aumentó un 83,33 %, manteniendo los escenarios Smoke existentes.

#### Validación del entorno

- Ruby 3.0.2.
- RubyGems 3.2.22.
- Bundler 2.2.22.
- Cucumber 9.2.1.
- Capybara 3.40.0.
- Selenium WebDriver 4.26.0.
- Chrome 158.0.8127.91.
- Dependencias satisfechas mediante bundle check.
- 17 archivos Ruby con sintaxis correcta.
- Sesión técnica de navegador creada correctamente.

#### Reportes finales

- reports/C18_final_dry_run.html
- reports/C18_final_smoke.html
- reports/C18_final_full_suite.html

Estos reportes se conservan localmente como evidencias de ejecución y no se incluyen en el control de versiones.

Los resultados corresponden al commit funcional evaluado y a su entorno local de ejecución. No representan una validación posterior al merge en main.


### Corrección de la estructura BDD — 1 de diciembre de 2026

Se separó la revisión del pedido de la confirmación final para mantener un único ciclo Given → When → Then por escenario. El Then del smoke expresa el mensaje observable `Thank you for your order!`; el Page Object también comprueba la ruta y el título de la pantalla de confirmación.

El paso de confirmación crea su propio CheckoutOverviewPage y ya no depende de que un Then anterior lo haya inicializado.

Validación realizada con Chrome headless y componentes locales, sin instalar ni descargar dependencias:

- Sintaxis de los dos archivos Ruby modificados: correcta.
- Dry-run de checkout: 5 escenarios y 30 pasos reconocidos, sin pasos indefinidos.
- Ejecución real de checkout: **5 escenarios y 30 pasos aprobados**, código 0; duración 13,653 segundos.
- Reporte de esta selección: `reports/default.html`. Esta ejecución reemplazó el contenido anterior de ese reporte.
- No se volvió a ejecutar la suite completa en esta revisión.

### Evidencia histórica de la integración inicial

Fecha de validación: 30 de noviembre de 2026.

Los resultados siguientes son históricos, anteriores a la separación de la revisión del pedido del 1 de diciembre de 2026. La nueva estructura añade un caso complementario: el total definido pasa de 24 a 25 casos, manteniendo 9 smoke. No debe interpretarse la tabla histórica como validación de esta modificación.

| Escenario | Casos aprobados | Clasificación |
| --- | --- | --- |
| Cierre exitoso de sesión | 1 | Smoke |
| Acceso protegido después de Logout | 1 | Complementaria |
| Compra exitosa | 1 | Smoke |
| Información obligatoria de Checkout | 3 | Complementaria |
| Total | 6 | 2 Smoke y 4 complementarios |

Resultados observados después de integrar origin/main en la rama feature/checkout:

| Ejecución | Escenarios | Pasos | Resultado |
| --- | --- | --- | --- |
| Dry Run | 24 | 111 | Reconocidos sin ejecución |
| Logout individual | 2 | 9 | Passed |
| Compatibilidad con Access Control | 1 | 4 | Passed |
| Regresión general | 24 | 111 | Passed |
| Smoke Test general | 9 | 38 | Passed |

La regresión general y el Smoke Test finalizaron con código de salida 0.

Los reportes generados por Cucumber se encuentran en:

- reports/default.html
- reports/smoke.html
- reports/dry_run.html

Cada ejecución reemplaza el reporte del perfil utilizado. Las copias de evidencia se conservan localmente y se adjuntan a las tarjetas correspondientes del Sprint.

Los reportes y las capturas automáticas de fallos se excluyen del control de versiones mediante .gitignore.

## Revisión de código

Se aplicaron mejoras de mantenibilidad en Checkout y Logout:

- Centralización de la secuencia de información de Checkout.
- Mayor especificidad de los Step Definitions.
- Reutilización de Page Objects y pasos compartidos.
- Eliminación de navegación y validaciones duplicadas.
- Conservación de los escenarios y verificaciones originales.
- Validación de sintaxis, Dry Run y regresión integrada.

Las últimas ejecuciones funcionales fueron satisfactorias en el entorno local probado. La ejecución en otras computadoras requiere disponer de las dependencias y ejecutables compatibles descritos en el README.

### Revisión final del Checkpoint 2

Se revisaron los seis archivos modificados entre f43bcc4 y 69072bc, correspondientes a las actividades C09 a C15.

| Actividad | Commit |
| --- | --- |
| C09 - Background en Checkout | f03cc04 |
| C10 - Background en Logout | 76f99e4 |
| C11 - Refactorización de validaciones | dfd45a6 |
| C12 - Cancelación de Checkout Information | 626ef8d |
| C13 - Cancelación de Checkout Overview | a1ccc7f |
| C14 - Checkout mediante Data Tables | c00c3c6 |
| C15 - Retorno al catálogo después de comprar | 69072bc |

La auditoría estática no identificó bloqueantes técnicos en los archivos revisados.

Se verificaron los siguientes criterios:

- Background en Checkout y Logout.
- Hooks compartidos.
- Scenario Outline y Examples.
- Data Tables para múltiples productos.
- Estructura Given–When–Then.
- Validaciones observables y específicas.
- CSS Selectors y reutilización de XPath mediante CartPage.
- Page Object Model.
- Reutilización de Step Definitions.
- Independencia de escenarios.
- Credenciales mediante variables de entorno.
- Clasificación mediante etiquetas @smoke y @regression.

Se identificaron observaciones menores de estilo y mantenibilidad que no impiden la ejecución actual. Se priorizó conservar la estabilidad del framework y evitar refactorizaciones innecesarias.

El hallazgo documental H-A-01 se atiende mediante la presente actualización de los criterios de aceptación, comandos de ejecución y resultados.

Las actividades C16 y C17 fueron descartadas como decisión de alcance.

La validación funcional final obtuvo 30 escenarios y 147 pasos aprobados, incluyendo los componentes de los demás integrantes.
