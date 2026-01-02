#!/bin/bash

echo "🧠 Psychology Experiments Platform - Docker Setup"
echo "=================================================="
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Error: Docker no está instalado"
    echo "   Instala Docker desde: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is installed
COMPOSE_CMD=""
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
elif docker compose version &> /dev/null 2>&1; then
    COMPOSE_CMD="docker compose"
else
    echo "❌ Error: Docker Compose no está instalado"
    echo "   Instala Docker Compose desde: https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker y Docker Compose detectados"
echo ""

# Stop any existing containers
echo "🛑 Deteniendo contenedores existentes..."
$COMPOSE_CMD down 2>/dev/null

# Build and start containers
echo ""
echo "🔨 Construyendo e iniciando contenedores..."
echo "   Esto puede tomar varios minutos la primera vez..."
echo ""

$COMPOSE_CMD up -d --build

# Wait for services to be ready
echo ""
echo "⏳ Esperando que los servicios estén listos..."
sleep 10

# Check service status
echo ""
echo "📊 Estado de los servicios:"
echo ""
$COMPOSE_CMD ps

echo ""
echo "✨ ¡Listo! Las aplicaciones están disponibles:"
echo ""
echo "   🌐 Portal Principal:  http://localhost:8080"
echo "   📱 Tatool Web:        http://localhost:8080/tatool"
echo "   🎯 jsPsych:           http://localhost:8080/jspsych"
echo ""
echo "   💾 MongoDB:           localhost:27017"
echo "   🔗 Acceso directo:    Tatool (3003) | jsPsych (3006)"
echo ""
echo "📝 Comandos útiles:"
echo "   Ver logs:            $COMPOSE_CMD logs -f"
echo "   Detener servicios:   $COMPOSE_CMD down"
echo "   Reiniciar:           $COMPOSE_CMD restart"
echo "   Ver estado:          $COMPOSE_CMD ps"
echo ""
echo "🔍 Accede a http://localhost para comenzar"
echo ""
