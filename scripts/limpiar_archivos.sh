#!/bin/bash
REPORTE="$HOME/reportes/limpiar_archivos.txt"

exec > >(tee -a "$REPORTE")
exec 2>&1


echo "=========================================" >> "$REPORTE"
echo "Fecha: $(date)" >> "$REPORTE"
echo "Usuario: $(whoami)" >> "$REPORTE"
echo "=========================================" >> "$REPORTE"






#-------------------------------

# Variables

RUTA="/home"
DIAS=7
archivos=()

# Función: Buscar archivos

buscar_archivos(){

    echo "Buscando archivos en $RUTA creados/modificados en los últimos $DIAS días..."
    echo ""

    mapfile -t archivos < <(find "$RUTA" -type f -mtime -"$DIAS" 2>/dev/null)

    if [ ${#archivos[@]} -eq 0 ]; then
        echo "No se encontraron archivos."
        return 1
    fi

    echo "Archivos encontrados:"
    echo ""

    contador=1

    for archivo in "${archivos[@]}"
    do
        nombre=$(basename "$archivo")
        fecha=$(stat -c %y "$archivo" | cut -d' ' -f1)
        usuario=$(stat -c %U "$archivo")

        echo "$contador) Archivo: $nombre | Creado: $fecha | Usuario: $usuario"
        
        contador=$((contador+1))
    done
}

# Función: Eliminar archivo

eliminar_archivo(){

    if [ ${#archivos[@]} -eq 0 ]; then
        echo "Primero debe buscar archivos."
        return
    fi

    echo ""
    read -p "Seleccione el número del archivo que desea eliminar: " opcion

    if ! [[ "$opcion" =~ ^[0-9]+$ ]]; then
        echo "Debe ingresar un número."
        return
    fi


    if [ "$opcion" -lt 1 ] || [ "$opcion" -gt ${#archivos[@]} ]; then
        echo "Opción inválida."
        return
    fi


    archivo="${archivos[$((opcion-1))]}"

    echo ""
    echo "Archivo seleccionado:"
    echo "$archivo"

    read -p "¿Está seguro de eliminarlo? (S/N): " confirmar


    if [[ "$confirmar" =~ ^[Ss]$ ]]; then

        rm -f "$archivo"

        echo "Archivo eliminado correctamente."

    else

        echo "Operación cancelada."

    fi

}


# Menú principal

while true
do

    echo ""
    echo "=============================="
    echo "   LIMPIADOR DE ARCHIVOS"
    echo "=============================="
    echo "1) Buscar archivos últimos 7 días"
    echo "2) Eliminar archivo"
    echo "3) Salir"
    echo "=============================="

    read -p "Seleccione una opción: " menu


    case $menu in

        1)
            buscar_archivos
            ;;

        2)
            eliminar_archivo
            ;;

        3)
            echo "Saliendo..."
            exit
            ;;

        *)
            echo "Opción incorrecta."
            ;;

    esac

done

echo "" >> "$REPORTE"
