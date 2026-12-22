# Muse Skills — Erwin

Kumpulan skill custom yang dipakai Muse (asisten AI Erwin) untuk kerja harian: bikin video drama animasi, riset bounty/hackathon, pantauan wallet, dan tugas terjadwal. Diupload 22 Desember 2026.

## Skill buatan sendiri

| Skill | Kegunaan |
|---|---|
| `dialectica_expert_preflight` | Cek awal sebelum memakai Dialectica expert |
| `event_bounty_live_verification` | Verifikasi live event/bounty masih terbuka (status, deadline, tombol submit) sebelum mengerjakan atau meminta posting |
| `fastmint` | Mint FCFS cepat dari Binance Agentic Wallet (BSC): recon → preview → fire → lapor |
| `makefun_recorded_submission` | Submit entri make.fun dengan pencatatan rapi |
| `media_generation_refusal_handling` | Menangani penolakan generate media (retry dengan cara yang benar) |
| `nodiens_daily_task_verification` | Verifikasi task harian Nodiens per ceklis, bukan dari poin |
| `people_photo_enhancement_preserve_likeness` | Memperbagus foto orang tanpa mengubah wajah/bentuk asli |
| `polyester_browser_volume_verification` | Verifikasi volume Polyester testnet dari data asli, bukan badge |
| `scheduled_watch_outcomes` | Aturan laporan pantauan terjadwal (diam bila tidak berubah) |
| `service_cost_and_signup_gate_check` | Cek biaya, KYC, dan syarat daftar layanan sebelum gas |
| `short_lived_approval_readiness` | Kesiapan kartu izin/QR yang cepat kedaluwarsa |
| `video_character_consistency` | Tokoh video tetap konsisten antar adegan/episode |
| `walletconnect_qr_reconnect` | Reconnect wallet lewat QR dengan aman |

## Skill pihak ketiga

Skill berikut karya orang lain, disertakan apa adanya beserta file lisensinya bila tersedia:

| Skill | Kegunaan | Lisensi |
|---|---|---|
| `last30days` | Riset topik dari 30 hari terakhir (sumber gratis) | MIT — © 2026 Matt Van Horn (lihat `last30days/LICENSE`) |
| `nuwa` | Distilasi persona/karakter | MIT — © 2026 Huashu (lihat `nuwa/LICENSE`) |
| `motion_design` | Pola motion design / animasi | MIT — © 2025 LottieFiles (lihat `motion_design/LICENSE`) |
| `remotion_captions` | Caption/subtitle video Remotion | Pihak ketiga, lisensi tidak disertakan di folder aslinya |
| `remotion_markup` | Markup, animasi, dan efek Remotion | Pihak ketiga, lisensi tidak disertakan di folder aslinya |
| `remotion_multimedia` | Multimedia Remotion (audio/video) | Pihak ketiga, lisensi tidak disertakan di folder aslinya |
| `remotion_render` | Render/export video Remotion | Pihak ketiga, lisensi tidak disertakan di folder aslinya |
| `termix-agent-skills` | Operasi platform Termix (agent, order, bounty) | Pihak ketiga, lisensi tidak disertakan di folder aslinya |

Catatan install skill dari luar ada di `INSTALLED-AZ1Z1M-2026-12-20.md` dan `INSTALLED-AZ1Z1M-2026-12-21.md`.

## Keamanan

Repo ini sudah disaring sebelum upload: tidak ada API key, token, password, seed phrase, private key, cookie, atau file sesi. File runtime lokal (cache ABI, log run, file sesi Termix) sengaja tidak disertakan.
