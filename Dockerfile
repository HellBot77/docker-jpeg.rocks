FROM alpine/git AS base

ARG TAG=latest
RUN git clone https://github.com/neslinesli93/jpeg.rocks.git && \
    cd jpeg.rocks && \
    ([[ "$TAG" = "latest" ]] || git checkout ${TAG}) && \
    rm -rf .git

FROM --platform=$BUILDPLATFORM node:16-alpine AS build

WORKDIR /jpeg.rocks
COPY --from=base /git/jpeg.rocks .
RUN yarn --frozen-lockfile && \
    yarn build

FROM joseluisq/static-web-server

COPY --from=build /jpeg.rocks/build ./public
