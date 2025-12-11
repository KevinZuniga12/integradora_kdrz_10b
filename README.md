# 📍 Puntos de Interés

Aplicación móvil Flutter para visualizar y gestionar puntos de interés en Google Maps.

## 📖 Descripción

Proyecto integradora que permite registrar lugares de interés (cafeterías, bibliotecas, etc.), visualizarlos en un mapa interactivo y gestionar la información mediante una API REST.

**Tecnologías:** Flutter, Node.js/Express, Google Maps API

## 🚀 Instalación

### 1. Backend
```bash
cd backend
npm install
npm start  # Servidor en http://localhost:3000
```

### 2. Google Maps API Key
1. Obtén tu key en [Google Cloud Console](https://console.cloud.google.com/)
2. Habilita: Maps SDK for Android, Maps SDK for iOS, Maps JavaScript API
3. Agrega en `android/app/src/main/AndroidManifest.xml` y `web/index.html`
   
⚠️ Ejecuta `.\clean_api_keys.ps1` antes de commit para proteger tu key

### 3. Flutter App
```bash
flutter pub get
flutter run
```

Configura URL del backend en `lib/services/places_api.dart` según tu entorno:
- Android emulator: `http://10.0.2.2:3000`
- iOS/Web: `http://localhost:3000`

## 📱 Funcionalidades

- **HomeScreen**: Menú principal
- **PlacesListScreen**: Lista de lugares
- **PlacesMapScreen**: Mapa interactivo con markers
- **AddPlaceScreen**: Formulario para agregar lugares

## 🔌 API Backend

**Endpoints disponibles:**
- `GET /places` - Obtener todos los lugares
- `POST /places` - Crear lugar (body: name, description, lat, lng)
- `DELETE /places/:id` - Eliminar lugar

**Iniciar servidor:**
```bash
cd backend
npm install
npm start  # Puerto 3000
```
