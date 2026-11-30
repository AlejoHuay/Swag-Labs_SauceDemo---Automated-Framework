# Criterios de aceptación de Checkout y Logout

## Responsable y alcance

**Responsable:** Persona C — Checkout y Logout.

Esta cobertura verifica el cierre exitoso de sesión, el rechazo de acceso al inventario después de cerrar sesión, la finalización de una compra y la validación de los campos obligatorios de Checkout.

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

**Etiquetas:** `@logout_protected_access`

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

**Acción:** inicia Checkout, proporciona información válida, revisa su pedido y confirma la compra.

**Resultados esperados:**

- Se muestra la página de información de Checkout.
- Se permite continuar a la página de resumen del pedido.
- El resumen contiene el producto seleccionado.
- Se muestra la página Checkout: Complete!
- Se muestra el mensaje Thank you for your order!

**Justificación de smoke:** completar una compra representa uno de los flujos principales de SauceDemo. Un fallo impediría completar el objetivo principal del comprador.

### 4. Validación de información obligatoria de Checkout

**Etiquetas:** `@checkout_required_information`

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

## Datos de prueba

Las credenciales de autenticación se proporcionan mediante variables de entorno, de acuerdo con la documentación de autenticación del equipo.

Consultar [criterios de autenticación](authentication_acceptance.md).

| Dato | Valor o procedencia |
| --- | --- |
| Usuario estándar | TEST_USERNAME |
| Contraseña | TEST_PASSWORD |
| Producto | Sauce Labs Backpack |
| First Name válido | Juan |
| Last Name válido | Perez |
| Postal Code válido | 12345 |

Los datos de Checkout son ficticios y se utilizan exclusivamente para las pruebas de demostración.

## Reutilización de componentes

Se reutilizan los siguientes componentes compartidos:

- El Given I am logged in as a standard user.
- LoginPage para verificar la pantalla de autenticación.
- InventoryWorld e InventoryPage para acceder al catálogo.
- CartPage para las operaciones sobre el carrito.
- El paso compartido I should be asked to sign in.

CheckoutWorld centraliza la secuencia de ingreso de información del comprador para evitar implementaciones duplicadas.

ProtectedAccessPage conserva exclusivamente la comprobación específica de ausencia de productos individuales. Esta verificación no es idéntica a comprobar que el contenedor de productos esté oculto.

Cada escenario prepara su propio estado y no depende de la ejecución previa de otro escenario.

## Comandos de ejecución

Ejecutar desde la raíz del proyecto con las dependencias y variables de entorno configuradas.

### Comprobar correspondencia de pasos

```powershell
bundle exec cucumber -p dry_run
```

El Dry Run comprueba la correspondencia de los pasos sin ejecutar las acciones funcionales en el navegador.

### Ejecutar Logout

```powershell
bundle exec cucumber -p default --tags '@logout_success or @logout_protected_access'
```

### Ejecutar Checkout

```powershell
bundle exec cucumber -p default --tags '@checkout_success or @checkout_required_information'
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

Fecha de validación: 30 de noviembre de 2026.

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
