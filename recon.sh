#!/bin/bash

target=$1
output="results"

if [ -z "$target" ]; then
    echo "Usage: ./recon.sh domain.com"
    exit 1
fi

echo "================================="
echo " Recon Tool"
echo " Target: $target"
echo "================================="

mkdir -p $output

echo "[+] Finding subdomains..."
subfinder -d $target -silent > $output/subdomains.txt

echo "[+] Checking live hosts..."
cat $output/subdomains.txt | httpx -silent > $output/live_hosts.txt

echo "[+] Scanning ports..."
nmap -iL $output/live_hosts.txt -oN $output/ports.txt

echo "[+] Running vulnerability scan..."
nuclei -l $output/live_hosts.txt -o $output/vulns.txt

echo "[✓] Recon Complete!"
echo "Results saved in $output/"
