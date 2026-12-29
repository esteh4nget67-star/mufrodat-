html
<!doctype html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Mufrodat Maraton — Media Pembelajaran Bahasa Arab</title>
  <link rel="preconnect" href="https://googleapis.com" />
  <link rel="preconnect" href="https://gstatic.com" crossorigin />
  <link href="https://googleapis.com" rel="stylesheet" />
  <style>
    :root {
      --cream: #FFFCF5;
      --sand: #FBF6EC;
      --teal: #0F5C5C;
      --teal-dark: #0A4040;
      --ink: #0F2A2A;
      --muted: #4A6666;
      --gold: #D97706;
      --amber: #F59E0B;
      --clay-1: #CE8048;
      --clay-2: #C2733C;
      --danger: #DC2626;
      --emerald: #059669;
    }

    * { box-sizing: border-box; }
    html, body {
      margin: 0;
      padding: 0;
      min-height: 100%;
      font-family: 'DM Sans', system-ui, -apple-system, sans-serif;
      background: var(--sand);
      color: var(--ink);
    }

    .font-display { font-family: 'Bricolage Grotesque', system-ui, sans-serif; }
    .font-arabic { font-family: 'Noto Naskh Arabic', 'Traditional Arabic', serif; }
    .tabular { font-variant-numeric: tabular-nums; }
    .hidden { display: none !important; }
    button { font-family: inherit; cursor: pointer; border: none; }
    button:disabled { cursor: not-allowed; opacity: 0.72; }

    /* ---------- TITLE SCREEN ---------- */
    #screen-title {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
      background: radial-gradient(circle at 82% 20%, rgba(245, 158, 11, 0.22), transparent 36%),
                  linear-gradient(180deg, #E2F1EF 0%, #FBF6EC 58%, #E7B98A 100%);
      position: relative;
      overflow: hidden;
    }

    .oasis-decor {
      position: absolute;
      inset: auto 0 0 0;
      width: 100%;
      height: 190px;
      pointer-events: none;
    }

    .title-card {
      position: relative;
      z-index: 2;
      width: 100%;
      max-width: 560px;
      background: rgba(255, 252, 245, 0.96);
      border: 3px solid var(--teal);
      border-radius: 28px;
      padding: 28px;
      box-shadow: 0 20px 48px rgba(10, 48, 48, 0.16);
    }

    .title-arabic {
      font-size: 30px;
      font-weight: 700;
      color: var(--teal);
      margin: 0;
      line-height: 1.4;
    }

    .title-main {
      font-size: clamp(32px, 5vw, 44px);
      font-weight: 800;
      letter-spacing: -1px;
      margin: 0 0 8px;
      color: var(--teal-dark);
    }

    .title-desc {
      margin: 0 0 20px;
      font-size: 14.5px;
      line-height: 1.55;
      color: var(--muted);
    }

    .field-label {
      font-size: 12px;
      font-weight: 700;
      color: var(--muted);
      margin-bottom: 6px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .seg-group {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 6px;
      padding: 5px;
      background: #EFE7D6;
      border-radius: 14px;
      margin-bottom: 16px;
    }

    .seg-btn {
      padding: 10px 12px;
      border-radius: 10px;
      font-size: 13.5px;
      font-weight: 700;
      background: transparent;
      color: var(--ink);
      transition: background 150ms, color 150ms;
    }

    .seg-btn.active {
      background: var(--teal);
      color: #fff;
    }

    .cat-row {
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
      margin-bottom: 20px;
    }

    .cat-btn {
      padding: 6px 12px;
      border-radius: 10px;
      font-size: 12.5px;
      font-weight: 700;
      background: #fff;
      border: 1.5px solid rgba(15, 92, 92, 0.2);
      color: var(--ink);
    }

    .cat-btn.active {
      background: var(--gold);
      border-color: #B45309;
      color: #fff;
    }

    .cta-row {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
    }

    .btn-primary {
      flex: 1;
      min-width: 180px;
      padding: 14px 22px;
      border-radius: 14px;
      background: var(--gold);
      color: #fff;
      font-size: 17px;
      font-weight: 800;
      box-shadow: 0 4px 0 #92400E;
      transition: transform 100ms, background 150ms;
    }

    .btn-primary:hover { background: #B45309; }
    .btn-primary:active { transform: translateY(2px); box-shadow: 0 2px 0 #92400E; }

    .btn-secondary {
      padding: 14px 18px;
      border-radius: 14px;
      background: rgba(15, 92, 92, 0.1);
      color: var(--teal);
      font-size: 14px;
      font-weight: 700;
    }

    .btn-secondary:hover { background: rgba(15, 92, 92, 0.18); }

    .title-hint {
      margin-top: 16px;
      font-size: 12px;
      color: var(--muted);
      text-align: center;
    }

    /* ---------- GAME SCREEN ---------- */
    #screen-game {
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      background: linear-gradient(180deg, #DFF0EE 0%, #FBF6EC 52%, #C97D45 100%);
    }

    .hud-bar {
      height: 56px;
      padding: 0 16px;
      background: var(--teal);
      color: var(--cream);
      border-bottom: 2px solid var(--teal-dark);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
    }

    .hud-brand { font-size: 17px; font-weight: 800; white-space: nowrap; }
    .hud-leader { font-size: 13px; color: #FDE68A; font-weight: 600; white-space: nowrap; }
    .hud-actions { display: flex; gap: 6px; }
    .hud-btn {
      padding: 7px 12px;
      border-radius: 10px;
      background: rgba(255, 255, 255, 0.14);
      color: #fff;
      font-size: 12.5px;
      font-weight: 700;
    }
    .hud-btn:hover { background: rgba(255, 255, 255, 0.24); }

    .arena {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      padding: 14px 16px 20px;
      max-width: 1320px;
      width: 100%;
      margin: 0 auto;
      gap: 12px;
    }

    .info-strip {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 8px;
    }

    .legend {
      background: rgba(255, 252, 245, 0.94);
      border: 1.5px solid rgba(15, 92, 92, 0.18);
      border-radius: 12px;
      padding: 7px 14px;
      font-size: 12.5px;
      font-weight: 600;
      color: var(--teal-dark);
    }

    .event-toast {
      background: #FFFBEB;
      border: 1.5px solid #F59E0B;
      color: #92400E;
      border-radius: 12px;
      padding: 7px 14px;
      font-size: 12.5px;
      font-weight: 700;
      max-width: 460px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .event-toast.good { background: #ECFDF5; border-color: #10B981; color: #065F46; }
    .event-toast.bad { background: #FEF2F2; border-color: #EF4444; color: #991B1B; }

    .track-box {
      border: 3px solid var(--teal-dark);
      border-radius: 20px;
      overflow: hidden;
      background: var(--clay-1);
      box-shadow: 0 12px 28px rgba(15, 40, 40, 0.24);
    }

    .track-ruler {
      height: 34px;
      background: var(--teal);
      border-bottom: 2px solid var(--teal-dark);
      display: flex;
      align-items: center;
      padding: 0 52px 0 162px;
      position: relative;
      color: #fff;
      font-size: 10px;
      font-weight: 700;
    }

    .ruler-inner { position: relative; width: 100%; height: 100%; }
    .ruler-tick {
      position: absolute;
      top: 50%;
      transform: translate(-50%, -50%);
      white-space: nowrap;
    }

    .tick-quiz { background: var(--amber); color: var(--teal-dark); padding: 2px 6px; border-radius: 5px; }
    .tick-item { color: #A7F3D0; }
    .tick-finish { background: #fff; color: var(--teal-dark); padding: 2px 6px; border-radius: 5px; font-weight: 800; }

    .lane {
      height: 88px;
      display: flex;
      align-items: center;
      border-bottom: 2px solid rgba(255, 252, 245, 0.7);
      position: relative;
    }
    .lane:last-child { border-bottom: none; }
    .lane:nth-child(even) { background: var(--clay-2); }

    .lane-label {
      width: 132px;
      height: 100%;
      flex-shrink: 0;
      background: rgba(255, 252, 245, 0.96);
      border-right: 2px solid rgba(10, 64, 64, 0.2);
      padding: 0 12px;
      display: flex;
      flex-direction: column;
      justify-content: center;
      z-index: 5;
    }

    .lane-name-row { display: flex; align-items: center; gap: 7px; }
    .runner-dot {
      width: 24px;
      height: 24px;
      border-radius: 50%;
      color: #fff;
      font-weight: 700;
      font-size: 13px;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }

    .lane-name {
      font-weight: 800;
      font-size: 13.5px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .lane-meta { font-size: 11px; font-weight: 600; color: var(--muted); margin-top: 2px; }

    .lane-strip {
      flex: 1;
      height: 100%;
      position: relative;
      padding: 0 52px 0 30px;
    }

    .lane-inner { position: relative; width: 100%; height: 100%; }

    .grid-line {
      position: absolute;
      top: 0;
      bottom: 0;
      width: 1px;
      background: rgba(255, 255, 255, 0.22);
      transform: translateX(-50%);
    }
    .grid-line.quiz { width: 3px; background: rgba(254, 243, 199, 0.85); }
    .grid-line.item { width: 0; border-left: 2px dashed rgba(167, 243, 208, 0.78); }

    .finish-tape {
      position: absolute;
      top: 0;
      bottom: 0;
      right: 0;
      width: 18px;
      border-left: 2px solid #fff;
      background-image: repeating-conic-gradient(#0A3636 0% 25%, #FFFCF5 0% 50%);
      background-size: 12px 12px;
    }

    .lane-progress {
      position: absolute;
      top: 50%;
      left: 0;
      height: 10px;
Gunakan kode dengan hati-hati.
transform: translateY(-50%);
border-radius: 99px;
opacity: 0.45;
transition: width 180ms ease-out;
}
.runner-token {
position: absolute;
top: 50%;
transform: translate(-50%, -50%);
transition: left 180ms ease-out;
z-index: 4;
width: 52px;
height: 52px;
display: flex;
align-items: center;
justify-content: center;
}
.runner-avatar {
width: 44px;
height: 44px;
border-radius: 50%;
border: 3px solid #0F2A2A;
color: #fff;
font-size: 19px;
font-weight: 800;
display: flex;
align-items: center;
justify-content: center;
box-shadow: 0 4px 0 rgba(15, 42, 42, 0.35);
position: relative;
}
.runner-avatar.shield {
box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.65), 0 4px 0 rgba(15, 42, 42, 0.35);
}
.runner-avatar.locked { filter: grayscale(0.35); opacity: 0.85; }
.lock-badge {
position: absolute;
top: -16px;
left: 50%;
transform: translateX(-50%);
background: #991B1B;
color: #fff;
font-size: 10px;
font-weight: 800;
padding: 2px 6px;
border-radius: 6px;
white-space: nowrap;
}
.item-chip {
position: absolute;
top: -10px;
right: -8px;
background: #FFFCF5;
border: 2px solid var(--teal);
border-radius: 50%;
width: 24px;
height: 24px;
font-size: 12px;
display: flex;
align-items: center;
justify-content: center;
}
/* ---------- CONTROLS DOCK ---------- */
.dock {
background: var(--cream);
border-top: 2px solid rgba(15, 92, 92, 0.22);
padding: 14px 16px;
}
.dock-inner {
max-width: 1260px;
margin: 0 auto;
display: flex;
flex-wrap: wrap;
align-items: center;
justify-content: space-between;
gap: 12px;
}
.run-btn {
min-width: 220px;
height: 60px;
padding: 0 26px;
border-radius: 16px;
background: var(--emerald);
color: #fff;
font-size: 20px;
font-weight: 800;
box-shadow: 0 5px 0 #064E3B;
transition: transform 80ms;
}
.run-btn:active:not(:disabled) { transform: translateY(2px); box-shadow: 0 2px 0 #064E3B; }
.run-btn.locked {
background: #FEE2E2;
color: #991B1B;
border: 2px solid #DC2626;
box-shadow: none;
}
.item-btn {
min-width: 220px;
min-height: 60px;
padding: 8px 16px;
border-radius: 16px;
background: #FFFBEB;
border: 2px solid var(--gold);
color: #78350F;
font-size: 13.5px;
font-weight: 700;
text-align: left;
box-shadow: 0 4px 0 #B45309;
}
.item-btn:disabled {
background: #F4EEE2;
border-color: rgba(15, 92, 92, 0.16);
color: #64748B;
box-shadow: none;
}
.stats-row { display: flex; gap: 22px; margin-left: auto; }
.stat-item > span { display: block; font-size: 11px; color: var(--muted); font-weight: 600; }
.stat-item strong { font-size: 20px; font-weight: 800; white-space: nowrap; }
.dock-4p {
max-width: 1280px;
margin: 0 auto;
display: grid;
grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
gap: 10px;
}
.p-card {
background: var(--sand);
border: 1.5px solid rgba(15, 92, 92, 0.2);
border-radius: 14px;
padding: 10px;
}
.p-card-top {
display: flex;
justify-content: space-between;
align-items: center;
margin-bottom: 8px;
font-size: 13px;
font-weight: 800;
}
.p-card-btns { display: flex; gap: 6px; }
.p-run-btn {
flex: 1;
height: 44px;
border-radius: 10px;
color: #fff;
font-weight: 800;
font-size: 13px;
box-shadow: 0 3px 0 rgba(15, 42, 42, 0.3);
}
.p-run-btn.locked {
background: #FEE2E2 !important;
color: #991B1B;
border: 1.5px solid #DC2626;
box-shadow: none;
}
.p-item-btn {
width: 44px;
height: 44px;
border-radius: 10px;
background: #FFFBEB;
border: 1.5px solid var(--gold);
font-size: 18px;
}
/* ---------- MODALS ---------- */
.overlay {
position: fixed;
inset: 0;
z-index: 50;
background: rgba(10, 38, 38, 0.62);
display: flex;
align-items: center;
justify-content: center;
padding: 16px;
overflow-y: auto;
}
.modal {
width: 100%;
max-width: 520px;
background: var(--cream);
border: 3px solid var(--teal);
border-radius: 26px;
overflow: hidden;
box-shadow: 0 24px 56px rgba(10, 38, 38, 0.42);
}
.modal.wide { max-width: 680px; border-color: var(--gold); }
.modal-head {
padding: 16px 20px;
background: var(--teal);
color: #fff;
display: flex;
justify-content: space-between;
align-items: center;
}
.modal-head h2 { margin: 0; font-size: 19px; font-weight: 800; }
.modal-body { padding: 20px; }
.quiz-word {
font-size: 46px;
font-weight: 700;
color: var(--teal-dark);
text-align: center;
margin: 6px 0 2px;
line-height: 1.5;
}
.quiz-trans {
text-align: center;
color: #B45309;
font-weight: 700;
font-size: 15px;
margin-bottom: 16px;
}
.quiz-opts {
display: grid;
grid-template-columns: 1fr 1fr;
gap: 10px;
}
.quiz-opt {
padding: 14px;
border-radius: 14px;
background: #fff;
border: 2px solid rgba(15, 92, 92, 0.22);
color: var(--ink);
font-size: 15px;
font-weight: 700;
text-align: left;
display: flex;
align-items: center;
gap: 10px;
}
.quiz-opt:hover {
background: var(--teal);
color: #fff;
border-color: var(--teal);
}
.opt-num {
width: 26px;
height: 26px;
border-radius: 8px;
background: #EFE7D6;
color: var(--teal);
display: flex;
align-items: center;
justify-content: center;
font-size: 12px;
font-weight: 800;
flex-shrink: 0;
}
table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
th, td { padding: 10px 12px; text-align: left; border-bottom: 1px solid rgba(15, 92, 92, 0.12); }
th { background: #EFE7D6; font-size: 12px; color: var(--teal-dark); }
tr.winner-row { background: #FFFBEB; font-weight: 700; }
.podium {
display: grid;
grid-template-columns: 1fr 1fr 1fr;
gap: 10px;
align-items: end;
margin-bottom: 16px;
}
.podium-step {
border-radius: 12px 12px 0 0;
display: flex;
flex-direction: column;
align-items: center;
justify-content: center;
padding: 10px 6px;
font-weight: 800;
text-align: center;
}
.dict-grid {
display: grid;
grid-template-columns: repeat(auto-fill, minmax(170px, 1fr));
gap: 10px;
max-height: 55vh;
overflow-y: auto;
margin-top: 12px;
}
.dict-card {
background: #fff;
border: 1.5px solid rgba(15, 92, 92, 0.16);
border-radius: 12px;
padding: 12px;
display: flex;
justify-content: space-between;
align-items: flex-start;
gap: 6px;
}
@media (max-width: 640px) {
.track-ruler { padding: 0 38px 0 116px; }
.lane-label { width: 96px; padding: 0 8px; }
.lane-strip { padding: 0 38px 0 20px; }
.quiz-opts { grid-template-columns: 1fr; }
.hud-leader { display: none; }
.stats-row { margin-left: 0; width: 100%; justify-content: space-between; }
.run-btn, .item-btn { width: 100%; }
.tick-item { display: none; }
}


مُفْرَدَاتٌ مَارَاثُون
Mufrodat Maraton
Lomba lari 4 peserta belajar kosakata bahasa Arab. Tebak mufrodat setiap 5 langkah (salah: tombol lari terkunci 3 detik) dan dapatkan item kejutan setiap 3 langkah atau acak menuju garis finis!
Mode Permainan

1 Pemain + 3 Bot
4 Pemain Lokal
Materi Mufrodat
Tampilkan Cara Baca
▶ Mulai Lari
Kamus Mufrodat
Solo: Spasi / klik LARI · Item: E · 4 Pemain: A / F / J / L · Finis: 30 langkah
← Menu
Mufrodat Maraton

Pemimpin: -

📖 Kamus
↻ Ulang

📝 Kelipatan 5: Kuis Mufrodat  |  🎁 Kelipatan 3: Peti Item

Siap... Bersedia... Lari!
🏃 LARI! (Spasi)

🎒 Tas Item Kosong
Capai kelipatan 3 langkah



Langkah
0 / 30


Kuis Benar
0


Waktu
00.0s


📝 Kuis Mufrodat — Pemain 1
Langkah 5

Pilih arti bahasa Indonesia yang tepat:
كِتَابٌ
Kitābun



🏆 Hasil Akhir Maraton
Selesai



Peringkat	Peserta	Langkah	Kuis Benar	Status

Tabel 1Ekspor ke Spreadsheet
↻ Main Lagi
Kembali ke Menu



📖 Kamus Mufrodat
✕ Tutup






/* ================= DATA MUFRODAT ================= */
const MUFRODAT_DB = [
// Sekolah (Madrasah)
{ ar: "كِتَابٌ", latin: "Kitābun", id: "Buku", cat: "Sekolah" },
{ ar: "قَلَمٌ", latin: "Qalamun", id: "Pena / Pulpen", cat: "Sekolah" },
{ ar: "مَدْرَسَةٌ", latin: "Madrasatun", id: "Sekolah", cat: "Sekolah" },
{ ar: "فَصْلٌ", latin: "Faṣlun", id: "Kelas", cat: "Sekolah" },
{ ar: "مَكْتَبٌ", latin: "Maktabun", id: "Meja", cat: "Sekolah" },
{ ar: "كُرْسِيٌّ", latin: "Kursiyyun", id: "Kursi", cat: "Sekolah" },
{ ar: "سَبُّورَةٌ", latin: "Sabbūratun", id: "Papan Tulis", cat: "Sekolah" },
{ ar: "حَقِيبَةٌ", latin: "Ḥaqībatun", id: "Tas", cat: "Sekolah" },
{ ar: "مِسْطَرَةٌ", latin: "Misṭaratun", id: "Penggaris", cat: "Sekolah" },
{ ar: "مُعَلِّمٌ", latin: "Mu'allimun", id: "Guru (Lk)", cat: "Sekolah" },
// Rumah (Bait)
{ ar: "بَيْتٌ", latin: "Baytun", id: "Rumah", cat: "Rumah" },
{ ar: "بَابٌ", latin: "Bābun", id: "Pintu", cat: "Rumah" },
{ ar: "نَافِذَةٌ", latin: "Nāfidzatun", id: "Jendela", cat: "Rumah" },
{ ar: "غُرْفَةٌ", latin: "Ghurfatun", id: "Kamar / Ruang", cat: "Rumah" },
{ ar: "سَرِيرٌ", latin: "Sarīrun", id: "Tempat Tidur", cat: "Rumah" },
{ ar: "مَطْبَخٌ", latin: "Maṭbakhun", id: "Dapur", cat: "Rumah" },
{ ar: "مِفْتَاحٌ", latin: "Miftāḥun", id: "Kunci", cat: "Rumah" },
{ ar: "مِصْبَاحٌ", latin: "Miṣbāḥun", id: "Lampu", cat: "Rumah" },
// Anggota Tubuh (A'dha'ul Jismi)
{ ar: "رَأْسٌ", latin: "Ra'sun", id: "Kepala", cat: "Tubuh" },
{ ar: "عَيْنٌ", latin: "'Aynun", id: "Mata", cat: "Tubuh" },
{ ar: "أُنْفٌ", latin: "Anfun", id: "Hidung", cat: "Tubuh" },
{ ar: "فَمٌ", latin: "Famun", id: "Mulut", cat: "Tubuh" },
{ ar: "أُذُنٌ", latin: "Udzunun", id: "Telinga", cat: "Tubuh" },
{ ar: "يَدٌ", latin: "Yadun", id: "Tangan", cat: "Tubuh" },
{ ar: "رِجْلٌ", latin: "Rijlun", id: "Kaki", cat: "Tubuh" },
{ ar: "شَعْرٌ", latin: "Sya'run", id: "Rambut", cat: "Tubuh" },
// Alam & Hewan
{ ar: "شَمْسٌ", latin: "Syamsun", id: "Matahari", cat: "Alam" },
{ ar: "قَمَرٌ", latin: "Qamarun", id: "Bulan", cat: "Alam" },
{ ar: "مَاءٌ", latin: "Mā'un", id: "Air", cat: "Alam" },
{ ar: "شَجَرَةٌ", latin: "Syajaratun", id: "Pohon", cat: "Alam" },
{ ar: "زَهْرَةٌ", latin: "Zahratun", id: "Bunga", cat: "Alam" },
{ ar: "سَمَكٌ", latin: "Samakun", id: "Ikan", cat: "Alam" },
{ ar: "طَيْرٌ", latin: "Ṭayrun", id: "Burung", cat: "Alam" },
{ ar: "قِطٌّ", latin: "Qiṭṭun", id: "Kucing", cat: "Alam" },
// Kata Kerja (Fi'il)
{ ar: "ذَهَبَ", latin: "Dzahaba", id: "Pergi", cat: "Kata Kerja" },
{ ar: "جَلَسَ", latin: "Jalasa", id: "Duduk", c