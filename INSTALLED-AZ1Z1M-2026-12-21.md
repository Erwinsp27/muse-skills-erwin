# Install AZ1Z1M batch 2 — 21 Des 2026 malam

Erwin setuju install Nuwa, last30days, librosa, Openverse dari daftar AZ1Z1M. Audit dulu, tanpa installer membabi buta, tanpa kredensial.

## Terinstall

1. **Nuwa** (alchaincyf/nuwa-skill, MIT) → `~/workspace/custom-skills/nuwa/` (148K: SKILL.md+references+scripts+LICENSE; promo/gambar/examples 81M tidak diambil).
   - Koreksi dari laporan awal: ini BUKAN skill sutradara. Ini skill "distilasi persona": riset seseorang/tema lalu membuat skill cara berpikir orang itu. Bahasa Mandarin, trigger Inggris ada ("distill [person]", "nuwa").
   - Script aman: download_subtitles.sh (yt-dlp subtitle saja), merge_research.py, quality_check.py, srt_to_transcript.py. Tanpa API key, tanpa GPU.
   - Pakai buat drama: bikin "otak sutradara/penulis" tetap, mis. distilasi gaya penulis drama viral jadi skill perspektif untuk naskah Erwin. Nilai langsungnya terbatas; jangan dijanjikan mengubah kualitas video.

2. **last30days** (mvanhorn/last30days-skill v5.1.2, MIT) → `~/workspace/custom-skills/last30days/` (20M subset skills/last30days saja).
   - Riset 30 hari terakhir dari banyak sumber. Sumber gratis/keyless ada (Hacker News, Reddit publik, GitHub, dll).
   - PERINGATAN: banyak sumber butuh API key berbayar opsional (ScrapeCreators TikTok/IG, xAI/X, Perplexity, dll) dan setup pertamanya menawarkan signup + membaca cookie browser untuk X. TIDAK dijalankan setup-nya, TIDAK ada key dimasukkan, TIDAK ada cookie dibaca. Pakai hanya sumber gratis; jangan jalankan `setup` tanpa keputusan Erwin.
   - Pakai buat drama: riset ide/topik drama yang lagi tren 30 hari sebelum nulis naskah mingguan.

3. **librosa 1.0.1** (ISC) → pip ke `~/workspace/video-tools/.venv`. Terverifikasi jalan: beat_track contoh menghasilkan tempo+beat. Tanpa GPU/API key.
   - Pakai buat drama: deteksi beat musik latar supaya potongan adegan/zoom jatuh di ketukan; ukur tempo/energi audio dialog.

4. **Openverse** (WordPress/openverse) → TIDAK di-clone (monorepo web app besar, clone tidak selesai >3 menit dan tidak perlu). API publiknya gratis tanpa key dan terverifikasi jalan 21 Des: `https://api.openverse.org/v1/audio/?q=rain` mengembalikan hasil freesound. Pakai langsung via API untuk stok suara latar/efek berlisensi CC — cek lisensi per item (atribusi) sebelum dipakai di video monetisasi.

## Diskip
- Tidak ada yang diskip total; Openverse dipakai via API bukan install repo.
- Setup last30days (signup ScrapeCreators, cookie X, key berbayar) sengaja tidak dijalankan.
