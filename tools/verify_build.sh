#!/bin/sh
# Ensambla un listado y comprueba que sale EXACTAMENTE el trozo original del disco, byte a byte.
# Uso: verify_build.sh LISTADO.asm ORIGINAL.bin NOMBRE
set -e
OUT="${W:-work}/monta/$(basename "$1" .asm).bin"
if ! pasmo --bin "$1" "$OUT" 2>"${W:-work}/pasmo.err"; then
    echo "FALLO: pasmo no pudo ensamblar $1"
    head -20 "${W:-work}/pasmo.err"
    exit 1
fi
A=$(sha256sum "$OUT" | cut -d' ' -f1)
B=$(sha256sum "$2" | cut -d' ' -f1)
if [ "$A" = "$B" ]; then
    echo "OK  $3: $(wc -c < "$OUT" | tr -d ' ') bytes, iguales"
    exit 0
fi
echo "DIFIERE  $3"
cmp -l "$OUT" "$2" 2>/dev/null | head -20 || true
exit 1
