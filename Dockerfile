FROM golang:1.27.3-alpine 
#using go with alpine linux

WORKDIR /app
#set the working directory INSIDE the future container

COPY go.mod ./
#copying gomod file
RUN go mod download
#downoading dependencies
COPY . .
#copying the rest

RUN go build -o server .
#compiling the app when starting container

CMD ["./server"]
#start server

EXPOSE 8080
#document the app port
 
#all of the below adding metadata
LABEL project="ascii-art-web"
LABEL version="1.0"
LABEL description="ASCII Art Web application"

# docker build -t ascii-art-web . (create img from my dockerfile)
# docker run -d -p 8080:8080 --name ascii-art-container ascii-art-web

# docker start ascii-art-container (to start) - building a Docker image from my Dockerfile

# docker images (show the image)
# docker run -d -p 8080:8080 --name ascii-art-container ascii-art-web
# (command above) creating a container from my image and connecting port 8080 so I can access my web server
# docker ps (to whatch the list)
# then open the page ggl (web server runs inside doc container)
# docker image inspect ascii-art-web 
# (above) shows metadata tht i added with LABEL

# docker stop ascii-art-container (to stop)

# docker ps -a (to chech it stoped)

# docker rm ascii-art-container (to remove )
# docker system prune ( to demonstrate cleanup)