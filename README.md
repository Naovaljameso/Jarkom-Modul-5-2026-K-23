# Jarkom-Modul-5-2026-K-23

| Nama | NRP |
|---|---|
| Naoval James Osamah | 5027251092 |
| Nur Rizki Syahbana | 5027251095 |

## Topologi

![Topologi soal](images/topologi-soal.png)

Topologi di GNS3 kelompok K-23:

![Topologi GNS3 K-23](images/topologi-gns3-k23.png)

## Pembagian Tugas

| | Naoval (B) | Nur Rizki (A) |
|---|---|---|
| Router | Fuyutsuki, Maya, Toji, Yui, Mari, Rei, Shinji, Hikari, Kaworu | Gendou, Asuka, Kensuke, Ritsuko, Kaji, Misato, Shigeru, Makoto |
| Soal | 7, 11, 12, 13, 14, 17 | 4, 5, 9, 10, 15, 16, 18, 19 |
| Berdua | 1, 2, 3, 6, 8, 20 | 1, 2, 3, 6, 8, 20 |

## Persistensi

Sesuai Modul 1 bagian 2.7.4 dan Modul 5 Firewall bagian 12.2, semua script disimpan di `/root` (folder yang dipertahankan) dan dijalankan otomatis lewat baris `up` di `/etc/network/interfaces` setiap node menyala. Detailnya ada di folder [`otomatisasi/`](otomatisasi).

## Laporan

1. **Markas tanpa peta**

   Membagi prefix kelompok dengan VLSM untuk 17 LAN dan 16 link antar-router, lalu membuat pohon IP.

   **Dikerjakan:** Nur Rizki (A) + Naoval (B)

   Prefix kelompok `10.75.0.0/16`. Subnet diurutkan dari kebutuhan terbesar; ukuran sama → LAN dulu, lalu urutan tabel host. Kebutuhan IP = jumlah host + 1 gateway (gateway = IP usable pertama).

   Contoh hitungan **Switch-Lab**: Entry-Plug 3 + Dummy-Plug 2 + gateway Ritsuko 1 = 6 IP. Ditambah network dan broadcast = 8 alamat = 2³ → 3 bit host → prefix 32 − 3 = **/29**. Subnet sebelumnya (Switch-Dock) berakhir di `10.75.4.47`, jadi Switch-Lab = `10.75.4.48/29`.

   ```
   10.75.4.48/29
   00001010.01001011.00000100.00110000   network   10.75.4.48
   00001010.01001011.00000100.00110001   gateway   10.75.4.49 (Ritsuko)
   00001010.01001011.00000100.00110111   broadcast 10.75.4.55
   ```

   | No | Subnet | Router | Kebutuhan IP | Prefix | Network | Netmask | Gateway | Broadcast | Usable | Terpakai | Sisa |
   |---|---|---|---|---|---|---|---|---|---|---|---|
   | 1 | Switch-Quarters | Rei | 501 | /23 | 10.75.0.0 | 255.255.254.0 | 10.75.0.1 | 10.75.1.255 | 510 | 501 | 9 |
   | 2 | Switch-Comm | Hikari | 201 | /24 | 10.75.2.0 | 255.255.255.0 | 10.75.2.1 | 10.75.2.255 | 254 | 201 | 53 |
   | 3 | Switch-Hangar | Yui | 101 | /25 | 10.75.3.0 | 255.255.255.128 | 10.75.3.1 | 10.75.3.127 | 126 | 101 | 25 |
   | 4 | Switch-Bunker | Kensuke | 56 | /26 | 10.75.3.128 | 255.255.255.192 | 10.75.3.129 | 10.75.3.191 | 62 | 56 | 6 |
   | 5 | Switch-Medic | Maya | 27 | /27 | 10.75.3.192 | 255.255.255.224 | 10.75.3.193 | 10.75.3.223 | 30 | 27 | 3 |
   | 6 | Switch-Relay | Kaworu | 26 | /27 | 10.75.3.224 | 255.255.255.224 | 10.75.3.225 | 10.75.3.255 | 30 | 26 | 4 |
   | 7 | Switch-Garden | Shinji | 15 | /27 | 10.75.4.0 | 255.255.255.224 | 10.75.4.1 | 10.75.4.31 | 30 | 15 | 15 |
   | 8 | Switch-Dock | Mari | 13 | /28 | 10.75.4.32 | 255.255.255.240 | 10.75.4.33 | 10.75.4.47 | 14 | 13 | 1 |
   | 9 | Switch-Lab | Ritsuko | 6 | /29 | 10.75.4.48 | 255.255.255.248 | 10.75.4.49 | 10.75.4.55 | 6 | 6 | 0 |
   | 10 | Switch-Terminal | Fuyutsuki | 4 | /29 | 10.75.4.56 | 255.255.255.248 | 10.75.4.57 | 10.75.4.63 | 6 | 4 | 2 |
   | 11 | Switch-Cage | Misato | 4 | /29 | 10.75.4.64 | 255.255.255.248 | 10.75.4.65 | 10.75.4.71 | 6 | 4 | 2 |
   | 12 | Switch-Dogma | Toji | 3 | /29 | 10.75.4.72 | 255.255.255.248 | 10.75.4.73 | 10.75.4.79 | 6 | 3 | 3 |
   | 13 | Switch-Monolith | Shigeru | 3 | /29 | 10.75.4.80 | 255.255.255.248 | 10.75.4.81 | 10.75.4.87 | 6 | 3 | 3 |
   | 14 | Switch-Radar | Makoto | 5 | /29 | 10.75.4.88 | 255.255.255.248 | 10.75.4.89 | 10.75.4.95 | 6 | 5 | 1 |
   | 15 | Switch-Archive | Asuka | 2 | /30 | 10.75.4.96 | 255.255.255.252 | 10.75.4.97 | 10.75.4.99 | 2 | 2 | 0 |
   | 16 | Switch-Intel | Kaji | 2 | /30 | 10.75.4.100 | 255.255.255.252 | 10.75.4.101 | 10.75.4.103 | 2 | 2 | 0 |
   | 17 | Switch-Cmd | Gendou | 2 | /30 | 10.75.4.104 | 255.255.255.252 | 10.75.4.105 | 10.75.4.107 | 2 | 2 | 0 |
   | 18 | Link Gendou-Yui | Gendou / Yui | 2 | /30 | 10.75.4.108 | 255.255.255.252 | 10.75.4.109 | 10.75.4.111 | 2 | 2 | 0 |
   | 19 | Link Gendou-Hikari | Gendou / Hikari | 2 | /30 | 10.75.4.112 | 255.255.255.252 | 10.75.4.113 | 10.75.4.115 | 2 | 2 | 0 |
   | 20 | Link Gendou-Asuka | Gendou / Asuka | 2 | /30 | 10.75.4.116 | 255.255.255.252 | 10.75.4.117 | 10.75.4.119 | 2 | 2 | 0 |
   | 21 | Link Gendou-Kaji | Gendou / Kaji | 2 | /30 | 10.75.4.120 | 255.255.255.252 | 10.75.4.121 | 10.75.4.123 | 2 | 2 | 0 |
   | 22 | Link Gendou-Misato | Gendou / Misato | 2 | /30 | 10.75.4.124 | 255.255.255.252 | 10.75.4.125 | 10.75.4.127 | 2 | 2 | 0 |
   | 23 | Link Gendou-Shigeru | Gendou / Shigeru | 2 | /30 | 10.75.4.128 | 255.255.255.252 | 10.75.4.129 | 10.75.4.131 | 2 | 2 | 0 |
   | 24 | Link Gendou-Fuyutsuki | Gendou / Fuyutsuki | 2 | /30 | 10.75.4.132 | 255.255.255.252 | 10.75.4.133 | 10.75.4.135 | 2 | 2 | 0 |
   | 25 | Link Yui-Mari | Yui / Mari | 2 | /30 | 10.75.4.136 | 255.255.255.252 | 10.75.4.137 | 10.75.4.139 | 2 | 2 | 0 |
   | 26 | Link Yui-Rei | Yui / Rei | 2 | /30 | 10.75.4.140 | 255.255.255.252 | 10.75.4.141 | 10.75.4.143 | 2 | 2 | 0 |
   | 27 | Link Yui-Shinji | Yui / Shinji | 2 | /30 | 10.75.4.144 | 255.255.255.252 | 10.75.4.145 | 10.75.4.147 | 2 | 2 | 0 |
   | 28 | Link Hikari-Kaworu | Hikari / Kaworu | 2 | /30 | 10.75.4.148 | 255.255.255.252 | 10.75.4.149 | 10.75.4.151 | 2 | 2 | 0 |
   | 29 | Link Asuka-Kensuke | Asuka / Kensuke | 2 | /30 | 10.75.4.152 | 255.255.255.252 | 10.75.4.153 | 10.75.4.155 | 2 | 2 | 0 |
   | 30 | Link Asuka-Ritsuko | Asuka / Ritsuko | 2 | /30 | 10.75.4.156 | 255.255.255.252 | 10.75.4.157 | 10.75.4.159 | 2 | 2 | 0 |
   | 31 | Link Shigeru-Makoto | Shigeru / Makoto | 2 | /30 | 10.75.4.160 | 255.255.255.252 | 10.75.4.161 | 10.75.4.163 | 2 | 2 | 0 |
   | 32 | Link Fuyutsuki-Maya | Fuyutsuki / Maya | 2 | /30 | 10.75.4.164 | 255.255.255.252 | 10.75.4.165 | 10.75.4.167 | 2 | 2 | 0 |
   | 33 | Link Fuyutsuki-Toji | Fuyutsuki / Toji | 2 | /30 | 10.75.4.168 | 255.255.255.252 | 10.75.4.169 | 10.75.4.171 | 2 | 2 | 0 |

   Gambar pohon IP: _(diisi, lingkari subnet di jalur Dummy-Plug → Armisael)_



2. **Geofront gelap gulita**

   Memasang seluruh node di GNS3, memberi IP setiap interface router, dan mengaktifkan IP forwarding. Gendou mendapat IP dari NAT1 lewat DHCP.

   **Dikerjakan:** Nur Rizki (A) (8 router A) + Naoval (B) (9 router B: Yui, Mari, Rei, Shinji, Hikari, Kaworu, Fuyutsuki, Maya, Toji)

   Setiap router diberi IP sesuai tabel VLSM dan IP forwarding (`sysctl -w net.ipv4.ip_forward=1`) supaya bisa meneruskan paket antar-interface. Gendou `eth0` mendapat IP dari NAT1 lewat DHCP. Script memakai `ip addr replace` sehingga aman dijalankan berulang (penting untuk soal 20).

   Catatan: di Fuyutsuki ditambahkan pengaturan MAC eth0 (`02:42:2f:f1:3d:00`) karena GNS3 sempat memberi MAC kembar setelah node restart sehingga link Fuyutsuki–Gendou hanya jalan satu arah.

   **Script:**
- [`fuyutsuki_soal2.sh`](soal-2/scripts/fuyutsuki_soal2.sh)
- [`hikari_soal2.sh`](soal-2/scripts/hikari_soal2.sh)
- [`kaworu_soal2.sh`](soal-2/scripts/kaworu_soal2.sh)
- [`mari_soal2.sh`](soal-2/scripts/mari_soal2.sh)
- [`maya_soal2.sh`](soal-2/scripts/maya_soal2.sh)
- [`rei_soal2.sh`](soal-2/scripts/rei_soal2.sh)
- [`shinji_soal2.sh`](soal-2/scripts/shinji_soal2.sh)
- [`toji_soal2.sh`](soal-2/scripts/toji_soal2.sh)
- [`yui_soal2.sh`](soal-2/scripts/yui_soal2.sh)

   Contoh (Fuyutsuki):
   ```bash
   #!/bin/bash
   # Soal 2: IP forwarding + IP interface Fuyutsuki
   sysctl -w net.ipv4.ip_forward=1
   ip link set eth0 down; ip link set eth0 address 02:42:2f:f1:3d:00; ip link set eth0 up   # MAC unik, GNS3 kadang memberi MAC kembar
   ip link set eth0 up; ip addr replace 10.75.4.134/30 dev eth0   # ke Gendou
   ip link set eth1 up; ip addr replace 10.75.4.57/29 dev eth1   # Switch-Terminal
   ip link set eth2 up; ip addr replace 10.75.4.165/30 dev eth2   # ke Maya
   ip link set eth3 up; ip addr replace 10.75.4.169/30 dev eth3   # ke Toji
   ```

   **Bukti:** `ip -br a` di tiap router B dan ping dua ujung tiap link.

   **fuyutsuki-ip-br.png**

   ![fuyutsuki-ip-br.png](soal-2/images/fuyutsuki-ip-br.png)

   **hikari-ip-br.png**

   ![hikari-ip-br.png](soal-2/images/hikari-ip-br.png)

   **kaworu-ip-br.png**

   ![kaworu-ip-br.png](soal-2/images/kaworu-ip-br.png)

   **mari-ip-br.png**

   ![mari-ip-br.png](soal-2/images/mari-ip-br.png)

   **maya-ip-br.png**

   ![maya-ip-br.png](soal-2/images/maya-ip-br.png)

   **ping-fuyutsuki.png**

   ![ping-fuyutsuki.png](soal-2/images/ping-fuyutsuki.png)

   **ping-hikari.png**

   ![ping-hikari.png](soal-2/images/ping-hikari.png)

   **ping-yui.png**

   ![ping-yui.png](soal-2/images/ping-yui.png)

   **rei-ip-br.png**

   ![rei-ip-br.png](soal-2/images/rei-ip-br.png)

   **shinji-ip-br.png**

   ![shinji-ip-br.png](soal-2/images/shinji-ip-br.png)

   **toji-ip-br.png**

   ![toji-ip-br.png](soal-2/images/toji-ip-br.png)

   **yui-ip-br.png**

   ![yui-ip-br.png](soal-2/images/yui-ip-br.png)

3. **Pulau-pulau yang terpisah**

   Menghubungkan semua subnet dengan routing statis seefisien mungkin dan meringkas subnet satu cabang yang bisa digabung.

   **Dikerjakan:** Nur Rizki (A) + Naoval (B)

   Router selain Gendou: default route ke router di atasnya + rute ke subnet di bawahnya. Gendou: default route ke NAT1 + rute ke seluruh cabang. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR diringkas:

   | Subnet asli | Ringkasan | Lewat |
   |---|---|---|
   | `10.75.4.136/30` + `10.75.4.140/30` (link Yui–Mari, Yui–Rei) | `10.75.4.136/29` | Yui |
   | `10.75.4.152/30` + `10.75.4.156/30` (link Asuka–Kensuke, Asuka–Ritsuko) | `10.75.4.152/29` | Asuka |
   | `10.75.4.80/29` + `10.75.4.88/29` (Monolith, Radar) | `10.75.4.80/28` | Shigeru |

   ```
   10.75.4.136/30 → 00001010.01001011.00000100.10001000
   10.75.4.140/30 → 00001010.01001011.00000100.10001100
   10.75.4.136/29 → 00001010.01001011.00000100.10001000   (29 bit pertama sama)
   ```

   Untuk pengujian, node uji diberi IP sementara.

   **Script:**
- [`fuyutsuki_soal3.sh`](soal-3/scripts/fuyutsuki_soal3.sh)
- [`gendou_ringkas_rute_A.sh`](soal-3/scripts/gendou_ringkas_rute_A.sh)
- [`gendou_rute_cabang_B.sh`](soal-3/scripts/gendou_rute_cabang_B.sh)
- [`hikari_soal3.sh`](soal-3/scripts/hikari_soal3.sh)
- [`ip_sementara_node_uji.sh`](soal-3/scripts/ip_sementara_node_uji.sh)
- [`kaworu_soal3.sh`](soal-3/scripts/kaworu_soal3.sh)
- [`mari_soal3.sh`](soal-3/scripts/mari_soal3.sh)
- [`maya_soal3.sh`](soal-3/scripts/maya_soal3.sh)
- [`rei_soal3.sh`](soal-3/scripts/rei_soal3.sh)
- [`shinji_soal3.sh`](soal-3/scripts/shinji_soal3.sh)
- [`toji_soal3.sh`](soal-3/scripts/toji_soal3.sh)
- [`yui_soal3.sh`](soal-3/scripts/yui_soal3.sh)

   **Bukti:** Armisael ping Lilith, Sachiel, Comm-Net (nilai `ttl` 60/60/61 sesuai jumlah router yang dilewati).

   **armisael-ping-3-tujuan.png**

   ![armisael-ping-3-tujuan.png](soal-3/images/armisael-ping-3-tujuan.png)

   **commnet-ip-sementara.png**

   ![commnet-ip-sementara.png](soal-3/images/commnet-ip-sementara.png)

   **gendou-ping-cabang-b.png**

   ![gendou-ping-cabang-b.png](soal-3/images/gendou-ping-cabang-b.png)

   **lilith-ip-sementara.png**

   ![lilith-ip-sementara.png](soal-3/images/lilith-ip-sementara.png)

4. **Haus kabar dari dunia luar**

   Membuat seluruh jaringan bisa mengakses internet lewat NAT di Gendou, dan memasang DNS di node.

   **Dikerjakan:** Nur Rizki (A) (NAT Gendou) + Naoval (B) (DNS node B)

   ```bash
   #!/bin/sh
   # Soal 4: NAT di Gendou (bagian dari /root/gendou.sh)
   # -s 10.75.0.0/16 : hanya prefix internal yang diterjemahkan
   # -o eth0         : hanya traffic yang keluar lewat NAT1 (antar-LAN tetap alamat asli)
   # MASQUERADE      : tidak perlu diubah walaupun IP NAT1 (DHCP) berganti
   iptables -t nat -C POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE 2>/dev/null || \
       iptables -t nat -A POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE
   ```

   DNS node diisi `nameserver 8.8.8.8` supaya bisa me-resolve `deb.debian.org`.

   **Script:**
- [`dns_node.sh`](soal-4/scripts/dns_node.sh)
- [`gendou_nat.sh`](soal-4/scripts/gendou_nat.sh)

   **Bukti:** ping 8.8.8.8 dan deb.debian.org dari Armisael & Lilith, serta counter rule NAT (pkts > 0). Policy `ACCEPT 12 packets` di judul chain = paket yang tidak di-NAT (lalu lintas antar-LAN tetap alamat asli).

   **armisael-ping-internet.png**

   ![armisael-ping-internet.png](soal-4/images/armisael-ping-internet.png)

   **gendou-nat-counter.png**

   ![gendou-nat-counter.png](soal-4/images/gendou-nat-counter.png)

   **lilith-ping-internet.png**

   ![lilith-ping-internet.png](soal-4/images/lilith-ping-internet.png)

   **Penjelasan Detail Bagian Orang A (NAT `MASQUERADE` pada `Gendou`):**

   Agar seluruh host internal dalam jaringan `10.75.0.0/16` dapat berkomunikasi dengan internet melalui interface uplink `eth0` pada router **`Gendou`**, diperlukan mekanisme *Source Network Address Translation* (SNAT) dinamis menggunakan target `MASQUERADE`.

   Cara kerja translasi paketnya adalah sebagai berikut:
   1. **Paket Keluar (Internal $\rightarrow$ Internet):** Host internal (misalnya `Armisael` `10.75.4.83` atau `Unit-01` `10.75.4.66`) mengirimkan paket menuju internet (`8.8.8.8`) melalui *default gateway* masing-masing hingga tiba di router `Gendou`.
   2. **Translasi Alamat & Port:** Pada chain `POSTROUTING` di tabel `nat`, `Gendou` mengganti alamat IP sumber privat (`10.75.x.x`) menjadi alamat IP milik interface `eth0` (`192.168.122.x`) dan mencatat pemetaan koneksi tersebut di tabel *Connection Tracking* (`conntrack`).
   3. **Paket Balasan (Internet $\rightarrow$ Internal):** Ketika balasan dari internet tiba di `eth0`, `Gendou` mencocokkannya dengan tabel `conntrack`, mengembalikan IP tujuan menjadi IP privat host pengirim awal, lalu meneruskannya kembali ke subnet internal.

   **Cara Pengerjaan (Orang A):**
   1. Pastikan kernel IP forwarding aktif dan aturan `MASQUERADE` terpasang pada `/root/gendou.sh`:
      ```sh
      echo 1 > /proc/sys/net/ipv4/ip_forward
      iptables -t nat -F
      iptables -t nat -A POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE
      ```
   2. Verifikasi tabel NAT di `Gendou` serta uji koneksi internet dan resolusi DNS dari host internal (`Armisael`):
      ```sh
      # Di Gendou
      iptables -t nat -L POSTROUTING -n -v

      # Di Armisael (10.75.4.83)
      ping -c 3 8.8.8.8
      ping -c 3 deb.debian.org
      ```

   **Bukti Output Tambahan Orang A (Screenshot):**
   > **[ TEMPEL SCREENSHOT OUTPUT `iptables -t nat -L POSTROUTING -n -v` DI `Gendou` & `ping` INTERNET DI SINI ]**
   >
   > ![Bukti Soal 4 - NAT Gendou](<img width="418" height="187" alt="image" src="https://github.com/user-attachments/assets/78d5c287-8253-4716-acb1-e327e539e9ee" />
)<img width="492" height="44" alt="image" src="https://github.com/user-attachments/assets/cf75d443-6d17-4620-ab8b-abcafb06eb9c" />


5. **Pintu depan dikunci rapat**

   Mengunci firewall Gendou dengan policy DROP tanpa merusak soal 2 sampai 4.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Sebagai router perbatasan (*gateway*) utama antara jaringan internal `10.75.0.0/16` dan jaringan luar (`eth0`), **`Gendou`** diamankan dengan kebijakan *default-deny* (`INPUT DROP` dan `FORWARD DROP`). Dengan kebijakan *stateful firewall* (`conntrack`):
   - Lalu lintas yang menuju ke router `Gendou` sendiri (`INPUT`) hanya diizinkan dari `loopback`, koneksi balasan (`ESTABLISHED,RELATED`), serta jaringan internal `10.75.0.0/16`.
   - Lalu lintas yang melintasi `Gendou` (`FORWARD`) hanya diizinkan untuk komunikasi antar-subnet internal (`10.75.0.0/16` ke `10.75.0.0/16`), akses keluar dari `10.75.0.0/16` menuju internet (`eth0`), serta paket balasan (`ESTABLISHED,RELATED`). Koneksi baru yang diinisiasi langsung dari jaringan luar (`eth0`) ke dalam jaringan internal otomatis ditolak (`DROP`).

   **Cara Pengerjaan:**
   1. Terapkan aturan firewall dasar di dalam `/root/gendou.sh` dan jalankan skripnya:
      ```sh
      cat << 'EOF' > /root/gendou.sh
      #!/bin/sh
      echo 1 > /proc/sys/net/ipv4/ip_forward

      # Static Routes
      ip route replace 10.75.3.128/26 via 10.75.4.118
      ip route replace 10.75.4.48/29 via 10.75.4.118
      ip route replace 10.75.4.96/30 via 10.75.4.118
      ip route replace 10.75.4.152/30 via 10.75.4.118
      ip route replace 10.75.4.156/30 via 10.75.4.118
      ip route replace 10.75.4.100/30 via 10.75.4.122
      ip route replace 10.75.4.64/29 via 10.75.4.126
      ip route replace 10.75.4.80/29 via 10.75.4.130
      ip route replace 10.75.4.88/29 via 10.75.4.130
      ip route replace 10.75.4.160/30 via 10.75.4.130
      ip route replace 10.75.4.72/29 via 10.75.4.134

      [ "$1" = "routes" ] && exit 0

      # Reset Firewall & NAT
      iptables -F
      iptables -X
      iptables -t nat -F
      iptables -t nat -X

      # Default Policy
      iptables -P INPUT DROP
      iptables -P FORWARD DROP
      iptables -P OUTPUT ACCEPT

      # Chain INPUT
      iptables -A INPUT -i lo -j ACCEPT
      iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
      iptables -A INPUT -s 10.75.0.0/16 -j ACCEPT

      # Chain FORWARD
      iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
      iptables -A FORWARD -s 10.75.0.0/16 -d 10.75.0.0/16 -j ACCEPT
      iptables -A FORWARD -s 10.75.0.0/16 -o eth0 -j ACCEPT

      # NAT Masquerade
      iptables -t nat -A POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE
      EOF
      chmod +x /root/gendou.sh && sh /root/gendou.sh
      ```
   2. Verifikasi status `ip_forward`, aturan filter `iptables`, dan tabel `nat`:
      ```sh
      cat /proc/sys/net/ipv4/ip_forward && iptables -S && iptables -t nat -S
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT OUTPUT `iptables -S` & `iptables -t nat -S` DI `Gendou` DI SINI ]**
   >
   > ![Bukti Soal 5 - Firewall Gendou](<img width="506" height="173" alt="image" src="https://github.com/user-attachments/assets/4ea197a3-286c-49c0-babe-1a9436c5bbf7" />
)

6. **Alamat para pilot**

   Memberi IP statis dan gateway permanen ke semua node non-router.

   **Dikerjakan:** Nur Rizki (A) + Naoval (B) (13 node B; beberapa node A yang dibutuhkan pengujian B ikut dibuat: Tokyo3-Core, Unit-00, Unit-01, Spy, Zeruel)

   IP statis ditulis ke `/etc/network/interfaces`, yang dibaca GNS3 setiap node menyala, sehingga IP, gateway, dan DNS bertahan setelah restart (Modul 1 bagian 2.5). Pen-Pen = `10.75.3.194`, Medic-Bay = `10.75.3.195` mengikuti urutan Tabel Host.

   **Script:**
- [`adam_soal6.sh`](soal-6/scripts/adam_soal6.sh)
- [`comm-net_soal6.sh`](soal-6/scripts/comm-net_soal6.sh)
- [`dock-crew_soal6.sh`](soal-6/scripts/dock-crew_soal6.sh)
- [`garden-staff_soal6.sh`](soal-6/scripts/garden-staff_soal6.sh)
- [`hangar-crew_soal6.sh`](soal-6/scripts/hangar-crew_soal6.sh)
- [`lilith_soal6.sh`](soal-6/scripts/lilith_soal6.sh)
- [`magi-balthasar_soal6.sh`](soal-6/scripts/magi-balthasar_soal6.sh)
- [`magi-casper_soal6.sh`](soal-6/scripts/magi-casper_soal6.sh)
- [`magi-melchior_soal6.sh`](soal-6/scripts/magi-melchior_soal6.sh)
- [`medic-bay_soal6.sh`](soal-6/scripts/medic-bay_soal6.sh)
- [`pen-pen_soal6.sh`](soal-6/scripts/pen-pen_soal6.sh)
- [`quarters_soal6.sh`](soal-6/scripts/quarters_soal6.sh)
- [`relay-node_soal6.sh`](soal-6/scripts/relay-node_soal6.sh)
- [`spy_soal6.sh`](soal-6/scripts/spy_soal6.sh)
- [`tokyo3-core_soal6.sh`](soal-6/scripts/tokyo3-core_soal6.sh)
- [`unit-00_soal6.sh`](soal-6/scripts/unit-00_soal6.sh)
- [`unit-01_soal6.sh`](soal-6/scripts/unit-01_soal6.sh)
- [`zeruel_soal6.sh`](soal-6/scripts/zeruel_soal6.sh)

   **Bukti (pendukung):** Adam setelah di-Stop/Start, IP, gateway, DNS tetap ada. _(Bukti wajib `ip -br` + ping gateway di Unit-01 diisi A.)_

   **adam-setelah-restart.png**

   ![adam-setelah-restart.png](soal-6/images/adam-setelah-restart.png)

7. **Membangunkan MAGI**

   Memasang iptables dan netcat-traditional di tiga MAGI, menyalakan listener, lalu mengirim pesan dari Lilith.

   **Dikerjakan:** Naoval (B)

   Ketiga MAGI memakai image **debinet**, karena soal 7 meminta paket `netcat-traditional` (paket Debian, lewat `apt`) dan soal 12 meminta `apt-get update`. Setelah dipasang, `nc` diarahkan ke varian traditional dengan `update-alternatives` (bawaan debinet adalah OpenBSD netcat). Listener: Casper 5000, Balthasar 5000 & 5001, Melchior 5000.

   **Script:**
- [`listener_dan_uji.sh`](soal-7/scripts/listener_dan_uji.sh)
- [`magi-balthasar.sh`](soal-7/scripts/magi-balthasar.sh)
- [`magi-casper.sh`](soal-7/scripts/magi-casper.sh)
- [`magi-melchior.sh`](soal-7/scripts/magi-melchior.sh)

   **Bukti:** Lilith mengirim (exit=0) dan pesan muncul di tiap MAGI.

   **balthasar-terima-5000-5001.png**

   ![balthasar-terima-5000-5001.png](soal-7/images/balthasar-terima-5000-5001.png)

   **casper-terima-5000.png**

   ![casper-terima-5000.png](soal-7/images/casper-terima-5000.png)

   **lilith-kirim-magi.png**

   ![lilith-kirim-magi.png](soal-7/images/lilith-kirim-magi.png)

   **melchior-terima-5000.png**

   ![melchior-terima-5000.png](soal-7/images/melchior-terima-5000.png)

8. **Mengenali kondisi normal**

   Menyalakan layanan port 80 di Pen-Pen serta port 80 dan 8080 di Tokyo3-Core, lalu mengujinya dari Lilith.

   **Dikerjakan:** Naoval (B) (Pen-Pen) + bagian Tokyo3-Core

   Listener dibuat dalam loop `while true` karena `nc` berhenti setelah satu koneksi. Port 22 tidak dibuka siapa pun, sehingga sistem langsung membalas RST → koneksi gagal seketika (durasi 0 detik).

   **Script:**
- [`pen-pen_listener80.sh`](soal-8/scripts/pen-pen_listener80.sh)
- [`pen-pen_soal8.sh`](soal-8/scripts/pen-pen_soal8.sh)
- [`tokyo3-core_listener80.sh`](soal-8/scripts/tokyo3-core_listener80.sh)
- [`tokyo3-core_listener8080.sh`](soal-8/scripts/tokyo3-core_listener8080.sh)
- [`tokyo3-core_soal8.sh`](soal-8/scripts/tokyo3-core_soal8.sh)
- [`uji_dari_lilith.sh`](soal-8/scripts/uji_dari_lilith.sh)

   **Bukti:** nc dari Lilith ke Pen-Pen:80, Tokyo3-Core:80, Tokyo3-Core:8080; port 22 langsung gagal (jam sebelum = sesudah).

   **lilith-nc-3port-dan-port22.png**

   ![lilith-nc-3port-dan-port22.png](soal-8/images/lilith-nc-3port-dan-port22.png)

9. **Jalur belakang diutak-atik**

   Memperbaiki routing Shigeru setelah script sabotase.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Pada pengujian ini dijalankan skrip sabotase `/root/break_routing.sh` pada router **`Shigeru`** tanpa membaca isi skrip terlebih dahulu. Eksekusi skrip tersebut memutus komunikasi lintas subnet menuju cabang `Shigeru` (misalnya dari `Lilith` `10.75.4.74` ke `Armisael` `10.75.4.83`).

   Hasil diagnosa sistem jaringan pada `Shigeru` menunjukkan gangguan pada lapisan routing dan kernel forwarding, seperti:
   - Parameter kernel `net.ipv4.ip_forward` diubah menjadi `0` (router berhenti meneruskan paket antar-interface) atau aktivasi `rp_filter` ketat.
   - Penghapusan/perubahan tabel routing (`default route` hilang atau penyisipan rute `blackhole`/`unreachable`) maupun aturan `ip rule` / `iptables FORWARD DROP`.

   Pemulihan dilakukan dengan mengembalikan parameter kernel, menghapus rute dan *policy rule* tidak sah, membersihkan filter `iptables`, lalu menjalankan kembali skrip konfigurasi `/root/shigeru.sh`.

   **Cara Pengerjaan:**
   1. **Pengujian Sebelum Sabotase** (dari `Lilith` `10.75.4.74` ke `Armisael` `10.75.4.83`):
      ```sh
      ping -c 3 10.75.4.83
      ```
   2. **Menjalankan Sabotase** pada router `Shigeru`:
      ```sh
      sh /root/break_routing.sh
      ```
   3. **Diagnosa Kerusakan** pada router `Shigeru`:
      ```sh
      cat /proc/sys/net/ipv4/ip_forward
      ip route
      ip rule
      ip route show table all
      cat /proc/sys/net/ipv4/conf/*/rp_filter
      iptables -S
      ```
   4. **Pemulihan Konfigurasi** pada router `Shigeru`:
      ```sh
      echo 1 > /proc/sys/net/ipv4/ip_forward
      for f in /proc/sys/net/ipv4/conf/*/rp_filter; do echo 0 > "$f"; done
      ip route show table all | grep -E 'blackhole|unreachable|prohibit' | while read r; do ip route del $r 2>/dev/null; done
      ip rule show | grep -vE '^(0:|32766:|32767:)' | awk -F: '{print $1}' | while read pref; do ip rule del pref "$pref" 2>/dev/null; done
      iptables -F && iptables -X
      iptables -P INPUT ACCEPT && iptables -P FORWARD ACCEPT && iptables -P OUTPUT ACCEPT
      sh /root/shigeru.sh
      ```
   5. **Pengujian Setelah Pemulihan** (dari `Lilith` ke `Armisael`):
      ```sh
      ping -c 3 10.75.4.83
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT 1: PING SEBELUM SABOTASE (`Lilith` $\rightarrow$ `Armisael`) DI SINI ]**
   >
   > ![Bukti Soal 9 - Sebelum](<img width="382" height="111" alt="image" src="https://github.com/user-attachments/assets/3e52223e-4d5f-4304-9ded-e812acb66051" />
)
   >
   > **[ TEMPEL SCREENSHOT 2: HASIL DIAGNOSA DI `Shigeru` SAAT RUSAK DI SINI ]**
   >
   > ![Bukti Soal 9 - Diagnosa](<img width="509" height="317" alt="image" src="https://github.com/user-attachments/assets/fee6be29-a98e-4628-b55b-6cba134d5595" />
)<img width="529" height="340" alt="image" src="https://github.com/user-attachments/assets/107913db-8a2f-4ac1-8bc1-84c11c1b43f8" />

   >
   > **[ TEMPEL SCREENSHOT 3: PING BERHASIL KEMBALI SETELAH PEMULIHAN DI SINI ]**
   >
   > ![Bukti Soal 9 - Sesudah](<img width="391" height="101" alt="image" src="https://github.com/user-attachments/assets/826e5fed-ad20-4ef6-90e2-19cfb1ebf282" />
)

10. **Para pilot terkunci di dalam**

   Memperbaiki NAT setelah script sabotase di Misato dan Gendou.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Skrip `/root/break_nat.sh` dijalankan pada router **`Misato`** dan **`Gendou`**, yang menyebabkan host di bawah `Misato` (seperti `Unit-01` `10.75.4.66`) kehilangan konektivitas internet (`ping 8.8.8.8` gagal).

   Hasil diagnosa pada tabel `nat` (`iptables -t nat -S`) memperlihatkan penyebab masalah:
   1. Pada **`Gendou`**, aturan `POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE` terhapus atau tertimpa aturan pengalihan/pemblokiran NAT sehingga paket dari jaringan internal keluar menuju internet tanpa translasi IP publik.
   2. Pada **`Misato`**, disisipkan aturan NAT yang tidak semestinya. Router `Misato` berada di dalam jaringan internal (`10.75.0.0/16`) sehingga tabel `nat`-nya harus bersih (*empty*) agar routing internal berjalan transparan menuju `Gendou`.

   **Cara Pengerjaan:**
   1. **Pengujian Sebelum Sabotase** (dari `Unit-01` `10.75.4.66`):
      ```sh
      ping -c 3 8.8.8.8
      ```
   2. **Menjalankan Sabotase** pada `Misato` dan `Gendou`:
      ```sh
      # Di Misato
      sh /root/break_nat.sh

      # Di Gendou
      sh /root/break_nat.sh
      ```
   3. **Diagnosa Kerusakan** pada kedua router:
      ```sh
      iptables -t nat -S
      iptables -S
      ip route
      ```
   4. **Pemulihan Konfigurasi**:
      ```sh
      # Di Gendou (mengembalikan firewall & MASQUERADE)
      sh /root/gendou.sh

      # Di Misato (membersihkan tabel NAT yang tidak perlu & memuat ulang rute)
      iptables -t nat -F && iptables -t nat -X
      iptables -F && iptables -X
      iptables -P INPUT ACCEPT && iptables -P FORWARD ACCEPT && iptables -P OUTPUT ACCEPT
      sh /root/misato.sh
      ```
   5. **Pengujian Setelah Pemulihan** (dari `Unit-01` & pengecekan `iptables -t nat -S` di kedua router):
      ```sh
      ping -c 3 8.8.8.8
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT 1: PING `8.8.8.8` SEBELUM SABOTASE DARI `Unit-01` DI SINI ]**
   >
   > ![Bukti Soal 10 - Sebelum](<img width="398" height="98" alt="image" src="https://github.com/user-attachments/assets/eaac2fd0-c1c3-44f1-bb96-55285d0d34aa" />
)
   >
   > **[ TEMPEL SCREENSHOT 2: DIAGNOSA `iptables -t nat -S` DI `Misato` & `Gendou` SAAT RUSAK DI SINI ]**
   >
   > ![Bukti Soal 10 - Diagnosa](<img width="405" height="141" alt="image" src="https://github.com/user-attachments/assets/8ed1d005-4fda-4b96-863d-504eaeac5ea3" />
)<img width="533" height="425" alt="image" src="https://github.com/user-attachments/assets/67004b91-1a61-42aa-a891-d2c0178512d9" />

   >
   > **[ TEMPEL SCREENSHOT 3: PING `8.8.8.8` & TABEL NAT PULIH KEMBALI DI SINI ]**
   >
   > ![Bukti Soal 10 - Sesudah](<img width="373" height="97" alt="image" src="https://github.com/user-attachments/assets/ccf8ce5d-c42a-4961-8f32-7e8f3337f184" />
)<img width="165" height="53" alt="image" src="https://github.com/user-attachments/assets/b334feac-a8ed-4c19-9395-aa184c808c92" />


11. **Casper harus jadi hantu**

   Membuat Casper tidak bisa di-ping siapa pun, sementara Casper tetap bisa ping keluar dan TCP 5000 tetap hidup.

   **Dikerjakan:** Naoval (B)

   ```bash
   #!/bin/sh
   # Soal 11: tolak semua ping MASUK ke Casper, layanan TCP 5000 tetap hidup
   iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null || \
       iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
   pkill -f magi-casper_listener5000 2>/dev/null
   nohup sh /root/magi-casper_listener5000.sh >/dev/null 2>&1 &
   ```

   | Bagian | Alasan |
   |---|---|
   | Rule di `INPUT` Casper | berlaku untuk semua pengirim, termasuk yang satu switch |
   | `--icmp-type echo-request` | hanya permintaan ping; balasan ping untuk Casper tetap masuk |
   | `DROP` | dibuang diam-diam ("hantu") |
   | hanya ICMP | TCP 5000 tidak tersentuh |

   **Bukti:** ping ke Casper dari Balthasar & Lilith gagal, Casper ping keduanya berhasil, counter DROP = 6 (3 + 3).

   **balthasar-ping-casper.png**

   ![balthasar-ping-casper.png](soal-11/images/balthasar-ping-casper.png)

   **casper-ping-balthasar-lilith.png**

   ![casper-ping-balthasar-lilith.png](soal-11/images/casper-ping-balthasar-lilith.png)

   **lilith-ping-casper.png**

   ![lilith-ping-casper.png](soal-11/images/lilith-ping-casper.png)

12. **Teknisi yang kelewat semangat**

   Menjalankan script sabotase firewall di Casper tanpa membacanya, mencari semua penyebab, lalu memperbaikinya tanpa membatalkan hardening.

   **Dikerjakan:** Naoval (B)

   `break_fw.sh` dijalankan tanpa dibaca, lalu penyebab dicari dari `iptables -S`:

   | No | Rule aktif | Akibat |
   |---|---|---|
   | 1 | `-A OUTPUT -p udp --dport 53 -j DROP` | DNS keluar diblokir → `Temporary failure resolving` → apt-get update gagal |
   | 2 | `-P INPUT DROP` tanpa `ESTABLISHED,RELATED` | balasan untuk koneksi milik Casper ikut dibuang |
   | 3 | `-A INPUT -p icmp -j DROP` | balasan ping (echo-reply) ikut dibuang → Casper tidak bisa ping 8.8.8.8 |
   | 4 | tidak ada izin TCP 5000 | Unit-00 tidak bisa menyambung ke port 5000 |

   Perbaikan tanpa membatalkan hardening (policy `INPUT DROP` dan penolakan ping ke Casper tetap):
   ```bash
   #!/bin/sh
   # Soal 12: perbaiki hasil break_fw.sh tanpa membatalkan hardening (INPUT tetap DROP)
   # Penyebab 1: DNS keluar diblokir -> hapus rule-nya
   iptables -D OUTPUT -p udp --dport 53 -j DROP 2>/dev/null
   # Penyebab 2 & 3: balasan koneksi milik Casper ikut dibuang -> izinkan ESTABLISHED,RELATED di atas rule ICMP
   iptables -C INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || \
       iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
   # Penyebab 4: layanan TCP 5000 tidak diizinkan masuk -> izinkan
   iptables -C INPUT -p tcp --dport 5000 -j ACCEPT 2>/dev/null || \
       iptables -A INPUT -p tcp --dport 5000 -j ACCEPT
   ```

   `ESTABLISHED,RELATED` disisipkan di posisi 2 (di atas rule ICMP DROP) karena rule dibaca dari atas.

   **Bukti:** apt-get update berhasil, nc Unit-00 → Casper:5000 berhasil, ping ke Casper tetap ditolak.

   **casper-apt-update.png**

   ![casper-apt-update.png](soal-12/images/casper-apt-update.png)

   **casper-terima-5000.png**

   ![casper-terima-5000.png](soal-12/images/casper-terima-5000.png)

   **unit00-nc-casper.png**

   ![unit00-nc-casper.png](soal-12/images/unit00-nc-casper.png)

13. **Brankas Balthasar**

   Membatasi TCP 5000 dan 5001 Balthasar hanya untuk Casper dan Pilot; node lain ditolak seketika.

   **Dikerjakan:** Naoval (B)

   Yang boleh: Casper `10.75.4.58` dan Pilot (Unit-01 `.66`, Unit-02 `.67`, Unit-00 `.68`, Sachiel `10.75.3.130`). Sisanya `REJECT --reject-with tcp-reset` (ditolak seketika, bukan menggantung). Rule REJECT diletakkan paling bawah. Policy tetap ACCEPT sehingga lalu lintas lain dan ping 8.8.8.8 tidak terganggu.

   ```bash
   #!/bin/sh
   # Soal 13: TCP 5000 & 5001 hanya untuk Casper + semua Pilot, lainnya ditolak seketika
   for ip in 10.75.4.58 10.75.4.66 10.75.4.67 10.75.4.68 10.75.3.130; do
       iptables -C INPUT -p tcp -m multiport --dports 5000,5001 -s $ip -j ACCEPT 2>/dev/null || \
           iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -s $ip -j ACCEPT
   done
   iptables -C INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset 2>/dev/null || \
       iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
   pkill -f magi-balthasar_listener 2>/dev/null
   nohup sh /root/magi-balthasar_listener.sh 5000 >/dev/null 2>&1 &
   nohup sh /root/magi-balthasar_listener.sh 5001 >/dev/null 2>&1 &
   ```

   **Bukti:** Unit-01 berhasil (exit=0), Lilith & Melchior ditolak seketika (exit=1, 0 detik, `Connection refused`), counter REJECT = 4.

   Catatan: Unit-01 butuh 3 detik karena `nc -w 3` menunggu balasan server sebelum menutup koneksi; pesan tetap terkirim (terlihat di log Balthasar).

   **balthasar-ping-8888-dan-counter.png**

   ![balthasar-ping-8888-dan-counter.png](soal-13/images/balthasar-ping-8888-dan-counter.png)

   **lilith-nc-balthasar.png**

   ![lilith-nc-balthasar.png](soal-13/images/lilith-nc-balthasar.png)

   **melchior-nc-balthasar.png**

   ![melchior-nc-balthasar.png](soal-13/images/melchior-nc-balthasar.png)

   **unit01-nc-balthasar.png**

   ![unit01-nc-balthasar.png](soal-13/images/unit01-nc-balthasar.png)

14. **Jam kunjungan sang pinguin**

   Membuat jadwal akses ping dan TCP 80 ke Pen-Pen berdasarkan kelompok node, dengan jadwal disimpan sebagai variabel.

   **Dikerjakan:** Naoval (B)

   iptables membaca jam **UTC** (WIB − 7). Jadwal disimpan sebagai variabel di awal script:

   | Kelompok | WIB | UTC (di script) |
   |---|---|---|
   | Pilot (Senin–Jumat) | 08.00–16.00 | 01:00–09:00 |
   | Staf Geofront | 17.00–23.00 | 10:00–16:00 |
   | Terduga Dummy | selalu ditolak | – |

   Aturan ditaruh di chain `PENPEN` yang dikosongkan dan diisi ulang setiap script dijalankan, sehingga perubahan variabel tidak meninggalkan rule lama.

   ```bash
   #!/bin/sh
   # ===== Soal 14: jadwal Pen-Pen (jam ditulis dalam UTC = WIB - 7) =====
   PILOT_START=01:00                  # 08.00 WIB
   PILOT_STOP=09:00                   # 16.00 WIB
   PILOT_DAYS=Mon,Tue,Wed,Thu,Fri     # Senin - Jumat
   STAF_START=10:00                   # 17.00 WIB
   STAF_STOP=16:00                    # 23.00 WIB

   PILOT="10.75.4.66 10.75.4.67 10.75.4.68 10.75.3.130"   # Unit-01, Unit-02, Unit-00, Sachiel
   STAF="10.75.4.74 10.75.4.75"                           # Lilith, Adam
   TERDUGA="10.75.4.50 10.75.4.51 10.75.4.102"            # Entry-Plug, Dummy-Plug, Spy

   # Chain khusus jadwal Pen-Pen, dikosongkan lalu diisi ulang setiap script dijalankan
   iptables -N PENPEN 2>/dev/null
   iptables -F PENPEN
   # Hanya ping masuk dan TCP 80 yang dicek jadwalnya
   iptables -C INPUT -p icmp --icmp-type echo-request -j PENPEN 2>/dev/null || iptables -I INPUT 1 -p icmp --icmp-type echo-request -j PENPEN
   iptables -C INPUT -p tcp --dport 80 -j PENPEN 2>/dev/null || iptables -I INPUT 2 -p tcp --dport 80 -j PENPEN

   for ip in $TERDUGA; do iptables -A PENPEN -s $ip -j DROP; done
   for ip in $PILOT; do
       iptables -A PENPEN -s $ip -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
       iptables -A PENPEN -s $ip -j DROP
   done
   for ip in $STAF; do
       iptables -A PENPEN -s $ip -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
       iptables -A PENPEN -s $ip -j DROP
   done
   ```

   **Bukti:** kondisi **tidak cocok** (jadwal asli, jam 18:47 UTC) → Unit-01, Lilith, Spy ditolak. Kondisi **cocok** (variabel diubah ke 18:00–20:00 UTC) → Unit-01 & Lilith berhasil, Spy tetap ditolak. Setelah pengujian, variabel dikembalikan ke jadwal asli.

   **lilith-ping-cocok.png**

   ![lilith-ping-cocok.png](soal-14/images/lilith-ping-cocok.png)

   **lilith-ping-tidakcocok.png**

   ![lilith-ping-tidakcocok.png](soal-14/images/lilith-ping-tidakcocok.png)

   **penpen-variabel-cocok.png**

   ![penpen-variabel-cocok.png](soal-14/images/penpen-variabel-cocok.png)

   **penpen-variabel-tidakcocok.png**

   ![penpen-variabel-tidakcocok.png](soal-14/images/penpen-variabel-tidakcocok.png)

   **spy-ping-cocok.png**

   ![spy-ping-cocok.png](soal-14/images/spy-ping-cocok.png)

   **spy-ping-tidakcocok.png**

   ![spy-ping-tidakcocok.png](soal-14/images/spy-ping-tidakcocok.png)

   **unit01-ping-cocok.png**

   ![unit01-ping-cocok.png](soal-14/images/unit01-ping-cocok.png)

   **unit01-ping-tidakcocok.png**

   ![unit01-ping-tidakcocok.png](soal-14/images/unit01-ping-tidakcocok.png)

15. **Banjir ping di pusat komando**

   Membatasi ping ke Tokyo3-Core.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Untuk melindungi host **`Tokyo3-Core`** (`10.75.4.106`) dari serangan banjir paket ICMP (*Ping Flood* / DoS) tanpa memblokir pemeriksaan konektivitas normal, diterapkan modul `limit` pada `iptables`.

   Konfigurasi `--limit 1/sec --limit-burst 5` bekerja menggunakan algoritma *token bucket*:
   - Maksimal **5 paket** ICMP `echo-request` awal diizinkan masuk secara beruntun (*burst*).
   - Setelah token awal habis, paket ping berikutnya hanya diterima dengan laju maksimal **1 paket per detik**.
   - Paket ICMP yang melebihi batas laju tersebut langsung diteruskan ke aturan berikutnya dan dibuang (`DROP`), sehingga *flood ping* (`ping -i 0.1`) mengalami *packet loss* besar sedangkan ping normal dengan jeda waktu tetap berhasil.

   **Cara Pengerjaan:**
   1. Terapkan aturan pembatasan laju ICMP pada skrip `/root/tokyo3.sh` di **`Tokyo3-Core`**:
      ```sh
      iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 1/sec --limit-burst 5 -j ACCEPT
      iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
      ```
   2. Lakukan pengujian dari **`Lilith`** (`10.75.4.74`) menggunakan banjir ping cepat dan ping normal berjeda:
      ```sh
      # Uji Ping Flood (50 paket dengan interval 0.1 detik)
      ping -i 0.1 -c 50 10.75.4.106

      # Uji Ping Normal (jeda 3 detik antar paket)
      for i in 1 2 3 4 5; do ping -c 1 -W 2 10.75.4.106; sleep 3; done
      ```
   3. Periksa penghitung paket (`pkts`) yang diterima dan dibuang pada **`Tokyo3-Core`**:
      ```sh
      iptables -L INPUT -n -v -x --line-numbers
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT HASIL PING FLOOD VS PING NORMAL & COUNTER `iptables -L INPUT` DI `Tokyo3-Core` DI SINI ]**
   >
   > ![Bukti Soal 15 - Ping Flood Tokyo3-Core](<img width="362" height="302" alt="image" src="https://github.com/user-attachments/assets/e2b8ed7e-5683-4e60-a6de-25835ea859b2" />
)<img width="479" height="45" alt="image" src="https://github.com/user-attachments/assets/c7e14e56-05ad-4619-bd20-c06b1731c4bd" />


16. **Pencuri yang mencoba setiap pintu**

   Mencatat lalu menolak percobaan koneksi ke port sensitif Tokyo3-Core.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Host **`Tokyo3-Core`** (`10.75.4.106`) hanya menyediakan layanan pada port TCP **`80`** dan **`8080`**. Untuk mencegah akses ke port lain sekaligus mendeteksi aktivitas *port scanning*:
   1. Kebijakan default `INPUT` diatur ke `DROP` dan hanya port TCP `80,8080` yang diizinkan (`ACCEPT`).
   2. Setiap paket TCP baru (`--syn`) yang mengarah ke port selain `80` dan `8080` dicatat ke log kernel menggunakan target `LOG` dengan awalan **`SCAN-NERV: `**.
   3. Paket TCP ke port tidak sah tersebut langsung dibalas dengan target `REJECT --reject-with tcp-reset` agar klien pemindai segera menerima sinyal *Connection Refused* tanpa menunggu *timeout*.

   **Cara Pengerjaan:**
   1. Konfigurasikan firewall lengkap pada `/root/tokyo3.sh` di **`Tokyo3-Core`** (mencakup listener Soal 8, proteksi ICMP Soal 15, dan proteksi port Soal 16):
      ```sh
      cat << 'EOF' > /root/tokyo3.sh
      #!/bin/sh
      # Listener port 80 & 8080 (Soal 8)
      pgrep -f "nc -l -p 80$" >/dev/null 2>&1 || (while true; do nc -l -p 80 >/dev/null 2>&1; done &)
      pgrep -f "nc -l -p 8080$" >/dev/null 2>&1 || (while true; do nc -l -p 8080 >/dev/null 2>&1; done &)

      iptables -F
      iptables -X
      iptables -P INPUT DROP
      iptables -P FORWARD DROP
      iptables -P OUTPUT ACCEPT

      iptables -A INPUT -i lo -j ACCEPT
      iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

      # Soal 15: Batasi banjir ping
      iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 1/sec --limit-burst 5 -j ACCEPT
      iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

      # Soal 16: Izinkan 80 & 8080, log & reject port scan
      iptables -A INPUT -p tcp -m multiport --dports 80,8080 -j ACCEPT
      iptables -A INPUT -p tcp --syn -j LOG --log-prefix "SCAN-NERV: " --log-level 4
      iptables -A INPUT -p tcp -j REJECT --reject-with tcp-reset
      EOF
      chmod +x /root/tokyo3.sh && sh /root/tokyo3.sh
      ```
   2. Uji akses port tertutup (`22`, `23`, `3306`) dan port terbuka (`80`, `8080`) dari **`Dummy-Plug`** (`10.75.3.131`):
      ```sh
      for p in 22 23 3306; do nc -w 3 10.75.4.106 $p; echo "port $p exit=$?"; done
      for p in 80 8080; do echo "hi" | nc -w 3 10.75.4.106 $p; echo "port $p exit=$?"; done
      ```
   3. Periksa counter pencatatan log `SCAN-NERV: ` dan `REJECT` di **`Tokyo3-Core`**:
      ```sh
      iptables -L INPUT -n -v
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT UJI PORT DARI `Dummy-Plug` & COUNTER `SCAN-NERV: ` DI `Tokyo3-Core` DI SINI ]**
   >
   > ![Bukti Soal 16 - Port Scan Tokyo3-Core]<img width="493" height="44" alt="image" src="https://github.com/user-attachments/assets/b5c1e6d3-a4fd-4e66-89d8-d89852243138" />
(<img width="512" height="98" alt="image" src="https://github.com/user-attachments/assets/4d36a71f-99fb-4fbb-8f10-394ccfc81709" />
)

17. **Sihir hitam di jalur paket**

   Mengalihkan diam-diam koneksi TCP Casper ke Zeruel agar sampai di Pen-Pen.

   **Dikerjakan:** Naoval (B)

   ```bash
   #!/bin/sh
   # Soal 17: koneksi TCP Casper -> Zeruel dialihkan diam-diam ke Pen-Pen. Ping tidak dialihkan.
   command -v conntrack >/dev/null || { echo "nameserver 8.8.8.8" > /etc/resolv.conf; apk add conntrack-tools >/dev/null 2>&1; }
   iptables -t nat -C PREROUTING -s 10.75.4.58 -d 10.75.4.82 -p tcp -j DNAT --to-destination 10.75.3.194 2>/dev/null || \
       iptables -t nat -A PREROUTING -s 10.75.4.58 -d 10.75.4.82 -p tcp -j DNAT --to-destination 10.75.3.194
   ```

   | Bagian | Alasan |
   |---|---|
   | `PREROUTING` + `DNAT` | tujuan diubah sebelum keputusan routing |
   | `-s Casper -d Zeruel` | hanya koneksi Casper → Zeruel |
   | `-p tcp` | ping (ICMP) tidak dialihkan |
   | conntrack | balasan Pen-Pen lewat Fuyutsuki, alamat pengirim dikembalikan menjadi Zeruel → Casper tidak sadar |

   **Bukti:** Casper melihat koneksi `open` ke `10.75.4.82`; pesan muncul di Pen-Pen, log Zeruel kosong; conntrack Fuyutsuki: arah permintaan `dst=10.75.4.82`, arah balasan `src=10.75.3.194`.

   **casper-kirim-zeruel.png**

   ![casper-kirim-zeruel.png](soal-17/images/casper-kirim-zeruel.png)

   **fuyutsuki-conntrack.png**

   ![fuyutsuki-conntrack.png](soal-17/images/fuyutsuki-conntrack.png)

   **penpen-terima-9000.png**

   ![penpen-terima-9000.png](soal-17/images/penpen-terima-9000.png)

   **zeruel-kosong-9000.png**

   ![zeruel-kosong-9000.png](soal-17/images/zeruel-kosong-9000.png)

18. **Gerbang Monolith dan Radar**

   Mengunci zona Monolith dan Radar di Shigeru.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Router **`Shigeru`** berfungsi sebagai gerbang utama menuju dua subnet sensitif, yakni **Zona Monolith** (`10.75.4.80/29` yang menaungi `Zeruel` dan `Armisael`) serta **Zona Radar** (`10.75.4.88/29` di balik router `Makoto` yang menaungi `Radar-Array`).

   Aturan firewall pada chain `FORWARD` di `Shigeru` disusun dengan prinsip berikut:
   - Paket menuju `10.75.4.80/29` dan `10.75.4.88/29` hanya diizinkan (`ACCEPT`) apabila berasal dari alamat IP **`Magi-Casper`**.
   - Paket yang ditujukan ke kedua subnet tersebut dari sumber lain langsung dibuang (`DROP`).
   - Aturan `ESTABLISHED,RELATED` ditempatkan sebelum aturan `DROP` agar host di dalam zona (`Zeruel` dan `Radar-Array`) tetap dapat menginisiasi koneksi keluar dan menerima paket balasannya secara normal.

   **Cara Pengerjaan:**
   1. Tambahkan aturan penyaringan gerbang Monolith & Radar pada `/root/shigeru.sh` (bersama aturan isolasi Soal 19):
      ```sh
      iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
      iptables -A FORWARD -s <IP_MAGI_CASPER> -d 10.75.4.80/29 -j ACCEPT
      iptables -A FORWARD -s <IP_MAGI_CASPER> -d 10.75.4.88/29 -j ACCEPT
      iptables -A FORWARD -d 10.75.4.80/29 -j DROP
      iptables -A FORWARD -d 10.75.4.88/29 -j DROP
      ```
   2. Verifikasi dari **`Magi-Casper`** (harus berhasil) dan dari **`Lilith`** (`10.75.4.74`, harus gagal/timeout):
      ```sh
      # Dari Magi-Casper -> Zeruel (10.75.4.82) & Radar-Array (10.75.4.90)
      ping -c 3 10.75.4.82
      ping -c 3 10.75.4.90

      # Dari Lilith -> Zeruel (10.75.4.82)
      ping -c 3 10.75.4.82
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT `iptables -S` DI `Shigeru` & HASIL PING DARI `Magi-Casper` VS `Lilith` DI SINI ]**
   >
   > ![Bukti Soal 18 - Firewall Shigeru](<img width="406" height="184" alt="image" src="https://github.com/user-attachments/assets/3acca1da-effb-41b3-8751-d7736a6a3379" />
)<img width="485" height="35" alt="image" src="https://github.com/user-attachments/assets/83121944-f5b9-4255-8210-8c1aab599bdb" />
<img width="413" height="98" alt="image" src="https://github.com/user-attachments/assets/2179471c-4005-451a-9d74-c568ba57ed04" />


19. **Hukuman untuk sang pengkhianat**

   Mengisolasi Armisael tanpa ikut menghukum Zeruel.

   **Dikerjakan:** Nur Rizki (A)

   **Penjelasan:**

   Host **`Armisael`** (`10.75.4.83`) berada pada subnet `10.75.4.80/29` dan harus diisolasi sepenuhnya agar tidak dapat mengirim maupun menerima lalu lintas jaringan apa pun—baik ke jaringan luar, ke subnet lain, maupun ke tetangga satu subnetnya (**`Zeruel`**, `10.75.4.82`).

   Isolasi diterapkan secara berlapis (*Defense-in-Depth*) pada dua titik:
   1. **Pada Router `Shigeru` (Lapisan Lintas-Subnet):** Aturan `DROP` untuk sumber `-s 10.75.4.83` dan tujuan `-d 10.75.4.83` diletakkan di urutan **paling atas** pada chain `FORWARD` (sebelum aturan `ESTABLISHED,RELATED`) serta pada chain `INPUT` router. Ini memastikan seluruh lalu lintas dari/ke `Armisael` yang melewati router langsung dibuang.
   2. **Pada Host `Zeruel` (Lapisan Intra-Subnet):** Karena `Armisael` (`10.75.4.83`) dan `Zeruel` (`10.75.4.82`) berada dalam satu subnet broadcast domain (`10.75.4.80/29`), lalu lintas antar-keduanya melewati *switch* secara langsung tanpa melalui router `Shigeru`. Oleh karena itu, pada `Zeruel` dipasang firewall lokal (`INPUT -s 10.75.4.83 -j DROP` dan `OUTPUT -d 10.75.4.83 -j DROP`) untuk memutus komunikasi langsung antar-host dalam satu subnet.

   **Cara Pengerjaan:**
   1. **Konfigurasi Lengkap `/root/shigeru.sh` pada `Shigeru`** (menggabungkan routing, Soal 18, dan Soal 19):
      ```sh
      cat << 'EOF' > /root/shigeru.sh
      #!/bin/sh
      echo 1 > /proc/sys/net/ipv4/ip_forward

      ip route replace default via 10.75.4.129
      ip route replace 10.75.4.88/29 via 10.75.4.162

      [ "$1" = "routes" ] && exit 0

      IP_CASPER="<IP_MAGI_CASPER>"

      iptables -F
      iptables -X
      iptables -P INPUT ACCEPT
      iptables -P FORWARD ACCEPT
      iptables -P OUTPUT ACCEPT

      # [Soal 19 - Paling Atas] Isolasi total Armisael (10.75.4.83)
      iptables -A FORWARD -s 10.75.4.83 -j DROP
      iptables -A FORWARD -d 10.75.4.83 -j DROP
      iptables -A INPUT -s 10.75.4.83 -j DROP

      # Izinkan koneksi balasan
      iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

      # [Soal 18] Gerbang Monolith & Radar hanya dari Magi-Casper
      iptables -A FORWARD -s "$IP_CASPER" -d 10.75.4.80/29 -j ACCEPT
      iptables -A FORWARD -s "$IP_CASPER" -d 10.75.4.88/29 -j ACCEPT
      iptables -A FORWARD -d 10.75.4.80/29 -j DROP
      iptables -A FORWARD -d 10.75.4.88/29 -j DROP
      EOF
      chmod +x /root/shigeru.sh && sh /root/shigeru.sh
      ```
   2. **Konfigurasi Firewall Lokal `/root/zeruel.sh` pada `Zeruel` (`10.75.4.82`)**:
      ```sh
      cat << 'EOF' > /root/zeruel.sh
      #!/bin/sh
      iptables -F
      iptables -A INPUT -s 10.75.4.83 -j DROP
      iptables -A OUTPUT -d 10.75.4.83 -j DROP
      EOF
      chmod +x /root/zeruel.sh && sh /root/zeruel.sh
      ```
   3. **Pengujian Isolasi** (jalankan listener `nc -l -p 9000` di `Armisael`, `Zeruel`, dan `Lilith`):
      ```sh
      # Dari Armisael (10.75.4.83) — Semua harus GAGAL
      ping -c 2 8.8.8.8
      nc -w 3 8.8.8.8 53
      nc -w 3 10.75.4.82 9000
      nc -w 3 10.75.4.74 9000

      # Dari Zeruel (10.75.4.82) — Semua harus BERHASIL
      ping -c 2 8.8.8.8
      echo "ok" | nc -w 3 10.75.4.74 9000
      ```

   **Bukti Output (Screenshot):**
   > **[ TEMPEL SCREENSHOT PENGUJIAN ISOLASI DARI `Armisael` (GAGAL) VS `Zeruel` (BERHASIL) DI SINI ]**
   >
   > ![Bukti Soal 19 - Isolasi Armisael](<img width="410" height="96" alt="image" src="https://github.com/user-attachments/assets/04d22e4e-12a9-4018-a27a-9320e7d32f64" />
)

20. **Uji kebakaran Geofront**

   Menyimpan, menghapus, lalu memulihkan rule dan rute dua kali tanpa ada yang dobel.

   **Dikerjakan:** Naoval (B) (Fuyutsuki sebagai router, Magi-Casper, Magi-Balthasar)

   Langkah: `iptables-save > /root/<nama>.rules` → hapus semua rule (filter + nat) dan rute buatan sendiri → pulihkan dengan `iptables-restore` dan `/root/<nama>.sh` → ulangi dua kali. Tidak ada yang dobel karena `iptables-restore` mengganti isi tabel, rute memakai `ip route replace`, dan rule DNAT dicek dengan `-C` sebelum ditambahkan.

   **Script:**
- [`fuyutsuki_soal20.sh`](soal-20/scripts/fuyutsuki_soal20.sh)
- [`langkah_soal20.sh`](soal-20/scripts/langkah_soal20.sh)
- [`magi-balthasar_soal20.sh`](soal-20/scripts/magi-balthasar_soal20.sh)
- [`magi-casper_soal20.sh`](soal-20/scripts/magi-casper_soal20.sh)

   | Node | Awal | Setelah pulih 1 | Setelah pulih 2 |
   |---|---|---|---|
   | Fuyutsuki | 3 / 5 / 7 | 3 / 5 / 7 | 3 / 5 / 7 |
   | Magi-Casper | 7 / 4 / 2 | 7 / 4 / 2 | 7 / 4 / 2 |
   | Magi-Balthasar | 9 / 4 / 2 | 9 / 4 / 2 | 9 / 4 / 2 |

   (filter / nat / rute) — setelah pulih, node kembali berfungsi (ping 8.8.8.8, DNAT, hardening Casper, rule 5000/5001 Balthasar).

   **balthasar-soal20.png**

   ![balthasar-soal20.png](soal-20/images/balthasar-soal20.png)

   **casper-soal20.png**

   ![casper-soal20.png](soal-20/images/casper-soal20.png)

   **fuyutsuki-soal20.png**

   ![fuyutsuki-soal20.png](soal-20/images/fuyutsuki-soal20.png)
