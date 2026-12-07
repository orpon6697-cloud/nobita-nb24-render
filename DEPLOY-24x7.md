# NOBITA NB24 — 24/7 Online (Free)

## Option 1: Phone diyei ekhon chalu (supervisor)
```bash
cd nobita-glory
bash start-24x7.sh
```
- Link ta `LINK.txt` file e pabe.
- Server/tunnel morle auto abar start hobe.
- **Kintu:** phone off korle ba app kill hole bondho hoye jabe. Eta asol 24/7 na.

## Option 2: Render.com Free (phone chara, free)
1. Ei `nobita-glory` folder ta GitHub repo te push koro.
2. render.com e account khule **New → Blueprint** → repo select koro (`render.yaml` auto dhora porbe).
3. `ADMIN_PASSWORD` strong password set koro.
4. Deploy hole `https://nobita-nb24.onrender.com` type er link pabe — etai 24/7 link.
- Note: free tier idle 15 min por ghumay; first click e ~1 minute lagte pare, tarpor abar jage.

## Option 3: Oracle Cloud Free VPS (best free 24/7)
1. Oracle Cloud e free account → ARM VM (2 OCPU + 12GB free tier) banaw.
2. SSH dhuke Docker install koro:
   ```bash
   sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
   sudo systemctl enable --now docker
   ```
3. Ei folder ta VPS e copy kore:
   ```bash
   docker compose up -d --build
   ```
4. Browser e: `http://SERVER-IP:20001` — password holo `docker-compose.yml` te `ADMIN_PASSWORD`.
5. Permanent domain link chaile: Cloudflare Zero Trust e **named tunnel** baniye token bosaw (compose file e comment ache).

## Security note
- `ADMIN_PASSWORD` obosshoi change koro (`NB24` default).
- `accounts.json` / `token_cache.json` e account token thake — repo/image public korle segulo age soriye nio.
