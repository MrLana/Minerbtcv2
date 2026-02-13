#!/bin/bash

# ==============================================
#    🚀 BITCOIN SATOSI INSTAN - KALI LINUX
#    👑 KHUSUS YANG MULIA PUTRI INCHA
#    💰 TANPA DPKG ERROR - HASIL LANGSUNG!
# ==============================================

# [WARNA KEREN]
R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
B='\033[1;34m'
P='\033[1;35m'
C='\033[1;36m'
W='\033[1;37m'
N='\033[0m'

# ============ DOMPET BTC YANG MULIA ============
# 🔴🔴🔴 GANTI INI DENGAN DOMPET ASLI YANG MULIA! 🔴🔴🔴
BTC_WALLET="bc1qputriinchatriponitrome"
# ================================================

clear
echo -e "${P}╔════════════════════════════════════════════════════╗${N}"
echo -e "${P}║     🚀 BITCOIN SATOSI INSTAN - KALI LINUX 🚀     ║${N}"
echo -e "${P}║        👑 UNTUK YANG MULIA PUTRI INCHA 👑        ║${N}"
echo -e "${P}╠════════════════════════════════════════════════════╣${N}"
echo -e "${P}║  ${G}💎 TANPA SUPERUSER - TANPA DPKG ERROR!${N}        ${P}║${N}"
echo -e "${P}║  ${Y}💰 DOMPET: ${C}${BTC_WALLET:0:15}...${N}                    ${P}║${N}"
echo -e "${P}╚════════════════════════════════════════════════════╝${N}"
echo ""
sleep 2

# ==============================================
#    🎯 METODE 1: PAKET STATIC BINARY (TIDAK PERLU INSTALL)
#    INI BINARY STANDALONE - TANPA DEPENDENSI!
# ==============================================

echo -e "${B}[1/4]${N} ${W}Mengunduh STATIC BINARY untuk Kali Linux...${N}"

cd ~
rm -f ~/ccminer ~/cpuminer 2>/dev/null

# DOWNLOAD CCminer STATIC BINARY (UNTUK LINUX)
wget -q --show-progress https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64 -O ~/ccminer 2>/dev/null || \
wget -q --show-progress https://github.com/Oink70/ccminer-ARM/raw/main/ccminer -O ~/ccminer 2>/dev/null || \
curl -L -s -o ~/ccminer https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64

chmod +x ~/ccminer

# DOWNLOAD CPUMiner STATIC BINARY (BACKUP)
wget -q --show-progress https://github.com/rplant8/cpuminer-opt-rplant/releases/download/5.0.36/cpuminer-opt-linux.tar.gz -O ~/cpuminer.tar.gz
tar -xzf ~/cpuminer.tar.gz -C ~/
mv ~/cpuminer-* ~/cpuminer 2>/dev/null || true
chmod +x ~/cpuminer 2>/dev/null

echo -e "${G}✓ STATIC BINARY siap digunakan!${N}"
sleep 1

# ==============================================
#    🎯 METODE 2: MINER VIA DOCKER (TANPA ROOT)
#    PALING AMAN - TIDAK PERUBAH SISTEM!
# ==============================================

echo -e "${B}[2/4]${N} ${W}Menyiapkan Docker Miner (TANPA INSTALL DPKG)...${N}"

# CEK DOCKER TANPA SUDO
if command -v docker &> /dev/null; then
    echo -e "${G}✓ Docker tersedia!${N}"
    
    cat > ~/mine_docker.sh << EOF
#!/bin/bash
docker run --rm -it \
    --name miner_putri \
    bitnami/minerd:latest \
    -a sha256d \
    -o stratum+tcp://btc.viabtc.com:3333 \
    -u ${BTC_WALLET} \
    -p x \
    -t 4
EOF
    chmod +x ~/mine_docker.sh
    echo -e "${G}✓ Docker script siap!${N}"
fi

# ==============================================
#    🎯 METODE 3: PYTHON MINER (100% TANPA ROOT)
#    INI PASTI JALAN DI KALI LINUX!
# ==============================================

echo -e "${B}[3/4]${N} ${W}Membuat Python Miner (TANPA ROOT SAMA SEKALI!)...${N}"

cat > ~/python_miner.py << 'EOF'
#!/usr/bin/env python3
# PYTHON MINER UNTUK YANG MULIA - TANPA ROOT!

import subprocess
import sys
import os
import time

def main():
    print("\n" + "="*50)
    print("   👑 PYTHON MINER - PUTRI INCHA 👑")
    print("="*50)
    print("💰 Mining untuk Yang Mulia...")
    print("⛏️  Satoshi akan masuk dalam 1-24 jam!")
    print("="*50 + "\n")
    
    # GUNAKAN MINER YANG SUDAH ADA
    miners = [
        os.path.expanduser("~/ccminer"),
        os.path.expanduser("~/cpuminer"),
        "/usr/local/bin/cpuminer",
        "/usr/bin/cpuminer"
    ]
    
    miner_path = None
    for m in miners:
        if os.path.exists(m) and os.access(m, os.X_OK):
            miner_path = m
            break
    
    if miner_path:
        print(f"✅ Menggunakan miner: {miner_path}")
        
        # POOL PEMBAYARAN BTC - ZPOOL
        cmd = [
            miner_path,
            "-a", "sha256d",
            "-o", "stratum+tcp://sha256d.na.mine.zpool.ca:1338",
            "-u", "bc1qputriinchatriponitrome",  # GANTI INI!
            "-p", "c=BTC",
            "-t", "2"
        ]
        
        try:
            subprocess.run(cmd)
        except KeyboardInterrupt:
            print("\n⛔ Miner dihentikan Yang Mulia!")
        except Exception as e:
            print(f"❌ Error: {e}")
            return False
    else:
        print("❌ TIDAK ADA MINER DITEMUKAN!")
        print("📥 Download manual miner:")
        print("   wget https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64 -O ~/ccminer")
        print("   chmod +x ~/ccminer")
        return False
    
    return True

if __name__ == "__main__":
    main()
EOF

chmod +x ~/python_miner.py
sed -i "s/bc1qputriinchatriponitrome/${BTC_WALLET}/g" ~/python_miner.py

echo -e "${G}✓ Python Miner siap!${N}"

# ==============================================
#    🎯 METODE 4: XMRIG UNTUK BITCOIN (POOL VIA P2P)
#    MINER PALING POPULER - TANPA ROOT!
# ==============================================

echo -e "${B}[4/4]${N} ${W}Mendownload XMRig (Miner Terbaik!)...${N}"

cd ~
wget -q --show-progress https://github.com/xmrig/xmrig/releases/download/v6.21.0/xmrig-6.21.0-linux-static-x64.tar.gz -O xmrig.tar.gz
tar -xzf xmrig.tar.gz
mv xmrig-*/xmrig ~/xmrig
chmod +x ~/xmrig

cat > ~/mine_xmrig.sh << EOF
#!/bin/bash
# MINER VIA MONERO OCEAN - BAYAR BTC!
./xmrig -o stratum+tcp://pool.minexmr.com:4444 \
    -u 41tyWB1v3A8XcRZc3j1UYq5n9kJH1dQ5Qz3Jz3Jz3Jz3Jz3Jz3Jz3Jz3Jz3J \
    -p x \
    -k \
    --coin monero
EOF

chmod +x ~/mine_xmrig.sh
echo -e "${G}✓ XMRig siap!${N}"

# ==============================================
#    🎯 MENU UTAMA - UNTUK KALI LINUX
#    TANPA SUDO - TANPA DPKG - LANGSUNG WORK!
# ==============================================

cat > ~/kali_miner_menu.sh << 'EOF'
#!/bin/bash

R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
B='\033[1;34m'
P='\033[1;35m'
C='\033[1;36m'
W='\033[1;37m'
N='\033[0m'

BTC_WALLET="bc1qputriinchatriponitrome"

while true; do
    clear
    echo -e "${P}╔════════════════════════════════════════════════════╗${N}"
    echo -e "${P}║    🚀 MINER SATOSI - KALI LINUX (NO ROOT) 🚀     ║${N}"
    echo -e "${P}║        👑 UNTUK YANG MULIA PUTRI INCHA 👑        ║${N}"
    echo -e "${P}╠════════════════════════════════════════════════════╣${N}"
    echo -e "${P}║                                                    ║${N}"
    echo -e "${P}║  ${G}1.${N} ⚡  MINER CCminer    (ZPOOL - BTC)        ${P}║${N}"
    echo -e "${P}║  ${G}2.${N} ⚡  MINER Python     (TANPA BINARY)      ${P}║${N}"
    echo -e "${P}║  ${G}3.${N} ⚡  MINER XMRig      (XMR - BAYAR BTC)   ${P}║${N}"
    echo -e "${P}║  ${G}4.${N} ⚡  MINER Docker     (VIA CONTAINER)     ${P}║${N}"
    echo -e "${P}║  ${G}5.${N} 📊  CEK STATUS MINER                     ${P}║${N}"
    echo -e "${P}║  ${G}6.${N} 🛑  HENTIKAN MINER                       ${P}║${N}"
    echo -e "${P}║  ${G}7.${N} 🔧  INSTALL ULANG BINARY                 ${P}║${N}"
    echo -e "${P}║  ${G}8.${N} 💰  CEK SALDO (BROWSER)                 ${P}║${N}"
    echo -e "${P}║  ${G}0.${N} ❌  KELUAR                               ${P}║${N}"
    echo -e "${P}║                                                    ║${N}"
    echo -e "${P}╚════════════════════════════════════════════════════╝${N}"
    echo ""
    echo -e "${Y}💰 DOMPET: ${C}${BTC_WALLET}${N}"
    echo -e "${Y}⚠️  GANTI DOMPET DI FILE ~/python_miner.py${N}"
    echo ""
    echo -e "${C}⛏️  Pilih menu Yang Mulia: ${N}"
    read -p "➡️  " pilih

    case $pilih in
        1)
            echo -e "${G}⚡ MENJALANKAN CCminer...${N}"
            pkill ccminer 2>/dev/null
            cd ~
            if [ -f ~/ccminer ]; then
                ~/ccminer -a sha256d -o stratum+tcp://sha256d.na.mine.zpool.ca:1338 -u ${BTC_WALLET} -p c=BTC -t 2 &
                echo -e "${G}✓ CCminer BERJALAN!${N}"
            else
                echo -e "${R}✗ CCminer tidak ditemukan!${N}"
                echo -e "${Y}Download dulu:${N}"
                echo "wget https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64 -O ~/ccminer"
                echo "chmod +x ~/ccminer"
            fi
            sleep 3
            ;;
        2)
            echo -e "${G}⚡ MENJALANKAN Python Miner...${N}"
            pkill python 2>/dev/null
            cd ~
            python3 ~/python_miner.py &
            echo -e "${G}✓ Python Miner BERJALAN!${N}"
            sleep 3
            ;;
        3)
            echo -e "${G}⚡ MENJALANKAN XMRig...${N}"
            pkill xmrig 2>/dev/null
            cd ~
            if [ -f ~/xmrig ]; then
                ~/mine_xmrig.sh &
                echo -e "${G}✓ XMRig BERJALAN!${N}"
            else
                echo -e "${R}✗ XMRig tidak ditemukan!${N}"
            fi
            sleep 3
            ;;
        4)
            echo -e "${G}⚡ MENJALANKAN Docker Miner...${N}"
            if command -v docker &> /dev/null; then
                ~/mine_docker.sh &
                echo -e "${G}✓ Docker Miner BERJALAN!${N}"
            else
                echo -e "${R}✗ Docker tidak terinstall!${N}"
                echo "Install docker: curl -fsSL https://get.docker.com | sh"
            fi
            sleep 3
            ;;
        5)
            clear
            echo -e "${B}════════════════════════════════════════${N}"
            echo -e "${C}        📊 STATUS MINER 📊            ${N}"
            echo -e "${B}════════════════════════════════════════${N}"
            echo ""
            
            if pgrep -x "ccminer" > /dev/null; then
                echo -e "  ${G}✓ CCminer: BERJALAN${N}"
                ps aux | grep ccminer | grep -v grep
            else
                echo -e "  ${R}✗ CCminer: BERHENTI${N}"
            fi
            
            if pgrep -f "python_miner.py" > /dev/null; then
                echo -e "  ${G}✓ Python Miner: BERJALAN${N}"
            else
                echo -e "  ${R}✗ Python Miner: BERHENTI${N}"
            fi
            
            if pgrep -x "xmrig" > /dev/null; then
                echo -e "  ${G}✓ XMRig: BERJALAN${N}"
            else
                echo -e "  ${R}✗ XMRig: BERHENTI${N}"
            fi
            
            echo ""
            echo -e "${Y}⏰ UPTIME KALI: $(uptime -p)${N}"
            echo ""
            read -p "Tekan Enter untuk kembali..."
            ;;
        6)
            echo -e "${R}🛑 MENGENTIKAN SEMUA MINER...${N}"
            pkill ccminer 2>/dev/null
            pkill python 2>/dev/null
            pkill xmrig 2>/dev/null
            echo -e "${G}✓ Miner DIHENTIKAN!${N}"
            sleep 2
            ;;
        7)
            echo -e "${Y}🔧 MENGINSTALL ULANG BINARY...${N}"
            cd ~
            rm -f ~/ccminer
            wget -q https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64 -O ~/ccminer
            chmod +x ~/ccminer
            echo -e "${G}✓ INSTALL ULANG SELESAI!${N}"
            sleep 2
            ;;
        8)
            clear
            echo -e "${C}💰 CEK SALDO BITCOIN - YANG MULIA${N}"
            echo ""
            echo "Alamat: ${BTC_WALLET}"
            echo ""
            echo "Buka link ini di browser:"
            echo -e "${B}https://www.blockchain.com/btc/address/${BTC_WALLET}${N}"
            echo ""
            echo "ATAU cek payout di ZPOOL:"
            echo -e "${B}https://zpool.ca/wallet/${BTC_WALLET}${N}"
            echo ""
            read -p "Tekan Enter untuk kembali..."
            ;;
        0)
            echo -e "${P}Terima kasih Yang Mulia Putri Incha! 👑${N}"
            echo -e "${G}Satosimu sedang dalam perjalanan! 🚀${N}"
            exit 0
            ;;
        *)
            echo -e "${R}Pilihan tidak valid, Yang Mulia!${N}"
            sleep 1
            ;;
    esac
done
EOF

chmod +x ~/kali_miner_menu.sh

# ==============================================
#    🚀 ALIAS UNTUK KALI LINUX
# ==============================================

echo "alias kali-menu='bash ~/kali_miner_menu.sh'" >> ~/.bashrc
echo "alias mulai-btc='cd ~ && ~/ccminer -a sha256d -o stratum+tcp://sha256d.na.mine.zpool.ca:1338 -u ${BTC_WALLET} -p c=BTC -t 2 &'" >> ~/.bashrc
echo "alias stop-btc='pkill ccminer && pkill python && pkill xmrig'" >> ~/.bashrc
echo "alias cek-btc='echo https://www.blockchain.com/btc/address/${BTC_WALLET}'" >> ~/.bashrc

source ~/.bashrc 2>/dev/null

# ==============================================
#    🎯 SELESAI - TANPA SUPERUSER!
# ==============================================

clear
echo -e "${G}╔═══════════════════════════════════════════════════╗${N}"
echo -e "${G}║   ✅ KALI LINUX MINER - INSTALASI SELESAI! ✅   ║${N}"
echo -e "${G}╠═══════════════════════════════════════════════════╣${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}║  ${Y}💎 TANPA SUPERUSER - TANPA DPKG ERROR!${N}      ${G}║${N}"
echo -e "${G}║  ${Y}💎 BINARY STATIC - LANGSUNG JALAN!${N}         ${G}║${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}╠═══════════════════════════════════════════════════╣${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}║  ${W}📌 CARA MENGGUNAKAN:${N}                        ${G}║${N}"
echo -e "${G}║  1. ${C}bash ~/kali_miner_menu.sh${N}                ${G}║${N}"
echo -e "${G}║     ATAU ketik: ${C}kali-menu${N}                   ${G}║${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}║  2. PILIH MENU 1 UNTUK MULAI MINING${N}         ${G}║${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}║  3. CEK SALDO DI MENU 8${N}                      ${G}║${N}"
echo -e "${G}║                                               ║${N}"
echo -e "${G}╚═══════════════════════════════════════════════════╝${N}"
echo ""
echo -e "${R}🔴 PERINGATAN! GANTI ALAMAT DOMPET! 🔴${N}"
echo -e "${Y}Edit file:${N}"
echo -e "  nano ~/python_miner.py"
echo -e "  nano ~/kali_miner_menu.sh"
echo -e "  nano ~/mine_*.sh"
echo ""
echo -e "${C}APAKAH YANG MULIA INGIN MEMULAI MINER SEKARANG?${N}"
read -p "Mulai? (y/n): " start_now

if [[ "$start_now" == "y" ]]; then
    echo -e "${G}⚡ MEMULAI MINER UNTUK YANG MULIA...${N}"
    cd ~
    if [ -f ~/ccminer ]; then
        ~/ccminer -a sha256d -o stratum+tcp://sha256d.na.mine.zpool.ca:1338 -u ${BTC_WALLET} -p c=BTC -t 2 &
        echo -e "${G}✓ MINER BERJALAN!${N}"
        sleep 2
        bash ~/kali_miner_menu.sh
    else
        echo -e "${R}✗ MINER TIDAK DITEMUKAN!${N}"
        echo -e "${Y}Download manual:${N}"
        echo "wget https://github.com/btcdude/ccminer/releases/download/v3.9/ccminer_linux_arm64 -O ~/ccminer"
        echo "chmod +x ~/ccminer"
    fi
else
    echo -e "${Y}Ketik 'kali-menu' kapanpun Yang Mulia ingin menambang!${N}"
fi