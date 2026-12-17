FROM debian:bookworm-slim

ARG GODOT_VERSION=4.4.1
RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates wget unzip libfontconfig1 libx11-6 libxcursor1 libxi6 \
        libxrandr2 libxinerama1 libgl1 libasound2 \
    && wget -q https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_linux.x86_64.zip -O /tmp/godot.zip \
    && unzip -q /tmp/godot.zip -d /tmp \
    && mv /tmp/Godot_v${GODOT_VERSION}-stable_linux.x86_64 /usr/local/bin/godot \
    && chmod +x /usr/local/bin/godot \
    && rm -rf /tmp/godot.zip /var/lib/apt/lists/*

RUN useradd -m jogo
WORKDIR /app
COPY --chown=jogo:jogo . /app
USER jogo
ENV HOME=/home/jogo

# O Render injeta a variavel PORT; o servidor le ela.
CMD ["godot", "--headless", "--path", "/app", "--script", "servidor.gd"]
