#!/bin/sh
# شغّله مرة واحدة وأنت متصل بالإنترنت (يحمّل مكتبة الـ OCR لتعمل بدون إنترنت)
cd "$(dirname "$0")"; mkdir -p vendor/core vendor/lang
B=https://cdn.jsdelivr.net/npm
curl -L -f -o vendor/tesseract.min.js $B/tesseract.js@5/dist/tesseract.min.js
curl -L -f -o vendor/worker.min.js $B/tesseract.js@5/dist/worker.min.js
for f in tesseract-core tesseract-core-simd tesseract-core-lstm tesseract-core-simd-lstm; do
  curl -L -f -o vendor/core/$f.wasm.js $B/tesseract.js-core@5/$f.wasm.js
  curl -L -f -o vendor/core/$f.wasm $B/tesseract.js-core@5/$f.wasm || rm -f vendor/core/$f.wasm
done
echo "تم. شغّل start_server.sh ثم افتح http://localhost:8080"
