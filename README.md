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
 
Contoh perhitungan satu subnet: LAN Sachiel (Switch-Bunker, gateway Kensuke)
 
1. Kebutuhan IP = 55 host + 1 interface router = 56 IP.
2. Prefix terkecil yang muat: `2^5 - 2 = 30` (kurang dari 56), sedangkan `2^6 - 2 = 62` (cukup). Maka host bit = 6, sehingga prefix = 32 - 6 = **/26** dengan ukuran blok **64**.
3. Posisi alokasi: ukuran blok 64 adalah yang terbesar keempat. Tiga subnet sebelumnya (L2, L7, L5) berakhir di broadcast `10.79.3.127`, sehingga network Sachiel dimulai di **10.79.3.128**.
4. Broadcast = network + 64 - 1 = **10.79.3.191**.
5. Range host usable = `10.79.3.129` sampai `10.79.3.190`, dengan gateway (IP usable pertama) = **10.79.3.129**.
6. IP terpakai = 56 + 2 (network ID dan broadcast) = **58**, sehingga sisa = 64 - 58 = **6**.
Berikut adalah gambar pohon IP hasil pembagian VLSM. Subnet yang dilingkari merah adalah subnet yang dilewati jalur dari Dummy-Plug ke Armisael, yaitu **L9** (`10.79.4.48/29`), **P13** (`10.79.4.156/30`), **P3** (`10.79.4.116/30`), **P6** (`10.79.4.128/30`), dan **L14** (`10.79.4.80/29`). Jalurnya adalah Dummy-Plug, Switch-Lab, Ritsuko, Asuka, Gendou, Shigeru, Switch-Monolith, lalu Armisael.
 
![alt text](assets/soal-1-vlsm-tree.png)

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
 
![ ](assets/soal-2-Yui.png)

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
 
Rute dipasang menggunakan script `soal-3-routing.sh` pada tiap router, bukan melalui Edit network configuration, agar konfigurasi pada soal sebelumnya tidak ikut berubah. Perintah `ip route replace` dipakai agar script aman dijalankan berulang kali.
 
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

![alt text](assets/soal-4-nat-gendou.png) 
 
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
 
Selanjutnya dibuktikan bahwa konfigurasi soal 2 sampai 4 tetap berjalan setelah firewall dipasang. Dari node Armisael dilakukan ping ke `8.8.8.8`.
 
```sh
ping -c 2 8.8.8.8
```
 
![ ](assets/soal-5-tes-ping.png)
 
Ping berhasil dengan 0% packet loss.
  
**6. Alamat para pilot: jaringan sudah hidup, tapi para pilot dan staf tidak tahu alamat mereka sendiri. Unit-01 bahkan tidak tahu siapa gateway-nya. Beri IP statis dan gateway ke semua node non-router, sesuai aturan alamat di glosarium. Simpan agar bertahan setelah restart. Tunjukkan ip -br dan ping ke gateway di Unit-01.**
 
Pada soal ke 6 ini, yang harus dilakukan adalah memberikan IP statis dan gateway kepada seluruh node non-router, dan konfigurasinya harus tetap ada setelah node di-restart. Oleh karena itu konfigurasi dilakukan melalui Edit network configuration pada masing-masing node.
 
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
ping -c 2 10.79.4.65
```
 
![ ](assets/soal-6-tes.png)
 
Dari gambar tersebut terlihat `eth0` pada Unit-01 memiliki IP `10.79.4.66/29`. Ping ke gateway berhasil dengan 0% packet loss. 
 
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

---

### Babak 2: Sabotase dan Hantu MAGI 

**9. Jalur belakang diutak-atik: tengah malam masuk laporan bahwa ada yang mengutak-atik jalur belakang di sekitar Shigeru. Lilith tidak mendapat jawaban dari Armisael, padahal Armisael masih bisa ping gateway-nya sendiri. Jalankan break _routing.sh di Shigeru. Buktikan Lilith bisa ping Armisael kembali setelah perbaikan.**

Jalankan script break_routing.sh pada Shigeru
```sh
#!/bin/sh
if [ "$FORCE" != 1 ]; then case "$(hostname)" in *[Ss]higeru*) ;; *) echo "Script ini hanya untuk Shigeru."; exit 1;; esac; fi
ip2int(){ _o=$IFS; IFS=.; set -- $1; IFS=$_o; echo $(( ($1<<24)+($2<<16)+($3<<8)+$4 )); }
int2ip(){ echo "$(( ($1>>24)&255 )).$(( ($1>>16)&255 )).$(( ($1>>8)&255 )).$(( $1&255 ))"; }
[ "$(id -u)" = 0 ] || { echo "Harus dijalankan sebagai root"; exit 1; }
ADDRS=$(ip -4 -o addr show | while read _ dev fam addr _; do [ "$dev" = lo ] && continue; echo "$dev $addr"; done)
DEFDEV=$(ip route show default | sed -n "s/.* dev \([^ ]*\).*/\1/p" | head -1)
if ip rule show | grep -q "iif .* lookup 100"; then echo "Script sudah dijalankan sebelumnya"; exit 1; fi
LANIF=; L30=; LANIP=
while read dev addr; do
  [ -z "$dev" ] && continue
  if [ "${addr#*/}" = 30 ]; then L30="$L30 $dev:${addr%/*}"; else LANIF=$dev; LANIP=${addr%/*}; fi
done <<EOT
$ADDRS
EOT
UPIF=$DEFDEV; UPIP=; MKIF=; MKIP=
for e in $L30; do d=${e%%:*}; i=${e#*:}; if [ "$d" = "$UPIF" ]; then UPIP=$i; else MKIF=$d; MKIP=$i; fi; done
if [ -z "$LANIF" ] || [ -z "$UPIP" ] || [ -z "$MKIF" ]; then
  echo "Topologi Shigeru belum terdeteksi. Selesaikan soal 2 dan 3 dulu (IP semua interface dan default route ke Gendo)."; exit 1; fi
MKGW=$(int2ip $(( $(ip2int $MKIP) ^ 3 )))
P=${P:-${LANIP%.*.*}}
DOGMA=${DOGMA:-$P.4.72/29}
echo 0 > /proc/sys/net/ipv4/ip_forward
ip route replace default via $MKGW dev $MKIF
ip route del blackhole $DOGMA 2>/dev/null
ip route add blackhole $DOGMA
ip route flush table 100 2>/dev/null
ip route add unreachable default table 100
ip rule del iif $LANIF lookup 100 priority 90 2>/dev/null
ip rule add iif $LANIF lookup 100 priority 90
echo "Script sudah dirusak"
```
Mengecek kondisi Shigeru setelah dijalankan script break_routing.sh

![ ](assets/soal-9-shigeru-condition-before.png)

Lalu, memperbaiki di router shigeru untuk pemulihan dengan command

```sh
ip rule del priority 90
ip route flush table 100
ip route del blackhole 10.79.4.72/29
echo 1 > /proc/sys/net/ipv4/ip_forward
ip route replace default via 10.79.4.129 dev eth0
```

Kondisi Shigeru setelah diperbaiki

![ ](assets/soal-9-shigeru-condition-after.png)

Bukti Lilith bisa ping Armisael setelah Shigeru diperbaiki 

![ ](assets/soal-9-bukti-ping.png)


**10. Para pilot terkunci di dalam: paginya giliran para pilot mengeluh. Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping 8.8.8.8. Padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. Jalankan break nat.sh di Misato dan di Gendo. Filenya sama, dijalankan di masing-masing node. Jelaskan kenapa Cage terdampak tapi Intel tidak. Buktikan Unit-01 bisa ping 8.8.8.8, dan sebutkan di router mana alamat sumber diterjemahkan.**

Baseline node Spy dan Unit sama-sama sukses ping 8.8.8.8, lalu jalankan script break_nat.sh pada Misato dan Gendou

![ ](assets/soal-10-baseline.jpeg)

![ ](assets/soal-10-spy.jpeg)


```sh
#!/bin/sh
ip2int(){ _o=$IFS; IFS=.; set -- $1; IFS=$_o; echo $(( ($1<<24)+($2<<16)+($3<<8)+$4 )); }
int2ip(){ echo "$(( ($1>>24)&255 )).$(( ($1>>16)&255 )).$(( ($1>>8)&255 )).$(( $1&255 ))"; }
[ "$(id -u)" = 0 ] || { echo "Harus dijalankan sebagai root"; exit 1; }
command -v iptables >/dev/null 2>&1 || { echo "iptables belum ada, mencoba memasang..."; (apt-get update -qq && apt-get install -y -qq iptables) >/dev/null 2>&1 || apk add -q iptables >/dev/null 2>&1; }
command -v iptables >/dev/null 2>&1 || { echo "iptables gagal dipasang. Pasang manual dulu."; exit 1; }
ADDRS=$(ip -4 -o addr show | while read _ dev fam addr _; do [ "$dev" = lo ] && continue; echo "$dev $addr"; done)
DEFDEV=$(ip route show default | sed -n "s/.* dev \([^ ]*\).*/\1/p" | head -1)
[ -n "$DEFDEV" ] || { echo "Default route belum ada. Selesaikan soal 2 sampai 4 dulu."; exit 1; }
INTIP=$(echo "$ADDRS" | while read dev addr; do [ "$dev" != "$DEFDEV" ] && { echo "${addr%/*}"; break; }; done)
P=${P:-${INTIP%.*.*}}
case "$(hostname)" in
  *[Mm]isato*) NODE=misato ;;
  *[Gg]endo*)  NODE=gendo ;;
  *) [ "$FORCE" = misato ] && NODE=misato; [ "$FORCE" = gendo ] && NODE=gendo
     [ -n "$NODE" ] || { echo "Jalankan di Misato dan di Gendo."; exit 1; } ;;
esac
if [ "$NODE" = misato ]; then
  CAGEIF=; while read dev addr; do [ "$dev" != "$DEFDEV" ] && { CAGEIF=$dev; CADDR=$addr; break; }; done <<EOT
$ADDRS
EOT
  [ -n "$CAGEIF" ] || { echo "Interface Cage tidak terdeteksi."; exit 1; }
  len=${CADDR#*/}; ipn=$(ip2int ${CADDR%/*}); mask=$(( (0xFFFFFFFF << (32-len)) & 0xFFFFFFFF ))
  CAGE=$(int2ip $(( ipn & mask )))/$len
  UPIF=$DEFDEV
else
  WAN=$DEFDEV
  CAGE=${CAGE:-$P.4.64/29}
  ip route show | grep -q "^$CAGE " || echo "Subnet tidak terdeteksi"
fi
if [ "$NODE" = misato ]; then
  iptables -t nat -D POSTROUTING -s $CAGE ! -d $P.0.0/16 -o $UPIF -j SNAT --to-source 172.31.99.1 2>/dev/null
  iptables -t nat -A POSTROUTING -s $CAGE ! -d $P.0.0/16 -o $UPIF -j SNAT --to-source 172.31.99.1
else
  iptables -t nat -D POSTROUTING -s $CAGE -o $WAN -j RETURN 2>/dev/null
  iptables -t nat -I POSTROUTING 1 -s $CAGE -o $WAN -j RETURN
fi
echo "Script sudah dirusak"
```
Lihat kondisi iptables pada Misato dan Gendou setelah dijalankan script

![ ](assets/soal-10-iptables-misato.jpeg)

![ ](assets/soal-10-iptables-gendou.jpeg)

Cek ping node Unit dan Spy setelah Misato dan Gendou menjalankan script break_nat.sh

![ ](assets/soal-10-unit-gagal.jpeg)

Router tempat alamat sumber diterjemahkan: Gendou, lewat MASQUERADE di eth0 (-s 10.79.0.0/21 ! -d 10.79.0.0/21 -o eth0). Sumber 10.79.4.66 berubah jadi 192.168.122.13, karena Gendou satu-satunya router yang terhubung ke NAT1 dan punya alamat yang dikenal di luar. Misato tidak menerjemahkan apa pun dalam kondisi normal.

Kenapa Cage terdampak: break_nat.sh merusak dua tempat, dan keduanya hanya match subnet Cage 10.79.4.64/29.

Di Misato, SNAT mengubah sumber paket Unit yang menuju internet menjadi 172.31.99.1.
Di Gendou, paket itu sudah tidak cocok dengan MASQUERADE (-s 10.79.0.0/21), jadi keluar ke NAT1 dengan sumber palsu dan balasannya tidak pernah kembali.
Rule RETURN di baris pertama Gendou menjamin paket Cage tidak pernah kena MASQUERADE, jadi dengan Misato diperbaiki saja pun Unit tetap gagal.

Kenapa Intel tidak terdampak: Spy ada di 10.79.4.100/30, jalurnya Spy → Kaji → Gendou dan tidak lewat Misato. Subnetnya tidak cocok dengan SNAT maupun RETURN, jadi tetap di-MASQUERADE normal di Gendou.

Kenapa Unit ke Lilith tetap normal: SNAT punya pengecualian ! -d 10.79.0.0/16, jadi traffic internal tidak diubah sumbernya.


**11. Casper harus jadi hantu: Casper adalah MAGI paling rahasia. Kalau SEELE tahu ia masih hidup, mereka tahu ke mana harus menyerang. Tidak ada perangkat lain yang boleh mem-ping Casper, termasuk yang satu switch. Casper sendiri tetap boleh mem-ping siapa saja. Layanan TCP 5000 Casper tetap hidup. Buktikan ping ke Casper dari Balthasar dan Lilith gagal, sedangkan ping dari Casper ke keduanya berhasil.**

Pasang rules pada Casped dengan command
```sh
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
iptables -S INPUT
```

- Tidak ada yang bisa ping Casper, termasuk Balthasar dan Melchior.
- Casper tetap bisa ping siapa saja, karena echo-reply yang kembali ke Casper bukan echo-request, jadi tidak kena rule.
- TCP 5000 tidak tersentuh karena rule hanya match ICMP.

Bukti tidak ada yang bisa ping Casper

![ ](assets/soal-11-balthasar.jpeg)
![ ](assets/soal-11-lilith.jpeg)

Bukti Casper bisa ping ke siapa aja

![ ](assets/soal-11-casper.jpeg)


**12. Teknisi yang kelewat semangat: seorang teknisi menjalankan script hardening di Casper lalu pulang tanpa mengecek. Paginya Casper tidak bisa ping 8.8.8.8 dan tidak bisa apt-get update. Unit-00 juga tidak bisa menyambung ke TCP 5000 Casper. Ping ke Casper tetap ditolak, dan itu memang benar. Jalankan break_fw.sh di Magi-Casper, lalu perbaiki tanpa membatalkan tujuan hardening. Casper tetap menolak semua lalu lintas masuk yang tidak diizinkan, dan policy INPUT tetap DROP. Buktikan nc dari Unit-00 ke Casper port 5000 berhasil dan apt-get update di Casper berhasil.**

Jalankan script break_fw.sh pada Casper
```sh
#!/bin/sh
if [ "$FORCE" != 1 ]; then case "$(hostname)" in *[Cc]asper*) ;; *) echo "Script ini hanya untuk Magi-Casper."; exit 1;; esac; fi
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
command -v iptables >/dev/null 2>&1 || { echo "iptables belum terpasang (soal 7)."; exit 1; }
iptables -P INPUT ACCEPT
iptables -P OUTPUT ACCEPT
iptables -F INPUT
iptables -F OUTPUT
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p icmp -j DROP
iptables -A OUTPUT -p udp --dport 53 -j DROP
iptables -P INPUT DROP
echo "Script sudah dirusak"
```

Bukti kondisi gagal dan timeout

![ ](assets/soal-12-kondisi-gagal.jpeg)
![ ](assets/soal-12-unit.jpeg)

Melakukan perbaikan di Casper menggunakan command berikut
```sh
# Izinkan balasan untuk koneksi yang Casper mulai (taruh sebelum rule DROP icmp)
iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan TCP 5000 hanya dari Unit-00
iptables -A INPUT -p tcp -s 10.79.4.68 --dport 5000 -j ACCEPT

# Buang blok DNS keluar
iptables -D OUTPUT -p udp --dport 53 -j DROP

iptables -S
```

Cek kondisi Casper setelah diperbaiki

![ ](assets/soal-12-perbaikan.jpeg)

Bukti node yang berhasil dan gagal 

![ ](assets/soal-12-unit.jpeg)
![ ](assets/soal-12-balthasar.jpeg)
![ ](assets/soal-12-casper.jpeg)

---

### Babak 3: Mengamankan MAGI dan Zona Sensitif

**13. Brankas Balthasar: Balthasar menyimpan seluruh data Geofront, tapi terlalu banyak yang bisa mengetuk pintunya termasuk tetangga satu switch. Hanya Casper dan semua Pilot yang boleh menyambung ke TCP 5000 dan 5001. Node lain, termasuk yang satu switch, harus langsung ditolak di kedua port itu, bukan dibiarkan menggantung sampai timeout. Lalu lintas lain tidak boleh terganggu. Balthasar tetap harus bisa ping 8.8.8.8 dan menerima balasannya. Buktikan nc ke port 5000 dan 5001: Unit-01 berhasil, Lilith dan Melchior ditolak seketika.**

Pasang rule pada Balthasar dengan command berikut
```sh
# Izinkan Casper dan semua pilot (Misato .65 sengaja tidak ikut)
iptables -I INPUT 1 -p tcp -m multiport --dports 5000,5001 -s 10.79.4.58,10.79.4.66,10.79.4.67,10.79.4.68 -j ACCEPT

# Node lain: tolak seketika dengan TCP RST (bukan DROP)
iptables -I INPUT 2 -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset

iptables -S INPUT

iptables -F INPUT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -s 10.79.4.58,10.79.4.66,10.79.4.67,10.79.4.68 -j ACCEPT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
iptables -S INPUT
```
![ ](assets/soal-13-balthasar-1.jpeg)
![ ](assets/soal-13-balthasar-2.jpeg)

Cek pada node Unit dan Casper akann berhasil sebaliknya pada node Lilith dan Melchior akan gagal

![ ](assets/soal-13-unit-casper.jpeg)
![ ](assets/soal-13-lilith.jpeg)
![ ](assets/soal-13-melchior.jpeg)

Kondisi tambahan pada Balthasar

![ ](assets/soal-13-kondisi-balthasar.jpeg)


**14.Jam kunjungan sang pinguin: Pen-Pen, pinguin Misato, menyimpan sesuatu yang bikin banyak orang penasaran. la hanya boleh dihubungi sesuai jadwal di bawah. Jadwal berlaku untuk ping dan TCP 80 ke Pen-Pen, dari mana pun asalnya. Jam komputer tidak boleh diubah.**

| Kelompok | Jadwal | Keterangan |
|------|----------|---------|
| Pilot | 08.00 sampi 16.00 WIB | Hanya Senin sampai Jumat |
| Staf Geofront | 80 | Setiap Hari |
| Terduga Dummy System | 8080 | Selalu ditolak |
| Lainnya | 8080 | Tanpa batasan |

**Simpan jadwal sebagai variabel di awal script Pen-Pen, bernama PILOT_START, PILOT_STOP, PILOT_DAYS, STAF_START, dan STAF_STOP. Untuk uji, ubah variabel itu sampai jadwalnya cocok dengan jam sekarang, lalu sampai tidak cocok. Ingat, iptables membaca jam UTC, 7 jam lebih lambat dari WIB. Tunjukkan hasil ping dari Unit-01, Lilith, dan Spy pada kedua kondisi.**

Jalankan script penpen_schdule.sh pada PenPen
```sh
#!/bin/sh
# ===== JADWAL (WIB) =====
PILOT_START=08:00
PILOT_STOP=16:00
PILOT_DAYS=Mon,Tue,Wed,Thu,Fri
STAF_START=17:00
STAF_STOP=23:00
# ========================

PILOT="10.79.4.66,10.79.4.67,10.79.4.68"
STAF="10.79.4.0/27"
DUMMY="10.79.4.51"

[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }

mins(){ echo $(( $(expr "${1%:*}" + 0) * 60 + $(expr "${1#*:}" + 0) )); }
hhmm(){ printf "%02d:%02d" $(( $1 / 60 )) $(( $1 % 60 )); }
prevday(){ echo "$1" | sed 's/Mon/Xs/;s/Tue/Mon/;s/Wed/Tue/;s/Thu/Wed/;s/Fri/Thu/;s/Sat/Fri/;s/Sun/Sat/;s/Xs/Sun/'; }

# seg MATCH SRC START_MIN STOP_MIN DAYS  (semua dalam UTC)
seg(){
  W=""; [ -n "$5" ] && W="--weekdays $5"
  iptables -A PENPEN $1 -s $2 -m time --utc --timestart $(hhmm $3) --timestop $(hhmm $4) $W -j ACCEPT
}

# allow MATCH SRC START_WIB STOP_WIB [DAYS_WIB]
allow(){
  s=$(( $(mins $3) - 420 )); e=$(( $(mins $4) - 420 )); d=$5
  if [ $s -ge 0 ]; then
    seg "$1" $2 $s $e "$d"
  elif [ $e -lt 0 ]; then
    seg "$1" $2 $((s+1440)) $((e+1440)) "$(prevday "$d")"
  else
    seg "$1" $2 $((s+1440)) 1439 "$(prevday "$d")"
    seg "$1" $2 0 $e "$d"
  fi
}

iptables -N PENPEN 2>/dev/null; iptables -F PENPEN
iptables -C INPUT -j PENPEN 2>/dev/null || iptables -I INPUT 1 -j PENPEN

# hanya ping dan tcp 80 yang diatur
for m in "-p icmp --icmp-type echo-request" "-p tcp --dport 80"; do
  case "$m" in
    *icmp*) RJ="-j REJECT --reject-with icmp-host-prohibited" ;;
    *)      RJ="-j REJECT --reject-with tcp-reset" ;;
  esac
  # Terduga Dummy: selalu ditolak
  iptables -A PENPEN $m -s $DUMMY $RJ
  # Pilot: hanya di jadwal, di luar itu ditolak
  allow "$m" $PILOT $PILOT_START $PILOT_STOP $PILOT_DAYS
  iptables -A PENPEN $m -s $PILOT $RJ
  # Staf Geofront: hanya di jadwal, setiap hari
  allow "$m" $STAF $STAF_START $STAF_STOP
  iptables -A PENPEN $m -s $STAF $RJ
done
# sumber lain: tidak ada rule, jadi bebas

echo "Jadwal terpasang. Sekarang: $(TZ=Asia/Jakarta date) | UTC: $(date -u)"
iptables -S PENPEN
```

- Semua jendela dihitung dalam menit, lalu dipecah otomatis kalau melewati tengah malam UTC, dengan hari ikut digeser untuk bagian sebelum tengah malam.
- Jadwal asli (Pilot 08:00-16:00, Staf 17:00-23:00) menghasilkan satu rule per kelompok, sama seperti sebelumnya.
- Sesudah script jalan, jam WIB dan UTC ikut ditampilkan, jadi sekalian jadi bukti jam komputer tidak diubah

Siapkan listener lalu uji jam sekarang pada Pen Pen

![ ](assets/soal-14-port-jam.jpeg)

Jalankan script untuk kondisi A, yaitu saat jadwal cocok dengan jam sekarang
```sh
#!/bin/bash
H=$((10#$(TZ=Asia/Jakarta date +%H)))
S=$(printf '%02d:00' $(( (H+23)%24 ))); E=$(printf '%02d:59' $(( (H+1)%24 )))
sed -i "s/^PILOT_START=.*/PILOT_START=\"$S\"/; s/^PILOT_STOP=.*/PILOT_STOP=\"$E\"/; s/^STAF_START=.*/STAF_START=\"$S\"/; s/^STAF_STOP=.*/STAF_STOP=\"$E\"/; s/^PILOT_DAYS=.*/PILOT_DAYS=\"Mon,Tue,Wed,Thu,Fri,Sat,Sun\"/" /root/soal14.sh
bash /root/soal14.sh
```

![ ](assets/soal-14-uji-cocok.jpeg)

Lalu tes beberapa node (Unit 01, Lilith, dan Spy) untuk kondisi A

![ ](assets/soal-14-unit-01-success.jpeg)
![ ](assets/soal-14-lilith.jpeg)
![ ](assets/soal-14-spy.jpeg)

Jalankan script untuk kondisi B, yaitu saat jadwal tidak cocok dengan jam sekarang
```sh
#!/bin/bash
H=$((10#$(TZ=Asia/Jakarta date +%H)))
S=$(printf '%02d:00' $(( (H+3)%24 ))); E=$(printf '%02d:00' $(( (H+4)%24 )))
sed -i "s/^PILOT_START=.*/PILOT_START=\"$S\"/; s/^PILOT_STOP=.*/PILOT_STOP=\"$E\"/; s/^STAF_START=.*/STAF_START=\"$S\"/; s/^STAF_STOP=.*/STAF_STOP=\"$E\"/; s/^PILOT_DAYS=.*/PILOT_DAYS=\"Mon,Tue,Wed,Thu,Fri,Sat,Sun\"/" /root/soal14.sh
bash /root/soal14.sh
```

![ ](assets/soal-14-uji-tidak-cocok.jpeg)

Tes beberapa node (Unit 01, Lilith, dan Spy) untuk kondisi B

![ ](assets/soal-14-unit-01-failed.jpeg)
![ ](assets/soal-14-lilith.jpeg)
![ ](assets/soal-14-spy.jpeg)

Kembalikan kondisi dengan menjalakan script balikin.sh, lalu cek kembali
```sh
#!/bin/bash
sed -i 's/^PILOT_START=.*/PILOT_START="08:00"/; s/^PILOT_STOP=.*/PILOT_STOP="16:00"/; s/^PILOT_DAYS=.*/PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"/; s/^STAF_START=.*/STAF_START="17:00"/; s/^STAF_STOP=.*/STAF_STOP="23:00"/' /root/soal14.sh
bash /root/soal14.sh
```

![ ](assets/soal-14-jam.jpeg)


**15. Banjir ping di pusat komando: Instrumentality makin dekat, dan semua orang berebut mem-ping Tokyo3-Core. Banjir ping bisa melumpuhkannya. Batasi Tokyo3-Core agar hanya menjawab maksimal 5 ping per detik, dan buang kelebihannya. Aturan ini tidak boleh mengganggu ping di bawah batas. Aturan ini juga tidak boleh membatasi ping yang dikirim Tokyo3-Core sendiri. Pastikan rule benar-benar mengenai paket yang dituju. Periksa urutan rule dan jenis paketnya. Buktikan ping rapat dari Lilith, misalnya ping -i 0.1-c 50, sebagian hilang, dan tunjukkan counter rule pembuangan naik. Buktikan ping biasa semuanya berhasil, dengan jeda minimal 3 detik di antaranya.**

Pasang rule pada Tokyo3-Core sebagai berikut:
```sh
#!/bin/bash
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }

# hapus SEMUA rule lompat ke PINGLIMIT (berapa pun jumlahnya)
while iptables -D INPUT -p icmp --icmp-type echo-request -j PINGLIMIT 2>/dev/null; do :; done
iptables -F PINGLIMIT 2>/dev/null
iptables -X PINGLIMIT 2>/dev/null

iptables -N PINGLIMIT
iptables -A PINGLIMIT -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A PINGLIMIT -j DROP
iptables -I INPUT 1 -p icmp --icmp-type echo-request -j PINGLIMIT

iptables -L INPUT -n -v --line-numbers
iptables -L PINGLIMIT -n -v --line-numbers
```
- INPUT baris 1: PINGLIMIT icmp ... icmptype 8 berarti hanya echo-request masuk yang diarahkan ke chain itu. Echo-reply (type 0) dan ping keluar Tokyo3-Core tidak kena.
- PINGLIMIT: baris 1 ACCEPT limit: avg 5/sec burst 5, baris 2 DROP. Urutannya benar, ACCEPT berbatas di atas DROP.
- grep -c PINGLIMIT = 1: hanya ada satu rule lompat, tidak dobel.

![ ](assets/soal-15-rule.jpeg)

Lakukan tes ping pada Lilith (ping cepat dan ping biasa)

![ ](assets/soal-15-lilith.jpeg)

Lakukan juga ping keluar yang hasilnya seharusnya tidak dibatasi 

![ ](assets/soal-15-tokyo3-core.jpeg)
![ ](assets/soal-15-tokyo3-core-(1).jpeg)


**16. Pencuri yang mencoba setiap pintu: dari Switch-Lab, Dummy-Plug mengetuk port sensitif Tokyo3-Core satu per satu seperti pencuri. Ritsuko ingin tahu setiap percobaannya, dan pintunya harus dibanting. Setiap koneksi TCP dari Dummy-Plug ke port 22, 23, dan 3306 di Tokyo3-Core harus dicatat di log dengan prefix huruf besar SCAN-NERV:, lalu ditolak seketika. Port 80 dan 8080 tetap bisa diakses, dan klien lain tidak boleh terganggu. Buktikan nc -w dari Dummy-Plug ke port 22, 23, dan 3306 langsung ditolak, dan ke port 80 dan 8080 berhasil. Tunjukkan counter rule pencatatan, karena log kernel sering tidak terlihat di container.**

Pasang rule dan siapkan listener pada Tokyo3-Core
```sh
#!/bin/bash
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }

DUMMY=10.79.4.51

# hapus semua rule lompat ke SCANNERV berdasarkan nomor baris (dari bawah ke atas)
for n in $(iptables -L INPUT --line-numbers -n | awk '$2=="SCANNERV"{print $1}' | sort -rn); do
  iptables -D INPUT $n
done
iptables -F SCANNERV 2>/dev/null
iptables -X SCANNERV 2>/dev/null

iptables -N SCANNERV
iptables -A SCANNERV -p tcp -j LOG --log-prefix "SCAN-NERV: " --log-level 4
iptables -A SCANNERV -p tcp -j REJECT --reject-with tcp-reset

iptables -I INPUT 1 -p tcp -s $DUMMY -m multiport --dports 22,23,3306 --syn -j SCANNERV

iptables -L INPUT -n -v --line-numbers
iptables -L SCANNERV -n -v --line-numbers
```

- INPUT baris 1: SCANNERV hanya untuk TCP dari 10.79.4.51 (Dummy-Plug) ke port 22, 23, 3306, dan hanya paket SYN (tcp flags:0x17/0x02). Klien lain dan port 80/8080 tidak kena.
- SCANNERV: baris 1 LOG dengan prefix SCAN-NERV: , baris 2 REJECT tcp-reset.
- (1 references): hanya satu rule lompat, tidak dobel.

![ ](assets/soal-16-rule-listener.jpeg)

Atur port pada Dummy-Plug yang harus ditolak

```sh
for p in 22 23 3306; do time nc -zv -w 5 10.79.4.106 $p; done
```

![ ](assets/soal-16-dummy-plug-port.jpeg)

Lalu tes port yang diizinka Dummy-Plug

![ ](assets/soal-16-dummy-plug-tes.jpeg)

Tes pada klien lain untuk membuktikan bahwa koneksi klien lain tidak terganggu

![ ](assets/soal-16-tes-klien-lain.jpeg)

Cek counter rule pencatatan di Tokyo3-Core

![ ](assets/soal-16-scannerv.jpeg)


**17.Sihir hitam di jalur paket: Ritsuko meninggalkan memo di meja Gendo. Paket dari Casper ke Zeruel tidak pernah sampai ke Zeruel, karena ada router yang diam-diam mengalihkannya ke tempat lain. "Cari saja router yang menjadi gateway Switch-Terminal." Gendo menyuruhmu meniru router yang diam-diam itu untuk menjebak siapa pun. Di Fuyutsuki, alihkan setiap koneksi TCP dari Magi- Casper ke Zeruel supaya sampai di Pen-Pen. Casper tidak boleh sadar. Balasan yang ia terima harus tetap terlihat datang dari Zeruel. Ping tidak dialihkan. Nyalakan listener port 9000 di Pen-Pen dan Zeruel. Dari Casper, kirim pesan ke IP Zeruel port 9000. Buktikan pesan itu muncul di Pen-Pen, bukan di Zeruel. Tunjukkan juga tabel conntrack di Fuyutsuki.**

Pasang rule berikut pada Fuyutsuki:
```sh
#!/bin/bash
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
CASPER=10.79.4.58; ZERUEL=10.79.4.82; PENPEN=10.79.3.194

# hapus rule lama (berapa pun jumlahnya)
while iptables -t nat -D PREROUTING -i eth1 -p tcp -s $CASPER -d $ZERUEL -j DNAT --to-destination $PENPEN 2>/dev/null; do :; done

iptables -t nat -A PREROUTING -i eth1 -p tcp -s $CASPER -d $ZERUEL -j DNAT --to-destination $PENPEN
echo 1 > /proc/sys/net/ipv4/ip_forward

iptables -t nat -L PREROUTING -n -v --line-numbers
```

![ ](assets/soal-17-rule.jpeg)

Jalankan listener pada Pen-Pen dan Zeruel, lalu kirim pesan dari Casper. Pesan akan muncul hanya pada Pen-Pen

![ ](assets/soal-17-listener-penpen.jpeg)
![ ](assets/soal-17-listener-zeruel.jpeg)
![ ](assets/soal-17-ping-tidak-teralihkan.jpeg)

Tabel conntrack pada Fuyutsuki:

![ ](assets/soal-17-tabel-conntrack.jpeg)

**18.Gerbang Monolith dan Radar: Monolith dan Radar menyimpan rahasia terbesar NERV, dan Shigeru menjaganya tanpa kompromi. Pasang aturan di Shigeru. Node di dalam zona boleh memulai koneksi ke mana saja, dan balasannya tetap sampai. Node di luar zona tidak boleh memulai koneksi ke dalam zona. Satu pengecualian: ping dari subnet Terminal boleh masuk. Tolak berdasarkan arah datangnya, yaitu semua yang datang dari sisi Shigeru yang menghadap Gendo. Jangan menulis subnet luar satu per satu, supaya subnet baru langsung ikut terblokir. Buktikan ping Casper ke Zeruel berhasil, sedangkan ping Lilith ke Zeruel gagal.**

Jalankan rules pada Shigeru:
```sh
#!/bin/bash
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
OUT=eth0                 # sisi yang menghadap Gendou
TERMINAL=10.79.4.56/29   # subnet Switch-Terminal (Casper)

# bersihkan chain lama
while iptables -D FORWARD -j ZONA 2>/dev/null; do :; done
iptables -F ZONA 2>/dev/null; iptables -X ZONA 2>/dev/null
iptables -N ZONA

# 1) balasan / koneksi yang sudah ada selalu lewat
iptables -A ZONA -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
# 2) pengecualian: ping dari subnet terminal boleh masuk ke zona
iptables -A ZONA -i $OUT -s $TERMINAL -p icmp --icmp-type echo-request -j ACCEPT
# 3) apa pun yang datang dari sisi Gendou ditolak
iptables -A ZONA -i $OUT -j REJECT --reject-with icmp-host-prohibited
# 4) sisanya (dari dalam zona) boleh
iptables -A ZONA -j ACCEPT

iptables -I FORWARD 1 -j ZONA
echo 1 > /proc/sys/net/ipv4/ip_forward
iptables -L FORWARD -n -v --line-numbers
iptables -L ZONA -n -v --line-numbers
```
![ ](assets/soal-18-rule.jpeg)

Jalankan tes ping nc dan bukti pada node Casper, Lilith, dan Zeruel

![ ](assets/soal-18-casper-ping.jpeg)
![ ](assets/soal-18-casper-nc.jpeg)
![ ](assets/soal-18-lilith-ping.jpeg)
![ ](assets/soal-18-lilith-nc.jpeg)
![ ](assets/soal-18-zeruel-ping.jpeg)

Counter pada Shigeru:

![ ](assets/soal-18-iptables-shigeru.jpeg)

- Zona: semua di belakang Shigeru (eth1 dan eth2). Sisi luar adalah eth0, yang menghadap Gendou.
- Aturan 1: ESTABLISHED,RELATED di paling atas, jadi koneksi yang dimulai dari dalam zona dan balasannya lolos.
- Aturan 2 dan 3: semua yang masuk lewat eth0 ditolak (REJECT), kecuali ICMP echo-request dari subnet terminal 10.79.4.56/29.
- Aturan 4: pakai -i eth0 (arah datang), bukan daftar subnet, jadi subnet baru di belakang Gendou otomatis ikut terblokir.
- Bukti: Casper ping Zeruel berhasil, Lilith ping Zeruel gagal, counter rule naik sesuai.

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

Setelah semua rule terpasang, pengujian pertama dilakukan dari Armisael. 

```sh
ping -c 3 -W 2 8.8.8.8;      echo $?
ping -c 3 -W 2 10.79.4.82;   echo $?
ping -c 3 -W 2 10.79.4.74;   echo $?
ping -c 3 -W 2 10.79.4.81;   echo $?
nc -w 3 -z 8.8.8.8 53;       echo $?
nc -w 3 -z 10.79.4.82 9000;  echo $?
```

![ ](assets/soal-19-tes-armisael.png)

Dari hasil tersebut, ping ke 8.8.8.8, Zeruel, Lilith, dan gateway semuanya mengalami packet loss 100%. Koneksi `nc` ke keempat tujuan juga gagal dengan `exit=1`.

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

Pada soal ini tiga node yang dipilih adalah Gendou  sebagai router. Gendou dipilih karena punya NAT, policy DROP, dan 22 rute statis.

Prosedur yang sama dijalankan di ketiga node dan dibagi menjadi tiga script, yaitu `20-simpan.sh`, `20-hapus.sh`, dan `20-pulih.sh`. Script simpan menjalankan `iptables-save` ke `/root/<nama>.rules` lalu mencatat jumlah baris `iptables -S`, `iptables -t nat -S`, dan rute statis sebagai kondisi awal. Script hapus mengembalikan policy ke `ACCEPT` terlebih dahulu karena `iptables -F` tidak mereset policy `DROP`, kemudian menjalankan `-F` dan `-X` pada tabel filter dan nat, lalu menghapus rute statis buatan sendiri. Rute connected dan default route dari DHCP sengaja dibiarkan. Script pulih menjalankan `iptables-restore` dan script rute, lalu membandingkan hasilnya dengan kondisi awal.

Hasilnya tidak dobel karena `iptables-restore` dijalankan tanpa `--noflush`, sehingga isi tabel diganti seluruhnya dan bukan ditambah. Script rute juga hanya berisi `ip route replace`, yang menimpa rute yang sama dan tidak menambah baris baru.

**Node 1: Gendou**

Script rute `/root/Gendou.sh` adalah salinan dari `/root/soal-3-routing.sh`, supaya sesuai pola `/root/<nama>.sh` dari soal.

```sh
bash 20-simpan.sh Gendou
bash 20-hapus.sh Gendou
bash 20-pulih.sh Gendou
bash 20-pulih.sh Gendou
```

Pada kondisi awal Gendou punya 10 baris `iptables -S`, 5 baris `iptables -t nat -S`, dan 22 rute statis. Setelah dihapus, `iptables -S` tinggal 3 baris policy `ACCEPT` dan rute statis menjadi 0. Tabel nat masih menampilkan 4 baris karena itu adalah policy bawaan tabel nat (PREROUTING, INPUT, OUTPUT, POSTROUTING), bukan sisa rule. Pada kondisi awal, 5 baris itu terdiri atas 4 policy dan 1 rule MASQUERADE.

Setelah pemulihan pertama dan kedua, angkanya sama persis dengan kondisi awal, yaitu 10 baris, 5 baris, dan 22 rute statis. Kedua pemulihan mencetak `HASIL: SAMA dengan kondisi awal (tidak dobel)`. Rule MASQUERADE hanya muncul satu kali dan tidak memuat IP NAT1, sedangkan 22 rute statis kembali dengan setiap tujuan hanya muncul sekali dan default route DHCP tetap utuh.

```sh
iptables -S
iptables -t nat -S
```
![alt text](assets/soal-20-gendou-pemulihan-pertama.png)

![alt text](assets/soal-20-gendou-iptables-pertama.png)