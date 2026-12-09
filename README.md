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
- Dengan menggunakan Docker Compose, kita bisa menggunakan fiile YAML untuk melakukan konfigurasi Docker Container nya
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

