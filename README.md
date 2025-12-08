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

- **countries-and-timezones**: Librería para trabajar con zonas horarias y países (v3.8.0)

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

Para agregar librerías adicionales, se recomienda seguir el patrón establecido en el `Dockerfile` para asegurar la persistencia y correcta carga de los módulos:

1. Instalar el paquete en `/data`
2. Crear un enlace simbólico hacia `node_modules` de n8n
3. Ajustar permisos

Ejemplo en Dockerfile:

```dockerfile
RUN npm --prefix /data install nombre-libreria
RUN ln -sf /data/node_modules/nombre-libreria /usr/local/lib/node_modules/n8n/node_modules/nombre-libreria
RUN chown -R node:node /data/node_modules
```

## 📁 Estructura del Proyecto

```
n8n-custom/
├── Dockerfile          # Definición de la imagen personalizada
└── README.md          # Este archivo
```

## 🤝 Casos de Uso

Esta imagen personalizada es especialmente útil para:

- **Gestión de Zonas Horarias**: Workflows que requieren información precisa sobre países y sus zonas horarias.

## 📝 Notas

- La imagen mantiene la configuración de usuario `node` para seguir las mejores prácticas de seguridad
- Todas las librerías se instalan globalmente y están disponibles para usar en los workflows de n8n
- La imagen se basa en la versión más reciente de n8n oficial
