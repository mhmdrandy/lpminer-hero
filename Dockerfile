# Pearl lpminer image (HeroMiners-ready) — lpminer baked, ENV-driven.
# CUDA 12.8 (sm_120 Blackwell / RTX 5080 support — 12.4 crash "illegal memory access" di lpminer pearl kernel).
FROM nvidia/cuda:12.8.1-runtime-ubuntu22.04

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
