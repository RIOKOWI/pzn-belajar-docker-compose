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
