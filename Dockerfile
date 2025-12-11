FROM golang:1.16-alpine
MAINTAINER Vikas Sharma
WORKDIR /app

COPY go.mod ./ 
RUN go mod download

COPY *.go ./

RUN go build -o /RestAPI-SellerApp

EXPOSE 8081

CMD [ "/RestAPI-SellerApp" ]
