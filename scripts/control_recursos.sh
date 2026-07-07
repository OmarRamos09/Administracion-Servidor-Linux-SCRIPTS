#!/bin/bash
REPORTE="$HOME/reportes/control_recursos.txt"



exec > >(tee -a "$REPORTE")
exec 2>&1


echo "=========================================" >> "$REPORTE"
echo "Fecha: $(date)" >> "$REPORTE"
echo "Usuario: $(whoami)" >> "$REPORTE"
echo "=========================================" >> "$REPORTE"



#-----------------------------------------
# Función: Verificar espacio en disco
#-----------------------------------------

verificar_disco(){

    uso=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

    echo "========== ESPACIO EN DISCO =========="
    echo "Uso actual del disco: $uso%"

    if [ "$uso" -lt 70 ]; then

        echo "Estado: Espacio suficiente."

    elif [ "$uso" -ge 70 ] && [ "$uso" -lt 90 ]; then

        echo "Estado: Advertencia, poco espacio disponible."

    else

        echo "Estado: CRÍTICO. Se recomienda liberar espacio."

    fi

    echo ""

}

#-----------------------------------------
# Función: Verificar existencia de archivo
#-----------------------------------------

verificar_archivo(){

    echo "========== VERIFICAR ARCHIVO =========="

    read -p "Ingrese el nombre del archivo: " archivo

    resultado=$(find /home -type f -name "$archivo" 2>/dev/null)

    if [ -n "$resultado" ]; then

        echo "El archivo existe."
        echo "Ubicación:"
        echo "$resultado"

    else
      
        echo "El archivo no existe en /home."
    fi

    echo ""

}
 
#-----------------------------------------
# Función: Verificar intentos fallidos
#-----------------------------------------

verificar_intentos(){

    echo "===== INTENTOS FALLIDOS DE INICIO DE SESIÓN ====="

    if [ -f /var/log/auth.log ]; then

        intentos=$(grep "Failed password" /var/log/auth.log | wc -l)

    else

        intentos=$(journalctl -u ssh --no-pager 2>/dev/null | grep "Failed password" | wc -l)

    fi

    echo "Intentos fallidos detectados: $intentos"

    if [ "$intentos" -ge 10 ]; then

        echo "ALERTA: Posible ataque de fuerza bruta."

    else

        echo "Estado: No se detectan intentos sospechosos."

    fi

    echo ""

}

#-----------------------------------------
# Programa principal
#-----------------------------------------

echo "==========================================="
echo " CONTROL DE RECURSOS DEL SERVIDOR"
echo "==========================================="
echo ""

verificar_disco
verificar_archivo
verificar_intentos

echo "Verificación finalizada."


echo "" >> "$REPORTE"
