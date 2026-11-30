FROM alpine:latest

RUN apk add --no-cache ca-certificates unzip curl

WORKDIR /pb

RUN curl -L https://github.com/pocketbase/pocketbase/releases/download/v0.23.4/pocketbase_0.23.4_linux_amd64.zip -o pb.zip && unzip pb.zip && rm pb.zip && chmod +x pb

EXPOSE 8080

VOLUME ["/pb/pb_data"]

CMD ["./pb", "serve", "--http=0.0.0.0:8080", "--dir=/pb/pb_data", "--publicDir=/pb/pb_public"]
