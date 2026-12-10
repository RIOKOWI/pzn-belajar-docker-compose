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


# HAPUS CONTAINER
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose down   
[+] down 3/3
 ✔ Container nginx-example   Removed                                                           0.1s ✔ Container nginx-example2  Removed                                                           0.0s
 ✔ Network container_default Removed {VOLUME DAN NETWORK IKUT            TERHAPUS}                                                        0.3sPS C:\Users\owi\pzn-belajar-docker-compose\container> docker container ps -a
CONTAINER ID   IMAGE                COMMAND                  CREATED        STATUS                    PORTS     NAMES
11ba48bc1ea4   stockflow-frontend   "/docker-entrypoint.…"   2 weeks ago    Exited (0) 2 days ago               stockflow-frontend
f80f0a65d932   stockflow-backend    "/bin/sh -c '/bin/mi…"   2 weeks ago    Exited (0) 2 days ago               stockflow-backend
80b5e1344787   postgres:17          "docker-entrypoint.s…"   2 weeks ago    Exited (0) 2 days ago               stockflow-postgres
75d195e16ed8   redis                "docker-entrypoint.s…"   6 months ago   Exited (0) 6 months ago             determined_mcnulty
38ca20289d19   redis                "docker-entrypoint.s…"   6 months ago   Exited (0) 2 days ago               redis
PS C:\Users\owi\pzn-belajar-docker-compose\container> 


# PROJECT NAME
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose create
[+] create 3/3
 ✔ Network container_default Created                                                           0.2s
 ✔ Container nginx-example2  Created                                                           0.5s
 ✔ Container nginx-example   Created                                                           0.5sPS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose start
[+] start 2/2
 ✔ Container nginx-example2 Started                                                            0.5s
 ✔ Container nginx-example  Started                                                            0.9sPS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose ls
NAME                STATUS              CONFIG FILES
container           running(2)          C:\Users\owi\pzn-belajar-docker-compose\container\docker-compose.yaml {INI NAMA PROEJCT NAME NYA}
PS C:\Users\owi\pzn-belajar-docker-compose\container> 



# SERVICES

PS C:\Users\owi\pzn-belajar-docker-compose> cd services        
PS C:\Users\owi\pzn-belajar-docker-compose\services> docker compose create
[+] create 5/5
 ✔ Image alpine:3           Pulled                                                             2.9s ✔ Network services_default Created                                                            0.1s
 ✔ Container nginx-example  Created                                                            0.1s
 ✔ Container alpine-example Created                                                            0.1sPS C:\Users\owi\pzn-belajar-docker-compose\services> docker compose start 
[+] start 2/2
 ✔ Container nginx-example  Started                                                            0.4s
 ✔ Container alpine-example Started                                                            1.0sPS C:\Users\owi\pzn-belajar-docker-compose\services> 



# PORTS

PS C:\Users\owi\pzn-belajar-docker-compose\ports> docker compose create
[+] create 3/3
 ✔ Network ports_default Created                                                               0.1s
 ✔ Container nginx-port2 Created                                                               0.4s
 ✔ Container nginx-port1 Created                                                               0.4sPS 
PS C:\Users\owi\pzn-belajar-docker-compose\ports> docker compose start 
[+] start 2/2
 ✔ Container nginx-port2 Started                                                               0.4s
 ✔ Container nginx-port1 Started                                                               0.7sPS 
C:\Users\owi\pzn-belajar-docker-compose\ports> docker compose ps    
NAME          IMAGE          COMMAND                  SERVICE       CREATED          STATUS         PORTS
nginx-port1   nginx:latest   "/docker-entrypoint.…"   nginx-port1   12 seconds ago   Up 2 seconds   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp
nginx-port2   nginx:latest   "/docker-entrypoint.…"   nginx-port2   12 seconds ago   Up 3 seconds   0.0.0.0:8081->80/tcp, [::]:8081->80/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\ports> 


# ENVIRONMENT
PS C:\Users\owi\pzn-belajar-docker-compose> cd env
PS C:\Users\owi\pzn-belajar-docker-compose\env> docker compose start
[+] start 1/1
 ✔ Container mongo-example Started                                                             1.0sPS 
{SETELAH ITU SILAHKAN TEST CONNECTION DI MONGO DB CLIENT DAN MASUKKAN CREDENTIAL YANG SUDAH DI SET DI ENVIRONMENT} 
C:\Users\owi\pzn-belajar-docker-compose\env> 


# BIND MOUNT

PS C:\Users\owi\pzn-belajar-docker-compose\bind-mount> docker compose create
[+] create 3/3
 ✔ Network bind-mount_default Created                                                          0.1s
 ✔ Container mongo2           Created                                                          0.2s
 ✔ Container mongo1           Created                                                          0.2sPS C:\Users\owi\pzn-belajar-docker-compose\bind-mount> docker compose start 
[+] start 2/2
 ✔ Container mongo2 Started                                                                    0.5s
 ✔ Container mongo1 Started                                                                    1.1sPS C:\Users\owi\pzn-belajar-docker-compose\bind-mount> 

{CEK DI FOLDER bind-mount\data-mongo1 & bind-mount\data-mongo2}