# lpminer-hero — custom Salad image (HeroMiners)

lpminer 0.1.9 baked di `nvidia/cuda:12.4.1-runtime`. ENV-driven → ganti pool/wallet/diff tanpa rebuild.
Tujuan: Salad instance langsung mining pas nyala (no apt-get + no runtime download + no log flooding).

## Files
- `Dockerfile` — bake lpminer 0.1.9
- `entrypoint.sh` — baca ENV (WALLET wajib; POOL/DIFF/WORKER/ALGO optional), loop lpminer
- `.github/workflows/build.yml` — GitHub Actions build → push ke GHCR

## Deploy (sekali setup)

### 1. Bikin GitHub repo + push
```bash
cd salad-hero-image
git init && git add -A && git commit -m "lpminer-hero image"
git branch -M main
# bikin repo di github.com (nama bebas, mis. lpminer-hero), lalu:
git remote add origin https://github.com/<USER>/lpminer-hero.git
git push -u origin main
```
Push → GitHub Actions otomatis build + push image ke `ghcr.io/<USER>/lpminer-hero:latest`.

### 2. Jadikan package PUBLIC (biar Salad bisa pull tanpa auth)
GitHub → profil → Packages → `lpminer-hero` → Package settings → Change visibility → **Public**.

### 3. PATCH Salad container pakai image ini
- image: `ghcr.io/<USER>/lpminer-hero:latest`
- command: `[]` (entrypoint handle)
- env vars:
  - `WALLET` = `prl1pjfndpmccl8wjs0t4psykdhfw0jdrrzxr4lwdmty2jtszj8w2gajslrams4`
  - `DIFF` = `2000000` (5080)
  - (optional) `POOL` = `stratum+tcp://pearl.herominers.com:1200`
  - WORKER auto = `$(hostname)`

## Update lpminer version nanti
Edit URL di `Dockerfile`, `git push` → Actions rebuild → Salad re-pull `:latest`.
