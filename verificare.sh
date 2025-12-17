#!/bin/bash

while read ip nume
do

    if [[ "$ip" != \#* ]] && [ ! -z "$nume" ]; then

        if nslookup "$nume" 8.8.8.8 | grep -q "$ip"; then
            echo "Corect: $nume ($ip)"
        else
            echo "Bogus IP for $nume in /etc/hosts!"
        fi
    fi
done < /etc/hosts
