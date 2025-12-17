#!/bin/bash

verificare_ip() {
    local nume_host=$1
    local adr_ip=$2
    local server_dns=$3

    if nslookup "$nume_host" "$server_dns" | grep -q "$adr_ip"; then
        echo "Corect: $nume_host ($adr_ip)"
    else
        echo "Bogus IP for $nume_host in /etc/hosts!"
    fi
}

while read ip nume rest; do

    if [[ "$ip" != \#* ]] && [ ! -z "$nume" ]; then
        verificare_ip "$nume" "$ip" "8.8.8.8"
    fi
done < /etc/hosts
