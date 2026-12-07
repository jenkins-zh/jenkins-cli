FROM golang:1.26 AS builder

WORKDIR /work
COPY . .
RUN CGO_ENABLED=0 go build -v -a -o jcli .

FROM alpine:3.24
ENV JOB_NAME="test"
COPY --from=builder /work/jcli /usr/bin/jcli
RUN jcli config generate -i=false > ~/.jenkins-cli.yaml
COPY bin/build.sh /usr/bin/jclih
RUN chmod +x /usr/bin/jclih

ENTRYPOINT ["jclih"]
