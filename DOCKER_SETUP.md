# 🐳 Docker Web Setup

## Inicio Rápido

### 1. Iniciar todos los servicios
```bash
./start.sh
```

O manualmente:
```bash
docker-compose up -d --build
```

### 2. Acceder a las aplicaciones

**Portal Principal:** http://localhost

Desde el portal puedes acceder a:
- **Tatool Web:** Plataforma completa con GUI
- **jsPsych:** Framework JavaScript para experimentos

**Acceso Directo:**
- Tatool Web: http://localhost/tatool
- jsPsych: http://localhost/jspsych

## Estructura del Proyecto

```
psychology-experiments/
├── docker-compose.yml          # Configuración principal
├── start.sh                    # Script de inicio
├── nginx/
│   ├── nginx.conf             # Configuración del proxy
│   └── html/
│       └── index.html         # Portal web principal
├── tatool-web/
│   ├── Dockerfile
│   └── ... (aplicación)
└── jsPsych/
    ├── Dockerfile
    └── ... (aplicación)
```

## Servicios Incluidos

### 1. Web Portal (Nginx) - Puerto 80
- Portal unificado de acceso
- Proxy inverso para todas las aplicaciones
- Página de bienvenida con enlaces directos

### 2. Tatool Web - Puerto interno 3000
- Plataforma completa de experimentos
- Base de datos MongoDB integrada
- Gestión de participantes
- URL: http://localhost/tatool

### 3. jsPsych - Puerto interno 3000
- Framework JavaScript
- Ejemplos y documentación
- URL: http://localhost/jspsych

### 4. MongoDB - Puerto 27017
- Base de datos para Tatool Web
- Persistencia de datos en volumen Docker

## Comandos Docker

### Ver logs de todos los servicios
```bash
docker-compose logs -f
```

### Ver logs de un servicio específico
```bash
docker-compose logs -f tatool-web
docker-compose logs -f jspsych
docker-compose logs -f mongodb
```

### Detener todos los servicios
```bash
docker-compose down
```

### Detener y eliminar volúmenes (⚠️ elimina datos)
```bash
docker-compose down -v
```

### Reiniciar un servicio específico
```bash
docker-compose restart tatool-web
```

### Ver estado de los contenedores
```bash
docker-compose ps
```

### Reconstruir contenedores
```bash
docker-compose up -d --build
```

### Acceder a un contenedor
```bash
docker-compose exec tatool-web sh
docker-compose exec mongodb mongosh
```

## Volúmenes de Datos

Los datos se persisten en volúmenes Docker:

- `tatool-data`: Datos de Tatool Web
- `mongo-data`: Base de datos MongoDB

Para hacer backup:
```bash
docker run --rm -v psychology-experiments_mongo-data:/data -v $(pwd):/backup ubuntu tar czf /backup/mongo-backup.tar.gz /data
```

## Solución de Problemas

### Puerto 80 en uso
Si el puerto 80 está ocupado, edita `docker-compose.yml`:
```yaml
web-portal:
  ports:
    - "8080:80"  # Cambia a otro puerto
```

### Ver errores de construcción
```bash
docker-compose build --no-cache tatool-web
docker-compose build --no-cache jspsych
```

### Reiniciar desde cero
```bash
docker-compose down -v
docker-compose up -d --build
```

### MongoDB no conecta
```bash
# Verificar que MongoDB está corriendo
docker-compose ps mongodb

# Ver logs de MongoDB
docker-compose logs mongodb

# Reiniciar MongoDB
docker-compose restart mongodb
```

## Configuración Avanzada

### Cambiar puertos
Edita `docker-compose.yml` en la sección `ports`:
```yaml
services:
  web-portal:
    ports:
      - "8080:80"  # Puerto personalizado
```

### Variables de entorno
Añade en `docker-compose.yml`:
```yaml
environment:
  - NODE_ENV=production
  - CUSTOM_VAR=valor
```

### Agregar más memoria
```yaml
services:
  tatool-web:
    deploy:
      resources:
        limits:
          memory: 2G
```

## Producción

Para producción, considera:

1. **Usar HTTPS:** Añadir certificados SSL en nginx
2. **Variables de entorno:** Crear archivo `.env`
3. **Backup automático:** Script para MongoDB
4. **Monitoring:** Añadir Prometheus/Grafana
5. **Límites de recursos:** Configurar deploy.resources

## URLs de Referencia

- **Tatool Web:** https://www.tatool-web.com
- **jsPsych:** https://www.jspsych.org
- **Docker:** https://docs.docker.com
- **Nginx:** https://nginx.org/en/docs/

## Licencias

Cada aplicación mantiene su licencia original:
- Tatool Web: Ver tatool-web/LICENSE.md
- jsPsych: Ver jsPsych/license.txt

---

**Actualizado:** Diciembre 2024
**Maintainer:** Sistema de Experimentos de Psicología
