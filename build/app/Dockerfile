
# pull image golang
FROM golang:1.18-alpine

# set default value port
ENV APP_PORT=8080

# buat folder app
RUN mkdir app 
# copy file.go ke folder app
COPY main.go app

# expose port dengan value dari env
EXPOSE ${APP_PORT} 

# jalankan go run file.go pada saat container start
CMD go run app/main.go