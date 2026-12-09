# CARA BUAT CONTAINER DI DOCKER COMPOSE

PS C:\Users\owi\pzn-belajar-docker-compose> cd container 
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose create
[+] create 10/10
 ✔ Image nginx:latest        Pulled                                                                                  109.5s ✔ Network container_default Created                                                                                   0.3s
 ✔ Container nginx-example   Created  
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose create
[+] create 1/1
 ✔ Container nginx-example2 {CONTAINER KEDUA TERBUAT TETAPI CONTAINER 1 TIDAK DI BUAT ULANG}Created                                                                                    0.1sPS 
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker container ls -a
CONTAINER ID   IMAGE                COMMAND                  CREATED         STATUS                    PORTS     NAMES
0c4896425b08   nginx:latest         "/docker-entrypoint.…"   2 minutes ago   Created                             nginx-example2
65f29e6b3ddb   nginx:latest         "/docker-entrypoint.…"   3 minutes ago   Created                             nginx-example


# CARA MENJALANKAN CONTAINER DI COMPOSE

PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose start  
[+] start 2/2
 ✔ Container nginx-example2 Started                                                             2.0s
 ✔ Container nginx-example  Started                                                            2.7sPS 
   {DUA DUANYA DI JALANKAN SECARA PARALLEL}
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker ps -a    
CONTAINER ID   IMAGE                COMMAND                  CREATED         STATUS                    PORTS     NAMES
0c4896425b08   nginx:latest         "/docker-entrypoint.…"   8 minutes ago   Up About a minute         80/tcp    nginx-example2
65f29e6b3ddb   nginx:latest         "/docker-entrypoint.…"   8 minutes ago   Up About a minute         80/tcp    nginx-example


# MELIHAT CONTAINER
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose ps
NAME             IMAGE          COMMAND                  SERVICE          CREATED          STATUS         PORTS
nginx-example    nginx:latest   "/docker-entrypoint.…"   nginx-example    16 minutes ago   Up 8 minutes   80/tcp
nginx-example2   nginx:latest   "/docker-entrypoint.…"   nginx-example2   15 minutes ago   Up 8 minutes   80/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\container> 


# STOP CONTAINER 
PS C:\Users\owi\pzn-belajar-docker-compose\container> 
                                                      docker compose stop
[+] stop 2/2
 ✔ Container nginx-example  Stopped                                                            0.4s
 ✔ Container nginx-example2 Stopped      
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose ps  
NAME      IMAGE     COMMAND   SERVICE   CREATED   STATUS    PORTS

