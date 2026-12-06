FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    libfontconfig1 libfreetype6 libxcursor1 libxinerama1 libxrandr2 libxi6 \
    libgl1 libasound2 libpulse0 libudev1 libdbus-1-3 ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY coutdown-server.x86_64.gz /app/coutdown-server.x86_64.gz
RUN gunzip -c /app/coutdown-server.x86_64.gz > /app/coutdown-server.x86_64 \
    && chmod +x /app/coutdown-server.x86_64 \
    && rm /app/coutdown-server.x86_64.gz

EXPOSE 7777
CMD ["sh", "-c", "exec /app/coutdown-server.x86_64 --headless -- --dedicated"]