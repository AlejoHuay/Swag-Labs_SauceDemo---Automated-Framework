# Pruebas automatizadas de SauceDemo

El equipo verifica [SauceDemo](https://www.saucedemo.com/) desde Chrome con Ruby y Cucumber.
La suite contiene **8 archivos Gherkin y 38 casos ejecutables**, de los cuales **9 son smoke y 29 de regresión**.
Cada fila de `Examples` genera un caso independiente. Una tabla de datos dentro de un paso pertenece a un solo caso.

| Archivo en `features/smoke/` | Casos | Smoke |
| --- | ---: | ---: |
| login.feature | 7 | 3 |
| access_control.feature | 1 | 1 |
| inventory.feature | 13 | 3 |
| cart_item_details.feature | 1 | 0 |
| catalog_sorting.feature | 4 | 0 |
| product_detail.feature | 1 | 0 |
| checkout.feature | 9 | 1 |
| logout.feature | 2 | 1 |

## Ejecución desde PowerShell

Desde la raíz, verificar el entorno previamente instalado y abrir una sesión técnica en `about:blank` con cierre automático.

```powershell
ruby scripts/check_environment.rb
bundle check
bundle exec ruby scripts/check_browser.rb
```

Configurar los cinco datos de demostración en cada nueva terminal. El usuario desconocido debe ser inexistente y la contraseña incorrecta debe ser distinta de la válida. Si falta una variable, `ENV.fetch` interrumpe el paso que la necesita.

```powershell
$env:TEST_USERNAME = 'standard_user'
$env:TEST_PASSWORD = 'secret_sauce'
$env:LOCKED_OUT_USERNAME = 'locked_out_user'
$env:INVALID_PASSWORD = 'incorrect_password_for_test'
$env:UNKNOWN_USERNAME = 'unknown_user_for_auth_test'
```

Los perfiles de [cucumber.yml](config/cucumber.yml) imprimen los resultados en consola y reemplazan su propio reporte HTML.

| Comando | Alcance | Reporte |
| --- | --- | --- |
| `bundle exec cucumber -p dry_run` | Carga y correspondencia de pasos sin abrir Chrome. Revisar pasos indefinidos o ambiguos. | `reports/dry_run.html` |
| `bundle exec cucumber -p smoke` | Solo escenarios con `@smoke` | `reports/smoke.html` |
| `bundle exec cucumber -p default` | Todos los casos bajo `features/` | `reports/default.html` |

Para filtrar por etiqueta o ejecutar únicamente autenticación y acceso sin cargar perfiles, elegir el comando correspondiente.

```powershell
bundle exec cucumber -p default --tags '@regression'
bundle exec cucumber features/smoke/login.feature features/smoke/access_control.feature -P --publish-quiet
$LASTEXITCODE
```

El primer comando reemplaza `default.html` con la selección filtrada. El segundo imprime en consola. Consultar `$LASTEXITCODE` inmediatamente después del comando que interese y comprobar el número de casos ejecutados.

## Estructura y Page Object Model

- `Gemfile` y `Gemfile.lock` fijan las dependencias. `config/` define perfiles, variables y driver.
- `features/smoke/` reúne ambos tipos de pruebas. Las etiquetas determinan la selección.
- `features/step_definitions/` conecta el Gherkin con las acciones y las aserciones de RSpec.
- `features/pages/` implementa Page Object Model. Las clases heredan de `BasePage`, que integra Capybara. Cada objeto concentra los localizadores y acciones de su pantalla o componente.
- `features/support/env.rb` carga el soporte y registra el driver. `hooks.rb` prepara y adjunta evidencias antes de que Capybara limpie la sesión.
- `scripts/` contiene diagnósticos independientes. `reports/` guarda HTML y `screenshots/` los PNG de fallos si había navegador. Ambos directorios excluyen los resultados de Git.
- `docs/` reúne [arquitectura](docs/architecture.md), [flujo de trabajo](docs/team_workflow.md), [criterios de autenticación](docs/authentication_acceptance.md) y [guion de la demo](docs/demo/README.md).

Por ejemplo, `LoginPage#sign_in` envía el formulario. El paso compartido de catálogo llama a `InventoryPage#catalog_shown_with?` para comprobar la ruta, el título exacto y seis productos visibles. Capybara espera las condiciones y Selenium WebDriver controla Chrome.

## Entorno y dependencias

| Componente | Versión fijada |
| --- | --- |
| Ruby x64 (RubyInstaller con Devkit) | 3.0.2 |
| RubyGems | 3.2.22 |
| cucumber | 9.2.1 |
| capybara | 3.40.0 |
| selenium-webdriver | 4.26.0 |
| selenium | 0.2.11 |
| rspec | 3.13.2 |
| capybara-screenshot | 1.0.27 |

Windows 10, MSYS2 y MinGW fueron declarados como entorno base. Ruby, arquitectura,
RubyGems y las seis gemas fueron comprobados; no se reinstaló ni modificó el sistema.
Bundler 2.2.22 está disponible. `Gemfile.lock` se generó realmente mediante
`bundle lock --local`; `bundle check` confirmó la resolución local.
La gema `selenium` se conserva con `require: false`; la integración usa únicamente
`selenium-webdriver`. No utilizar `Bundler.require` para cargar indiscriminadamente gemas.

No instalar, actualizar ni agregar dependencias sin autorización del equipo.
Si falta una versión, registrar el error y acordar el cambio mínimo antes de actuar.
El lockfile pertenece al repositorio; no editarlo manualmente.

## Variables desde PowerShell

Ejecutar desde la raíz del proyecto:

```powershell
$env:BASE_URL = 'https://www.saucedemo.com'
$env:HEADLESS = 'false'
$env:WAIT_TIME = '10'
```

Estos son los valores predeterminados. `HEADLESS` admite true/false sin distinguir
mayúsculas. `WAIT_TIME` admite números finitos positivos en segundos, usando punto
decimal. `BASE_URL` debe ser HTTP/HTTPS con host, sin credenciales, query ni fragmento.
No se utiliza dotenv. Las variables afectan solamente a la sesión de PowerShell y
sus procesos hijos. Para volver a los valores predeterminados:

```powershell
Remove-Item Env:BASE_URL, Env:HEADLESS, Env:WAIT_TIME -ErrorAction SilentlyContinue
```

Chrome se busca en PATH, ubicaciones habituales de Windows y caché local de Selenium.
ChromeDriver se busca en PATH y en esa caché. En caché se elige la versión más alta
disponible de cada componente. Si no son compatibles, indicar una pareja compatible
ya instalada con `CHROME_BINARY` y `CHROMEDRIVER_PATH` (rutas completas a los `.exe`).
Una variable explícita inválida produce un error, no una búsqueda alternativa.

El framework utiliza Chrome y ChromeDriver locales sin descargas automáticas. Si falta un componente, acordar el cambio antes de instalarlo.
