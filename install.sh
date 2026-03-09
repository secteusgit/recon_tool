#!/bin/bash

echo "[+] Installing dependencies..."

sudo apt update
sudo apt install -y nmap golang

echo "[+] Installing ProjectDiscovery tools..."

go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/projectdiscovery/httpx/cmd/httpx@latest
go install github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest

echo "[✓] Installation complete!"
echo "Make sure ~/go/bin is in your PATH"
