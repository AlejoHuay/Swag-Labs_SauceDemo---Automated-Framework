# Criterios de aceptación de Checkout y Logout

## Responsable y alcance

**Responsable:** Persona C — Checkout y Logout.

Esta cobertura comprende Checkout y Logout: compra individual y múltiple, revisión del pedido, campos obligatorios, cancelaciones, cantidades, precios, subtotales, impuestos, totales, retorno al catálogo, cierre de sesión, rechazo de acceso posterior al Logout y persistencia del carrito después de iniciar sesión nuevamente.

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

**Resultados esperados:** se muestra el resumen `Checkout: Overview`, el producto Sauce Labs Backpack y el subtotal exacto `Item total: $29.99`.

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

- La aplicación retorna a `/inventory.html`, con el título Products y exactamente seis productos.
- El botón Remove de Sauce Labs Backpack permanece visible.
- El contador del carrito muestra el número 1.

**Justificación de prueba complementaria:** verifica que cancelar el resumen del pedido conserve el producto seleccionado.

### 8. Revisión de múltiples productos mediante Data Tables

**Etiquetas:** `@regression @checkout_multiple_products`

**Precondición:** el usuario estándar ha iniciado sesión y agrega tres productos al carrito.

**Acción:** accede al carrito, inicia Checkout y proporciona información válida.

**Resultados esperados:**

- Se muestra Checkout Overview.
- El resumen contiene exactamente tres productos.
- Cada producto presenta el nombre, cantidad y precio esperados.

| Producto | Cantidad | Precio |
| --- | ---: | ---: |
| Sauce Labs Backpack | 1 | $29.99 |
| Sauce Labs Bike Light | 1 | $9.99 |
| Sauce Labs Onesie | 1 | $7.99 |

- El subtotal exacto es `Item total: $47.97`.

Se utilizan Data Tables para preparar los productos y comprobar sus detalles.

CheckoutOverviewPage encapsula la comprobación de la cantidad de productos, los detalles de cada fila y el subtotal.

**Justificación:** verifica la integridad del resumen de un pedido con múltiples productos.

### 9. Retorno al catálogo después de completar una compra

**Etiquetas:** `@regression @checkout_back_home`

**Precondición:** el usuario estándar ha iniciado sesión y ha completado una compra de Sauce Labs Backpack.

**Acción:** selecciona Back Home desde Checkout Complete.

**Resultados esperados:**

- La aplicación retorna a `/inventory.html`, con el título Products y exactamente seis productos.
- El contador del carrito deja de mostrarse.
- El botón Add to cart de Sauce Labs Backpack vuelve a estar visible.

**Justificación de prueba complementaria:** verifica el comportamiento posterior a la compra y el estado observable del carrito al regresar al catálogo.


### 10. Validación del impuesto del pedido

**Etiquetas:** `@regression @checkout_tax`

**Precondición:** el usuario estándar ha iniciado sesión y tiene el producto correspondiente en el carrito.

**Acción:** inicia Checkout y proporciona información válida.

**Resultados esperados:** el resumen presenta el producto, subtotal e impuesto exactos.

| Producto | Subtotal | Impuesto |
| --- | ---: | ---: |
| Sauce Labs Onesie | $7.99 | $0.64 |
| Sauce Labs Backpack | $29.99 | $2.40 |
| Sauce Labs Fleece Jacket | $49.99 | $4.00 |

Se utiliza Scenario Outline con tres filas de Examples, generando tres ejecuciones independientes.

Los valores son consistentes con un impuesto del 8 % redondeado a dos decimales para los datos evaluados. No se afirma que se hayan cubierto todas las reglas fiscales o de redondeo.

**Justificación:** comprueba los importes del impuesto antes de confirmar una compra.

### 11. Validación del total final con múltiples productos

**Etiquetas:** `@regression @checkout_total`

**Etiquetas específicas:**

- `@checkout_total_two_products`
- `@checkout_total_three_products`

**Precondición:** el usuario estándar ha iniciado sesión y agrega dos o tres productos.

**Acción:** accede al carrito, inicia Checkout y proporciona información válida.

**Resultados esperados:**

- Se muestra Checkout Overview.
- Se verifica la cantidad de productos del resumen.
- Cada producto presenta el nombre, cantidad y precio esperados.
- El subtotal, impuesto y total coinciden con los importes esperados.

| Productos | Subtotal | Impuesto | Total |
| --- | ---: | ---: | ---: |
| Backpack y Bike Light | $39.98 | $3.20 | $43.18 |
| Backpack, Bike Light y Onesie | $47.97 | $3.84 | $51.81 |

Cada producto tiene cantidad 1.

Se implementan dos escenarios independientes mediante Data Tables.

**Justificación:** verifica la consistencia de los importes finales para diferentes composiciones del carrito.

### 12. Compra completada con múltiples productos

**Etiquetas:** `@regression @checkout_multiple_purchase`

**Precondición:** el usuario estándar ha iniciado sesión y agrega Backpack, Bike Light y Onesie.

**Acción:** inicia Checkout, proporciona información válida, confirma la compra y retorna al catálogo.

**Resultados esperados:**

- Se muestra la confirmación exacta `Thank you for your order!`.
- La confirmación se presenta en la página Checkout Complete.
- Al retornar al catálogo se muestra Products con seis productos.
- El contador del carrito deja de mostrarse.
- Los tres productos comprados vuelven a presentar el botón Add to cart.

**Justificación:** amplía la compra exitosa a múltiples productos y verifica el estado observable del carrito después de finalizar el pedido.

### 13. Cancelación de Checkout Information con múltiples productos

**Etiquetas:** `@regression @checkout_multiple_cancel @checkout_multiple_information_cancel`

**Precondición:** el usuario estándar ha iniciado sesión, agrega Backpack, Bike Light y Onesie y accede a Checkout Information.

**Acción:** selecciona Cancel.

**Resultados esperados:**

- La aplicación retorna a la página del carrito.
- Se conservan los tres productos con sus cantidades y precios esperados.
- El contador del carrito muestra el número 3.

| Producto | Cantidad | Precio |
| --- | ---: | ---: |
| Sauce Labs Backpack | 1 | $29.99 |
| Sauce Labs Bike Light | 1 | $9.99 |
| Sauce Labs Onesie | 1 | $7.99 |

**Justificación:** comprueba que cancelar el formulario no elimina los productos seleccionados.

### 14. Cancelación de Checkout Overview con múltiples productos

**Etiquetas:** `@regression @checkout_multiple_cancel @checkout_multiple_overview_cancel`

**Precondición:** el usuario estándar ha iniciado sesión, agrega Backpack, Bike Light y Onesie y proporciona información válida de Checkout.

**Acción:** cancela desde Checkout Overview.

**Resultados esperados:**

- La aplicación retorna a `/inventory.html`.
- Se muestra Products con seis productos.
- Los tres productos seleccionados conservan el botón Remove.
- El contador del carrito muestra el número 3.

**Justificación:** verifica la conservación observable de los productos después de cancelar el resumen del pedido.

### 15. Persistencia del carrito después de Logout y Login

**Etiquetas:** `@regression @logout_cart_behavior`

**Precondición:** el usuario estándar ha iniciado sesión y agrega Backpack, Bike Light y Onesie. El contador muestra el número 3.

**Acción:** cierra sesión, verifica el formulario de autenticación, vuelve a iniciar sesión con el mismo usuario y accede al carrito.

**Resultados esperados:**

- Después de Logout se muestra el formulario de autenticación.
- Después de Login se muestra Products con seis productos.
- El contador del carrito conserva el número 3.
- Los tres productos seleccionados conservan el botón Remove.
- La página del carrito presenta los productos con sus cantidades y precios esperados.

| Producto | Cantidad | Precio |
| --- | ---: | ---: |
| Sauce Labs Backpack | 1 | $29.99 |
| Sauce Labs Bike Light | 1 | $9.99 |
| Sauce Labs Onesie | 1 | $7.99 |

**Justificación:** automatiza el comportamiento de persistencia observado durante la exploración de SauceDemo.

La comprobación corresponde al mismo usuario y sesión de navegador durante el escenario. No representa una garantía de persistencia entre dispositivos, navegadores o usuarios diferentes.

## Decisiones de diseño BDD

Se prioriza un único ciclo Given–When–Then por escenario.

Los escenarios de compra múltiple y persistencia del carrito utilizan una segunda secuencia When–Then para verificar estados intermedios antes de continuar con la navegación. Esta decisión evita omitir la comprobación de la confirmación de compra o del estado del catálogo antes de acceder al carrito.

Los escenarios mantienen independencia entre ejecuciones y reutilizan Background, Hooks, Scenario Outline, Examples, Data Tables y Step Definitions compartidos.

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
| Producto para validación de impuesto | Sauce Labs Fleece Jacket |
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

- Validación concreta del catálogo mediante InventoryPage.
- Validación compartida del formulario de autenticación mediante LoginPage.
- Navegación directa al catálogo mediante Access Control.
- Data Tables compartidas para agregar productos.
- Validación de nombres, cantidades y precios mediante CartPage.
- Comprobación del contador del carrito y botones Add to cart y Remove.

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

### Validación final C30 — 14 de diciembre de 2026

**Rama evaluada:** `feature/checkout-logout-improvements`.

**Commit base:** `11b299f`.

**Commit funcional evaluado:** `6c928e3`.

**Alcance:** mejoras C19 a C29 y validación integrada del framework completo.

#### Resultados de ejecución

| Ejecución | Escenarios | Pasos | Resultado | Duración |
| --- | ---: | ---: | --- | --- |
| Dry Run general | 52 | 278 | Reconocidos sin ejecución | - |
| Smoke Testing general | 9 | 36 | 100 % Passed | 40,176 s |
| Suite funcional completa | 52 | 278 | 100 % Passed | 4 min 2,136 s |

Las ejecuciones finalizaron con código de salida 0.

Se verificaron 25 archivos Ruby sin errores de sintaxis. No se identificaron pasos indefinidos ni ambiguos durante el Dry Run.

#### Cobertura funcional actual

| Módulo | Escenarios | Pasos | Smoke | Regression |
| --- | ---: | ---: | ---: | ---: |
| Login | 7 | 29 | 3 | 4 |
| Access Control | 1 | 4 | 1 | 0 |
| Inventory | 13 | 56 | 3 | 10 |
| Cart Item Details | 1 | 4 | 0 | 1 |
| Catalog Sorting | 4 | 12 | 0 | 4 |
| Product Detail | 6 | 24 | 0 | 6 |
| Checkout | 17 | 127 | 1 | 16 |
| Logout | 3 | 22 | 1 | 2 |
| Total general | 52 | 278 | 9 | 43 |
| Persona C: Checkout y Logout | 20 | 149 | 2 | 18 |

Cada fila de Examples se contabiliza como una ejecución independiente.

Los 20 escenarios y 149 pasos correspondientes a Checkout y Logout fueron aprobados como parte de la suite completa.

#### Comparación antes y después de las mejoras

| Indicador | Base 11b299f | Commit 6c928e3 |
| --- | ---: | ---: |
| Feature Files | 8 | 8 |
| Escenarios generales | 43 | 52 |
| Pasos generales | 197 | 278 |
| Escenarios propios | 11 | 20 |
| Pasos propios | 68 | 149 |
| Smoke generales | 9 | 9 |
| Regression generales | 34 | 43 |
| Step Definitions | 55 | 54 |
| Page Objects incluyendo BasePage | 10 | 10 |

Los escenarios propios aumentaron un 81,82 %.

Se eliminaron cuatro Step Definitions obsoletos. La actualización de las validaciones del resumen y la incorporación de subtotal, impuesto y total produjeron un incremento neto de tres definiciones respecto al estado posterior a C23.

El balance general es de una definición menos respecto al commit base.

#### Reportes finales C30

- `reports/C30_final_dry_run.html`
- `reports/C30_final_smoke.html`
- `reports/C30_final_full_suite.html`

Los reportes se conservan localmente como evidencia y no se incorporan al control de versiones.

#### Limitaciones

La aprobación del 100 % corresponde exclusivamente a los escenarios ejecutados y al entorno evaluado. No implica cobertura exhaustiva de todas las funcionalidades de SauceDemo ni ausencia absoluta de defectos.

Los resultados corresponden a la rama de mejoras antes de su integración en main.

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

#### Cobertura funcional histórica del Checkpoint 2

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

La validación funcional del Checkpoint 2 obtuvo 30 escenarios y 147 pasos aprobados, incluyendo los componentes de los demás integrantes. Estos resultados son históricos.

### Revisión final de las mejoras C19-C29

| Actividad | Mejora | Commit |
| --- | --- | --- |
| C19 | Validación concreta del catálogo | dbfd7c6 |
| C20 | Resumen del pedido y subtotal | 1a9d8d7 |
| C21 | Reutilización del formulario Login | ac23d2b |
| C22 | Reutilización de Access Control | 64ef5a8 |
| C23 | Eliminación de pasos obsoletos | a9e29f3 |
| C24 | Detalles de productos del resumen | 49be461 |
| C25 | Validación del impuesto | 2c5fd62 |
| C26 | Validación del total final | 17bdf1e |
| C27 | Compra con múltiples productos | 443efbc |
| C28 | Cancelación con múltiples productos | 1bdca64 |
| C29 | Persistencia del carrito | 6c928e3 |

La revisión acumulada identificó cinco archivos funcionales modificados, 190 líneas incorporadas y 33 eliminadas.

Se mantuvieron los Page Objects existentes, los escenarios Smoke y la reutilización de componentes compartidos.

ProtectedAccessPage se conserva porque la ausencia de productos individuales no equivale necesariamente a la ausencia del contenedor del catálogo.

Las validaciones de Checkout y Logout fueron aprobadas junto con los demás módulos del framework.

#### Seguimiento de hallazgos

- QA-03: atendido mediante la ejecución funcional completa de C30.
- QA-04: atendido mediante la utilización de la validación concreta del resumen en C20.
- QA-05: atendido mediante la actualización de criterios y la diferenciación de resultados históricos.
- QA-11: revisado y justificado mediante la conservación de verificaciones semánticamente diferentes.

Las observaciones de documentación general y componentes de otros integrantes quedan pendientes de coordinación con sus responsables.

La revisión del Pull Request y la integración en main permanecen pendientes.
