# 🚀 Quick Start Guide

## Requisitos
- Docker instalado ([Get Docker](https://docs.docker.com/get-docker/))
- Docker Compose instalado (incluido en Docker Desktop)
- Puertos disponibles: 80, 3003, 3004, 27017

## Inicio en 3 Pasos

### 1️⃣ Clonar o navegar al directorio
```bash
cd /home/arkantu/docker/psychology-experiments
```

### 2️⃣ Iniciar los servicios
```bash
./start.sh
```

### 3️⃣ Abrir el navegador
```
http://localhost
```

## 🎯 Acceso Rápido

| Aplicación | URL | Descripción |
|------------|-----|-------------|
| **Portal Principal** | http://localhost | Portal de acceso unificado |
| **Tatool Web** | http://localhost/tatool | Plataforma completa con GUI |
| **jsPsych** | http://localhost/jspsych | Framework JavaScript |

## 📝 Comandos Útiles

```bash
# Ver estado
docker-compose ps

# Ver logs en tiempo real
docker-compose logs -f

# Detener servicios
docker-compose down

# Reiniciar
docker-compose restart

# Ayuda completa
./help.sh
```

## ❓ Problemas Comunes

### Puerto 80 ocupado
```bash
# Editar docker-compose.yml, cambiar:
ports:
  - "8080:80"  # Usar otro puerto
```

### Servicios no inician
```bash
# Ver logs de errores
docker-compose logs

# Reconstruir desde cero
docker-compose down -v
docker-compose up -d --build
```

### MongoDB no conecta
```bash
# Reiniciar MongoDB
docker-compose restart mongodb

# Ver logs
docker-compose logs mongodb
```

## 📖 Documentación Completa

- [DOCKER_SETUP.md](DOCKER_SETUP.md) - Guía completa de Docker
- [README.md](README.md) - Información de las aplicaciones
- [SYSTEMS_INVENTORY.md](SYSTEMS_INVENTORY.md) - Detalles técnicos

## 🆘 Soporte

Para más información sobre cada aplicación:
- Tatool Web: https://www.tatool-web.com
- jsPsych: https://www.jspsych.org

---
✨ **Listo para empezar a crear experimentos psicológicos!**
