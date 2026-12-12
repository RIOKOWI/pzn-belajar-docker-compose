# Docker Compose
[https://docs.google.com/presentation/d/1xBHSvVuOA4boC5OBlzIl5VACpahpUzZ9cKhbXqLQKdE](https://docs.google.com/presentation/d/1xBHSvVuOA4boC5OBlzIl5VACpahpUzZ9cKhbXqLQKdE)

---

# Repositories in the Same Universe(learning curve)
- [https://github.com/RIOKOWI/pzn-belajar-docker-dasar](https://github.com/RIOKOWI/pzn-belajar-docker-dasar)
- [https://github.com/RIOKOWI/pzn-belajar-docker-dockerfile](https://github.com/RIOKOWI/pzn-belajar-docker-dockerfile)
- [https://github.com/RIOKOWI/pzn-belajar-docker-compose](https://github.com/RIOKOWI/pzn-belajar-docker-compose)

---


# Pengenalan Docker Compose
## Pengenalan Docker Compose
- Docker Compose adalah tool yang digunakan untuk mendefinisikan dan menjalankan multiple Docker Container secara sekaligus
- Dengan menggunakan Docker Compose, kita bisa menggunakan file YAML untuk melakukan konfigurasi Docker Container nya
- Lalu dengan sebuah perintah, kita bisa membuat semua Docker Container dan menjalankannya sekaligus dari file konfigurasi tersebut
- Dengan begitu, kita tidak perlu lagi mengetikan perintah docker create secara manual ketika ingin membuat Docker Container


## Fitur Docker Compose
- Memiliki multiple isolated environment dalam satu docker host / server, atau dibilang project. Hal ini memungkinkan kita bisa membuat banyak sekali jenis environment untuk Docker Compose. Secara default nama project akan menggunakan nama folder konfigurasi
- Hanya membuat container yang berubah. Docker Compose bisa mendeteksi container mana yang harus dibuat dan tidak perlu dibuat ulang dari perubaha file konfigurasi


## Kapan Menggunakan Docker Compose
- Membuat Development Environment. Ketika kita develop aplikasi, kita sering butuh tool-tool berbeda untuk tiap project. Kita bisa gunakan Docker Compose untuk melakukan setup nya
- Automated Testing. Kadang ketika kita membuat automation testing, banyak sekali hal yang harus kita jalankan secara manual. Docker Compose bisa membantu kita untuk otomatisasi proses setup nya
- Deployment. Docker Compose juga bisa digunakan untuk kasus deployment aplikasi kita. Jadi kita tidak perlu lakukan start manual aplikasi kita di server, cukup jalankan menggunakan Docker Compose

---

# Configuration File
## Configuration File
- Docker Compose menyimpan konfigurasi nya dalam bentuk file YAML : [https://yaml.org/](https://yaml.org/)
- File YAML mirip JSON, namun lebih sederhana
- Biasanya file konfigurasinya disimpan dalam file bernama docker-compose.yaml
- Seperti yang dibahas di awal, nama project secara default akan menggunakan nama folder lokasi docker-compose.yaml tersebut berada


## Versi Konfigurasi
- Saat video ini dibuat, sekarang konfigurasi Docker Compose masih menggunakan versi 3.x
- Kita bisa lihat versi terbaru di halaman ini :
- [https://docs.docker.com/compose/compose-file/compose-file-v3/](https://docs.docker.com/compose/compose-file/compose-file-v3/)
- Ingat ini adalah versi konfigurasi file, bukan versi aplikasi Docker Compose
- docker compose modern tidak perlu menulis versi lagi di docker-compose.yaml


contoh di file :
- [docker-compose.yaml](docker-compose.yaml)

---

# Yaml
## Yaml
- Yaml adalah sebuah jenis file yang biasa digunakan untuk menyimpan konfigurasi
- Yaml mirip seperti JSON, hanya saja tidak menggunakan kurung kurawal
- Yaml akan memiliki attribute dan value
- [https://yaml.org/](https://yaml.org/)


## JSON to Yaml
- [https://www.json2yaml.com/](https://www.json2yaml.com/)

contoh di file :
- [yaml\user.yaml](yaml\user.yaml)

---

# Membuat Container
## Membuat Konfigurasi Container
- Sebelumnya untuk membuat container, kita selalu menggunakan perintah docker create
- Namun sekarang kita bisa buat container hanya menggunakan configuration file di Docker Compose
- Pada file yaml, kita bisa tambahkan bagian services untuk menentukan container-nya
- Dalam service tersebut, kita bisa tentukan container name dan image untuk docker container yang akan kita buat


## Membuat Container
- Setelah membuat konfigurasi file, Container tidak langsung jadi, kita harus membuatnya dengan menggunakan Docker Compose, yaitu dengan perintah :
```
docker compose create
```


contoh di file :
- [container\docker-compose.yaml](container\docker-compose.yaml)
- [script.sh](script.sh)

---

# Menjalankan Container
## Menjalankan Container

- Setelah membuat Container, Container tidak akan berjalan otomatis
- Kita harus menjalankannya secara manual, bisa menggunakan perintah docker container start, atau bisa menggunakan Docker Compose
- Untuk menggunakan Docker Compose, kita bisa gunakan perintah docker compose start

## Kode : Menjalankan Container
```
docker compose start
```

contoh di file :
- [script.sh](script.sh)


---

## Melihat Container
## Melihat Container

Biasanya, saat kita ingin melihat Container, kita biasanya gunakan perintah docker container ls
Namun menggunakan perintah itu, akan melihatkan semua container, baik itu yang dibuat oleh Docker Compose, atau dibuat manual
Jika kita ingin melihat status Container yang hanya terdapat di konfigurasi file Docker Compose, kita bisa gunakan perintah :
docker compose ps


## Kode : Melihat Container
```
docker compose ps
```

contoh di file :
- [script.sh](script.sh)

---

# Menghentikan Container
## Menghentikan Container

- Untuk menghentikan Container, kita bisa menggunakan perintah :
```
docker compose stop
```
- Menghentikan Container hanya men-stop Container, tidak akan menghapus Container nya


contoh di file :
- [script.sh](script.sh)

---

# Menghapus Container
## Menghapus Container

- Jika kita sudah tidak butuh lagi container yang terdapat di file konfigurasi, kita bisa menghapusnya
- Kita bisa hapus secara manual menggunakan perintah docker container rm, atau menggunakan Docker Compose
- Untuk menghapus container menggunakan Docker Compose, kita bisa gunakan perintah :
```
docker compose down
```
- Secara otomatis semua Container dan Network dan Volume yang digunakan oleh Container tersebut akan dihapus



contoh di file :
- [script.sh](script.sh)

---


# Project Name
## Project Name

- Seperti yang sudah dijelaskan di awal, saat kita menggunakan Docker Compose, informasi konfigurasi Docker Compose akan disimpan dalam project
- Secara default nama project-nya adalah nama folder lokasi file docker-compose.yaml
- Untuk melihat daftar project yang sedang berjalan, kita bisa gunakan perintah :
```
docker compose ls
```


contoh di file :
- [script.sh](script.sh)

---



# Service
## Service

- Dalam konfigurasi Docker Compose, container disimpan dalam konfigurasi bernama services
- Kita bisa menambahkan satu atau lebih services dalam konfigurasi file nya
- [https://docs.docker.com/compose/compose-file/compose-file-v3/#service-configuration-reference](https://docs.docker.com/compose/compose-file/compose-file-v3/#service-configuration-reference)


contoh di file :
- [script.sh](script.sh)
- [services\docker-compose.yaml](services\docker-compose.yaml)

---

# Komentar
## Komentar

- Salah satu keunggunlan menggunakan Yaml dari pada JSON adalah, di Yaml kita bisa menambahkan komentar dengan diawali karakter #
- Di JSON kita tidak bisa menambahkan komentar
- Komentar secara otomatis akan dihiraukan oleh Docker Compose

contoh di file :
- [script.sh](script.sh)

---


# Port
## Port
- Saat membuat Container, kita bisa mengekspose port di Container keluar menggunakan Port Forwarding
- Kita juga bisa melakukan hal tersebut di konfigurasi file Docker Compose dengan menggunakan attribute ports
- Attribute ports berisi array object port
- https://docs.docker.com/compose/compose-file/compose-file-v3/#ports 


## Short Syntax
- Saat menentukan port, kita bisa gunakan dua cara, pertama adalah short sytax, yang berisi string port HOST:CONTAINER
- Misal “8080:80”, artinya kita akan menggunakan port 8080 di Host untuk di forward ke port 80 di Container


## Long Syntax
- Sedangkan untuk long syntax, kita bisa buat dalam bentuk object yang berisi :
- target: Port di dalam container
- published: Port yang digunakan di host
- protocol: Protocol port (tcp atau udp)
- mode: host untuk port di tiap Node, atau ingress untuk swarm mode. Karena kita tidak menggunakan docker swarm, jadi kita cukup gunakan nilai host

contoh di file :
- [script.sh](script.sh)
- [ports\docker-compose.yaml](ports\docker-compose.yaml)

---

# Environment Variable
## Environment Variable

- Saat membuat container, kita juga menambahkan environment variable untuk digunakan di dalam container
- Saat menggunakan konfigurasi file Docker Compose, kita bisa tambahkan environment variable dengan menggunakan attribute environment


contoh di file :
- [script.sh](script.sh)
- [env\docker-compose.yaml](env\docker-compose.yaml)

---

# Bind Mount
## Bind Mount
- Untuk melakukan bind mount, kita juga bisa lakukan di konfigurasi file Docker Compose
- Kita bisa gunakan attribute volumes di services
- Kita bisa tambahkan satu atau lebih bind mount jika kita mau
- https://docs.docker.com/compose/compose-file/compose-file-v3/#volumes 


## Short Syntax
- Untuk Bind Mount, kita bisa gunakan short sytax dan long syntax
- Untuk short syntax, kita bisa gunakan nilai SOURCE:TARGET:MODE, dimana SOURCE adalah lokasi di host, dan TARGET adalah lokasi di container
- MODE adalah mode bind mount, ro untul readonly, rw untuk read write (default)
- SOURCE bisa menggunakan relative path dengan diawali . (titik), atau absolute path


## Long Syntax
- Untuk menggunakan long syntax, kita bisa buat dalam bentuk nested object di volumes dengan attribute
- type: tipe mounth, volume atau bind. Volume akan dibahas di materi selanjutnya
- source: sumber path di host atau nama volume
- target: target path di container
- read_only: flag readonly atau tidak, default nya false

## Hasil Bind Mount

```
bind-mount/
├── data
│   └── db
├── data-mongo1
│   ├── _tmp
│   │   └── spilldb
│   │       ├── WiredTiger
│   │       ├── WiredTiger.lock
│   │       ├── WiredTiger.turtle
│   │       ├── WiredTiger.wt
│   │       └── WiredTigerHS.wt
│   ├── diagnostic.data
│   │   └── metrics.2026-12-10T16-54-19Z-00000
│   ├── journal
│   │   ├── WiredTigerLog.0000000001
│   │   └── WiredTigerTmplog.0000000002
│   ├── _mdb_catalog.wt
│   ├── collection-88e2f1c1-8ab5-4f1f-b12f-dd3b3f6837ed.wt
│   ├── collection-9a3c843b-025a-4f8a-b894-459fd874488f.wt
│   ├── collection-b2d4b04f-773c-460b-bde2-2927fb1e087c.wt
│   ├── index-2c7046a0-2171-49d9-9726-cdb646910cfa.wt
│   ├── index-5f1a7eb2-1283-4cba-92d9-7a2f72767259.wt
│   ├── index-82823cf2-90f4-4085-bb0e-eb4e6e39fa23.wt
│   ├── index-b0434bcd-4f54-45dc-a380-71d4e58c944a.wt
│   ├── mongod.lock
│   ├── sizeStorer.wt
│   ├── storage.bson
│   ├── WiredTiger
│   ├── WiredTiger.lock
│   ├── WiredTiger.turtle
│   ├── WiredTiger.wt
│   └── WiredTigerHS.wt
├── data-mongo2
│   ├── _tmp
│   │   └── spilldb
│   │       ├── WiredTiger
│   │       ├── WiredTiger.lock
│   │       ├── WiredTiger.turtle
│   │       ├── WiredTiger.wt
│   │       └── WiredTigerHS.wt
│   ├── diagnostic.data
│   │   └── metrics.2026-12-10T16-54-20Z-00000
│   ├── journal
│   │   ├── WiredTigerLog.0000000001
│   │   └── WiredTigerTmplog.0000000002
│   ├── _mdb_catalog.wt
│   ├── collection-5c722d8d-710b-40b3-a461-189e05c24ed0.wt
│   ├── collection-7de0c204-90ff-40eb-a26f-8fb606ee84ed.wt
│   ├── collection-d7c8d5fe-8a7d-409c-9fb8-31e93925299d.wt
│   ├── index-4c7ed73c-312a-4c6a-972b-9af2cf16f75d.wt
│   ├── index-4e7e25f6-7030-4b95-8e26-095d51b98780.wt
│   ├── index-53fc46b4-4f23-4fee-ba8a-6c863e397362.wt
│   ├── index-87823a05-6422-4738-89ed-3c38cbee18bb.wt
│   ├── mongod.lock
│   ├── sizeStorer.wt
│   ├── storage.bson
│   ├── WiredTiger
│   ├── WiredTiger.lock
│   ├── WiredTiger.turtle
│   ├── WiredTiger.wt
│   └── WiredTigerHS.wt
└── docker-compose.yaml
```



contoh di file :
- [script.sh](script.sh)
- [bind-mount\docker-compose.yaml](bind-mount\docker-compose.yaml)

---


# Volume
## Volume

- Docker Compose juga tidak hanya bisa digunakan untuk membuat container, tapi bisa juga digunakan untuk membuat volume
- Kita bisa menggunakan attribute volumes pada konfigurasi file
- [https://docs.docker.com/compose/compose-file/compose-file-v3/#volume-configuration-reference](https://docs.docker.com/compose/compose-file/compose-file-v3/#volume-configuration-reference)

## Menggunakan Volume
- Untuk menggunakan Volume, kita gunakan seperti menggunakan bind mount, dengan ketentuan :
- Pada short sytax, kita bisa ganti SOURCE dengan nama volume
- Pada long syntax, kita bisa ganti type menjadi volume, dan source menjadi nama volume

## Menghapus Volume
- Saat kita menggunakan perintah docker compose down, yang dihapus hanyalan Container dan Network saja
- Volume tidak akan dihapus, hal ini agar jangan sampai kita tidak sengaja menghapus volume
- Jika ingin menghapus volume, kita bisa lakukan manual dengan perintah docker volume rm nama-volume



contoh di file :
- [script.sh](script.sh)
- [volumes\docker-compose.yaml](volumes\docker-compose.yaml)

---


# Network
## Network
- Selain membuat Container dan Volume, kita juga bisa menggunakan Docker Compose untuk membuat Network secara otomatis


## Default Network
- Saat kita menjalankan file menggunakan Docker Compose, secara default semua container akan dihubungkan dalam sebuah Network bernama nama-project_default
- Jadi sebenarnya kita tidak perlu membuat Network secara manual
- Silahkan inspect container yang sudah berjalan menggunakan Docker Compose, lalu lihat pada bagian Network


## Membuat Network
- Tapi jika kita ingin membuat Network secara manual, kita juga bisa menggunakan Docker Compose
- Kita bisa buat satu atau lebih Network menggunakan attribute networks, dimana kita perlu tentukan :
- name: Nama network
- driver: Driver network seperti bridge, host atau none


## Menggunakan Network
- Setelah membuat Network, jika kita ingin menggunakan Network tersebut di Container
- Kita bisa menggunakan attribute networks, dan sebutkan satu atau lebih Network yang ingin kita gunakan


contoh di file :
- [script.sh](script.sh)
- [networks\docker-compose.yaml](networks\docker-compose.yaml)

---

# Depends On
## Depends On

- Saat membuat file Docker Compose yang berisi banyak Container
- Kadang kita membuat Container yang butuh Container lain sebelum berjalan
- Atau sederhananya, kita ingin ada urutan Container berjalan
- Secara default, Docker Compose akan menjalankan semua Container secara bersamaan, tanpa ada urutan pasti
- Kita bisa membuat urutan menjalankan Container dengan menggunakan attribute depends_on
- Kita bisa sebutkan pada Container, bahwa Container ini hanya bisa berjalan, kalo Container yang lain sudah berjalan
- Kita bisa sebutkan satu atau lebih Container lainnya pada attribute depends_on


contoh di file :
- [script.sh](script.sh)
- [depends-on\docker-compose.yaml](depends-on\docker-compose.yaml)

---

# Restart
## Restart
- Secara default, saat Container mati, maka Docker tidak akan menjalankan lagi Container nya
- Kita harus menjalankan lagi Container nya secara manual
- Kita bisa memaksa sebuah container untuk selalu melakukan restart jika misal terjadi masalah pada Container nya
- Kita bisa tambahkan attribute restart, dengan beberapa value :
- no: default nya tidak pernah restart
- always: selalu restart jika container berhenti, tapi jika di hentikan manual, dia akan restart ketiak pertama kali docker restart
- on-failure: restart jika container error dengan indikasi error ketika exit
- unless-stopped: selalu restart container, kecuali ketika dihentikan manual


## Monitor Docker Events
- Untuk melihat kejadian apa saja yang terjadi di Docker secara realtime, kita bisa menggunakan perintah :
docker events
- [https://docs.docker.com/engine/reference/commandline/events/](https://docs.docker.com/engine/reference/commandline/events/)
- Contohnya kita bisa memonitor kejadian yang terjadi pada sebuah contanier dengan perintah :
docker events --filter ‘container=nama’


contoh di file :
- [script.sh](script.sh)
- [depends-on\docker-compose.yaml](depends-on\docker-compose.yaml)

---

# Resource Limit
## Resource Limit

- Kita juga bisa menggunakan file konfigurasi Docker Compose untuk mengatur Resource Limit untuk CPU dan - Memory dari tiap Container yang akan kita buat
- Kita bisa menggunakan attribute deploy, lalu didalamnya menggunakan attribute resources
- Di dalam attribute resources kita bisa tentukan limit dan reservations
- reservation adalah resource yang dijamin bisa digunakan oleh container
- limit adalah limit maksimal untuk resource yang diberikan ke container, namun ingat bisa saja limit ini rebutan dengan container lain



contoh di file :
- [script.sh](script.sh)
- [resource-limit\docker-compose.yaml](resource-limit\docker-compose.yaml)

---


# Dockerfile
## Dockerfile
- Sebelumnya kita selalu membuat Container dari Image yang sudah ada
- Docker Compose juga bisa digunakan untuk membuat Container dari Dockerfile yang kita buat
- Hal ini mempermudah kita sehingga tidak perlu membuat Image nya terlebih dahulu secara manual, semua bisa dilakukan otomatis oleh Docker Compose


## Membuat Dockerfile
- Sekarang kita akan buat contoh Dockerfile
- File main.go : 
[https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/env/main.go] (https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/env/main.go)
- File Dockerfile :
[https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/env/Dockerfile](https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/env/Dockerfile)



## Build
- Ketika kita ingin membuat Container dari Dockerfile, kita tidak menggunakan attribute image lagi di service nya
- Kita harus menggunakan attribute build, dimana terdapat attribute :
- context: berisi path ke file Dockerfile
- dockerfile: nama file Dockerfile, bisa diganti jika mau
- args: argument yang dibutuhkan ketika melakukan docker build
- [https://docs.docker.com/compose/compose-file/compose-file-v3/#build](https://docs.docker.com/compose/compose-file/compose-file-v3/#build)


## Image Name
- Secara default, Docker Compose akan membuat Image dengan nama random ketika melakukan build Dockerfile
- Jika kita ingin menentukan namanya, kita bisa tambahkan attribute image pada service, secara otomatis Docker Compose akan membuat image dengan nama sesuai dengan itu


## Build Dockerfile
- Ketika kita menggunakan perintah docker compose start, secara otomatis Docker Compose akan melakukan build terlebih dahulu jika Image nya belum terbuat
- Tapi jika kita hanya ingin melakukan build Image saja, tanpa membuat Container, kita juga bisa menggunakan perintah : docker compose build


## Menghapus Image
- Hasil Image dari Docker Compose tidak akan dihapus ketika melakukan perintah docker compose down
- Jadi untuk menghapusnya kita harus hapus manual menggunakan perintah docker image rm nama-image:tag


## Build Ulang
- Perlu diingat, ketika kita mengubah kode program, lalu kita coba stop dan start ulang container menggunakan Docker Compose, bukan berarti kode program terbaru akan berjalan
- Hal ini karena Image versi baru otomatis terbuat, sehingga jika kita kita ingin menggunakan Image versi baru, kita harus hapus dulu Container nya, lalu buat ulang dengan Image baru



contoh di file :
- [script.sh](script.sh)
- [build\docker-compose.yaml](build\docker-compose.yaml)

---


# Health Check
## Health Check
- Kita pernah bahas tentang Container Health Check di materi Docker Dockerfile
- Secara default Container yang dibuat, baik itu secara manual ataupun menggunakan Docker Compose, pasti akan selalu menggunakan Health Check yang dibuat di Dockerfile
- Namun, jika kita ingin mengubah Health Check tersebut, itu juga bisa kita lakukan
- Kita bisa ubah di file konfigurasi Docker Compose pada attribute healthcheck di services


## Health Check Attribute
- Health Check memiliki banyak attribute, seperti
- test: berisikan cara melakukan test health check
- interval: interval melakukan health check
- timeout: timeout melakukan health check
- retries: total retry ketika gagal
- start_period: waktu mulai melakukan health check
- Hampir mirip dengan ketika kita membuat Health Check di Dockerfile


## Dockerfile
- Gunakan file main.go : [https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/health/main.go](https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/health/main.go)
- Gunakan Dockerfile : [https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/health/Dockerfile](https://github.com/ProgrammerZamanNow/belajar-docker-dockerfile/blob/main/health/Dockerfile) dan hapus bagian HEALTHCHECK nya


## Disable Health Check
- Jika kita tidak mau ada health check, kita juga bisa menonaktifkan nya
- Secara otomatis health check bawaan dari Docker Image nya pun tidak akan diaktifkan
- Cukup di attribute healthcheck, tambahkan attribute disabled: true



contoh di file :
- [script.sh](script.sh)
- [health-check\docker-compose.yaml](health-check\docker-compose.yaml)

---


# Extend Service
## Masalah Banyak File Konfigurasi
- Saat membuat aplikasi menggunakan Docker, kadang kita ingin menjalankan aplikasi tersebut ke beberapa server
- Baik itu di local laptop, di server development, atau server production
- Kadang ada kalanya beberapa hal berbeda, misal konfigurasi misalnya
- Pada kasus ini, mau tidak mau kita harus membuat banyak file konfigurasi Docker Compose, misal untuk di local, di development dan di production



## Extend Service
- Docker Compose memiliki fitur bernama extend service, dimana kita bisa melakukan merge beberapa file konfigurasi sekaligus
- Dengan begitu, kita bisa membuat file konfigurasi umum, dan spesial untuk setiap jenis environment misalnya
- Saat menjalankan Docker Compose, kita bisa gunakan perintah -f namafile.yaml jika ingin menggunakan nama file yang bukan docker-compose.yaml



## Contoh Program
- Kode main.go : [https://gist.github.com/khannedy/b20b0ef60d2febafe2acda690fff4a57](https://gist.github.com/khannedy/b20b0ef60d2febafe2acda690fff4a57)
- Kode Dockerfile : [https://gist.github.com/khannedy/60d4a23b7f744d12d2d84c63952ae744](https://gist.github.com/khannedy/60d4a23b7f744d12d2d84c63952ae744)



contoh di file :
- [script.sh](script.sh)
- [extend\docker-compose.yaml](extend\docker-compose.yaml)

---