FROM casjaysdev/blood:latest@sha256:44768509ec35502d4bf23f2327201799fb1d1205e0838283fcf0e096865c78d3 AS build

WORKDIR /src
COPY . .
RUN blood pkg fetch && mkdir -p /build && blood build casbrowser.main --release -o /build/casbrowser

FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG BUILD_VERSION=devel
ARG BUILD_COMMIT=unknown
ARG BUILD_EPOCH=0
ARG BUILD_DATE=unknown
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends ca-certificates
RUN mkdir -p /home/casbrowser /usr/share/licenses/casbrowser /usr/share/casbrowser && chown 65532:65532 /home/casbrowser
RUN mkdir -p /usr/share/casbrowser/locales /usr/share/casbrowser/data
COPY --from=build --chown=65532:65532 /build/casbrowser /usr/local/bin/casbrowser
COPY --chown=65532:65532 src/common/i18n/locales/ /usr/share/casbrowser/locales/
COPY --chown=65532:65532 src/data/site-policy-seed.csv /usr/share/casbrowser/data/site-policy-seed.csv
COPY --chown=65532:65532 src/data/public_suffix_list.dat /usr/share/casbrowser/data/public_suffix_list.dat
COPY --chown=65532:65532 LICENSE.md /usr/share/licenses/casbrowser/LICENSE.md
RUN case "${BUILD_EPOCH}" in ''|*[!0-9]*) exit 1 ;; esac && case "${BUILD_VERSION}" in ''|*[!0-9A-Za-z._+-]*) exit 1 ;; esac && case "${BUILD_COMMIT}" in ''|*[!0-9A-Za-z._+-]*) exit 1 ;; esac && case "${BUILD_DATE}" in ''|*[!0-9-]*) exit 1 ;; esac && printf '{"version":"%s","commit":"%s","build_epoch":%s,"build_date":"%s"}\n' "${BUILD_VERSION}" "${BUILD_COMMIT}" "${BUILD_EPOCH}" "${BUILD_DATE}" > /usr/share/casbrowser/build-info.json
ENV HOME=/home/casbrowser
WORKDIR /home/casbrowser
USER 65532:65532
ENTRYPOINT ["/usr/local/bin/casbrowser"]
