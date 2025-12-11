const express = require('express');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Base de datos en memoria (simulada)
let places = [
  {
    id: 1,
    name: "Cafetería UTEZ",
    description: "Café, snacks y enchufes",
    lat: 18.88156,
    lng: -99.22027
  },
  {
    id: 2,
    name: "Papelería Express",
    description: "Copias e impresiones",
    lat: 18.88200,
    lng: -99.22100
  },
  {
    id: 3,
    name: "Biblioteca Central",
    description: "Área de estudio y libros",
    lat: 18.88100,
    lng: -99.21950
  }
];

let nextId = 4;

// Ruta de prueba
app.get('/', (req, res) => {
  res.json({
    message: 'API de Puntos de Interés',
    version: '1.0.0',
    endpoints: {
      'GET /places': 'Obtener todos los lugares',
      'GET /places/:id': 'Obtener un lugar por ID',
      'POST /places': 'Crear un nuevo lugar',
      'DELETE /places/:id': 'Eliminar un lugar'
    }
  });
});

// GET /places - Obtener todos los lugares
app.get('/places', (req, res) => {
  res.json(places);
});

// GET /places/:id - Obtener un lugar por ID
app.get('/places/:id', (req, res) => {
  const id = parseInt(req.params.id);
  const place = places.find(p => p.id === id);
  
  if (!place) {
    return res.status(404).json({ error: 'Lugar no encontrado' });
  }
  
  res.json(place);
});

// POST /places - Crear un nuevo lugar
app.post('/places', (req, res) => {
  const { name, description, lat, lng } = req.body;
  
  // Validaciones
  if (!name || !description || lat === undefined || lng === undefined) {
    return res.status(400).json({
      error: 'Faltan campos requeridos',
      required: ['name', 'description', 'lat', 'lng']
    });
  }
  
  if (typeof lat !== 'number' || typeof lng !== 'number') {
    return res.status(400).json({
      error: 'lat y lng deben ser números'
    });
  }
  
  if (lat < -90 || lat > 90) {
    return res.status(400).json({
      error: 'La latitud debe estar entre -90 y 90'
    });
  }
  
  if (lng < -180 || lng > 180) {
    return res.status(400).json({
      error: 'La longitud debe estar entre -180 y 180'
    });
  }
  
  const newPlace = {
    id: nextId++,
    name,
    description,
    lat,
    lng
  };
  
  places.push(newPlace);
  res.status(201).json(newPlace);
});

// DELETE /places/:id - Eliminar un lugar
app.delete('/places/:id', (req, res) => {
  const id = parseInt(req.params.id);
  const index = places.findIndex(p => p.id === id);
  
  if (index === -1) {
    return res.status(404).json({ error: 'Lugar no encontrado' });
  }
  
  places.splice(index, 1);
  res.json({ message: 'Lugar eliminado correctamente' });
});

// Manejo de rutas no encontradas
app.use((req, res) => {
  res.status(404).json({ error: 'Ruta no encontrada' });
});

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`✅ Servidor corriendo en http://localhost:${PORT}`);
  console.log(`📍 Lugares iniciales: ${places.length}`);
  console.log(`\nEndpoints disponibles:`);
  console.log(`  GET    http://localhost:${PORT}/places`);
  console.log(`  POST   http://localhost:${PORT}/places`);
  console.log(`  DELETE http://localhost:${PORT}/places/:id`);
});
