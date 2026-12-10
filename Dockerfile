# Multi-stage minimal headless Agent3D HTTP microservice (< 5 MB final scratch image)
FROM rust:1.83-alpine AS builder
RUN apk add --no-cache musl-dev
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
COPY crates ./crates
COPY grammar ./grammar
RUN RUSTFLAGS="--remap-path-prefix=/root=/home -C target-feature=+crt-static" \
    cargo build --locked --profile static-release -p agent3d-server -p agent3d-cli

FROM scratch
COPY --from=builder /src/target/static-release/agent3d-server /agent3d-server
COPY --from=builder /src/target/static-release/agent3d /agent3d
ENV AGENT3D_BIND=0.0.0.0:8080
EXPOSE 8080
ENTRYPOINT ["/agent3d-server"]
