#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=images/toolchains/debian.sh
. "$(dirname "$0")/debian.sh"
home="$1"
mkdir -p "$(dirname "$home")"
# Moved, not copied: the image's linker cache leads to the old place.
mv "$JAVA_HOME" "$home"
# They need X11 or ALSA, which no box has.
rm "$home"/lib/lib{awt_xawt,jawt,splashscreen,jsound}.so
# The JVM is always loaded before these, so the JDK does not say where it is; the check asks.
for library in "$home"/lib/*.so; do
    if patchelf --print-needed "$library" | grep -qx libjvm.so; then
        # shellcheck disable=SC2016 # $ORIGIN is for the dynamic linker
        patchelf --set-rpath '$ORIGIN:$ORIGIN/server' "$library"
    fi
done
bring_libraries "$home" "$home/lib" "$home/bin" "$home/lib"
