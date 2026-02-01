FROM golang:1.21-alpine AS builder

LABEL maintainer="Sofinco <levouinse@github.com>"
LABEL description="Sofinco-DHEater HTTP Flood"
LABEL repository="https://github.com/levouinse/sofinco-dheater"

WORKDIR /app

COPY httpflood.go go.mod ./

RUN go build -ldflags="-s -w" -o httpflood httpflood.go

FROM alpine:latest

RUN apk --no-cache add ca-certificates

WORKDIR /root/

COPY --from=builder /app/httpflood .
COPY header.txt.example .

USER nobody

ENTRYPOINT ["./httpflood"]

