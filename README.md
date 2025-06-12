# n8n Custom Docker Image

Este proyecto permite crear una instancia personalizada de n8n con librerías adicionales pre-instaladas, optimizada para proyectos que requieren funcionalidades específicas no incluidas en la imagen base de n8n.

## 📋 Descripción

n8n es una herramienta de automatización de flujos de trabajo que permite conectar diferentes servicios y APIs. Esta imagen personalizada extiende la funcionalidad base de n8n incluyendo librerías adicionales que facilitan el desarrollo de workflows más complejos y especializados.

## 🚀 Características

- **Basado en la imagen oficial**: Utiliza `n8nio/n8n:latest` como base
- **Librerías pre-instaladas**: Incluye un conjunto de librerías útiles para casos de uso comunes
- **Fácil despliegue**: Listo para usar con Docker
- **Mantenimiento simplificado**: Estructura clara y documentada

## 📦 Librerías Incluidas

La imagen personalizada incluye las siguientes librerías NPM:

- **@supabase/supabase-js**: Cliente oficial de JavaScript para Supabase, ideal para interactuar con bases de datos y servicios de backend
- **axios**: Cliente HTTP popular para realizar peticiones a APIs REST
- **date-fns**: Librería moderna para manipulación y formateo de fechas
- **zod**: Validador de esquemas TypeScript-first para validación de datos

## 🛠️ Uso

### Construcción de la imagen

```bash
docker build -t n8n-custom .
```

### Ejecutar el contenedor

```bash
docker run -d \
  --name n8n-custom \
  -p 5678:5678 \
  -v n8n_data:/home/node/.n8n \
  n8n-custom
```

### Acceso a la interfaz

Una vez que el contenedor esté ejecutándose, puedes acceder a n8n en: `http://localhost:5678`

## 🔧 Personalización

Para agregar librerías adicionales, modifica el archivo `Dockerfile` añadiendo los paquetes deseados al comando `npm install`:

```dockerfile
RUN npm install @supabase/supabase-js axios date-fns zod nueva-libreria
```

## 📁 Estructura del Proyecto

```
n8n-custom/
├── Dockerfile          # Definición de la imagen personalizada
└── README.md          # Este archivo
```

## 🤝 Casos de Uso

Esta imagen personalizada es especialmente útil para:

- **Integración con Supabase**: Workflows que requieren interacción con bases de datos Supabase
- **Peticiones HTTP avanzadas**: Uso de axios para llamadas a APIs complejas
- **Manipulación de fechas**: Workflows que requieren cálculos o formateo de fechas
- **Validación de datos**: Workflows que necesitan validar esquemas de datos complejos

## 📝 Notas

- La imagen mantiene la configuración de usuario `node` para seguir las mejores prácticas de seguridad
- Todas las librerías se instalan globalmente y están disponibles para usar en los workflows de n8n
- La imagen se basa en la versión más reciente de n8n oficial

