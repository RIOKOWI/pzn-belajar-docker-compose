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



# VOLUMES
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker compose create
{VOLUME SUDAH TERBUAT TAPI TIDAK ADA RESPONSE, KARNA VOLUME HARUS DIGUNAKAN OLEH CONTAINER}
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> 


PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker compose create
[+] create 5/5
 ✔ Volume mongo-data2      Created                                                             0.0s ✔ Volume mongo-data1      Created                                                             0.0s ✔ Network volumes_default Created                                                             0.4s
 ✔ Container mongo2        Created                                                             0.3s
 ✔ Container mongo1        Created                                                             0.2sPS 
{MEMBUAT VOLUME DULU LALU BUAT CONTAINER} 
{JIKA KITA COMPOSE DOWN YANG DIHAPUS HANYA CONTAINER SAJA}
C:\Users\owi\pzn-belajar-docker-compose\volumes> 

PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker volume ls
DRIVER    VOLUME NAME
local     3fa15a2a1ea6f662ded9dfd498c07eb1f5804f508c0f98586dbb60046913cc27
local     6e847682ab94a8ff2da85092ec6fdd979ee9793e7505d4d0833aa5871ddd444c
local     65db854ff04d13ef7f1c0e1a8b10db46a2804a3a23fb9f16f44d66dd5aebeac9
local     b50cebf0d09009b5447336ec89aecb246d2be3bba157a102b6d51a5f33d1fe8e
local     c843aaf2c7e2f35e1fc77e800a9eb4c74eeb3935effcc9c5a2b79974e8691951
local     cc21eef2346292bfb70d2fbe213f6f08449d1293c811c3aec748db42ab96a18c
local     d28e32eef62328547694e63c63ce9fb189ebb03148c28a273421b53b9950f17f
local     dae4752930f9c9e70dbe9f60bbe1b332974c05f4f23b2d7e85c10f681b51ea56
local     e9fab4a9bced7ca411bc1db7526af8c04b6c765b961dc1c01eacf25bebd1df37
local     e317a4c20866b8ddeeefecaa4556b2dda817d2b7af880ceb0ec9b02de1598ea8
local     mongo-data1 {VOLUME YANG DIBUAT MASIH ADA SETELAH DOCKER COMPOSE DOWN}
local     mongo-data2 {VOLUME YANG DIBUAT MASIH ADA SETELAH DOCKER COMPOSE DOWN}
local     stockflow_postgres_data
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> 


Users\owi\pzn-belajar-docker-compose\volumes> docker volume rm mongo-data1
mongo-data1
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker volume rm mongo-data2
mongo-data2
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker volume ls            
DRIVER    VOLUME NAME
local     3fa15a2a1ea6f662ded9dfd498c07eb1f5804f508c0f98586dbb60046913cc27
local     6e847682ab94a8ff2da85092ec6fdd979ee9793e7505d4d0833aa5871ddd444c
local     65db854ff04d13ef7f1c0e1a8b10db46a2804a3a23fb9f16f44d66dd5aebeac9
local     b50cebf0d09009b5447336ec89aecb246d2be3bba157a102b6d51a5f33d1fe8e
local     c843aaf2c7e2f35e1fc77e800a9eb4c74eeb3935effcc9c5a2b79974e8691951
local     cc21eef2346292bfb70d2fbe213f6f08449d1293c811c3aec748db42ab96a18c
local     d28e32eef62328547694e63c63ce9fb189ebb03148c28a273421b53b9950f17f
local     dae4752930f9c9e70dbe9f60bbe1b332974c05f4f23b2d7e85c10f681b51ea56
local     e9fab4a9bced7ca411bc1db7526af8c04b6c765b961dc1c01eacf25bebd1df37
local     e317a4c20866b8ddeeefecaa4556b2dda817d2b7af880ceb0ec9b02de1598ea8
local     stockflow_postgres_data
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> 
{KALO MAU HAPUS VOLUME MANUAL SAJA}

PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker volume prune
WARNING! This will remove anonymous local volumes not used by at least one container.
Are you sure you want to continue? [y/N] y
Deleted Volumes:
e317a4c20866b8ddeeefecaa4556b2dda817d2b7af880ceb0ec9b02de1598ea8
cc21eef2346292bfb70d2fbe213f6f08449d1293c811c3aec748db42ab96a18c
e9fab4a9bced7ca411bc1db7526af8c04b6c765b961dc1c01eacf25bebd1df37
dae4752930f9c9e70dbe9f60bbe1b332974c05f4f23b2d7e85c10f681b51ea56
c843aaf2c7e2f35e1fc77e800a9eb4c74eeb3935effcc9c5a2b79974e8691951
d28e32eef62328547694e63c63ce9fb189ebb03148c28a273421b53b9950f17f
b50cebf0d09009b5447336ec89aecb246d2be3bba157a102b6d51a5f33d1fe8e
65db854ff04d13ef7f1c0e1a8b10db46a2804a3a23fb9f16f44d66dd5aebeac9

Total reclaimed space: 48.54MB
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> docker volume ls            
DRIVER    VOLUME NAME
local     3fa15a2a1ea6f662ded9dfd498c07eb1f5804f508c0f98586dbb60046913cc27
local     6e847682ab94a8ff2da85092ec6fdd979ee9793e7505d4d0833aa5871ddd444c
local     stockflow_postgres_data
PS C:\Users\owi\pzn-belajar-docker-compose\volumes> 
{ATAU HAPUS SEMUA VOLUME PAKAI PRUNE}


# EXAMPLE

PS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose create    
[+] create 3/3
 ✔ Network container_default Created {OTOMATIS NETWORK TERBUAT}                        0.1s ✔                   Container nginx-example2  Created  {DAN CONTAINER CONTAINER OTOMATIS NGE LINK KE NETWORK YANG SUDAH DI BUATA} 0.2s
 ✔ Container nginx-example   Created  {INI JUGA NGE LINK KE NETWORK YANG SUDAH DI BUATA} 0.2sPS C:\Users\owi\pzn-belajar-docker-compose\container> docker compose start     
[+] start 2/2
 ✔ Container nginx-example2 Started                                                            0.4s
 ✔ Container nginx-example  Started                                                            0.9sPS 
PS C:\Users\owi\pzn-belajar-docker-compose\container> docker container inspect nginx-example
[
    {
        "Id": "fc296346ddfcd20b81ee73416b905a10f71de0b39049703cea4375a5481a3c7e",
        "Created": "2026-12-11T18:54:39.990488452Z",
        "Path": "/docker-entrypoint.sh",
        "Args": [
            "nginx",
            "-g",
            "daemon off;"
        ],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 601,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2026-12-11T18:54:47.478116543Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:f603a61590af41c726dca7900c169a4c4768f834e540170da73e295f6726ba9b",
        "ResolvConfPath": "/var/lib/docker/containers/fc296346ddfcd20b81ee73416b905a10f71de0b39049703cea4375a5481a3c7e/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/fc296346ddfcd20b81ee73416b905a10f71de0b39049703cea4375a5481a3c7e/hostname",
        "HostsPath": "/var/lib/docker/containers/fc296346ddfcd20b81ee73416b905a10f71de0b39049703cea4375a5481a3c7e/hosts",
        "LogPath": "",
        "Name": "/nginx-example",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "local",
                "Config": {}
            },
            "NetworkMode": "container_default",
            "PortBindings": {},
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "ConsoleSize": [
                0,
                0
            ],
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "private",
            "Dns": null,
            "DnsOptions": null,
            "DnsSearch": null,
            "ExtraHosts": [],
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": null,
            "BlkioDeviceReadBps": null,
            "BlkioDeviceWriteBps": null,
            "BlkioDeviceReadIOps": null,
            "BlkioDeviceWriteIOps": null,
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": null,
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": null,
            "PidsLimit": null,
            "Ulimits": null,
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/acpi",
                "/proc/asound",
                "/proc/interrupts",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/sys/devices/virtual/powercap",
                "/sys/firmware"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "ID": "fc296346ddfcd20b81ee73416b905a10f71de0b39049703cea4375a5481a3c7e",
                "LowerDir": "/var/lib/docker/overlay2/7debeebfa8d2e6213f648c62c0e266ca66dd376c66f2a1205b4c8a2175a0cbfb-init/diff:/var/lib/docker/overlay2/c06c9e876329961fb7066030436593e6b530414a1c45f4ac9805c06d395eab22/diff:/var/lib/docker/overlay2/46c6a4c7df25f9aae510967a661f8f2b87a105552d23495d17ed1a14bf981a82/diff:/var/lib/docker/overlay2/a78758b019c9658c1a76adca45c0c729f4ba51264eb1bfae393c55d840e85cfe/diff:/var/lib/docker/overlay2/4dc77001ab46449ba39003a14cc01c20d9c06e8d4b461036d5fd5e9a4d74a1c4/diff:/var/lib/docker/overlay2/75442e040cff7b667489d8bcd7412b595f5b2428fefbb3bb48f1551cc48e8cb5/diff:/var/lib/docker/overlay2/4f96be54b196846371bf2ff3b7ae1ac408d3d8ed340aeca3286ebae5da598db9/diff:/var/lib/docker/overlay2/e3ff4b986bc565985f2363239c4992e94f28456426305c25db7d3599108352c5/diff",
                "MergedDir": "/var/lib/docker/overlay2/7debeebfa8d2e6213f648c62c0e266ca66dd376c66f2a1205b4c8a2175a0cbfb/merged",
                "UpperDir": "/var/lib/docker/overlay2/7debeebfa8d2e6213f648c62c0e266ca66dd376c66f2a1205b4c8a2175a0cbfb/diff",
                "WorkDir": "/var/lib/docker/overlay2/7debeebfa8d2e6213f648c62c0e266ca66dd376c66f2a1205b4c8a2175a0cbfb/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "fc296346ddfc",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": true,
            "AttachStderr": true,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "NGINX_VERSION=1.31.10",
                "NJS_VERSION=1.0.2",
                "NJS_RELEASE=1~trixie",
                "ACME_VERSION=0.4.2",
                "PKG_RELEASE=1~trixie",
                "DYNPKG_RELEASE=1~trixie"
            ],
            "Cmd": [
                "nginx",
                "-g",
                "daemon off;"
            ],
            "Image": "nginx:latest",
            "Volumes": null,
            "WorkingDir": "",
            "Entrypoint": [
                "/docker-entrypoint.sh"
            ],
            "Labels": {
                "com.docker.compose.config-hash": "034d0cee2d4d92cef09a419d725e37646e6bddf1b52926c65515f36cab62e84f",
                "com.docker.compose.container-number": "1",
                "com.docker.compose.depends_on": "",
                "com.docker.compose.image": "sha256:f603a61590af41c726dca7900c169a4c4768f834e540170da73e295f6726ba9b",
                "com.docker.compose.oneoff": "False",
                "com.docker.compose.project": "container",
                "com.docker.compose.project.config_files": "C:\\Users\\owi\\pzn-belajar-docker-compose\\container\\docker-compose.yaml",
                "com.docker.compose.project.working_dir": "C:\\Users\\owi\\pzn-belajar-docker-compose\\container",
                "com.docker.compose.service": "nginx-example",
                "com.docker.compose.version": "5.8.1",
                "maintainer": "NGINX Docker Maintainers \u003cdocker-maint@nginx.com\u003e"
            },
            "StopSignal": "SIGQUIT"
        },
        "NetworkSettings": {
            "SandboxID": "883eef52c8fa640a08323032ae6c5639312244751927478bfe02694a4ac08578",
            "SandboxKey": "/var/run/docker/netns/883eef52c8fa",
            "Ports": {
                "80/tcp": null
            },
            "Networks": { # INI NETWORK YANG DIBUAT OTOMATIS 
                "container_default": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": [
                        "nginx-example",
                        "nginx-example"
                    ],
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "34dd18410613cf07add8701075a5b92275b96c654696dc78a4bb29cf9208cc36",
                    "EndpointID": "bc5c10439535d23b8bd6ff3e3fac528e36a0c47f590a6b3ddef14b4ac47c83f8",
                    "Gateway": "172.21.0.1",
                    "IPAddress": "172.21.0.3",
                    "MacAddress": "76:06:2c:af:71:ae",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": [
                        "nginx-example",
                        "fc296346ddfc"
                    ]
                }
            }
        }
    }
]


# create Network
PS C:\Users\owi\pzn-belajar-docker-compose\container> cd ../networks
PS C:\Users\owi\pzn-belajar-docker-compose\networks> docker compose create
{JADI KALO MEMBUAT NETWORK TANPA CONTAINER NETWORK DIBUAT TETAPI TIDAK ADA RESPONSE KARNA TIDAK ADA CONTAINER YANG MENGGUNAKANNYA}

PS C:\Users\owi\pzn-belajar-docker-compose\networks> docker compose create                 
[+] create 2/2
 ✔ Network network_example Created {NETWORK YANG KITA SET UNTUK DIBUAT}                         0.1s
 ✔ Container mongo-example Created                                                             0.1sPSC:\Users\owi\pzn-belajar-docker-compose\networks> docker container inspect mongo-example

"NetworkSettings": {
            "SandboxID": "",
            "SandboxKey": "",
            "Ports": {},
            "Networks": {
                "network_example": { # CONTAINER OTOMATIS MENGGUNAKAN NETWORK YANG KITA BUAT
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": [
                        "mongo-example",
                        "mongo-example"
                    ],
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "",
                    "EndpointID": "",
                    "Gateway": "",
                    "IPAddress": "",
                    "MacAddress": "",
                    "IPPrefixLen": 0,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]

PS C:\Users\owi\pzn-belajar-docker-compose\networks> docker compose down
[+] down 2/2
 ✔ Container mongo-example Removed                                                             0.0s
 ✔ Network network_example Removed  
 {KALO DI HAPUS NETWORK JUGA AKAN TERHAPUS}


# DEPENDS ON

PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose create
[+] create 3/3
 ✔ Network network_example Created                                                             0.1s ✔ Container mongo         Created                                                             0.2s
 ✔ Container mongo-express Created                                                             0.2sPS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose start 
[+] start 2/2
 ✔ Container mongo         Started                                                             0.7s
 ✔ Container mongo-express Started                                                             1.1sPS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose start 
PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose logs --tail=100 mongo-express
mongo-express  | Waiting for mongo:27017...
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:29 UTC 2026 retrying to connect to mongo:27017 (2/10)
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:30 UTC 2026 retrying to connect to mongo:27017 (3/10)
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:31 UTC 2026 retrying to connect to mongo:27017 (4/10)
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:32 UTC 2026 retrying to connect to mongo:27017 (5/10)
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:33 UTC 2026 retrying to connect to mongo:27017 (6/10)
mongo-express  | /docker-entrypoint.sh: connect: Connection refused
mongo-express  | /docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
mongo-express  | Fri Dec 11 19:44:34 UTC 2026 retrying to connect to mongo:27017 (7/10)
mongo-express  | No custom config.js found, loading config.default.js
mongo-express  | Welcome to mongo-express 1.0.2
mongo-express  | ------------------------
mongo-express  | 
mongo-express  | 
mongo-express  | Mongo Express server listening at http://0.0.0.0:8081
mongo-express  | Server is open to allow connections from anyone (0.0.0.0)
mongo-express  | basicAuth credentials are "admin:pass", it is recommended you change this in your config.js!
PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> 
{1. CONTAINER DAN NETWORK DIBUAT}
{2. RUN CONTAINER PERTAMA JIKA SUKSES BARU RUN CONTAINER KEDUA}
{2. cek logs & localhost:8081 masukin credential admin:pass}



# RESTART

PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose create 
[+] create 3/3
 ✔ Network network_example Created                                                             0.2s ✔ Container mongo         Created                                                             0.3s
 ✔ Container mongo-express Created                                                             0.4sPS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose start 
[+] start 2/2
 ✔ Container mongo         Started                                                             1.2s
 ✔ Container mongo-express Started                                                             1.0sPS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker compose ps   
NAME            IMAGE                  COMMAND                  SERVICE         CREATED          STATUS         PORTS
mongo           mongo:latest           "docker-entrypoint.s…"   mongo           12 seconds ago   Up 5 seconds   0.0.0.0:27017->27017/tcp, [::]:27017->27017/tcp
mongo-express   mongo-express:latest   "/sbin/tini -- /dock…"   mongo-express   12 seconds ago   Up 4 seconds   0.0.0.0:8081->8081/tcp, [::]:8081->8081/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> docker container logs mongo-express
Waiting for mongo:27017...
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:20 UTC 2026 retrying to connect to mongo:27017 (2/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:21 UTC 2026 retrying to connect to mongo:27017 (3/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:22 UTC 2026 retrying to connect to mongo:27017 (4/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:23 UTC 2026 retrying to connect to mongo:27017 (5/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:24 UTC 2026 retrying to connect to mongo:27017 (6/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:25 UTC 2026 retrying to connect to mongo:27017 (7/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:26 UTC 2026 retrying to connect to mongo:27017 (8/10)
/docker-entrypoint.sh: connect: Connection refused
/docker-entrypoint.sh: line 15: /dev/tcp/mongo/27017: Connection refused
Fri Dec 11 20:06:27 UTC 2026 retrying to connect to mongo:27017 (9/10)
No custom config.js found, loading config.default.js
Welcome to mongo-express 1.0.2
------------------------


Mongo Express server listening at http://0.0.0.0:8081
Server is open to allow connections from anyone (0.0.0.0)
basicAuth credentials are "admin:pass", it is recommended you change this in your config.js!
PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> 

{LIHAT LOGS NYA MENUNJUKAN DI RETRY SEBANYAK 10++ KALI LALU SUKSES MUNCUL Welcome to mongo-express 1.0.2}


PS C:\Users\owi\pzn-belajar-docker-compose> docker events --filter 'container=mongo-express'
2026-12-12T03:10:53.007412694+07:00 container create 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, image=mongo-express:latest, name=mongo-express)
2026-12-12T03:11:04.189585412+07:00 container start 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, image=mongo-express:latest, name=mongo-express)
2026-12-12T03:13:17.089078361+07:00 container kill 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, image=mongo-express:latest, name=mongo-express, signal=15)
2026-12-12T03:13:17.354649559+07:00 container stop 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, image=mongo-express:latest, name=mongo-express)
2026-12-12T03:13:17.379148159+07:00 container die 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, execDuration=133, exitCode=143, image=mongo-express:latest, name=mongo-express)
2026-12-12T03:13:17.448936358+07:00 container destroy 315e39c4e63f4774bd6b2abb85bbf498d73761706f2ff03eb98e38c697a704a4 (com.docker.compose.config-hash=17db103dec09ad101fb6ded882c52f22ed81c06a827dfa6d12bbf78959b2875b, com.docker.compose.container-number=1, com.docker.compose.depends_on=mongo:service_started:false, com.docker.compose.image=sha256:870141b735e7d896bde590765c341cdc64fb6d3284b5f6a81f70ec936e4d0b83, com.docker.compose.oneoff=False, com.docker.compose.project=depends-on, com.docker.compose.project.config_files=C:\Users\owi\pzn-belajar-docker-compose\depends-on\docker-compose.yaml, com.docker.compose.project.working_dir=C:\Users\owi\pzn-belajar-docker-compose\depends-on, com.docker.compose.service=mongo-express, com.docker.compose.version=5.8.1, desktop.docker.io/ports.scheme=v2, desktop.docker.io/ports/8081/tcp=:8081, image=mongo-express:latest, name=mongo-express)


{PANTAU EVENT/LOGS CONTAINER REAL TIME}


# RESOURCE LIMIT
PS C:\Users\owi\pzn-belajar-docker-compose\depends-on> cd ../resource-limit
PS C:\Users\owi\pzn-belajar-docker-compose\resource-limit> docker compose create
[+] create 2/2
 ✔ Network resource-limit_default Created                                                      0.1s
 ✔ Container nginx-ex             Created                                                      0.1sPS C:\Users\owi\pzn-belajar-docker-compose\resource-limit> docker compose stats nginx-ex
CONTAINER ID   NAME       CPU %     MEM USAGE / LIMIT   MEM %     NET I/O        BLOCK I/O         PIDS
d87bc80b0316   nginx-ex   0.00%     9.629MiB / 100MiB   9.63%     1.7kB / 126B   17.6MB / 8.19kB 

{KELUAR SPEK RESOURCE LIMITATION YANG KITA SET DI COMPOSE}


# DOCKERFILE

PS C:\Users\owi\pzn-belajar-docker-compose> cd build   
PS C:\Users\owi\pzn-belajar-docker-compose\build> docker compose build
[+] Building 5.2s (11/11) FINISHED                                                                 
 => [internal] load local bake definitions                                                    0.0s
 => => reading from stdin 548B                                                                0.0s
 => [internal] load build definition from Dockerfile                                          0.2s
 => => transferring dockerfile: 356B                                                          0.0s
 => [internal] load metadata for docker.io/library/golang:1.18-alpine                         3.3s
 => [auth] library/golang:pull token for registry-1.docker.io                                 0.0s
 => [internal] load .dockerignore                                                             0.1s
 => => transferring context: 2B                                                               0.0s
 => [1/3] FROM docker.io/library/golang:1.18-alpine@sha256:77f25981bd57e60a510165f3be89c901a  0.0s
 => [internal] load build context                                                             0.1s
 => => transferring context: 496B                                                             0.0s
 => CACHED [2/3] RUN mkdir app                                                                0.0s
 => [3/3] COPY main.go app                                                                    0.1s
 => exporting to image                                                                        0.2s
 => => exporting layers                                                                       0.1s
 => => writing image sha256:bdf36cb485a2aa3aa0be82f710c3f10e71e6a36fae50f933f32a3224be674e40  0.0s
 => => naming to docker.io/library/golang:1.0.0                                               0.0s
 => resolving provenance for metadata file                                                    0.1s
[+] build 1/1
 ✔ Image golang:1.0.0 Built                                                                    5.5sPS C:\Users\owi\pzn-belajar-docker-compose\build> 
 PS C:\Users\owi\pzn-belajar-docker-compose\build> docker image ls
                                                                               i Info →   U  In UseIMAGE                       ID             DISK USAGE   CONTENT SIZE   EXTRA
alpine:3                    444018b91268       8.46MB             0B        
golang:1.0.0                bdf36cb485a2        330MB             0B        {IMAGE YANG KITA BUILD}
mongo-express:latest        870141b735e7        182MB             0B        
mongo:latest                4647a757c6c2       1.15GB             0B        
nginx:latest                f603a61590af        163MB             0B        
postgres:17                 41d7a92bda0e        471MB             0B    U   
redis:latest                0b4b83cd8025        140MB             0B    U   
stockflow-backend:latest    b7f0179d3d13       38.4MB             0B    U   
stockflow-frontend:latest   00404b693b00       69.4MB             0B    U   
PS C:\Users\owi\pzn-belajar-docker-compose\build> docker compose create 
[+] create 2/2
 ✔ Network build_default Created                                                               0.1s
 ✔ Container app         Created                                                               0.1sPS C:\Users\owi\pzn-belajar-docker-compose\build> docker compose start
[+] start 1/1
 ✔ Container app Started                                                                       1.2sPS PS C:\Users\owi\pzn-belajar-docker-compose\build> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED              STATUS          PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       About a minute ago   Up 57 seconds   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\build> 


PS C:\Users\owi\pzn-belajar-docker-compose\build> docker compose down
[+] down 2/2
 ✔ Container app         Removed                                                               0.7s
 ✔ Network build_default Removed                                                               0.3sPS C:\Users\owi\pzn-belajar-docker-compose\build> docker image rm bdf36cb
Untagged: golang:1.0.0
Deleted: sha256:bdf36cb485a2aa3aa0be82f710c3f10e71e6a36fae50f933f32a3224be674e40


# HEALTH CHECK

PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose build    
 => [internal] load local bake definitions                                                    0.0s
 => => reading from stdin 569B                                                                0.0s
 => [internal] load build definition from Dockerfile                                          0.0s
 => => transferring dockerfile: 297B                                                          0.0s
 => [internal] load .dockerignore                                                             0.0s
 => => transferring context: 2B                                                               0.0s
 => [1/4] FROM docker.io/library/golang:1.18-alpine@sha256:77f25981bd57e60a510165f3be89c901a  0.0s
 => [internal] load build context                                                             0.0s
 => CACHED [2/4] RUN apk --no-cache add curl                                                  0.0s
 => CACHED [3/4] RUN mkdir app                                                                0.0s
 => CACHED [4/4] COPY main.go app                                                             0.0s
 => exporting to image                                                                        0.1s
 => => writing image sha256:0eda10fc74c9ef213f87d01fa118de51275ff47ac5fcf08785177b67bb50cea7  0.0s
 => => naming to docker.io/library/golang:1.0.0                                               0.0s
 => resolving provenance for metadata file                                                    0.0s
[+] build 1/1
 ✔ Image golang:1.0.0 Built                                                                    2.8sPS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose start    
service "app" has no container to start

What's next:
    Debug this Compose error with Gordon → docker ai "help me fix this compose error"
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose create 
[+] create 2/2
 ✔ Network health-check_default Created                                                        0.1s
 ✔ Container app                Created                                                        0.2sPS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose start 
[+] start 1/1
 ✔ Container app Started                                                                       0.3sPS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED         STATUS                            PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       7 seconds ago   Up 3 seconds (health: starting)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED          STATUS                            PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       11 seconds ago   Up 7 seconds (health: starting)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED          STATUS                    PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       13 seconds ago   Up 10 seconds (healthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED          STATUS                    PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       22 seconds ago   Up 18 seconds (healthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
      PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       55 seconds ago   Up 45 seconds (unhealthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> docker compose ps
NAME      IMAGE          COMMAND                  SERVICE   CREATED          STATUS                      PORTS
app       golang:1.0.0   "/bin/sh -c 'go run …"   app       59 seconds ago   Up 49 seconds (unhealthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp
PS C:\Users\owi\pzn-belajar-docker-compose\health-check> 


# EXTEND SERVICE
PS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose build
[+] Building 8.1s (11/11) FINISHED                                                                 
 => [internal] load local bake definitions                                                    0.0s
 => => reading from stdin 551B                                                                0.0s
 => [internal] load build definition from Dockerfile                                          0.1s
 => [internal] load metadata for docker.io/library/golang:1.18-alpine                         6.2s
 => [auth] library/golang:pull token for registry-1.docker.io                                 0.0s
 => [internal] load .dockerignore                                                             0.1s
 => => transferring context: 2B                                                               0.0s
 => CACHED [1/3] FROM docker.io/library/golang:1.18-alpine@sha256:77f25981bd57e60a510165f3be  0.0s
 => [internal] load build context                                                             0.1s
 => => transferring context: 486B                                                             0.0s
 => [2/3] RUN mkdir app                                                                       0.7s
 => [3/3] COPY main.go app                                                                    0.1s
 => exporting to image                                                                        0.1s
 => => exporting layers                                                                       0.1s
 => => writing image sha256:70555b0da602002b5ccfc6d3a25daefc931517e516467a3b93edfdae80d802fc  0.0s
 => => naming to docker.io/library/golang:1.0.0                                               0.0s
 => resolving provenance for metadata file                                                    0.0s
[+] build 1/1
 ✔ Image golang:1.0.0 Built                                                                    8.4sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose create
[+] create 2/2
 ✔ Network extend_default Created                                                              0.1s
 ✔ Container app          Created                                                              0.1sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose start 
[+] start 1/1
 ✔ Container app Started      

 {ITU UNTUK LOCAL DEVELOPMENT}




 PS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose -f production.yaml create
[+] create 1/1
 ! Image golang:1.0.0 manifest for golang:1.0.0 not found: manifest unknown: manifest unknown  2.4s[+] Building 4.3s (10/10) FINISHED                                                                 
 => [internal] load local bake definitions                                                    0.0s
 => => reading from stdin 551B                                                                0.0s
 => [internal] load build definition from Dockerfile                                          0.0s
 => [internal] load metadata for docker.io/library/golang:1.18-alpine                         3.0s
 => [internal] load .dockerignore                                                             0.1s
 => [1/3] FROM docker.io/library/golang:1.18-alpine@sha256:77f25981bd57e60a510165f3be89c901a  0.0s
 => [internal] load build context                                                             0.0s
 => CACHED [2/3] RUN mkdir app                                                                0.0s
 => CACHED [3/3] COPY main.go app                                                             0.0s
 => exporting to image                                                                        0.0s
 => => exporting layers                                                                       0.0s
 => => writing image sha256:70555b0da602002b5ccfc6d3a25daefc931517e516467a3b93edfdae80d802fc  0.0s
 => => naming to docker.io/library/golang:1.0.0                                               0.0s
 => resolving provenance for metadata file                                                    0.0s
[+] create 3/3
 ✔ Image golang:1.0.0     Built                                                                7.1s ✔ Network extend_default Created                                                              0.2s
 ✔ Container app          Created                                                              0.2s
[+] start 1/1
 ✔ Container app Started  


 {UNTUK MODE PRODUCTION}



 PS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose down
[+] down 2/2
 ✔ Container app          Removed                                                              0.4s
 ✔ Network extend_default Removed                                                              0.2sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose down
PS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose -f dev.yaml create
[+] create 2/2
 ✔ Network extend_default Created                                                              0.1s
 ✔ Container app          Created                                                              0.5sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose start
[+] start 1/1
 ✔ Container app Started                                                                       0.4sPS C:\Users\owi\pzn-belajar-docker-compose\extend> 


 {ITU UNTUK MODE DEVELOPMENT}



 PS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose -f docker-compose.yaml -f dev.yaml create
[+] create 2/2
 ✔ Network extend_default Created                                                              0.1s
 ✔ Container app          Created                                                              0.1sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose -f docker-compose.yaml -f dev.yaml start 
[+] start 1/1
 ✔ Container app Started                                                                       0.4sPS C:\Users\owi\pzn-belajar-docker-compose\extend> docker compose -f docker-compose.yaml -f dev.yaml down 
[+] down 2/2
 ✔ Container app          Removed                                                              0.4s
 ✔ Network extend_default Removed                                                              0.3sPS C:\Users\owi\pzn-belajar-docker-compose\extend> 

 {BEST PRACTICE EXTEND SERVICE}