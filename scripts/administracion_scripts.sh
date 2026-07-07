#!/bin/bash

while true
do

clear

echo "=============================================================="
echo "        HERRAMIENTA DE ADMINISTRACIÓN DEL SERVIDOR"
echo "=============================================================="
echo " Usuario : $(whoami)"
echo " Servidor: $(hostname)"
echo " Fecha   : $(date '+%d/%m/%Y %H:%M:%S')"
echo "=============================================================="
echo
echo " [1] Información del sistema"
echo "     Muestra información general del servidor."
echo
echo " [2] Limpieza de archivos"
echo "     Busca y elimina archivos recientes en /home."
echo
echo " [3] Control de recursos"
echo "     Verifica el espacio en disco, archivos e intentos"
echo "     fallidos de inicio de sesión."
echo
echo " [4] Ver reportes"
echo "     Muestra los reportes generados por los scripts."
echo
echo " [5] Salir"
echo
echo "=============================================================="

read -p "Seleccione una opción: " opcion

case $opcion in

1)

    clear
    ./informacion.sh
    ;;

2)

    clear
    ./limpiar_archivos.sh
    ;;

3)

    clear
    ./control_recursos.sh
    ;;

4)

    clear

    echo "================ REPORTES DISPONIBLES ================"

    ls -1 reportes/

    echo
    read -p "Ingrese el nombre del reporte que desea visualizar: " reporte

    if [ -f "reportes/$reporte" ]; then

        clear
        cat "reportes/$reporte"

    else

        echo
        echo "El reporte no existe."

    fi

    ;;

5)

    clear
    echo "Gracias por utilizar la herramienta."
    exit
    ;;

*)

    echo
    echo "Opción inválida."

    ;;

esac

echo
read -p "Presione ENTER para volver al menú..."

done
