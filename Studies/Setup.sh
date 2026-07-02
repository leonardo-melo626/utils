#!/bin/bash



lista() {

local opcoes=("$@")

local selecionado=0

while true
do
    clear

    echo "====== MENU ======"

    for i in "${!opcoes[@]}"
    do
        if [ "$i" -eq "$selecionado" ]; then
            printf "> %s\n"  "${opcoes[$i]}"
        else
            printf " %s\n" "${opcoes[$i]}"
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
}

opcoesMain=(
"Configurar Internet" \
"Mostrar Configuração" \
"Restaurar Backup" \
"Sair"
)

subopcoes=(
"aga"
"eli"
"ka"
)
lista "${opcoesMain[@]}"
echo "hello, world"
