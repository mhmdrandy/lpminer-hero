# Pearl lpminer image (HeroMiners-ready) — lpminer baked, ENV-driven.
# Base = same CUDA runtime Salad pakai sekarang. lpminer 0.1.9 (GPU-proven HeroMiners).
FROM nvidia/cuda:12.4.1-runtime-ubuntu22.04

LABEL org.opencontainers.image.description="Pearl lpminer baked (HeroMiners-ready, ENV: WALLET/POOL/DIFF/WORKER)"
LABEL org.opencontainers.image.source="https://github.com/kryptex-miners-org/kryptex-miners"

# Bake lpminer 0.1.9 (extract ke /opt -> /opt/lpminer + helper scripts)
ADD https://github.com/kryptex-miners-org/kryptex-miners/releases/download/lpminer-0-1-10/lpminer-0.1.9.tar.gz /tmp/lpminer.tar.gz
RUN tar xzf /tmp/lpminer.tar.gz -C /opt \
    && chmod +x /opt/lpminer \
    && rm /tmp/lpminer.tar.gz

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

WORKDIR /opt
ENTRYPOINT ["/entrypoint.sh"]
