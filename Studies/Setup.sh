#!/bin/bash

opcoes=(
"Configurar Internet"
"Mostrar Configuração"
"Restaurar Backup"
"Sair"
)

selecionado=0

while true
do
    clear

    echo "====== MENU ======"

    for i in "${!opcoes[@]}"
    do
        if [ "$i" -eq "$selecionado" ]; then
            echo "> ${opcoes[$i]}"
        else
            echo "  ${opcoes[$i]}"
        fi
    done

    read -rsn1 tecla

    if [[ $tecla == $'\x1b' ]]; then
        read -rsn2 tecla

        case $tecla in
            "[A")
                ((selecionado--))
                ;;
            "[B")
                ((selecionado++))
                ;;
        esac
    elif [[ $tecla == "" ]]; then
        break
    fi

    ((selecionado<0)) && selecionado=$((${#opcoes[@]}-1))
    ((selecionado>=${#opcoes[@]})) && selecionado=0

done

echo "Você escolheu: ${opcoes[$selecionado]}"

echo "hello, world"
