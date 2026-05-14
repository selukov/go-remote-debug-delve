FROM golang:1.22-alpine AS build

WORKDIR /home/andrew/distr/github_copy/go-remote-debug-delve

COPY . .

# Для delve нужны build tools
RUN apk add --no-cache git build-base

# Ставим совместимую версию delve
RUN go install github.com/go-delve/delve/cmd/dlv@v1.24.0

# Debug build приложения
RUN CGO_ENABLED=0 \
    go build \
    -gcflags="all=-N -l" \
    -o /app



# Runtime
FROM alpine:3.20

RUN apk add --no-cache ca-certificates

COPY --from=build /go/bin/dlv /dlv
COPY --from=build /app /app

WORKDIR /home/andrew/distr/github_copy/go-remote-debug-delve

ENTRYPOINT ["/dlv"]

