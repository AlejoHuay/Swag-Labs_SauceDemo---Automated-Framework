# Criterios de aceptación de autenticación

## Responsable y alcance

**Responsable:** Alejandro — Persona A: Autenticación.

Esta cobertura verifica el acceso de un usuario estándar y el rechazo de dos condiciones: cuenta bloqueada y contraseña incorrecta.

Los escenarios están escritos en inglés con estilo declarativo. Las interacciones y los selectores están encapsulados en `LoginPage`.

## Escenarios y criterios de aceptación

### 1. Inicio de sesión exitoso

**Etiquetas:** `@smoke @login_success`

**Precondición:** el usuario se encuentra en la página de login y dispone de credenciales válidas de un usuario estándar.

**Acción:** inicia sesión con esas credenciales.

**Resultados esperados:**

- La aplicación navega a `/inventory.html`.
- La página muestra el texto `Products`.

**Justificación de smoke:** la autenticación permite acceder a los flujos principales. Un fallo impediría continuar con las operaciones del usuario.

### 2. Rechazo de usuario bloqueado

**Etiquetas:** `@smoke @login_locked_out`

**Precondición:** el usuario se encuentra en la página de login y dispone de las credenciales correctas de una cuenta bloqueada.

**Acción:** intenta iniciar sesión.

**Resultados esperados:**

- Se muestra el mensaje que informa que la cuenta está bloqueada.
- La aplicación permanece en la ruta `/`, correspondiente al login.

**Justificación de smoke:** comprueba que el flujo de autenticación rechaza una cuenta bloqueada incluso cuando su contraseña es correcta.

### 3. Rechazo de contraseña incorrecta

**Etiquetas:** `@smoke @login_invalid_credentials`

**Precondición:** el usuario se encuentra en la página de login y utiliza un usuario estándar válido con una contraseña incorrecta no vacía.

**Acción:** intenta iniciar sesión.

**Resultados esperados:**

- Se muestra el mensaje que informa que las credenciales no coinciden.
- La aplicación permanece en la ruta `/`, correspondiente al login.

**Justificación de smoke:** comprueba una condición esencial del acceso: una contraseña incorrecta debe ser rechazada.

Este escenario cubre una combinación concreta de credenciales inválidas. No representa todas las combinaciones posibles ni las validaciones de campos vacíos.

### 4. Rechazo de acceso directo sin autenticación

**Etiquetas:** `@smoke @unauthenticated_access`

**Precondición:** el visitante dispone de una sesión nueva, se encuentra en la página de login y no ha iniciado sesión.

**Acción:** intenta acceder directamente al inventario mediante la ruta `/inventory.html`.

**Resultados esperados:**

- La aplicación redirige a la ruta `/` y muestra el formulario de login.
- Se muestra el mensaje que informa que es necesario iniciar sesión para acceder al inventario.
- No se muestra la lista de productos.

**Justificación de smoke:** comprueba que acceder directamente a la URL del inventario no permita omitir el requisito de autenticación.

Este escenario cubre el acceso al inventario desde una sesión no autenticada. No verifica todas las rutas protegidas, el acceso después de cerrar sesión ni la seguridad integral de la aplicación.

### 5. Validación de campos obligatorios del login
**Etiquetas:** `@regression @login_required_fields`

**Precondición:** el usuario se encuentra en la página de login y deja vacío únicamente uno de los campos obligatorios, manteniendo el otro informado.

**Acción:** intenta iniciar sesión.

**Resultados esperados:**

- Si el usuario está vacío, se muestra el mensaje de usuario obligatorio.
- Si la contraseña está vacía, se muestra el mensaje de contraseña obligatoria.
- En ambos casos, la aplicación permanece en la ruta `/`, correspondiente al login.

**Justificación de regresión:** amplía la cobertura de validación del formulario sin incrementar la suite smoke. Se comprueban dos condiciones mediante la parametrización nativa de Cucumber.

Este Scenario Outline genera dos casos independientes. No cubre ambos campos vacíos simultáneamente, valores compuestos únicamente por espacios ni todas las combinaciones de credenciales inválidas.

## Datos de prueba

Las credenciales se proporcionan mediante variables de entorno en la misma terminal desde la que se ejecuta Cucumber.

| Variable | Propósito |
| --- | --- |
| `TEST_USERNAME` | Usuario estándar válido de demostración. |
| `TEST_PASSWORD` | Contraseña correcta de demostración. |
| `LOCKED_OUT_USERNAME` | Usuario bloqueado de demostración. |
| `INVALID_PASSWORD` | Contraseña deliberadamente incorrecta y no vacía. |
| `HEADLESS` | Controla si Chrome muestra su ventana; `false` permite observar la ejecución. |

`INVALID_PASSWORD` debe ser diferente de `TEST_PASSWORD`.

Las variables definidas en una sesión de PowerShell deben volver a configurarse si se abre otra terminal y no están disponibles en ella. No se necesita instalar dotenv.


## Paso compartido para el equipo

El archivo `common_steps.rb` proporciona:

```gherkin
Given I am logged in as a standard user
```

Este paso reutiliza `LoginPage`, obtiene las credenciales desde el entorno y verifica la navegación al inventario.

Las personas B y C pueden utilizarlo como precondición de sus propios escenarios. No deben duplicar su definición ni depender de ejecutar el escenario `@login_success` previamente.

## Comandos de ejecución

Ejecutar desde la raíz del proyecto, en PowerShell, con las variables de prueba configuradas.

### Comprobar sintaxis

```powershell
bundle exec ruby -c features/pages/login_page.rb
bundle exec ruby -c features/step_definitions/login_steps.rb
bundle exec ruby -c features/step_definitions/common_steps.rb
```

### Comprobar correspondencia de pasos

```powershell
bundle exec cucumber -p dry_run --tags '@login_success or @login_locked_out or @login_invalid_credentials'
```

El dry-run comprueba la carga y correspondencia de pasos sin realizar acciones en el navegador. No demuestra que los comportamientos funcionen.

### Ejecutar cada escenario

```powershell
bundle exec cucumber -p smoke --tags '@login_success'
bundle exec cucumber -p smoke --tags '@login_locked_out'
bundle exec cucumber -p smoke --tags '@login_invalid_credentials'
```

### Ejecutar los tres escenarios con Chrome visible

```powershell
$env:HEADLESS = 'false'
bundle exec cucumber -p smoke --tags '@login_success or @login_locked_out or @login_invalid_credentials'
$LASTEXITCODE
```

El perfil `smoke` exige la etiqueta `@smoke`. La expresión adicional selecciona cualquiera de las tres etiquetas de autenticación.

## Resultados y evidencias

La ejecución fue satisfactoria para los tres escenarios:

| Escenario | Resultado reportado |
| --- | --- |
| Inicio de sesión exitoso | Aprobado |
| Usuario bloqueado rechazado | Aprobado |
| Contraseña incorrecta rechazada | Aprobado |

El reporte generado por el perfil smoke se encuentra en:

```text
reports/smoke.html
```

Cada ejecución del perfil reemplaza ese archivo. Para conservar evidencia conjunta, ejecutar los tres escenarios en un mismo comando y adjuntar el reporte resultante al card correspondiente.

Los casos negativos se consideran aprobados cuando la aplicación rechaza correctamente el acceso. Mostrar un mensaje de error esperado no constituye un fallo de la prueba.

Las capturas automáticas se intentan únicamente cuando falla un escenario. Por tanto, no se espera una captura de fallo por cada rechazo de autenticación correcto.