#!/usr/bin/env python3
import socket
import sys

# Wanadi Sovereignty Toolkit - Offline Readiness Validator
# Tests if critical infrastructure can function without external cloud/API reachability.

CRITICAL_ENDPOINTS = [
    "google.com",
    "github.com",
    "amazonaws.com",
    "8.8.8.8"
]

def check_reachability(host):
    try:
        socket.create_connection((host, 80), timeout=2)
        return True
    except:
        return False

def main():
    print("🦉 Wanadi Offline Readiness Validator")
    print("="*40)
    
    failures = 0
    for host in CRITICAL_ENDPOINTS:
        print(f"[*] Testing reachability to {host}...", end=" ", flush=True)
        if check_reachability(host):
            print("REACHABLE (Dependency Detected ❌)")
            failures += 1
        else:
            print("OFFLINE (Sovereign ✅)")
            
    print("="*40)
    score = 100 - (failures * 25)
    print(f"Wanadi Sovereignty Score: {score}/100")
    
    if score < 100:
        print("\n[!] Recommendation: Deploy Tepuy Core to secure this node.")

if __name__ == "__main__":
    main()
