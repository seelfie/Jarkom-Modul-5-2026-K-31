# Praktikum Jarkom Modul 5 K-31 2026

## Anggota Kelompok

| Nama | NRP | Soal |
|------|-----| ----- |
| Silfi Rochmatul Auliyah | 5027251008 | 1-8 + 19-20 |
| Nabila Sharliz Sigit | 5027251054 | 9 - 18 |

## Reporting

### Babak 1: Membangun Geofront
 
**1. Markas tanpa peta: tengah malam alarm meraung, dan Ritsuko terdiam. Markas sebesar ini dibangun tanpa peta alamat. Gendo anti pemborosan, jadi tiap subnet memakai prefix terkecil yang muat. Bagi prefix IP kelompokmu dengan VLSM untuk 17 LAN dan 16 link antar-router, urut dari kebutuhan terbesar. Tunjukkan tabel berisi network, prefix, gateway, broadcast, IP terpakai, dan sisa. Tunjukkan juga gambar pohon IP, dengan subnet jalur Dummy-Plug ke Armisael dilingkari. Di laporan, jelaskan hitungan satu subnet.**
 
Pada soal pertama, langkah yang dilakukan adalah menghitung pembagian subnet dengan metode VLSM dari prefix IP kelompok, yaitu `10.79.0.0`. Dari topologi terdapat 17 LAN (satu per switch) dan 16 link antar-router, sehingga total ada 33 subnet yang harus dialokasikan.
 
Langkah perhitungannya adalah sebagai berikut.
 
1. Menentukan kebutuhan IP tiap subnet. Untuk LAN, kebutuhannya adalah jumlah host ditambah satu interface router (gateway). Untuk link antar-router, kebutuhannya adalah 2 IP (dua interface router).
2. Mencari prefix terkecil yang muat, yaitu nilai `n` terkecil yang memenuhi `2^n - 2 >= kebutuhan IP`.
3. Mengurutkan semua subnet dari ukuran blok terbesar ke terkecil. Jika ukuran blok sama, LAN didahulukan dibanding link, kemudian mengikuti urutan pada tabel soal.
4. Mengalokasikan alamat secara berurutan mulai dari `10.79.0.0`. Network subnet berikutnya dimulai tepat setelah broadcast subnet sebelumnya.
Kolom IP Terpakai dihitung dari kebutuhan IP ditambah 2 (network ID dan broadcast), sedangkan kolom sisa adalah ukuran blok dikurangi IP terpakai. Untuk link antar-router, kolom gateway diberi tanda `-` karena tidak ada switch dan LAN pada link tersebut.
 
Berikut adalah hasil perhitungan VLSM, diurutkan sesuai urutan alokasi.
 
| No | Subnet | Rute | Jumlah IP | Network | Prefix | Gateway | Broadcast | IP Terpakai | Sisa |
|----|--------|------|-----------|---------|--------|---------|-----------|-------------|------|
| 1 | L2 | Rei > Quarters | 501 | 10.79.0.0 | /23 | 10.79.0.1 | 10.79.1.255 | 503 | 9 |
| 2 | L7 | Hikari > Comm-Net | 201 | 10.79.2.0 | /24 | 10.79.2.1 | 10.79.2.255 | 203 | 53 |
| 3 | L5 | Yui > Hangar-Crew | 101 | 10.79.3.0 | /25 | 10.79.3.1 | 10.79.3.127 | 103 | 25 |
| 4 | L8 | Kensuke > Sachiel | 56 | 10.79.3.128 | /26 | 10.79.3.129 | 10.79.3.191 | 58 | 6 |
| 5 | L17 | Maya > Medic-Bay, Pen-Pen | 27 | 10.79.3.192 | /27 | 10.79.3.193 | 10.79.3.223 | 29 | 3 |
| 6 | L6 | Kaworu > Relay-Node | 26 | 10.79.3.224 | /27 | 10.79.3.225 | 10.79.3.255 | 28 | 4 |
| 7 | L4 | Shinji > Garden-Staff | 15 | 10.79.4.0 | /27 | 10.79.4.1 | 10.79.4.31 | 17 | 15 |
| 8 | L3 | Mari > Dock-Crew | 13 | 10.79.4.32 | /28 | 10.79.4.33 | 10.79.4.47 | 15 | 1 |
| 9 | L9 | Ritsuko > Entry-Plug, Dummy-Plug | 6 | 10.79.4.48 | /29 | 10.79.4.49 | 10.79.4.55 | 8 | 0 |
| 10 | L16 | Fuyutsuki > Magi-Casper, Magi-Balthasar, Magi-Melchior | 4 | 10.79.4.56 | /29 | 10.79.4.57 | 10.79.4.63 | 6 | 2 |
| 11 | L12 | Misato > Unit-01, Unit-02, Unit-00 | 4 | 10.79.4.64 | /29 | 10.79.4.65 | 10.79.4.71 | 6 | 2 |
| 12 | L15 | Toji > Lilith, Adam | 3 | 10.79.4.72 | /29 | 10.79.4.73 | 10.79.4.79 | 5 | 3 |
| 13 | L14 | Shigeru > Zeruel, Armisael | 3 | 10.79.4.80 | /29 | 10.79.4.81 | 10.79.4.87 | 5 | 3 |
| 14 | L13 | Makoto > Radar-Array | 5 | 10.79.4.88 | /29 | 10.79.4.89 | 10.79.4.95 | 7 | 1 |
| 15 | L10 | Asuka > Archive-Vault | 2 | 10.79.4.96 | /30 | 10.79.4.97 | 10.79.4.99 | 4 | 0 |
| 16 | L11 | Kaji > Spy | 2 | 10.79.4.100 | /30 | 10.79.4.101 | 10.79.4.103 | 4 | 0 |
| 17 | L1 | Gendou > Tokyo3-Core | 2 | 10.79.4.104 | /30 | 10.79.4.105 | 10.79.4.107 | 4 | 0 |
| 18 | P1 | Gendou > Yui | 2 | 10.79.4.108 | /30 | - | 10.79.4.111 | 4 | 0 |
| 19 | P2 | Gendou > Hikari | 2 | 10.79.4.112 | /30 | - | 10.79.4.115 | 4 | 0 |
| 20 | P3 | Gendou > Asuka | 2 | 10.79.4.116 | /30 | - | 10.79.4.119 | 4 | 0 |
| 21 | P4 | Gendou > Kaji | 2 | 10.79.4.120 | /30 | - | 10.79.4.123 | 4 | 0 |
| 22 | P5 | Gendou > Misato | 2 | 10.79.4.124 | /30 | - | 10.79.4.127 | 4 | 0 |
| 23 | P6 | Gendou > Shigeru | 2 | 10.79.4.128 | /30 | - | 10.79.4.131 | 4 | 0 |
| 24 | P7 | Gendou > Fuyutsuki | 2 | 10.79.4.132 | /30 | - | 10.79.4.135 | 4 | 0 |
| 25 | P8 | Yui > Mari | 2 | 10.79.4.136 | /30 | - | 10.79.4.139 | 4 | 0 |
| 26 | P9 | Yui > Rei | 2 | 10.79.4.140 | /30 | - | 10.79.4.143 | 4 | 0 |
| 27 | P10 | Yui > Shinji | 2 | 10.79.4.144 | /30 | - | 10.79.4.147 | 4 | 0 |
| 28 | P11 | Hikari > Kaworu | 2 | 10.79.4.148 | /30 | - | 10.79.4.151 | 4 | 0 |
| 29 | P12 | Asuka > Kensuke | 2 | 10.79.4.152 | /30 | - | 10.79.4.155 | 4 | 0 |
| 30 | P13 | Asuka > Ritsuko | 2 | 10.79.4.156 | /30 | - | 10.79.4.159 | 4 | 0 |
| 31 | P14 | Shigeru > Makoto | 2 | 10.79.4.160 | /30 | - | 10.79.4.163 | 4 | 0 |
| 32 | P15 | Fuyutsuki > Maya | 2 | 10.79.4.164 | /30 | - | 10.79.4.167 | 4 | 0 |
| 33 | P16 | Fuyutsuki > Toji | 2 | 10.79.4.168 | /30 | - | 10.79.4.171 | 4 | 0 |
| | **Total** | | | | | | | **1069** | **127** |
 
Total ukuran blok yang dialokasikan adalah 1196 alamat, dengan 1069 alamat terpakai dan 127 alamat sisa di dalam blok masing-masing. Alokasi berakhir di `10.79.4.171`, sehingga blok induk terkecil yang dapat menampung seluruh alokasi adalah `10.79.0.0/21` (`10.79.0.0` sampai `10.79.7.255`).
 
**Contoh perhitungan satu subnet: LAN Sachiel (Switch-Bunker, gateway Kensuke)**
 
1. Kebutuhan IP = 55 host + 1 interface router = 56 IP.
2. Prefix terkecil yang muat: `2^5 - 2 = 30` (kurang dari 56), sedangkan `2^6 - 2 = 62` (cukup). Maka host bit = 6, sehingga prefix = 32 - 6 = **/26** dengan ukuran blok **64**.
3. Posisi alokasi: ukuran blok 64 adalah yang terbesar keempat. Tiga subnet sebelumnya (L2, L7, L5) berakhir di broadcast `10.79.3.127`, sehingga network Sachiel dimulai di **10.79.3.128**.
4. Broadcast = network + 64 - 1 = **10.79.3.191**.
5. Range host usable = `10.79.3.129` sampai `10.79.3.190`, dengan gateway (IP usable pertama) = **10.79.3.129**.
6. IP terpakai = 56 + 2 (network ID dan broadcast) = **58**, sehingga sisa = 64 - 58 = **6**.
Berikut adalah gambar pohon IP hasil pembagian VLSM. Subnet yang dilingkari merah adalah subnet yang dilewati jalur dari Dummy-Plug ke Armisael, yaitu **L9** (`10.79.4.48/29`), **P13** (`10.79.4.156/30`), **P3** (`10.79.4.116/30`), **P6** (`10.79.4.128/30`), dan **L14** (`10.79.4.80/29`). Jalurnya adalah Dummy-Plug, Switch-Lab, Ritsuko, Asuka, Gendou, Shigeru, Switch-Monolith, lalu Armisael.
 
![alt text](assets/soal-3-vlsm-tree.png)

**2. Geofront gelap gulita: kabel sudah ditarik, tapi saat Misato menekan tombol daya, Geofront tetap gelap. Tidak ada alamat dan tidak ada rute. Pasang semua node di GNS3 sesuai topologi. Beri IP ke tiap interface router sesuai soal 1, lalu aktifkan IP forwarding di semua router. Hanya Gendo yang terhubung ke NAT1 dan mendapat alamat lewat DHCP. Router lain baru bisa memasang paket setelah soal 4, karena internet baru ada saat itu. Tunjukkan ip -br di tiap router dan ping dua ujung tiap link router ke router.**
 
Pada soal ke 2 ini, langkah pertama adalah membuat topologi di GNS3 sesuai dengan ketentuan yang telah diberikan. Semua node dipasang dan dihubungkan dengan Gendou sebagai router pusat.
 
![ ](assets/topologi.png)
 
Setelah topologi selesai, setiap router diberi IP pada tiap interface sesuai hasil VLSM di soal 1. Pada setiap link antar-router, sisi router yang lebih dekat ke Gendou (upstream) mendapat IP host pertama, sedangkan sisi downstream mendapat IP host kedua. Untuk interface yang menuju switch, router diberi IP usable pertama dari subnet LAN-nya sebagai gateway. IP forwarding diaktifkan di semua router agar router dapat meneruskan paket antar-interface.
 
Konfigurasi dilakukan melalui menu Edit network configuration pada tiap router, sehingga konfigurasi tersimpan dan tetap ada setelah node di-restart. Baris `up echo 1 > /proc/sys/net/ipv4/ip_forward` pada interface `eth0` digunakan untuk mengaktifkan IP forwarding. Hanya Gendou yang `eth0`-nya menggunakan DHCP karena hanya Gendou yang terhubung ke NAT1, sedangkan router lain tidak memiliki link ke NAT1.
 
Berikut adalah tabel pengalamatan interface router.
 
| Router | Interface | IP | Tujuan |
|--------|-----------|----|--------|
| Gendou | eth0 | DHCP | NAT1 |
| | eth1 | 10.79.4.109/30 | Yui (P1) |
| | eth2 | 10.79.4.113/30 | Hikari (P2) |
| | eth3 | 10.79.4.117/30 | Asuka (P3) |
| | eth4 | 10.79.4.121/30 | Kaji (P4) |
| | eth5 | 10.79.4.125/30 | Misato (P5) |
| | eth6 | 10.79.4.129/30 | Shigeru (P6) |
| | eth7 | 10.79.4.133/30 | Fuyutsuki (P7) |
| | eth8 | 10.79.4.105/30 | Switch-Cmd (L1) |
| Yui | eth0 | 10.79.4.110/30 | Gendou (P1) |
| | eth1 | 10.79.4.145/30 | Shinji (P10) |
| | eth2 | 10.79.4.141/30 | Rei (P9) |
| | eth3 | 10.79.4.137/30 | Mari (P8) |
| | eth4 | 10.79.3.1/25 | Switch-Hangar (L5) |
| Rei | eth0 | 10.79.4.142/30 | Yui (P9) |
| | eth1 | 10.79.0.1/23 | Switch-Quarters (L2) |
| Mari | eth0 | 10.79.4.138/30 | Yui (P8) |
| | eth1 | 10.79.4.33/28 | Switch-Dock (L3) |
| Shinji | eth0 | 10.79.4.146/30 | Yui (P10) |
| | eth1 | 10.79.4.1/27 | Switch-Garden (L4) |
| Hikari | eth0 | 10.79.4.114/30 | Gendou (P2) |
| | eth1 | 10.79.2.1/24 | Switch-Comm (L7) |
| | eth2 | 10.79.4.149/30 | Kaworu (P11) |
| Kaworu | eth0 | 10.79.4.150/30 | Hikari (P11) |
| | eth1 | 10.79.3.225/27 | Switch-Relay (L6) |
| Asuka | eth0 | 10.79.4.118/30 | Gendou (P3) |
| | eth1 | 10.79.4.97/30 | Switch-Archive (L10) |
| | eth2 | 10.79.4.157/30 | Ritsuko (P13) |
| | eth3 | 10.79.4.153/30 | Kensuke (P12) |
| Kensuke | eth0 | 10.79.4.154/30 | Asuka (P12) |
| | eth1 | 10.79.3.129/26 | Switch-Bunker (L8) |
| Ritsuko | eth0 | 10.79.4.158/30 | Asuka (P13) |
| | eth1 | 10.79.4.49/29 | Switch-Lab (L9) |
| Kaji | eth0 | 10.79.4.122/30 | Gendou (P4) |
| | eth1 | 10.79.4.101/30 | Switch-Intel (L11) |
| Misato | eth0 | 10.79.4.126/30 | Gendou (P5) |
| | eth1 | 10.79.4.65/29 | Switch-Cage (L12) |
| Shigeru | eth0 | 10.79.4.130/30 | Gendou (P6) |
| | eth1 | 10.79.4.81/29 | Switch-Monolith (L14) |
| | eth2 | 10.79.4.161/30 | Makoto (P14) |
| Makoto | eth0 | 10.79.4.162/30 | Shigeru (P14) |
| | eth1 | 10.79.4.89/29 | Switch-Radar (L13) |
| Fuyutsuki | eth0 | 10.79.4.134/30 | Gendou (P7) |
| | eth1 | 10.79.4.57/29 | Switch-Terminal (L16) |
| | eth2 | 10.79.4.165/30 | Maya (P15) |
| | eth3 | 10.79.4.169/30 | Toji (P16) |
| Maya | eth0 | 10.79.4.166/30 | Fuyutsuki (P15) |
| | eth1 | 10.79.3.193/27 | Switch-Medic (L17) |
| Toji | eth0 | 10.79.4.170/30 | Fuyutsuki (P16) |
| | eth1 | 10.79.4.73/29 | Switch-Dogma (L15) |
 
Berikut isi network configuration untuk tiap router.
 
Untuk router Gendou:
```sh
auto eth0
iface eth0 inet dhcp
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.109
    netmask 255.255.255.252
 
auto eth2
iface eth2 inet static
    address 10.79.4.113
    netmask 255.255.255.252
 
auto eth3
iface eth3 inet static
    address 10.79.4.117
    netmask 255.255.255.252
 
auto eth4
iface eth4 inet static
    address 10.79.4.121
    netmask 255.255.255.252
 
auto eth5
iface eth5 inet static
    address 10.79.4.125
    netmask 255.255.255.252
 
auto eth6
iface eth6 inet static
    address 10.79.4.129
    netmask 255.255.255.252
 
auto eth7
iface eth7 inet static
    address 10.79.4.133
    netmask 255.255.255.252
 
auto eth8
iface eth8 inet static
    address 10.79.4.105
    netmask 255.255.255.252
```
 
Untuk router Yui:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.110
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.145
    netmask 255.255.255.252
 
auto eth2
iface eth2 inet static
    address 10.79.4.141
    netmask 255.255.255.252
 
auto eth3
iface eth3 inet static
    address 10.79.4.137
    netmask 255.255.255.252
 
auto eth4
iface eth4 inet static
    address 10.79.3.1
    netmask 255.255.255.128
```
 
Untuk router Rei:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.142
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.0.1
    netmask 255.255.254.0
```
 
Untuk router Mari:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.138
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.33
    netmask 255.255.255.240
```
 
Untuk router Shinji:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.146
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.1
    netmask 255.255.255.224
```
 
Untuk router Hikari:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.114
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.2.1
    netmask 255.255.255.0
 
auto eth2
iface eth2 inet static
    address 10.79.4.149
    netmask 255.255.255.252
```
 
Untuk router Kaworu:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.150
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.3.225
    netmask 255.255.255.224
```
 
Untuk router Asuka:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.118
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.97
    netmask 255.255.255.252
 
auto eth2
iface eth2 inet static
    address 10.79.4.157
    netmask 255.255.255.252
 
auto eth3
iface eth3 inet static
    address 10.79.4.153
    netmask 255.255.255.252
```
 
Untuk router Kensuke:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.154
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.3.129
    netmask 255.255.255.192
```
 
Untuk router Ritsuko:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.158
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.49
    netmask 255.255.255.248
```
 
Untuk router Kaji:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.122
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.101
    netmask 255.255.255.252
```
 
Untuk router Misato:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.126
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.65
    netmask 255.255.255.248
```
 
Untuk router Shigeru:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.130
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.81
    netmask 255.255.255.248
 
auto eth2
iface eth2 inet static
    address 10.79.4.161
    netmask 255.255.255.252
```
 
Untuk router Makoto:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.162
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.89
    netmask 255.255.255.248
```
 
Untuk router Fuyutsuki:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.134
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.57
    netmask 255.255.255.248
 
auto eth2
iface eth2 inet static
    address 10.79.4.165
    netmask 255.255.255.252
 
auto eth3
iface eth3 inet static
    address 10.79.4.169
    netmask 255.255.255.252
```
 
Untuk router Maya:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.166
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.3.193
    netmask 255.255.255.224
```
 
Untuk router Toji:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.170
    netmask 255.255.255.252
    up echo 1 > /proc/sys/net/ipv4/ip_forward
 
auto eth1
iface eth1 inet static
    address 10.79.4.73
    netmask 255.255.255.248
```
 
Setelah konfigurasi diterapkan melalui menu Apply, semua node di-stop kemudian di-start ulang agar konfigurasi terbaca. Untuk Gendou, interface `eth0` akan mendapat IP dari NAT1 melalui DHCP, sedangkan router lain tidak menggunakan DHCP sama sekali.
 
Selanjutnya dibuat script verifikasi `test-soal2.sh` pada tiap router. Script ini menampilkan ringkasan interface (`ip -br addr`), status IP forwarding, lalu ping ke dua ujung tiap link router ke router. Variabel `IPS` diisi sesuai link yang dimiliki router tersebut (lihat tabel di bawah). Berikut contoh script pada Gendou.
 
```sh
IPS="10.79.4.109 10.79.4.110 10.79.4.113 10.79.4.114 10.79.4.117 10.79.4.118 10.79.4.121 10.79.4.122 10.79.4.125 10.79.4.126 10.79.4.129 10.79.4.130 10.79.4.133 10.79.4.134"
echo "===ip -br addr==="
ip -br addr
echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward
echo ""
echo "===Test Ping==="
for ip in $IPS; do ping -c 2 $ip; done
```
 
Pada tiap link, ping dijalankan dari router sisi atas ke dua alamat, yaitu IP miliknya sendiri dan IP router di ujung seberang. Berikut daftar IP yang diuji.
 
| Link | Subnet | Dijalankan dari | Ujung A | Ujung B |
|------|--------|-----------------|---------|---------|
| P1 | 10.79.4.108/30 | Gendou | 10.79.4.109 | 10.79.4.110 (Yui) |
| P2 | 10.79.4.112/30 | Gendou | 10.79.4.113 | 10.79.4.114 (Hikari) |
| P3 | 10.79.4.116/30 | Gendou | 10.79.4.117 | 10.79.4.118 (Asuka) |
| P4 | 10.79.4.120/30 | Gendou | 10.79.4.121 | 10.79.4.122 (Kaji) |
| P5 | 10.79.4.124/30 | Gendou | 10.79.4.125 | 10.79.4.126 (Misato) |
| P6 | 10.79.4.128/30 | Gendou | 10.79.4.129 | 10.79.4.130 (Shigeru) |
| P7 | 10.79.4.132/30 | Gendou | 10.79.4.133 | 10.79.4.134 (Fuyutsuki) |
| P8 | 10.79.4.136/30 | Yui | 10.79.4.137 | 10.79.4.138 (Mari) |
| P9 | 10.79.4.140/30 | Yui | 10.79.4.141 | 10.79.4.142 (Rei) |
| P10 | 10.79.4.144/30 | Yui | 10.79.4.145 | 10.79.4.146 (Shinji) |
| P11 | 10.79.4.148/30 | Hikari | 10.79.4.149 | 10.79.4.150 (Kaworu) |
| P12 | 10.79.4.152/30 | Asuka | 10.79.4.153 | 10.79.4.154 (Kensuke) |
| P13 | 10.79.4.156/30 | Asuka | 10.79.4.157 | 10.79.4.158 (Ritsuko) |
| P14 | 10.79.4.160/30 | Shigeru | 10.79.4.161 | 10.79.4.162 (Makoto) |
| P15 | 10.79.4.164/30 | Fuyutsuki | 10.79.4.165 | 10.79.4.166 (Maya) |
| P16 | 10.79.4.168/30 | Fuyutsuki | 10.79.4.169 | 10.79.4.170 (Toji) |
 
Berikut adalah output `test-soal2.sh` pada Gendou.
 
![alt text](assets/soal-2-gendou.png)

Pada Gendou, ping ke IP miliknya sendiri selalu berhasil, dan ping ke ketujuh router di sisi seberang (Yui, Hikari, Asuka, Kaji, Misato, Shigeru, Fuyutsuki) juga berhasil. Berikut adalah output pada router lain yang memiliki link ke bawah.
 
![ ](assets/soal-2-yui.png)
![ ](assets/soal-2-hikari.png)
![ ](assets/soal-2-asuka.png)
![ ](assets/soal-2-shigeru.png)
![ ](assets/soal-2-fuyutsuki.png)
 
Untuk router yang tidak memiliki link ke bawah (Rei, Mari, Shinji, Kaworu, Kensuke, Ritsuko, Kaji, Misato, Makoto, Maya, dan Toji), cukup ditampilkan `ip -br addr` dan status IP forwarding.
 
![ ](assets/soal-2-rei.png)
 
Dari seluruh hasil tersebut terbukti bahwa setiap interface router sudah memiliki IP sesuai hasil VLSM, IP forwarding aktif (bernilai `1`) di semua router, dan seluruh link antar-router dapat saling ping.
 
**3. Pulau-pulau yang terpisah: lampu mulai menyala, tapi tiap segmen masih seperti pulau terpisah. Fuyutsuki mengingatkan: bangun jalur dari Gendo ke bawah, cabang demi cabang. Hubungkan semua subnet dengan routing statis dan jumlah rute sesedikit mungkin. Router selain Gendo cukup punya satu default route ke atas dan rute untuk subnet di bawahnya. Gendo memakai default route ke NAT1. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR harus diringkas. Untuk soal 3 sampai 5, beri IP dan gateway sementara pada node uji. IP permanen dibuat di soal 6. Buktikan Armisael bisa ping ke Lilith, Sachiel, dan Comm-Net.**
 
Pada soal ke 3 ini, yang harus dilakukan adalah menghubungkan seluruh subnet menggunakan routing statis dengan jumlah rute sesedikit mungkin. Karena topologi berbentuk pohon dengan Gendou di tengah, rute dibuat dari atas ke bawah, cabang demi cabang.
 
Prinsip yang dipakai adalah sebagai berikut.
 
- Router di ujung cabang hanya memiliki satu default route ke router di atasnya.
- Router di tengah memiliki satu default route ke atas, ditambah rute ke subnet yang ada di bawahnya.
- Gendou memakai default route ke NAT1 (didapat otomatis dari DHCP), ditambah rute ke setiap cabang.
- Subnet yang berada pada satu cabang (next hop sama) digabung menjadi satu CIDR, tetapi hanya jika hasil gabungannya tepat satu blok CIDR.
Dua subnet hanya dapat digabung jika memenuhi empat syarat, yaitu next hop sama, blok saling bersebelahan, total ukurannya pangkat 2, dan network pertamanya merupakan kelipatan dari total ukuran tersebut. Dari hasil pengecekan, terdapat tiga penggabungan yang tepat.
 
| Digabung | Hasil | Dipakai di | Alasan |
|----------|-------|------------|--------|
| P8 (10.79.4.136/30) + P9 (10.79.4.140/30) | 10.79.4.136/29 | Gendou ke Yui | Bersebelahan, 136 kelipatan 8 |
| P12 (10.79.4.152/30) + P13 (10.79.4.156/30) | 10.79.4.152/29 | Gendou ke Asuka | Bersebelahan, 152 kelipatan 8 |
| L14 (10.79.4.80/29) + L13 (10.79.4.88/29) | 10.79.4.80/28 | Gendou ke Shigeru | Bersebelahan, 80 kelipatan 16 |
 
Pada cabang lain tidak ada pasangan yang bisa digabung tepat. 
 
Berikut adalah tabel rute Gendou.
 
| Next hop | Rute |
|----------|------|
| Yui (10.79.4.110) | 10.79.0.0/23, 10.79.3.0/25, 10.79.4.0/27, 10.79.4.32/28, 10.79.4.136/29, 10.79.4.144/30 |
| Hikari (10.79.4.114) | 10.79.2.0/24, 10.79.3.224/27, 10.79.4.148/30 |
| Asuka (10.79.4.118) | 10.79.3.128/26, 10.79.4.48/29, 10.79.4.96/30, 10.79.4.152/29 |
| Kaji (10.79.4.122) | 10.79.4.100/30 |
| Misato (10.79.4.126) | 10.79.4.64/29 |
| Shigeru (10.79.4.130) | 10.79.4.80/28, 10.79.4.160/30 |
| Fuyutsuki (10.79.4.134) | 10.79.3.192/27, 10.79.4.56/29, 10.79.4.72/29, 10.79.4.164/30, 10.79.4.168/30 |
 
Berikut adalah rute untuk router lainnya.
 
| Router | Default route via | Rute ke bawah |
|--------|-------------------|---------------|
| Yui | 10.79.4.109 | 10.79.4.0/27 via 10.79.4.146, 10.79.0.0/23 via 10.79.4.142, 10.79.4.32/28 via 10.79.4.138 |
| Hikari | 10.79.4.113 | 10.79.3.224/27 via 10.79.4.150 |
| Asuka | 10.79.4.117 | 10.79.4.48/29 via 10.79.4.158, 10.79.3.128/26 via 10.79.4.154 |
| Shigeru | 10.79.4.129 | 10.79.4.88/29 via 10.79.4.162 |
| Fuyutsuki | 10.79.4.133 | 10.79.3.192/27 via 10.79.4.166, 10.79.4.72/29 via 10.79.4.170 |
| Rei | 10.79.4.141 | - |
| Mari | 10.79.4.137 | - |
| Shinji | 10.79.4.145 | - |
| Kaworu | 10.79.4.149 | - |
| Kensuke | 10.79.4.153 | - |
| Ritsuko | 10.79.4.157 | - |
| Kaji | 10.79.4.121 | - |
| Misato | 10.79.4.125 | - |
| Makoto | 10.79.4.161 | - |
| Maya | 10.79.4.165 | - |
| Toji | 10.79.4.169 | - |
 
Secara keseluruhan terdapat 48 entri rute, yaitu 23 di Gendou (22 rute cabang dan 1 default dari DHCP), 4 di Yui, 2 di Hikari, 3 di Asuka, 2 di Shigeru, 3 di Fuyutsuki, dan 11 default route di router ujung.
 
Rute dipasang menggunakan script `routing.sh` pada tiap router, bukan melalui Edit network configuration, agar konfigurasi pada soal sebelumnya tidak ikut berubah. Perintah `ip route replace` dipakai agar script aman dijalankan berulang kali.
 
Untuk router Gendou:

```sh
# menuju Yui
ip route replace 10.79.0.0/23    via 10.79.4.110
ip route replace 10.79.3.0/25    via 10.79.4.110
ip route replace 10.79.4.0/27    via 10.79.4.110
ip route replace 10.79.4.32/28   via 10.79.4.110
ip route replace 10.79.4.136/29  via 10.79.4.110
ip route replace 10.79.4.144/30  via 10.79.4.110
# menuju Hikari
ip route replace 10.79.2.0/24    via 10.79.4.114
ip route replace 10.79.3.224/27  via 10.79.4.114
ip route replace 10.79.4.148/30  via 10.79.4.114
# menuju Asuka
ip route replace 10.79.3.128/26  via 10.79.4.118
ip route replace 10.79.4.48/29   via 10.79.4.118
ip route replace 10.79.4.96/30   via 10.79.4.118
ip route replace 10.79.4.152/29  via 10.79.4.118
# menuju Kaji
ip route replace 10.79.4.100/30  via 10.79.4.122
# menuju Misato
ip route replace 10.79.4.64/29   via 10.79.4.126
# menuju Shigeru
ip route replace 10.79.4.80/28   via 10.79.4.130
ip route replace 10.79.4.160/30  via 10.79.4.130
# menuju Fuyutsuki
ip route replace 10.79.3.192/27  via 10.79.4.134
ip route replace 10.79.4.56/29   via 10.79.4.134
ip route replace 10.79.4.72/29   via 10.79.4.134
ip route replace 10.79.4.164/30  via 10.79.4.134
ip route replace 10.79.4.168/30  via 10.79.4.134
```
 
Untuk router Yui:
```sh
ip route replace default         via 10.79.4.109
ip route replace 10.79.0.0/23    via 10.79.4.142
ip route replace 10.79.4.0/27    via 10.79.4.146
ip route replace 10.79.4.32/28   via 10.79.4.138
```
 
Untuk router Hikari:
```sh
ip route replace default         via 10.79.4.113
ip route replace 10.79.3.224/27  via 10.79.4.150
```
 
Untuk router Asuka:
```sh
ip route replace default         via 10.79.4.117
ip route replace 10.79.4.48/29   via 10.79.4.158
ip route replace 10.79.3.128/26  via 10.79.4.154
```
 
Untuk router Shigeru:
```sh
ip route replace default         via 10.79.4.129
ip route replace 10.79.4.88/29   via 10.79.4.162
```
 
Untuk router Fuyutsuki:
```sh
ip route replace default         via 10.79.4.133
ip route replace 10.79.3.192/27  via 10.79.4.166
ip route replace 10.79.4.72/29   via 10.79.4.170
```
 
Untuk router di ujung cabang, scriptnya hanya berisi satu default route. Berikut daftarnya.
 
```sh
# Rei
echo "ip route replace default via 10.79.4.141"  
# Mari
echo "ip route replace default via 10.79.4.137"  
# Shinji
echo "ip route replace default via 10.79.4.145"  
# Kaworu
echo "ip route replace default via 10.79.4.149"  
# Kensuke
echo "ip route replace default via 10.79.4.153"  
# Ritsuko
echo "ip route replace default via 10.79.4.157"  
# Kaji
echo "ip route replace default via 10.79.4.121"  
# Misato
echo "ip route replace default via 10.79.4.125"  
# Makoto
echo "ip route replace default via 10.79.4.161"  
# Maya
echo "ip route replace default via 10.79.4.165"  
# Toji
echo "ip route replace default via 10.79.4.169"  
```
 
Karena soal meminta pembuktian dari Armisael ke Lilith, Sachiel, dan Comm-Net, maka hanya empat node uji yang diberi IP dan gateway sementara. Node lain tidak perlu dikonfigurasi karena ping hanya melibatkan pengirim dan penerima. Berikut script pada masing-masing node uji.
 
Untuk node Armisael:
```sh
ip addr replace 10.79.4.83/29 dev eth0
ip link set eth0 up
ip route replace default via 10.79.4.81
```
 
Untuk node Lilith:
```sh
ip addr replace 10.79.4.74/29 dev eth0
ip link set eth0 up
ip route replace default via 10.79.4.73
```
 
Untuk node Sachiel:
```sh
ip addr replace 10.79.3.130/26 dev eth0
ip link set eth0 up
ip route replace default via 10.79.3.129
```
 
Untuk node Comm-Net:
```sh
ip addr replace 10.79.2.2/24 dev eth0
ip link set eth0 up
ip route replace default via 10.79.2.1
```
 
Setelah itu dari node Armisael dilakukan ping ke ketiga tujuan.
 
```sh
ping -c 2 10.79.4.74     # Lilith
ping -c 2 10.79.3.130    # Sachiel
ping -c 2 10.79.2.2      # Comm-Net
```

![alt text](assets/soal-3.png) 

Dari hasil tersebut, ketiga ping berhasil dengan 0% packet loss. 
 
**4. Haus kabar dari dunia luar: Maya melapor bahwa semua sistem butuh update dari luar, padahal pintu keluarnya hanya Gendo. IP dari NAT1 juga bisa berganti kapan saja. Beri seluruh jaringan akses internet lewat Gendo. Konfigurasinya tidak boleh perlu diubah saat IP NAT1 berganti. Hanya traffic dari prefix internal yang keluar lewat NAT1 yang boleh diterjemahkan alamatnya, sedangkan traffic antar-LAN harus tetap membawa alamat asli pengirimnya. Node yang nanti memasang paket juga harus bisa me-resolve nama domain. Selesaikan sebelum node lain memasang paket. Buktikan ping 8.8.8.8 dan ping deb.debian.org dari Armisael dan Lilith berhasil, dan tunjukkan counter rule NAT.**
 
Pada soal ke 4 ini, yang harus dilakukan adalah memberikan akses internet ke seluruh jaringan melalui Gendou menggunakan NAT. Ada beberapa ketentuan pada soal yang menentukan cara konfigurasinya.
 
Untuk memenuhi ketentuan soal, rule NAT pada Gendou menggunakan target MASQUERADE. Hal ini karena MASQUERADE membaca IP eth0 pada saat paket diterjemahkan, sehingga tidak ada IP yang ditulis tetap pada rule. Dengan begitu, konfigurasi tidak perlu diubah ketika IP dari NAT1 berganti.

Agar hanya traffic internal yang keluar lewat NAT1 yang diterjemahkan, rule dibatasi dengan -s 10.79.0.0/21 (sumber dari prefix internal), -o eth0 (keluar ke NAT1), dan ! -d 10.79.0.0/21 (tujuan bukan prefix internal). Traffic antar-LAN tidak keluar lewat eth0 dan tujuannya adalah prefix internal, sehingga tidak cocok dengan rule tersebut dan alamat pengirimnya tetap asli.

Terakhir, agar node dapat me-resolve nama domain, /etc/resolv.conf diisi dengan DNS publik 8.8.8.8 dan 1.1.1.1. DNS dari NAT1 tidak dipakai karena alamatnya bergantung pada IP NAT1 yang bisa berganti.
 
Prefix internal yang dipakai adalah `10.79.0.0/21`, yaitu blok terkecil yang menutup seluruh alokasi pada soal 1.
 
Karena router dan node lain baru bisa memasang paket setelah internet tersedia, Gendou dikonfigurasi terlebih dahulu. Berikut script `nat.sh` pada Gendou. Perintah `-F` dipakai agar script aman dijalankan berulang kali.
 
```sh
# DNS
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf

ip route show default
ping -c 2 8.8.8.8
ping -c 2 deb.debian.org

which iptables || (apt update && apt install -y iptables)

# Rule NAT
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 10.79.0.0/21 ! -d 10.79.0.0/21 -o eth0 -j MASQUERADE
iptables -t nat -Z POSTROUTING
iptables -t nat -L POSTROUTING -n -v
```

![alt text](assets/soal-3-nat-gendou.png) 
 
Dari output tersebut terlihat Gendou sudah memiliki default route dari DHCP (`default via 192.168.122.1 dev eth0`), dapat melakukan ping ke `8.8.8.8` dan `deb.debian.org`, serta rule `MASQUERADE` sudah terpasang. Counter masih bernilai 0 karena belum ada traffic dari node lain.
 
Selanjutnya, DNS diisi pada node yang akan melakukan ping ke domain, yaitu Armisael dan Lilith. Script `setup-dns.sh` dijalankan pada kedua node tersebut.
 
```sh
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf
```
 
Setelah itu dilakukan ping ke `8.8.8.8` dan `deb.debian.org` dari Armisael dan Lilith.
 
```sh
ping -c 2 8.8.8.8
ping -c 2 deb.debian.org
```
 
![ ](assets/soal-4-armisael.png)

![ ](assets/soal-4-lilith.png)
 
Dari kedua gambar tersebut terlihat bahwa Armisael dan Lilith berhasil melakukan ping ke `8.8.8.8` dan `deb.debian.org` (yang di-resolve menjadi `debian.map.fastlydns.net`) dengan 0% packet loss. Nilai TTL yang lebih kecil daripada TTL hasil ping dari Gendou sendiri menunjukkan bahwa paket melewati beberapa router sebelum sampai ke Gendou.
 
Terakhir, counter rule NAT di Gendou ditampilkan setelah ping dari kedua node.
 
```sh
iptables -t nat -L POSTROUTING -n -v
```
 
![ ](assets/soal-4-rule.png)
 
Counter pada rule `MASQUERADE` naik menjadi 11 paket (854 byte) setelah ping dari Armisael dan Lilith, yang membuktikan bahwa traffic internal yang keluar lewat `eth0` memang diterjemahkan oleh rule tersebut. Counter ini hanya menghitung paket pertama dari tiap koneksi baru, sehingga angkanya kecil.
 
Selain itu, counter diuji lagi untuk membuktikan bahwa traffic antar-LAN tidak ikut diterjemahkan. Setelah ping dari Armisael ke Lilith (`10.79.4.74`), counter `MASQUERADE` tetap bernilai 11 paket (854 byte), sedangkan paket tersebut hanya dihitung pada policy `ACCEPT`.
 
![ ](assets/soal-4-rule.png)
 
**5. Pintu depan dikunci rapat: Kaji memperingatkan Kaworu bahwa SEELE cukup mengetuk pintu depan. Gendo mengunci NAT1: boleh keluar, tidak boleh dimasuki. Di Gendo, ubah policy INPUT dan FORWARD menjadi DROP. Lalu izinkan empat hal: (a) balasan koneksi yang sudah ada, (b) traffic dari jaringan internal ke internet, (c) traffic antar-LAN, dan (d) traffic dari jaringan internal ke Gendo sendiri. Loopback dan DHCP dari NAT1 juga harus tetap jalan. Koneksi baru dari sisi NAT1 tidak boleh masuk. Soal 2 sampai 4 harus tetap jalan, dan semuanya ditulis di gendo.sh. Tunjukkan iptables -S di Gendo, dan buktikan ping 8.8.8.8 dari Armisael masih berhasil.**
 
Pada soal ke 5 ini, yang harus dilakukan adalah mengunci Gendou menggunakan firewall (iptables) agar koneksi baru dari sisi NAT1 tidak dapat masuk, sedangkan traffic dari jaringan internal tetap bisa keluar. Karena soal meminta konfigurasi soal 2 sampai 4 tetap berjalan, seluruh konfigurasi Gendou dari soal 2 sampai 5 ditulis dalam satu script `gendo.sh`.
 
Berikut pemetaan antara ketentuan soal dengan rule iptables yang dipakai.
 
Pertama, policy INPUT dan FORWARD diubah menjadi DROP dengan -P INPUT DROP dan -P FORWARD DROP. Setelah itu dipasang rule untuk empat hal yang diizinkan. Untuk balasan koneksi yang sudah ada, dipakai -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT pada INPUT dan FORWARD. Untuk traffic jaringan internal ke internet, dipakai rule FORWARD dengan sumber 10.79.0.0/21 yang keluar lewat eth0. Untuk traffic antar-LAN, dipakai rule FORWARD dengan sumber dan tujuan 10.79.0.0/21. Untuk traffic jaringan internal ke Gendou sendiri, dipakai rule INPUT dengan sumber 10.79.0.0/21 yang masuk bukan dari eth0.

Selain itu, loopback tetap berjalan dengan rule INPUT dengan -i lo, dan DHCP dari NAT1 tetap berjalan dengan rule INPUT UDP dari port 67 ke port 68 lewat eth0. Tidak ada rule yang menerima paket baru dari eth0 selain DHCP, sehingga koneksi baru dari sisi NAT1 jatuh ke policy DROP.
 
Policy `DROP` dipasang pada bagian paling akhir script, setelah semua rule `ACCEPT` terpasang, supaya Gendou tidak terkunci saat script sedang berjalan. Berikut isi script `gendo.sh`.
 
```sh
#!/bin/sh

# ===== Soal 2: IP interface dan forwarding =====
ip link set eth0 up
ip -4 addr show dev eth0 | grep -q "inet " || dhclient eth0 || udhcpc -i eth0
ip addr replace 10.79.4.109/30 dev eth1
ip addr replace 10.79.4.113/30 dev eth2
ip addr replace 10.79.4.117/30 dev eth3
ip addr replace 10.79.4.121/30 dev eth4
ip addr replace 10.79.4.125/30 dev eth5
ip addr replace 10.79.4.129/30 dev eth6
ip addr replace 10.79.4.133/30 dev eth7
ip addr replace 10.79.4.105/30 dev eth8
for i in 1 2 3 4 5 6 7 8; do ip link set eth$i up; done
sysctl -w net.ipv4.ip_forward=1

# ===== Soal 3: routing statis (default route dari DHCP ke NAT1) =====
# ke Yui
ip route replace 10.79.0.0/23    via 10.79.4.110
ip route replace 10.79.3.0/25    via 10.79.4.110
ip route replace 10.79.4.0/27    via 10.79.4.110
ip route replace 10.79.4.32/28   via 10.79.4.110
ip route replace 10.79.4.136/29  via 10.79.4.110
ip route replace 10.79.4.144/30  via 10.79.4.110
# ke Hikari
ip route replace 10.79.2.0/24    via 10.79.4.114
ip route replace 10.79.3.224/27  via 10.79.4.114
ip route replace 10.79.4.148/30  via 10.79.4.114
# ke Asuka
ip route replace 10.79.3.128/26  via 10.79.4.118
ip route replace 10.79.4.48/29   via 10.79.4.118
ip route replace 10.79.4.96/30   via 10.79.4.118
ip route replace 10.79.4.152/29  via 10.79.4.118
# ke Kaji
ip route replace 10.79.4.100/30  via 10.79.4.122
# ke Misato
ip route replace 10.79.4.64/29   via 10.79.4.126
# ke Shigeru
ip route replace 10.79.4.80/28   via 10.79.4.130
ip route replace 10.79.4.160/30  via 10.79.4.130
# ke Fuyutsuki
ip route replace 10.79.3.192/27  via 10.79.4.134
ip route replace 10.79.4.56/29   via 10.79.4.134
ip route replace 10.79.4.72/29   via 10.79.4.134
ip route replace 10.79.4.164/30  via 10.79.4.134
```
 
Setelah script dijalankan, rule firewall pada Gendou ditampilkan dengan `iptables -S`.
 
```sh
iptables -S
```
 
![alt text](assets/soal-5-gendou.png)

Dari output tersebut terlihat policy `INPUT` dan `FORWARD` sudah `DROP`, dan keempat izin yang diminta soal sudah terpasang, ditambah loopback dan DHCP. Tidak ada rule yang menerima koneksi baru dari `eth0` kecuali DHCP, sehingga koneksi baru dari sisi NAT1 jatuh ke policy `DROP`.
 
Selanjutnya dibuktikan bahwa konfigurasi soal 2 sampai 4 tetap berjalan setelah firewall dipasang. Dari node Armisael dilakukan ping ke `8.8.8.8`, ke `deb.debian.org`, ke Lilith (antar-LAN), dan ke Gendou sendiri.
 
```sh
ping -c 2 8.8.8.8
ping -c 2 deb.debian.org
ping -c 2 10.79.4.74       # Lilith
ping -c 2 10.79.4.129      # Gendou (sisi link ke Shigeru)
```
 
![ ](assets/soal-5-tes-ping.png)
 
Keempat ping berhasil dengan 0% packet loss.
 
### Babak 2: Mengisi Geofront
 
**6. Alamat para pilot: jaringan sudah hidup, tapi para pilot dan staf tidak tahu alamat mereka sendiri. Unit-01 bahkan tidak tahu siapa gateway-nya. Beri IP statis dan gateway ke semua node non-router, sesuai aturan alamat di glosarium. Simpan agar bertahan setelah restart. Tunjukkan ip -br dan ping ke gateway di Unit-01.**
 
Pada soal ke 6 ini, yang harus dilakukan adalah memberikan IP statis dan gateway kepada seluruh node non-router, dan konfigurasinya harus tetap ada setelah node di-restart. Oleh karena itu konfigurasi dilakukan melalui Edit network configuration pada masing-masing node, bukan melalui `ip addr add` di console karena konfigurasi tersebut hilang setelah restart.
 
Sesuai aturan glosarium, gateway adalah IP usable pertama subnet, sedangkan node di switch diberi IP usable berikutnya sesuai urutan nama node pada switch di gambar (kiri ke kanan). Berikut tabel pengalamatan node.
 
| Switch | Node | IP | Netmask | Gateway |
|--------|------|----|---------|---------|
| Switch-Quarters | Quarters | 10.79.0.2 | 255.255.254.0 | 10.79.0.1 |
| Switch-Comm | Comm-Net | 10.79.2.2 | 255.255.255.0 | 10.79.2.1 |
| Switch-Hangar | Hangar-Crew | 10.79.3.2 | 255.255.255.128 | 10.79.3.1 |
| Switch-Bunker | Sachiel | 10.79.3.130 | 255.255.255.192 | 10.79.3.129 |
| Switch-Medic | Medic-Bay | 10.79.3.195 | 255.255.255.224 | 10.79.3.193 |
| | Pen-Pen | 10.79.3.194 | 255.255.255.224 | 10.79.3.193 |
| Switch-Relay | Relay-Node | 10.79.3.226 | 255.255.255.224 | 10.79.3.225 |
| Switch-Garden | Garden-Staff | 10.79.4.2 | 255.255.255.224 | 10.79.4.1 |
| Switch-Dock | Dock-Crew | 10.79.4.34 | 255.255.255.240 | 10.79.4.33 |
| Switch-Lab | Entry-Plug | 10.79.4.50 | 255.255.255.248 | 10.79.4.49 |
| | Dummy-Plug | 10.79.4.51 | 255.255.255.248 | 10.79.4.49 |
| Switch-Terminal | Magi-Casper | 10.79.4.58 | 255.255.255.248 | 10.79.4.57 |
| | Magi-Balthasar | 10.79.4.59 | 255.255.255.248 | 10.79.4.57 |
| | Magi-Melchior | 10.79.4.60 | 255.255.255.248 | 10.79.4.57 |
| Switch-Cage | Unit-01 | 10.79.4.66 | 255.255.255.248 | 10.79.4.65 |
| | Unit-02 | 10.79.4.67 | 255.255.255.248 | 10.79.4.65 |
| | Unit-00 | 10.79.4.68 | 255.255.255.248 | 10.79.4.65 |
| Switch-Dogma | Lilith | 10.79.4.74 | 255.255.255.248 | 10.79.4.73 |
| | Adam | 10.79.4.75 | 255.255.255.248 | 10.79.4.73 |
| Switch-Monolith | Zeruel | 10.79.4.82 | 255.255.255.248 | 10.79.4.81 |
| | Armisael | 10.79.4.83 | 255.255.255.248 | 10.79.4.81 |
| Switch-Radar | Radar-Array | 10.79.4.90 | 255.255.255.248 | 10.79.4.89 |
| Switch-Archive | Archive-Vault | 10.79.4.98 | 255.255.255.252 | 10.79.4.97 |
| Switch-Intel | Spy | 10.79.4.102 | 255.255.255.252 | 10.79.4.101 |
| Switch-Cmd | Tokyo3-Core | 10.79.4.106 | 255.255.255.252 | 10.79.4.105 |
 
Berikut isi network configuration untuk tiap node. 
 
Untuk node Quarters:
```sh
auto eth0
iface eth0 inet static
    address 10.79.0.2
    netmask 255.255.254.0
    gateway 10.79.0.1
```
 
Untuk node Comm-Net:
```sh
auto eth0
iface eth0 inet static
    address 10.79.2.2
    netmask 255.255.255.0
    gateway 10.79.2.1
```
 
Untuk node Hangar-Crew:
```sh
auto eth0
iface eth0 inet static
    address 10.79.3.2
    netmask 255.255.255.128
    gateway 10.79.3.1
```
 
Untuk node Sachiel:
```sh
auto eth0
iface eth0 inet static
    address 10.79.3.130
    netmask 255.255.255.192
    gateway 10.79.3.129
```
 
Untuk node Medic-Bay:
```sh
auto eth0
iface eth0 inet static
    address 10.79.3.195
    netmask 255.255.255.224
    gateway 10.79.3.193
```
 
Untuk node Pen-Pen:
```sh
auto eth0
iface eth0 inet static
    address 10.79.3.194
    netmask 255.255.255.224
    gateway 10.79.3.193
```
 
Untuk node Relay-Node:
```sh
auto eth0
iface eth0 inet static
    address 10.79.3.226
    netmask 255.255.255.224
    gateway 10.79.3.225
```
 
Untuk node Garden-Staff:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.2
    netmask 255.255.255.224
    gateway 10.79.4.1
```
 
Untuk node Dock-Crew:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.34
    netmask 255.255.255.240
    gateway 10.79.4.33
```
 
Untuk node Entry-Plug:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.50
    netmask 255.255.255.248
    gateway 10.79.4.49
```
 
Untuk node Dummy-Plug:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.51
    netmask 255.255.255.248
    gateway 10.79.4.49
```
 
Untuk node Magi-Casper:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.58
    netmask 255.255.255.248
    gateway 10.79.4.57
```
 
Untuk node Magi-Balthasar:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.59
    netmask 255.255.255.248
    gateway 10.79.4.57
```
 
Untuk node Magi-Melchior:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.60
    netmask 255.255.255.248
    gateway 10.79.4.57
```
 
Untuk node Unit-01:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.66
    netmask 255.255.255.248
    gateway 10.79.4.65
```
 
Untuk node Unit-02:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.67
    netmask 255.255.255.248
    gateway 10.79.4.65
```
 
Untuk node Unit-00:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.68
    netmask 255.255.255.248
    gateway 10.79.4.65
```
 
Untuk node Lilith:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.74
    netmask 255.255.255.248
    gateway 10.79.4.73
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
```
 
Untuk node Adam:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.75
    netmask 255.255.255.248
    gateway 10.79.4.73
```
 
Untuk node Zeruel:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.82
    netmask 255.255.255.248
    gateway 10.79.4.81
```
 
Untuk node Armisael:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.83
    netmask 255.255.255.248
    gateway 10.79.4.81
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
```
 
Untuk node Radar-Array:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.90
    netmask 255.255.255.248
    gateway 10.79.4.89
```
 
Untuk node Archive-Vault:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.98
    netmask 255.255.255.252
    gateway 10.79.4.97
```
 
Untuk node Spy:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.102
    netmask 255.255.255.252
    gateway 10.79.4.101
```
 
Untuk node Tokyo3-Core:
```sh
auto eth0
iface eth0 inet static
    address 10.79.4.106
    netmask 255.255.255.252
    gateway 10.79.4.105
```
 
Setelah konfigurasi di-Apply pada tiap node, semua node di-stop kemudian di-start ulang agar konfigurasi terbaca. Untuk membuktikan bahwa konfigurasi bertahan setelah restart, pada node Unit-01 dijalankan perintah berikut.
 
```sh
ip -br addr
ip route
ping -c 2 10.79.4.65
```
 
![ ](assets/soal-6-tes.png)
 
Dari gambar tersebut terlihat `eth0` pada Unit-01 memiliki IP `10.79.4.66/29`, yaitu IP usable kedua pada subnet Switch-Cage (IP pertama `10.79.4.65` dipakai sebagai gateway). Default route juga sudah mengarah ke `10.79.4.65` (Misato), dan ping ke gateway berhasil dengan 0% packet loss. Interface `eth1` sampai `eth3` tidak memiliki IPv4 karena tidak terhubung ke switch.
 
**7. Membangunkan MAGI: Casper, Balthasar, dan Melchior di Switch-Terminal menunggu diaktifkan. Ritsuko ingin ketiganya melayani dulu, urusan keamanan dibahas nanti. Pasang iptables dan netcat-traditional lewat /root/<nama>.sh, lalu nyalakan listener sesuai port di glosarium. Dari Lilith, kirim pesan ke ketiganya dan ke port 5001 Balthasar. Tampilkan pesan yang diterima di tiap node.**
 
Pada soal ke 7 ini, yang harus dilakukan adalah mengaktifkan layanan pada ketiga node MAGI menggunakan `netcat-traditional`. Berdasarkan glosarium, port yang dilayani adalah sebagai berikut.
 
| Node | Port TCP |
|------|----------|
| Magi-Casper | 5000 |
| Magi-Balthasar | 5000 dan 5001 |
| Magi-Melchior | 5000 |
 
Pada tiap node dibuat script `/root/<nama>.sh` yang melakukan tiga hal secara berurutan. Pertama, mengisi DNS agar `apt` dapat me-resolve nama domain. Kedua, memasang `iptables` dan `netcat-traditional`. Ketiga, menyalakan listener di background. Perintah `nc.traditional` dipakai secara eksplisit agar tidak tertukar dengan versi netcat lain. Listener dibungkus dengan `while true` karena `netcat-traditional` berhenti setelah satu koneksi selesai, dan pesan yang masuk dicatat ke file log agar dapat ditampilkan sebagai bukti.
 
Untuk node Magi-Casper (port 5000):
```sh
#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y iptables netcat-traditional

nohup sh -c 'while true; do nc.traditional -l -p 5000 >> /root/port5000.log; done' > /dev/null 2>&1 &
```
 
Untuk node Magi-Balthasar (port 5000 dan 5001):
```sh
#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y iptables netcat-traditional

nohup sh -c 'while true; do nc.traditional -l -p 5000 >> /root/port5000.log; done' > /dev/null 2>&1 &
nohup sh -c 'while true; do nc.traditional -l -p 5001 >> /root/port5001.log; done' > /dev/null 2>&1 &
```
 
Untuk node Magi-Melchior (port 5000):
```sh
#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y iptables netcat-traditional

nohup sh -c 'while true; do nc.traditional -l -p 5000 >> /root/port5000.log; done' > /dev/null 2>&1 &
```
 
Pada Magi-Casper dan Magi-Melchior terlihat port `5000` dalam status `LISTEN`, sedangkan pada Magi-Balthasar terlihat port `5000` dan `5001`.
 
Selanjutnya dari node Lilith dikirim pesan ke ketiga node pada port 5000, dan ke port 5001 pada Balthasar. Opsi `-q 1` membuat `nc` menutup koneksi satu detik setelah pesan terkirim, karena tanpa opsi tersebut `nc` versi traditional akan menggantung.
 
```sh
echo "Pesan dari Lilith untuk Magi-Casper port 5000"     | nc -q 1 10.79.4.58 5000
echo "Pesan dari Lilith untuk Magi-Balthasar port 5000"  | nc -q 1 10.79.4.59 5000
echo "Pesan dari Lilith untuk Magi-Balthasar port 5001"  | nc -q 1 10.79.4.59 5001
echo "Pesan dari Lilith untuk Magi-Melchior port 5000"   | nc -q 1 10.79.4.60 5000
```
  
Terakhir, pesan yang diterima ditampilkan pada tiap node dengan membaca file log.
 
```sh
# Magi-Casper
cat /root/port5000.log
 
# Magi-Balthasar
cat /root/port5000.log
cat /root/port5001.log
 
# Magi-Melchior
cat /root/port5000.log
```
 
![ ](assets/soal-7-magi-casper.png)
![ ](assets/soal-7-magi-balthasar.png)
![ ](assets/soal-7-magi-melchior.png)
 
Dari hasil tersebut terlihat bahwa Magi-Casper dan Magi-Melchior menerima pesan yang dikirim ke port 5000, sedangkan Magi-Balthasar menerima satu pesan pada port 5000 dan satu pesan pada port 5001. Hal ini membuktikan bahwa ketiga node sudah melayani sesuai port yang ditentukan.
 
**8. Mengenali kondisi normal: Pen-Pen dan Tokyo3-Core sudah ditandai sebagai calon sasaran pertama SEELE. Sebelum dilindungi, keduanya harus melayani dulu agar kamu tahu kondisi normalnya. Koneksi ke port 80 dijawab Welcome to {hostname}. Koneksi ke port 8080 di Tokyo3-Core dijawab syifa imutz. Tunjukkan nc dari Lilith ke ketiga port itu. Tunjukkan juga bahwa port yang tidak dilayani, misalnya 22, langsung gagal, bukan menggantung.**
 
Pada soal ke 8 ini, yang harus dilakukan adalah menyalakan layanan pada Pen-Pen dan Tokyo3-Core agar kondisi normalnya dapat diketahui sebelum node tersebut dilindungi. Berdasarkan glosarium, port yang dilayani adalah sebagai berikut.
 
| Node | Port TCP | Jawaban |
|------|----------|---------|
| Pen-Pen | 80 | `Welcome to {hostname}` |
| Tokyo3-Core | 80 | `Welcome to {hostname}` |
| Tokyo3-Core | 8080 | `syifa imutz` |
 
Setiap node dibuatkan script  yang memasang `netcat-traditional`, lalu menyalakan listener di background. Pada tiap koneksi, listener mengirim jawaban kemudian menutup koneksi. Perintah `$(hostname)` dievaluasi pada setiap koneksi sehingga jawabannya selalu sesuai nama node. 
 
Untuk node Pen-Pen (port 80):
```sh
#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y netcat-traditional

nohup sh -c 'while true; do echo "Welcome to $(hostname)" | nc.traditional -l -p 80 -q 1 || sleep 1; done' > /dev/null 2>&1 &
```
 
Untuk node Tokyo3-Core (port 80 dan 8080):
```sh
#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y netcat-traditional

nohup sh -c 'while true; do echo "Welcome to $(hostname)" | nc.traditional -l -p 80 -q 1 || sleep 1; done' > /dev/null 2>&1 &
nohup sh -c 'while true; do echo "syifa imutz" | nc.traditional -l -p 8080 -q 1 || sleep 1; done' > /dev/null 2>&1 &
```

Selanjutnya dari node Lilith dibuat script `soal-8.sh` untuk mengirim koneksi ke ketiga port yang dilayani, kemudian ke port yang tidak dilayani (22). Berikut script yang digunakan. 
 
```sh
echo | nc -q 2 10.79.3.194 80      # Pen-Pen
echo | nc -q 2 10.79.4.106 80      # Tokyo3-Core
echo | nc -q 2 10.79.4.106 8080    # Tokyo3-Core

echo "===port tidak dikenal==="
nc -v -w 2 10.79.3.194 22
nc -v -w 2 10.79.4.106 22
```

Hasil yang diperoleh adalah sebagai berikut. 

![ ](assets/soal-8.png)
 
Dari hasil tersebut terlihat bahwa koneksi ke port 80 Pen-Pen dijawab `Welcome to Pen-Pen`, koneksi ke port 80 Tokyo3-Core dijawab `Welcome to Tokyo3-Core`, dan koneksi ke port 8080 Tokyo3-Core dijawab `syifa imutz`. Sementara itu, koneksi ke port 22 pada kedua node langsung gagal dengan `Connection refused`. Hal ini menunjukkan bahwa node mengirim penolakan (RST) karena tidak ada layanan pada port 22. 

### Babak 3: Mengamankan MAGI dan Zona Sensitif

**19. Hukuman untuk sang pengkhianat: hitung mundur tinggal beberapa menit. Armisael tidak boleh lagi bicara dengan siapa pun, tapi Zeruel di sebelahnya tidak boleh ikut terhukum. Blokir semua lalu lintas masuk dan keluar Armisael, termasuk ke gateway dan tetangga satu switch. Isolasi tidak boleh dikerjakan di dalam Armisael, karena pengkhianat tidak bisa dipercaya. Untuk uji nc, nyalakan listener TCP 9000 di Armisael, Zeruel, dan Lilith. Ke Seele pakai TCP 53. Buktikan ping dan nc dari Armisael ke Seele, Zeruel, dan Lilith gagal. Buktikan ping dan nc dari Zeruel ke Seele dan Lilith berhasil.**

Pada soal ini Armisael harus diisolasi total, tetapi isolasinya tidak boleh dipasang di dalam Armisael. Alamat yang dipakai adalah Shigeru (gateway) 10.79.4.81, Zeruel 10.79.4.82, Armisael 10.79.4.83, Lilith 10.79.4.74, dan Seele 8.8.8.8.

Lalu lintas Armisael terbagi menjadi dua jenis, sehingga isolasinya dipasang di dua tempat. Lalu lintas menuju Seele, Lilith, dan gateway pasti melewati Shigeru, jadi bisa diblok di sana. Sementara itu Armisael dan Zeruel berada di subnet yang sama (10.79.4.80/29), sehingga paket di antara keduanya langsung diteruskan oleh switch tanpa melewati router. Karena itu rule `FORWARD` di Shigeru tidak akan pernah melihat paket tersebut, dan bagian ini diblok langsung di Zeruel dengan rule yang hanya mencocokkan IP Armisael supaya lalu lintas Zeruel yang lain tidak terganggu.

Pertama-tama listener TCP 9000 dinyalakan di Armisael, Zeruel, dan Lilith sebelum isolasi dipasang. Listener dijalankan di background supaya terminal tetap bisa dipakai.

```sh
nc -l -p 9000 &
```

Setelah itu dipastikan listener benar-benar aktif dengan mengecek port yang sedang listening di masing-masing node.

```sh
ss -tlnp | grep 9000
```

![ ](assets/soal-19-listener-armisael.png)

![ ](assets/soal-19-listener-zeruel.png)

![ ](assets/soal-19-listener-lilith.png)

Dari gambar tersebut terlihat port 9000 berstatus `LISTEN` di ketiga node. 

Selanjutnya rule isolasi dipasang di Shigeru. Rule `FORWARD` memblok lalu lintas Armisael menuju Seele dan Lilith beserta balasannya, sedangkan rule `INPUT` dan `OUTPUT` memblok lalu lintas menuju gateway itu sendiri. Rule dipasang dengan `-I` agar berada di atas chain `ZONA` milik soal 18, sehingga pengecualian ping dari subnet Terminal tidak meloloskan paket ke Armisael.

```sh
ARMI=10.79.4.83

for r in "FORWARD -s $ARMI" "FORWARD -d $ARMI" "INPUT -s $ARMI" "OUTPUT -d $ARMI"; do
  while iptables -C $r -j DROP 2>/dev/null; do iptables -D $r -j DROP; done
done

iptables -I FORWARD 1 -s $ARMI -j DROP
iptables -I FORWARD 2 -d $ARMI -j DROP
iptables -I INPUT   1 -s $ARMI -j DROP
iptables -I OUTPUT  1 -d $ARMI -j DROP
```

![alt text](assets/soal-19-shigeru-rule.png)

Kemudian rule untuk tetangga satu switch dipasang di Zeruel.

```sh
ARMI=10.79.4.83

for r in "INPUT -s $ARMI" "OUTPUT -d $ARMI"; do
  while iptables -C $r -j DROP 2>/dev/null; do iptables -D $r -j DROP; done
done

iptables -I INPUT  1 -s $ARMI -j DROP
iptables -I OUTPUT 1 -d $ARMI -j DROP
```

![alt text](assets/soal-19-zeruel-rule.png)

Setelah semua rule terpasang, pengujian pertama dilakukan dari Armisael. Karena sebagian node memakai `nc` versi busybox yang tidak mencetak pesan error, bukti yang dipakai adalah exit code dan durasi koneksi.

```sh
for t in "8.8.8.8 53" "10.79.4.82 9000" "10.79.4.74 9000" "10.79.4.81 9000"; do
  echo "== nc ke $t"
  start=$(date +%s)
  nc -w 3 -z $t; echo "exit=$?"
  echo "durasi=$(( $(date +%s) - start ))s"
done
```

![ ](assets/soal-19-tes-armisael.png)

Dari hasil tersebut, ping ke 8.8.8.8, Zeruel, Lilith, dan gateway semuanya mengalami packet loss 100%. Koneksi `nc` ke keempat tujuan juga gagal dengan `exit=1` dan durasi 3 detik. Durasi ini sama dengan nilai `-w 3`, yang menandakan paket dibuang (`DROP`) sehingga `nc` menunggu sampai timeout. Kalau penyebabnya hanya listener yang mati, koneksi akan ditolak seketika, jadi kegagalan ini terbukti berasal dari isolasi.

Pengujian kedua dilakukan dari Zeruel untuk membuktikan Zeruel tidak ikut terhukum.

```sh
ping -c 3 8.8.8.8
ping -c 3 10.79.4.74
nc -zv -w 3 8.8.8.8 53;      echo $?
nc -zv -w 3 10.79.4.74 9000; echo $?
```

![ ](assets/soal-19-tes-zeruel.png)

Hasilnya ping ke 8.8.8.8 dan Lilith berhasil dengan 0% packet loss, serta `nc` ke 8.8.8.8 port 53 dan Lilith port 9000 menampilkan `succeeded!` dengan exit code `0`.

Dari pengujian tersebut terbukti Armisael terisolasi total tanpa ada konfigurasi apa pun di dalam Armisael, sedangkan Zeruel tetap dapat mengakses Seele dan Lilith.

---

### Babak Final: Siap Dihancurkan, Siap Dibangun Lagi

**20. Uji kebakaran Geofront: NERV harus bisa dibangun ulang dengan cepat. Pilih tiga node sendiri, minimal satu router. Di tiap node, simpan dulu rule dengan iptables-save ke /root/<nama>.rules. Lalu hapus semua rule iptables termasuk tabel nat, dan hapus rute yang kamu tambahkan sendiri. Pulihkan rule dengan iptables-restore, dan pulihkan rute dengan /root/<nama>.sh. Lakukan pemulihan itu dua kali berturut-turut. Hasilnya harus sama: rule dan rute tidak dobel, dan node berfungsi seperti semula. Buktikan jumlah baris iptables -S dan iptables -t nat -S sama setelah pemulihan pertama dan kedua. Buktikan juga node itu berfungsi lagi.**