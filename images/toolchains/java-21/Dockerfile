FROM docker.io/library/eclipse-temurin:21-jdk-noble@sha256:94b1944cddd1829ecf6adec6f7b0dd9eb8727320d91309cf053ee9429baf5630 AS build
ARG NAME=java
ARG VERSION=21.0.13.1
ADD --checksum=sha256:ce84f2447fb7a8679e58bc54a20dc2b01b37b5802e12c57eece772a6f14bf3f0 \
    https://github.com/NixOS/patchelf/releases/download/0.18.0/patchelf-0.18.0-x86_64.tar.gz /build/patchelf.tar.gz
COPY debian.sh java-21/relocate.sh /build/
RUN set -eux; \
    grep -qx "JAVA_VERSION=\"${VERSION}\"" "$JAVA_HOME/release"; \
    tar -xzf /build/patchelf.tar.gz -C /usr ./bin/patchelf; \
    bash /build/relocate.sh "/opt/microbox/toolchains/${NAME}/${VERSION}"; \
    mv "/opt/microbox/toolchains/${NAME}/${VERSION}" /bundle
FROM scratch
COPY --from=build /bundle/ /
