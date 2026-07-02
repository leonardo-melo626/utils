#!/bin/bash

FILE="/etc/netplan/"

pergunta() {
    local texto="$1"

    while true; do
        read -rp "$texto (Y/N): " resp

        case "${resp,,}" in
            y|yes|s|sim)
                return 0
                ;;
            n|no|nao|não)
                return 1
                ;;
            *)
                echo "Resposta inválida."
                ;;
        esac
    done
}
detectar_interface() {
    ip route | awk '/default/ {print $5}'
}

detectar_dns() {
    grep nameserver /etc/resolv.conf | awk '{print $2}'
}

detectar_gateway() {
    ip route | awk '/default/ {print $3}'
}

validar_ip() {
    local ip=$1

    if [[ ! $ip =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        return 1
    fi

    IFS='.' read -r o1 o2 o3 o4 <<< "$ip"

    for octeto in "$o1" "$o2" "$o3" "$o4"; do
        if ((octeto < 0 || octeto > 255)); then
            return 1
        fi
    done

    return 0
}

internetF () {
    clear

    echo "detectando interface"
    detectar_interface
    echo "detectando dns"
    detectar_dns
    echo "detectando gateway"
    detectar_gateway

    INTERFACE=$(detectar_interface)
    DNS=$(detectar_dns)
    GATEWAY=$(detectar_gateway)

    if [[ -f $FILE ]]; then
      if pergunta "Já existe um arquivo de configuração, deseja substituilo?"; then
      rm $FILE
      else
      return
      fi

    fi

    echo "digite o numero de ip fixo(Ex: 192.168.0.115):"
    read -r ipfixo

    if validar_ip "$ipfixo"; then
        echo "IP válido."
    else

        echo "IP inválido."
        return
    fi


    if pergunta "Deseja mudar o seu IP para $ipfixo?";
    then
       echo "network:
  ethernets:
    $INTERFACE:
      dhcp4: false
      addresses:
      - $ipfixo/24
      nameservers:
        addresses:
        - $DNS
      routes:
      - to: default
        via: $GATEWAY
  version: 2
" >> 00-net.yaml


    echo "Testando conexão"

    ping -c 1 -W 1 "$ipfixo" > /dev/null

if [ $? -eq 0 ]; then
    echo "Esse IP já está sendo utilizado!"
    return
fi

    if sudo netplan generate; then
    echo "Arquivo válido."
else
    echo "Erro na configuração."
    rm "$FILE"
    return
    fi

    else
        clear
        menu
    fi
}

menu () {
echo "########################################"
echo "########## MENU DE OPÇÕES ##############"
echo "########################################"
echo ""
echo ""
echo ""
echo ""
echo ""
echo ""
echo ""
echo "1. configurar internet"
echo ""
echo ""
read -r var

case "$var" in
    1) "internetF";;
esac
    return 0
}
clear
menu
