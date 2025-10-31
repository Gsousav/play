# Planificador de Viajes

Aplicación móvil desarrollada con Flutter para la gestión y visualización de información de viajes. La aplicación permite consultar detalles de vuelos, alojamientos e itinerarios de forma organizada y fácil de usar.

## Descripción

Planificador de Viajes es una aplicación multiplataforma construida con Flutter que facilita la organización de información relacionada con viajes. Los usuarios pueden acceder a:

- Información detallada de vuelos (principales y parciales)
- Detalles de alojamientos y hoteles
- Itinerarios completos con paradas y actividades programadas

La aplicación carga los datos desde un archivo JSON local y presenta la información de manera clara e intuitiva mediante una interfaz moderna basada en Material Design 3.

## Características

### Gestión de Vuelos
- Visualización de vuelos principales y vuelos parciales
- Información detallada de aerolíneas, horarios y rutas
- Integración con servicios de mapas para localización de aeropuertos

### Gestión de Alojamientos
- Lista de hoteles con detalles completos
- Información de ubicación y servicios disponibles
- Acceso rápido a mapas para visualizar ubicaciones

### Itinerarios
- Vista organizada de actividades por día
- Detalles de paradas y puntos de interés
- Navegación fluida entre diferentes secciones

### Interfaz de Usuario
- Diseño moderno con Material Design 3
- Navegación mediante barra inferior con tres secciones principales
- Soporte para temas claro y oscuro (persistencia con SharedPreferences)
- Efectos de blur y gradientes para una experiencia visual atractiva
- Animaciones suaves en transiciones entre secciones
- Orientación bloqueada en modo vertical

## Requisitos del Sistema

### Desarrollo
- Flutter SDK 3.9.2 o superior
- Dart SDK compatible
- Android Studio, Visual Studio Code o cualquier editor compatible con Flutter
- Git para control de versiones

### Plataformas Soportadas
- Android (mínimo API nivel 21)
- iOS (mínimo iOS 12.0)
- Web
- macOS
- Windows
- Linux

## Instalación

### Prerrequisitos

Asegúrate de tener Flutter instalado en tu sistema. Si no lo tienes, sigue las instrucciones oficiales en [Flutter Installation Guide](https://docs.flutter.dev/get-started/install).

Verifica la instalación ejecutando:

```bash
flutter doctor
```

### Pasos de Instalación

1. **Clonar el repositorio**

```bash
git clone <url-del-repositorio>
cd trip_planner
```

2. **Instalar dependencias**

```bash
flutter pub get
```

3. **Verificar configuración**

```bash
flutter doctor -v
```

4. **Ejecutar la aplicación**

Para ejecutar en un dispositivo o emulador conectado:

```bash
flutter run
```

Para ejecutar en una plataforma específica:

```bash
flutter run -d <device-id>
```

Para listar dispositivos disponibles:

```bash
flutter devices
```

## Estructura del Proyecto

```
lib/
├── constants/
│   └── app_constants.dart          # Constantes de la aplicación
├── main.dart                       # Punto de entrada de la aplicación
├── models/
│   ├── activity.dart               # Modelo de actividad
│   ├── flight.dart                 # Modelo de vuelo
│   ├── hotel.dart                  # Modelo de hotel
│   ├── itinerary_day.dart          # Modelo de día de itinerario
│   ├── itinerary_stop.dart         # Modelo de parada del itinerario
│   └── trip_data.dart              # Modelo principal de datos del viaje
├── screens/
│   ├── flights_screen.dart         # Pantalla de vuelos
│   ├── home_screen.dart            # Pantalla principal con navegación
│   ├── hotels_screen.dart          # Pantalla de alojamientos
│   └── itinerary_screen.dart       # Pantalla de itinerarios
└── services/
    ├── theme_service.dart          # Servicio de gestión de temas
    └── trip_data_service.dart      # Servicio de carga y validación de datos

assets/
├── tripData.json                   # Archivo JSON con los datos del viaje
├── appleMaps.png                   # Imagen para integración con Apple Maps
└── googleMaps.png                  # Imagen para integración con Google Maps
```

## Dependencias Principales

- **flutter**: Framework de desarrollo multiplataforma
- **cupertino_icons**: Iconos estilo iOS
- **http**: Cliente HTTP para solicitudes de red
- **shared_preferences**: Almacenamiento local de preferencias
- **provider**: Gestión de estado reactiva
- **url_launcher**: Apertura de URLs y servicios externos

## Configuración de Datos

Los datos del viaje se cargan desde el archivo `assets/tripData.json`. El formato esperado incluye tres secciones principales:

- `flights`: Array de objetos de vuelo con información de aerolínea, origen, destino, fechas y horarios
- `hotels`: Array de objetos de hotel con detalles de alojamiento y ubicación
- `itinerary`: Array de objetos de itinerario con actividades y paradas organizadas por día

El servicio `TripDataService` se encarga de cargar y validar estos datos al iniciar la aplicación.

## Desarrollo

### Ejecutar Tests

```bash
flutter test
```

### Análisis de Código

```bash
flutter analyze
```

### Construir para Producción

**Android:**

```bash
flutter build apk --release
```

**iOS:**

```bash
flutter build ios --release
```

**Web:**

```bash
flutter build web --release
```

## Arquitectura

La aplicación sigue una arquitectura basada en widgets de Flutter con separación de responsabilidades:

- **Models**: Define la estructura de datos y métodos de serialización/deserialización
- **Services**: Contiene la lógica de negocio y gestión de datos
- **Screens**: Widgets de nivel superior que representan las diferentes vistas de la aplicación
- **Constants**: Valores constantes utilizados en toda la aplicación

El estado se gestiona principalmente mediante `StatefulWidget` y `Provider` para temas y preferencias globales.

## Personalización

### Modificar el Tema

Los colores del tema se configuran en `main.dart` mediante `ColorScheme.fromSeed`. Puedes personalizar el color base cambiando el `seedColor`.

### Agregar Nuevas Secciones

Para agregar nuevas secciones a la navegación:

1. Actualiza el enum `HomeSection` en `home_screen.dart`
2. Agrega el nuevo widget de pantalla en `screens/`
3. Actualiza los métodos `_getCurrentScreen()`, `_getAppBarTitle()` e `_getAppBarIcon()`
4. Agrega el nuevo elemento a `_CustomBottomNavigationBar`

### Modificar Estructura de Datos

Para agregar nuevos campos a los modelos:

1. Actualiza el modelo correspondiente en `models/`
2. Modifica el método `fromJson()` para incluir el nuevo campo
3. Actualiza el método `toJson()` si es necesario
4. Modifica el archivo `assets/tripData.json` con los nuevos datos

## Troubleshooting

### Error al cargar datos

Si la aplicación muestra un error al cargar los datos:

1. Verifica que el archivo `assets/tripData.json` existe y tiene el formato correcto
2. Asegúrate de que el archivo está declarado en `pubspec.yaml` en la sección `assets`
3. Ejecuta `flutter pub get` y reinicia la aplicación
4. Verifica que el JSON es válido usando un validador online

### Problemas con dependencias

Si encuentras problemas con las dependencias:

```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Problemas de compilación en iOS

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter pub get
```

## Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Crea un fork del proyecto
2. Crea una rama para tu característica (`git checkout -b feature/NuevaCaracteristica`)
3. Realiza tus cambios y commits descriptivos
4. Push a la rama (`git push origin feature/NuevaCaracteristica`)
5. Abre un Pull Request

## Licencia

Este proyecto es de uso privado. Todos los derechos reservados.

## Contacto

Para preguntas o sugerencias, por favor contacta al equipo de desarrollo.

---

**Versión**: 1.0.0+1

**Última actualización**: 2025