#!/bin/bash
# Wanadi Sovereignty Toolkit - Cloud Dependency Audit
# Analyzes network state to identify external cloud dependencies.

echo "🦅 Wanadi Cloud Dependency Audit Initializing..."
echo "-----------------------------------------------"

# 1. Check DNS resolution
echo "[*] Checking DNS configuration..."
cat /etc/resolv.conf | grep nameserver

# 2. Identify external connections
echo "[*] Scanning for active external connections..."
if command -v ss &> /dev/null; then
    ss -tutpn | grep -v '127.0.0.1' | grep -v '::1'
elif command -v netstat &> /dev/null; then
    netstat -tunp | grep -v '127.0.0.1'
else
    echo "  [!] Error: 'ss' or 'netstat' not found. Cannot audit active connections."
fi

# 3. Check for specific cloud telemetry endpoints (Mock)
echo "[*] Analyzing system logs for telemetry patterns..."
grep -rE "telemetry|analytics|api\.google\.com|api\.amazon\.com" /var/log/ 2>/dev/null | head -n 5

echo "-----------------------------------------------"
echo "Audit complete. Use Tepuy Core for total Plateau Isolation."
