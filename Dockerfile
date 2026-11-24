# 공용 Caddy 이미지. 기본 caddy에 요청 횟수 제한 모듈(mholt/caddy-ratelimit)을 더한다(infra#3).
# CI가 빌드해 ghcr.io/b-now-29/infra-caddy에 올리고, 서버는 받기만 한다(작은 서버에서 Go 빌드를 돌리지 않는다).
FROM caddy:2.11.9-builder AS builder
# 버전을 고정한다. 올릴 때는 커밋 SHA를 바꾸고 README의 확인 절차를 다시 한다.
RUN xcaddy build --with github.com/mholt/caddy-ratelimit@5625512f24f6f59d6f64fb3aafe5eecff0b286db

FROM caddy:2.11.9
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
