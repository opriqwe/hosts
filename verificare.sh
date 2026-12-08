cat << 'EOF' > check_hosts.sh
#!/bin/bash

# $1 = nume host, $2 = adresa IP, $3 = server DNS
verifica_ip() {
    if ! nslookup "$1" "$3" 2>/dev/null | grep -q "Address: $2"; then
        echo "IP invalid pentru $1: $2 (verificat cu DNS $3)"
    fi
}

while read -r ip host rest; do
    # Ignorăm liniile goale și comentariile
    if [[ -n "$ip" && "$ip" != \#* ]]; then
        verifica_ip "$host" "$ip" "8.8.8.8"
    fi
done < /etc/hosts
EOF
echo "Modificat de Petrescu"
