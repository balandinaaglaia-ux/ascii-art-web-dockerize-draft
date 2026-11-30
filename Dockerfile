FROM golang:1.27.3-alpine 
#using go with alpine linux

WORKDIR /app
#set the working directory

COPY go.mod ./
#copying gomod file
RUN go mod download
#downoading dependencies
COPY . .
#copying the rest

RUN go build -o server .
#compiling the app

CMD ["./server"]
#start server

EXPOSE 8080
#document the app port
 
#all of the below adding metadata
LABEL project="ascii-art-web"
LABEL version="1.0"
LABEL description="ASCII Art Web application"

# docker start ascii-art-container (to start)
# docker stop ascii-art-container (to stop)

# docker ps (to whatch the list)
# docker ps -a (to chech it stoped)