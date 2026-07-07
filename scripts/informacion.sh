#!/bin/bash
REPORTE="$HOME/reportes/informacion.txt"

exec > >(tee -a "$REPORTE")
exec 2>&1


echo "=========================================" >> "$REPORTE"
echo "Fecha: $(date)" >> "$REPORTE"
echo "Usuario: $(whoami)" >> "$REPORTE"
echo "=========================================" >> "$REPORTE"

echo "======================================"
echo "INFORMACION DEL SISTEMA"
echo "======================================"

usuario=$(whoami)
hostname=$(hostname)
fecha=$(date)
kernel=$(uname -r)
arquitectura=$(uname -m)
version=$(grep PRETTY_NAME /etc/os-release | cut -d'"' -f2)
ip=$(hostname -I)

echo "Usuario actual:  $usuario"
echo "Servidor:        $hostname"
echo "Fecha y hora:    $fecha"
echo "Versión Kernel:  $kernel"
echo "Arquitectura:    $arquitectura"
echo "Version Ubuntu:  $version"
echo "Direccion IP:    $ip"


echo "" >> "$REPORTE"
