FROM golang:latest AS builder
RUN git clone --depth=1 --branch=main https://github.com/charmbracelet/soft-serve
WORKDIR soft-serve
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /go/bin/soft ./cmd/soft

FROM alpine:latest
WORKDIR /soft
ENV SOFT_SERVE_DATA_PATH "/soft/serve"
VOLUME /soft/serve
RUN apk update && apk add --update git bash openssh && rm -rf /var/cache/apk/*
COPY --from=builder /go/bin/soft /usr/local/bin
COPY config.yaml /soft/config.yaml
COPY serve.sh .
ENTRYPOINT ["/soft/serve.sh"]
