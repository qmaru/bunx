FROM oven/bun:alpine AS base

RUN apk add --no-cache upx

RUN upx --best --lzma /usr/local/bin/bun

FROM alpine:3

WORKDIR /app

RUN apk add --no-cache ca-certificates tzdata libstdc++ git

COPY --from=base /usr/local/bin/bun /usr/local/bin/bun

ENTRYPOINT ["bun", "x"]
