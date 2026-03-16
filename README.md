# Pokedex App

Aplicacion mobile desarrollada en Flutter para iOS y Android inspirada en una Pokedex clasica. El proyecto consume datos de `PokeAPI`, permite explorar el listado de Pokemon, ver el detalle de cada uno, aplicar busqueda y filtros, guardar favoritos localmente y recorrer un onboarding inicial.

## Que contiene el proyecto

El proyecto incluye las siguientes funcionalidades principales:

- Onboarding inicial.
- Listado de Pokemon con carga incremental.
- Busqueda y filtros dentro de la Pokedex.
- Pantalla de detalle con informacion relevante del Pokemon.
- Seccion de favoritos persistida localmente.
- Internacionalizacion con soporte para espanol e ingles.

## Tecnologias utilizadas

- `Flutter` como framework principal para UI multiplataforma.
- `Dart` como lenguaje de desarrollo.
- `Riverpod` y `flutter_riverpod` para manejo de estado y dependencias.
- `GoRouter` para navegacion declarativa.
- `Dio` para consumo de API y manejo centralizado de errores HTTP.
- `Freezed` y `json_serializable` para modelos inmutables y parseo tipado.
- `SharedPreferences` para persistencia local de favoritos.
- `intl` y `flutter_localizations` para localizacion.
- `build_runner` y generadores de Riverpod/Freezed para codigo derivado.
- `very_good_analysis` para mantener reglas de calidad y consistencia.

## Arquitectura utilizada

La aplicacion sigue un enfoque de `Clean Architecture`, separado en 3 capas principales: `ui`, `domain` y `data`.

No elegi una organizacion `feature-first` porque es una app relativamente simple y varias pantallas comparten los mismos modelos, repositorios y fuentes de datos. En este contexto, una estructura transversal por capas resulto mas clara, mas liviana de mantener y suficiente para la complejidad real del proyecto.

### Estructura general

- `ui/`: pantallas, widgets y composicion visual.
- `domain/`: modelos y contratos del negocio.
- `data/`: datasources remotos/locales e implementaciones de repositorios.
- `provider/`: providers e inyeccion de dependencias con Riverpod.
- `core/`: utilidades compartidas, tema, red y widgets base.
- `router/`: configuracion de rutas y navegacion.
- `l10n/`: archivos de localizacion y clases generadas.

### Flujo de datos

El flujo principal de la app sigue esta idea:

1. La capa `ui` solicita informacion mediante providers.
2. Los providers delegan la logica a repositorios o datasources.
3. La capa `data` consulta `PokeAPI` o almacenamiento local.
4. La respuesta se transforma a modelos del dominio.
5. La UI reacciona al estado con Riverpod y renderiza loading, data o error.

### Por que elegi esta arquitectura

- Evita mezclar logica de negocio con widgets.
- Hace mas simple evolucionar funcionalidades nuevas.
- Permite centralizar red, persistencia y manejo de errores.
- Mantiene la app ordenada a medida que crece.
- Evita duplicar estructuras por feature cuando varias partes de la app reutilizan las mismas entidades y repositorios.

## Uso de IA en el proyecto

Para este proyecto utilice `Cursor` como herramienta de asistencia. La IA no se uso para generar codigo sin criterio, sino principalmente para planificar y bajar a tierra decisiones de implementacion en las funcionalidades mas extensas.

### Como la use

- Para armar planes de implementacion antes de desarrollar features grandes.
- Para descomponer funcionalidades en pasos concretos y especificos.
- Para validar estructura, consistencia entre capas y orden del flujo.
- Para acelerar tareas repetitivas como documentacion, refinamiento de nombres y revisiones puntuales.

### Rules y criterios que segui

- Mantener separacion clara entre `ui`, `domain`, `data` y `provider`.
- No hardcodear textos visibles al usuario y usar `AppLocalizations`.
- Centralizar la logica de red y sus errores en una capa dedicada.
- Mantener estado y dependencias con Riverpod en lugar de dispersar logica en widgets.
- Usar modelos tipados y codigo generado para reducir errores manuales.
- Tomar a la IA como apoyo para planificar, no como reemplazo de criterio tecnico.

En resumen, la IA me sirvio sobre todo para pensar mejor la implementacion de las funcionalidades mas grandes, hacer el trabajo mas especifico desde el inicio y reducir ambiguedades antes de escribir codigo.

## Capas de seguridad utilizadas

Como la app consume una API publica y no maneja autenticacion ni datos sensibles del usuario, el foco de seguridad estuvo en robustez de aplicacion, control de errores y manejo defensivo de datos.

### 1. Manejo defensivo de red con Dio

- Se centralizo el acceso HTTP en un cliente dedicado.
- Se configuraron `timeouts` de conexion y recepcion.
- Se mapearon errores de `Dio` a excepciones de aplicacion mas claras.
- Se validan respuestas vacias para evitar fallos silenciosos.

### 2. Manejo de errores de aplicacion

- Los errores de red se transforman en excepciones controladas.
- La app evita que errores crudos de infraestructura queden mezclados en la UI.
- Esto permite mostrar estados previsibles y mantener una mejor experiencia de usuario.

### 3. Widgets de error con Riverpod

- Los providers exponen estados `loading`, `data` y `error`.
- La interfaz reacciona a esos estados con widgets especificos.
- Esto evita crashes por estados no contemplados y hace mas segura la renderizacion.

### 4. Persistencia local acotada

- Solo se persisten favoritos en almacenamiento local mediante `SharedPreferences`.
- No se guardan tokens, credenciales ni informacion sensible.
- La persistencia se hace sobre datos controlados y serializados.

### 5. Tipado y consistencia de datos

- Se usan modelos fuertemente tipados para parsear respuestas.
- Esto reduce errores por estructuras inesperadas o campos mal interpretados.
- El uso de generacion de codigo ayuda a mantener consistencia entre modelos y JSON.

## Resumen

Este proyecto busca mostrar una base mobile bien organizada, mantenible y escalable, con foco en experiencia de usuario, arquitectura clara, manejo correcto del estado, internacionalizacion y una implementacion prolija del consumo de API.

## Como correr el proyecto

### Requisitos

- Tener instalado `Flutter SDK`.
- Tener configurado un entorno para ejecutar `iOS` y/o `Android`.
- Verificar la instalacion con `flutter doctor`.

### Pasos

1. Clonar el repositorio.
2. Instalar dependencias:

```bash
flutter pub get
```

3. Ejecutar la app:

```bash
flutter run
```

### Comandos utiles

Si necesitás regenerar archivos generados:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Si necesitás regenerar localizaciones:

```bash
flutter gen-l10n
```