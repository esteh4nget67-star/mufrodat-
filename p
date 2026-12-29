<!doctype html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="theme-color" content="#0F5C5C" />
  <title>Mufrodat Maraton — Media Pembelajaran Bahasa Arab</title>
  <style>
    :root {
      --cream: #FFFCF5; --sand: #FBF6EC; --teal: #0F5C5C; --teal-dark: #0A4040;
      --ink: #0F2A2A; --muted: #4A6666; --gold: #D97706; --amber: #F59E0B;
      --clay-1: #CE8048; --clay-2: #C2733C; --danger: #DC2626; --emerald: #059669;
    }
    * { box-sizing: border-box; }
    html, body { margin: 0; min-height: 100%; font-family: 'DM Sans', system-ui, sans-serif; background: var(--sand); color: var(--ink); }
    body { min-height: 100vh; }
    .font-display { font-family: 'Bricolage Grotesque', system-ui, sans-serif; }
    .font-arabic { font-family: 'Noto Naskh Arabic', 'Traditional Arabic', serif; }
    .tabular { font-variant-numeric: tabular-nums; }
    .hidden { display: none !important; }
    button { font: inherit; cursor: pointer; border: 0; }
    button:disabled { cursor: not-allowed; opacity: .68; }
    button:focus-visible, input:focus-visible { outline: 3px solid #F59E0B; outline-offset: 3px; }

    #screen-title { min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 24px; background: radial-gradient(circle at 82% 20%, #f59e0b38, transparent 36%), linear-gradient(180deg, #E2F1EF, #FBF6EC 58%, #E7B98A); position: relative; overflow: hidden; }
    .oasis-decor { position: absolute; inset: auto 0 0; width: 100%; height: 190px; pointer-events: none; }
    .title-card { position: relative; z-index: 2; width: 100%; max-width: 560px; background: #fffcf5f5; border: 3px solid var(--teal); border-radius: 28px; padding: 28px; box-shadow: 0 20px 48px #0a303029; }
    .title-arabic { font-size: 30px; font-weight: 700; color: var(--teal); margin: 0; line-height: 1.4; }
    .title-main { font-size: clamp(32px, 5vw, 44px); font-weight: 800; letter-spacing: -1px; margin: 0 0 8px; color: var(--teal-dark); }
    .title-desc { margin: 0 0 20px; font-size: 14.5px; line-height: 1.55; color: var(--muted); }
    .field-label { font-size: 12px; font-weight: 700; color: var(--muted); margin-bottom: 6px; display: flex; justify-content: space-between; align-items: center; }
    .seg-group { display: grid; grid-template-columns: repeat(auto-fit, minmax(132px, 1fr)); gap: 6px; padding: 5px; background: #EFE7D6; border-radius: 14px; margin-bottom: 16px; }
    .seg-btn { padding: 10px 12px; border-radius: 10px; font-size: 13.5px; font-weight: 700; background: transparent; color: var(--ink); }
    .seg-btn.active { background: var(--teal); color: white; }
    .cat-row { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 20px; }
    .cat-btn { padding: 6px 12px; border-radius: 10px; font-size: 12.5px; font-weight: 700; background: white; border: 1.5px solid #0f5c5c33; color: var(--ink); }
    .cat-btn.active { background: var(--gold); border-color: #B45309; color: white; }
    .cta-row { display: flex; gap: 10px; flex-wrap: wrap; }
    .btn-primary { flex: 1; min-width: 180px; padding: 14px 22px; border-radius: 14px; background: var(--gold); color: white; font-size: 17px; font-weight: 800; box-shadow: 0 4px 0 #92400E; }
    .btn-primary:hover { background: #B45309; }
    .btn-secondary { padding: 14px 18px; border-radius: 14px; background: #0f5c5c1a; color: var(--teal); font-size: 14px; font-weight: 700; }
    .btn-secondary:hover { background: #0f5c5c2e; }
    .title-hint { margin-top: 16px; font-size: 12px; color: var(--muted); text-align: center; }
    .difficulty-toggle { display: flex; align-items: center; gap: 8px; margin: 0 0 16px; padding: 10px 12px; background: #EFE7D6; border-radius: 12px; font-size: 13px; font-weight: 700; }
    .difficulty-toggle input { accent-color: var(--danger); width: 18px; height: 18px; }

    #screen-game { min-height: 100vh; display: flex; flex-direction: column; background: linear-gradient(180deg, #DFF0EE, #FBF6EC 52%, #C97D45); }
    .hud-bar { min-height: 56px; padding: 0 16px; background: var(--teal); color: var(--cream); border-bottom: 2px solid var(--teal-dark); display: flex; align-items: center; justify-content: space-between; gap: 12px; }
    .hud-brand { font-size: 17px; font-weight: 800; white-space: nowrap; }
    .hud-leader { font-size: 13px; color: #FDE68A; font-weight: 600; white-space: nowrap; }
    .hud-actions { display: flex; gap: 6px; }
    .hud-btn { padding: 7px 12px; border-radius: 10px; background: #ffffff24; color: white; font-size: 12.5px; font-weight: 700; }
    .hud-btn:hover { background: #ffffff3d; }
    .arena { flex: 1; display: flex; flex-direction: column; justify-content: space-between; padding: 14px 16px 20px; max-width: 1320px; width: 100%; margin: 0 auto; gap: 12px; }
    .info-strip { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 8px; }
    .legend, .event-toast { background: #fffcf5f0; border: 1.5px solid #0f5c5c2e; border-radius: 12px; padding: 7px 14px; font-size: 12.5px; font-weight: 600; color: var(--teal-dark); }
    .event-toast { background: #FFFBEB; border-color: var(--amber); color: #92400E; max-width: 460px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .event-toast.good { background: #ECFDF5; border-color: #10B981; color: #065F46; }
    .event-toast.bad { background: #FEF2F2; border-color: #EF4444; color: #991B1B; }
    .track-box { border: 3px solid var(--teal-dark); border-radius: 20px; overflow: hidden; background: var(--clay-1); box-shadow: 0 12px 28px #0f28283d; }
    .track-ruler { height: 34px; background: var(--teal); border-bottom: 2px solid var(--teal-dark); display: flex; align-items: center; padding: 0 52px 0 162px; position: relative; color: white; font-size: 10px; font-weight: 700; }
    .ruler-inner { position: relative; width: 100%; height: 100%; }
    .ruler-tick { position: absolute; top: 50%; transform: translate(-50%, -50%); white-space: nowrap; }
    .tick-quiz { background: var(--amber); color: var(--teal-dark); padding: 2px 6px; border-radius: 5px; }
    .tick-item { color: #A7F3D0; }
    .tick-finish { background: white; color: var(--teal-dark); padding: 2px 6px; border-radius: 5px; font-weight: 800; }
    .lane { height: 88px; display: flex; align-items: center; border-bottom: 2px solid #fffcf5b3; position: relative; }
    .lane:last-child { border-bottom: none; }
    .lane:nth-child(even) { background: var(--clay-2); }
    .lane-label { width: 132px; height: 100%; flex-shrink: 0; background: #fffcf5f5; border-right: 2px solid #0a404033; padding: 0 12px; display: flex; flex-direction: column; justify-content: center; z-index: 5; }
    .lane-name-row { display: flex; align-items: center; gap: 7px; }
    .runner-dot { width: 24px; height: 24px; border-radius: 50%; color: white; font-weight: 700; font-size: 13px; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
    .lane-name { font-weight: 800; font-size: 13.5px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .lane-meta { font-size: 11px; font-weight: 600; color: var(--muted); margin-top: 2px; }
    .lane-strip { flex: 1; height: 100%; position: relative; padding: 0 52px 0 30px; }
    .lane-inner { position: relative; width: 100%; height: 100%; }
    .grid-line { position: absolute; top: 0; bottom: 0; width: 1px; background: #ffffff38; transform: translateX(-50%); }
    .grid-line.quiz { width: 3px; background: #fef3c7d9; }
    .grid-line.item { width: 0; border-left: 2px dashed #a7f3d0c7; }
    .finish-tape { position: absolute; top: 0; bottom: 0; right: 0; width: 18px; border-left: 2px solid white; background-image: repeating-conic-gradient(#0A3636 0% 25%, #FFFCF5 0% 50%); background-size: 12px 12px; }
    .lane-progress { position: absolute; top: 50%; left: 0; height: 10px; transform: translateY(-50%); border-radius: 99px; opacity: .45; transition: width 180ms ease-out; }
    .runner-token { position: absolute; top: 50%; transform: translate(-50%, -50%); transition: left 180ms ease-out; z-index: 4; width: 52px; height: 52px; display: flex; align-items: center; justify-content: center; }
    .runner-avatar { width: 44px; height: 44px; border-radius: 50%; border: 3px solid var(--ink); color: white; font-size: 19px; font-weight: 800; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 0 #0f2a2a59; position: relative; }
    .runner-avatar.shield { box-shadow: 0 0 0 4px #10b981a6, 0 4px 0 #0f2a2a59; }
    .runner-avatar.locked { filter: grayscale(.35); opacity: .85; }
    .lock-badge { position: absolute; top: -16px; left: 50%; transform: translateX(-50%); background: #991B1B; color: white; font-size: 10px; font-weight: 800; padding: 2px 6px; border-radius: 6px; white-space: nowrap; }
    .item-chip { position: absolute; top: -10px; right: -8px; background: var(--cream); border: 2px solid var(--teal); border-radius: 50%; width: 24px; height: 24px; font-size: 12px; display: flex; align-items: center; justify-content: center; }
    .dock { background: var(--cream); border-top: 2px solid #0f5c5c38; padding: 14px 16px; }
    .dock-inner { max-width: 1260px; margin: 0 auto; display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; }
    .run-btn { min-width: 220px; height: 60px; padding: 0 26px; border-radius: 16px; background: var(--emerald); color: white; font-size: 20px; font-weight: 800; box-shadow: 0 5px 0 #064E3B; }
    .run-btn.locked { background: #FEE2E2; color: #991B1B; border: 2px solid var(--danger); box-shadow: none; }
    .item-btn { min-width: 220px; min-height: 60px; padding: 8px 16px; border-radius: 16px; background: #FFFBEB; border: 2px solid var(--gold); color: #78350F; font-size: 13.5px; font-weight: 700; text-align: left; box-shadow: 0 4px 0 #B45309; }
    .item-btn:disabled { background: #F4EEE2; border-color: #0f5c5c29; color: #64748B; box-shadow: none; }
    .stats-row { display: flex; gap: 22px; margin-left: auto; }
    .stat-item > span { display: block; font-size: 11px; color: var(--muted); font-weight: 600; }
    .stat-item strong { font-size: 20px; font-weight: 800; white-space: nowrap; }
    .dock-4p { max-width: 1280px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 10px; }
    .p-card { background: var(--sand); border: 1.5px solid #0f5c5c33; border-radius: 14px; padding: 10px; }
    .p-card-top { display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px; font-size: 13px; font-weight: 800; }
    .p-card-btns { display: flex; gap: 6px; }
    .p-run-btn { flex: 1; height: 44px; border-radius: 10px; color: white; font-weight: 800; font-size: 13px; box-shadow: 0 3px 0 #0f2a2a4d; }
    .p-run-btn.locked { background: #FEE2E2 !important; color: #991B1B; border: 1.5px solid var(--danger); box-shadow: none; }
    .p-item-btn { width: 44px; height: 44px; border-radius: 10px; background: #FFFBEB; border: 1.5px solid var(--gold); font-size: 18px; }
    .overlay { position: fixed; inset: 0; z-index: 50; background: #0a26269e; display: flex; align-items: center; justify-content: center; padding: 16px; overflow-y: auto; }
    .modal { width: 100%; max-width: 520px; background: var(--cream); border: 3px solid var(--teal); border-radius: 26px; overflow: hidden; box-shadow: 0 24px 56px #0a26266b; }
    .modal.wide { max-width: 680px; border-color: var(--gold); }
    .modal-head { padding: 16px 20px; background: var(--teal); color: white; display: flex; justify-content: space-between; align-items: center; gap: 12px; }
    .modal-head h2 { margin: 0; font-size: 19px; font-weight: 800; }
    .modal-body { padding: 20px; }
    .close-btn { width: 34px; height: 34px; flex: 0 0 auto; border-radius: 10px; color: white; background: #ffffff26; font-size: 19px; }
    .quiz-word { font-size: 46px; font-weight: 700; color: var(--teal-dark); text-align: center; margin: 6px 0 2px; line-height: 1.5; }
    .quiz-trans { text-align: center; color: #B45309; font-weight: 700; font-size: 15px; margin-bottom: 16px; }
    .quiz-opts { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
    .quiz-opt { padding: 14px; border-radius: 14px; background: white; border: 2px solid #0f5c5c38; color: var(--ink); font-size: 15px; font-weight: 700; text-align: left; display: flex; align-items: center; gap: 10px; }
    .quiz-opt:hover { background: var(--teal); color: white; border-color: var(--teal); }
    .opt-num { width: 26px; height: 26px; border-radius: 8px; background: #EFE7D6; color: var(--teal); display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 800; flex-shrink: 0; }
    table { width: 100%; border-collapse: collapse; font-size: 13.5px; }
    th, td { padding: 10px 12px; text-align: left; border-bottom: 1px solid #0f5c5c1f; }
    th { background: #EFE7D6; font-size: 12px; color: var(--teal-dark); }
    tr.winner-row { background: #FFFBEB; font-weight: 700; }
    .table-wrap { overflow-x: auto; }
    .podium { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 10px; align-items: end; margin-bottom: 16px; }
    .podium-step { border-radius: 12px 12px 0 0; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 10px 6px; font-weight: 800; text-align: center; }
    .team-result { margin: 0 0 14px; padding: 12px; border-radius: 12px; background: #FFFBEB; color: #78350F; font-weight: 800; text-align: center; }
    .dict-tools { display: flex; gap: 8px; margin: 10px 0; }
    .dict-tools input { flex: 1; min-width: 0; border: 1.5px solid #0f5c5c38; border-radius: 10px; padding: 10px 12px; font: inherit; }
    .dict-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(170px, 1fr)); gap: 10px; max-height: 55vh; overflow-y: auto; margin-top: 12px; }
    .dict-card { background: white; border: 1.5px solid #0f5c5c29; border-radius: 12px; padding: 12px; display: flex; justify-content: space-between; align-items: flex-start; gap: 6px; }
    .dict-card .font-arabic { font-size: 23px; color: var(--teal-dark); }
    .dict-card small { color: var(--muted); display: block; margin-top: 3px; }
    .modal-actions { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 16px; }
    .modal-actions .btn-primary, .modal-actions .btn-secondary { min-width: 0; }
    @media (max-width: 640px) {
      .track-ruler { padding: 0 38px 0 116px; }
      .lane-label { width: 96px; padding: 0 8px; }
      .lane-strip { padding: 0 38px 0 20px; }
      .quiz-opts { grid-template-columns: 1fr; }
      .hud-leader { display: none; }
      .stats-row { margin-left: 0; width: 100%; justify-content: space-between; }
      .run-btn, .item-btn { width: 100%; }
      .tick-item { display: none; }
      .title-card { padding: 22px; }
      .hud-bar { padding: 8px 12px; }
      .hud-brand { font-size: 14px; }
    }
  </style>
</head>
<body>
  <main id="screen-title">
    <svg class="oasis-decor" viewBox="0 0 1440 190" preserveAspectRatio="none" aria-hidden="true">
      <path d="M0 92 Q220 10 450 90 T900 70 T1440 55 V190 H0Z" fill="#C97D45" opacity=".45"/>
      <path d="M0 132 Q260 55 520 132 T1040 105 T1440 120 V190 H0Z" fill="#A95F35" opacity=".45"/>
      <path d="M1050 95 Q1070 55 1090 95 M1070 77 Q1045 60 1032 72 M1072 80 Q1097 58 1110 72" fill="none" stroke="#0F5C5C" stroke-width="8" stroke-linecap="round"/>
    </svg>
    <section class="title-card">
      <p class="title-arabic font-arabic" lang="ar" dir="rtl">مُفْرَدَاتٌ مَارَاثُون</p>
      <h1 class="title-main font-display">Mufrodat Maraton</h1>
      <p class="title-desc">Lomba lari belajar kosakata bahasa Arab. Tebak mufrodat di titik kuis dan dapatkan item kejutan setiap 3 langkah menuju garis finis!</p>
      <div class="field-label">Mode Permainan</div>
      <div class="seg-group" role="group" aria-label="Mode permainan">
        <button class="seg-btn active" data-mode="solo" aria-pressed="true">1 Pemain + 3 Bot</button>
        <button class="seg-btn" data-mode="duel" aria-pressed="false">1 vs 1 Lokal</button>
        <button class="seg-btn" data-mode="teams" aria-pressed="false">2 vs 2 Lokal</button>
        <button class="seg-btn" data-mode="local" aria-pressed="false">4 Pemain Lokal</button>
      </div>
      <label class="difficulty-toggle"><input id="hard-mode" type="checkbox" /> 🔥 Mode Sulit: kuis lebih sering, hukuman lebih lama, bot lebih cepat &amp; akurat</label>
      <div class="field-label"><span>Materi Mufrodat</span><label><input id="show-reading" type="checkbox" checked /> Tampilkan Cara Baca</label></div>
      <div class="cat-row" id="category-buttons" aria-label="Pilih kategori"></div>
      <div class="cta-row">
        <button class="btn-primary" id="start-game">▶ Mulai Lari</button>
        <button class="btn-secondary" id="open-dictionary-title">Kamus Mufrodat</button>
      </div>
      <p class="title-hint">Solo: Spasi / Item E · Lokal: Lari A/F/J/L, Item Q/W/O/P · Finis: 30 langkah</p>
    </section>
  </main>

  <main id="screen-game" class="hidden">
    <header class="hud-bar">
      <button id="back-menu" class="hud-btn">← Menu</button>
      <div class="hud-brand font-display">Mufrodat Maraton</div>
      <div class="hud-leader" id="leader-display">Pemimpin: -</div>
      <div class="hud-actions">
        <button class="hud-btn" id="open-dictionary-game">📖 Kamus</button>
        <button class="hud-btn" id="reset-game">↻ Ulang</button>
      </div>
    </header>
    <section class="arena">
      <div class="info-strip">
        <div class="legend" id="game-rules"></div>
        <div class="event-toast" id="event-toast" role="status" aria-live="polite">Siap... Bersedia... Lari!</div>
      </div>
      <div class="track-box">
        <div class="track-ruler"><div class="ruler-inner" id="ruler-inner"></div></div>
        <div id="lanes"></div>
      </div>
    </section>
    <footer class="dock" id="dock"></footer>
  </main>

  <section class="overlay hidden" id="quiz-overlay" aria-modal="true" role="dialog" aria-labelledby="quiz-title">
    <div class="modal">
      <div class="modal-head"><h2 id="quiz-title">📝 Kuis Mufrodat — Pemain 1</h2><button class="close-btn" id="quiz-close" aria-label="Tutup">✕</button></div>
      <div class="modal-body">
        <div id="quiz-step" class="field-label" style="justify-content:center">Langkah 5</div>
        <p style="text-align:center;margin:10px 0 0">Pilih arti bahasa Indonesia yang tepat:</p>
        <div class="quiz-word font-arabic" id="quiz-arabic" lang="ar" dir="rtl"></div>
        <div class="quiz-trans" id="quiz-latin"></div>
        <div class="quiz-opts" id="quiz-options"></div>
      </div>
    </div>
  </section>

  <section class="overlay hidden" id="result-overlay" aria-modal="true" role="dialog" aria-labelledby="result-title">
    <div class="modal wide">
      <div class="modal-head"><h2 id="result-title">🏆 Hasil Akhir Maraton</h2><button class="close-btn" id="result-close" aria-label="Tutup hasil">✕</button></div>
      <div class="modal-body">
        <p id="team-result" class="team-result hidden" role="status"></p>
        <div class="podium" id="podium"></div>
        <div class="table-wrap">
          <table><thead><tr><th>Peringkat</th><th>Peserta</th><th>Tim</th><th>Langkah</th><th>Kuis Benar</th><th>Status</th></tr></thead><tbody id="results-body"></tbody></table>
        </div>
        <div class="modal-actions">
          <button class="btn-secondary" id="export-results">Ekspor ke Spreadsheet</button>
          <button class="btn-primary" id="play-again">↻ Main Lagi</button>
          <button class="btn-secondary" id="result-menu">Kembali ke Menu</button>
        </div>
      </div>
    </div>
  </section>

  <section class="overlay hidden" id="dictionary-overlay" aria-modal="true" role="dialog" aria-labelledby="dictionary-title">
    <div class="modal wide">
      <div class="modal-head"><h2 id="dictionary-title">📖 Kamus Mufrodat</h2><button class="close-btn" id="dictionary-close" aria-label="Tutup kamus">✕</button></div>
      <div class="modal-body">
        <div class="dict-tools"><input id="dictionary-search" type="search" placeholder="Cari mufrodat atau artinya..." aria-label="Cari di kamus" /><select id="dictionary-category" aria-label="Filter kategori"></select></div>
        <div class="dict-grid" id="dictionary-grid"></div>
      </div>
    </div>
  </section>

  <script>
    'use strict';
    const MUFRODAT_DB = [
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
      { ar: "بَيْتٌ", latin: "Baytun", id: "Rumah", cat: "Rumah" },
      { ar: "بَابٌ", latin: "Bābun", id: "Pintu", cat: "Rumah" },
      { ar: "نَافِذَةٌ", latin: "Nāfidhatun", id: "Jendela", cat: "Rumah" },
      { ar: "غُرْفَةٌ", latin: "Ghurfatun", id: "Kamar / Ruang", cat: "Rumah" },
      { ar: "سَرِيرٌ", latin: "Sarīrun", id: "Tempat Tidur", cat: "Rumah" },
      { ar: "مَطْبَخٌ", latin: "Maṭbakhun", id: "Dapur", cat: "Rumah" },
      { ar: "مِفْتَاحٌ", latin: "Miftāḥun", id: "Kunci", cat: "Rumah" },
      { ar: "مِصْبَاحٌ", latin: "Miṣbāḥun", id: "Lampu", cat: "Rumah" },
      { ar: "رَأْسٌ", latin: "Ra'sun", id: "Kepala", cat: "Tubuh" },
      { ar: "عَيْنٌ", latin: "'Aynun", id: "Mata", cat: "Tubuh" },
      { ar: "أُنْفٌ", latin: "Anfun", id: "Hidung", cat: "Tubuh" },
      { ar: "فَمٌ", latin: "Famun", id: "Mulut", cat: "Tubuh" },
      { ar: "أُذُنٌ", latin: "Udhunun", id: "Telinga", cat: "Tubuh" },
      { ar: "يَدٌ", latin: "Yadun", id: "Tangan", cat: "Tubuh" },
      { ar: "رِجْلٌ", latin: "Rijlun", id: "Kaki", cat: "Tubuh" },
      { ar: "شَعْرٌ", latin: "Sha'run", id: "Rambut", cat: "Tubuh" },
      { ar: "شَمْسٌ", latin: "Shamsun", id: "Matahari", cat: "Alam" },
      { ar: "قَمَرٌ", latin: "Qamarun", id: "Bulan", cat: "Alam" },
      { ar: "مَاءٌ", latin: "Mā'un", id: "Air", cat: "Alam" },
      { ar: "شَجَرَةٌ", latin: "Shajaratun", id: "Pohon", cat: "Alam" },
      { ar: "زَهْرَةٌ", latin: "Zahratun", id: "Bunga", cat: "Alam" },
      { ar: "سَمَكٌ", latin: "Samakun", id: "Ikan", cat: "Alam" },
      { ar: "طَيْرٌ", latin: "Ṭayrun", id: "Burung", cat: "Alam" },
      { ar: "قِطٌّ", latin: "Qiṭṭun", id: "Kucing", cat: "Alam" },
      { ar: "ذَهَبَ", latin: "Dhahaba", id: "Pergi", cat: "Kata Kerja" },
      { ar: "جَلَسَ", latin: "Jalasa", id: "Duduk", cat: "Kata Kerja" },
      { ar: "كَتَبَ", latin: "Kataba", id: "Menulis", cat: "Kata Kerja" },
      { ar: "قَرَأَ", latin: "Qara'a", id: "Membaca", cat: "Kata Kerja" },
      { ar: "أَكَلَ", latin: "Akala", id: "Makan", cat: "Kata Kerja" },
      { ar: "شَرِبَ", latin: "Shariba", id: "Minum", cat: "Kata Kerja" },
      { ar: "فَتَحَ", latin: "Fataḥa", id: "Membuka", cat: "Kata Kerja" },
      { ar: "ذَهَبَتْ", latin: "Dhahabat", id: "Dia (pr) pergi", cat: "Kata Kerja" }
    ];

    const FINISH = 30;
    const ITEM_INTERVAL = 3;
    const COLORS = ["#0F766E", "#BE123C", "#4338CA", "#B45309"];
    const RUNNERS = [
      { name: "Pemain 1", icon: "1", key: "A", itemKey: "Q" },
      { name: "Pemain 2", icon: "2", key: "F", itemKey: "W" },
      { name: "Pemain 3", icon: "3", key: "J", itemKey: "O" },
      { name: "Pemain 4", icon: "4", key: "L", itemKey: "P" }
    ];
    const ITEM_TYPES = [
      { name: "Roket", icon: "🚀", description: "Maju 2 langkah", use: r => { r.step = Math.min(FINISH, r.step + 2); } },
      { name: "Perisai", icon: "🛡️", description: "Melindungi dari satu jebakan", use: r => { r.shield = true; } },
      { name: "Jebakan", icon: "🪤", description: "Pemain lain terkunci sementara", use: (r, target) => { if (target) { if (target.shield) target.shield = false; else target.lockUntil = Date.now() + lockDuration(); } } },
      { name: "Lompatan", icon: "⚡", description: "Maju 1 langkah", use: r => { r.step = Math.min(FINISH, r.step + 1); } }
    ];
    const $ = id => document.getElementById(id);
    let mode = "solo", difficulty = "normal", selectedCategory = "Semua", showReading = true;
    let racers = [], activeQuiz = null, raceStartedAt = 0, clockTimer = 0, botTimer = 0, botTick = 0;
    let gameRunning = false, quizQueue = [], currentQuestion = null;
    const categories = ["Semua", ...new Set(MUFRODAT_DB.map(word => word.cat))];

    function quizInterval() {
      return difficulty === "hard" ? 3 : 5;
    }
    function lockDuration() {
      return difficulty === "hard" ? 5000 : 3000;
    }
    function modeName() {
      return ({ solo: "solo", duel: "1 vs 1 lokal", teams: "2 vs 2 lokal", local: "4 pemain lokal" })[mode];
    }
    function activeRunnerCount() {
      return mode === "duel" ? 2 : RUNNERS.length;
    }
    function filteredWords() {
      return selectedCategory === "Semua" ? MUFRODAT_DB : MUFRODAT_DB.filter(word => word.cat === selectedCategory);
    }
    function setToast(message, type = "") {
      const toast = $("event-toast");
      toast.textContent = message;
      toast.className = `event-toast ${type}`.trim();
    }
    function renderCategoryButtons() {
      $("category-buttons").innerHTML = categories.map(cat =>
        `<button class="cat-btn ${cat === selectedCategory ? "active" : ""}" data-category="${cat}">${cat}</button>`
      ).join("");
    }
    function createRacers() {
      const count = activeRunnerCount();
      return RUNNERS.slice(0, count).map((runner, index) => ({
        ...runner, index, step: 0, correct: 0, items: [], shield: false, lockUntil: 0, finishedAt: null,
        bot: mode === "solo" && index > 0, quizPending: false,
        team: mode === "teams" ? (index < count / 2 ? "Tim A" : "Tim B") : ""
      }));
    }
    function renderRuler() {
      const ruler = $("ruler-inner");
      const marker = step => `${(step / FINISH) * 100}%`;
      ruler.innerHTML = Array.from({ length: FINISH - 1 }, (_, i) => i + 1).filter(step =>
        step % ITEM_INTERVAL === 0 || step % quizInterval() === 0
      ).map(step => {
        const item = step % ITEM_INTERVAL === 0;
        const quiz = step % quizInterval() === 0;
        return `<span class="ruler-tick ${quiz ? "tick-quiz" : "tick-item"}" style="left:${marker(step)}">${quiz ? "📝" : ""}${item ? "🎁" : ""}${step}</span>`;
      }).join("") + `<span class="ruler-tick tick-finish" style="left:100%">FINIS${FINISH % quizInterval() === 0 ? ` · 📝${FINISH}` : ""}</span>`;
    }
    function renderTrack() {
      $("lanes").innerHTML = racers.map(r => {
        const pct = Math.min(100, (r.step / FINISH) * 100);
        const lock = r.lockUntil > Date.now();
        const tickLines = Array.from({ length: FINISH - 1 }, (_, i) => i + 1).map(step =>
          `<span class="grid-line ${step % quizInterval() === 0 ? "quiz" : step % ITEM_INTERVAL === 0 ? "item" : ""}" style="left:${(step / FINISH) * 100}%"></span>`
        ).join("");
        return `<div class="lane">
          <div class="lane-label"><div class="lane-name-row"><span class="runner-dot" style="background:${COLORS[r.index]}">${r.icon}</span><span class="lane-name">${r.name}</span></div><div class="lane-meta">${r.step}/${FINISH} langkah${r.bot ? " · Bot" : r.team ? ` · ${r.team}` : ""}</div></div>
          <div class="lane-strip"><div class="lane-inner">${tickLines}<div class="finish-tape"></div>
            <div class="lane-progress" style="width:${pct}%;background:${COLORS[r.index]}"></div>
            <div class="runner-token" style="left:${Math.max(0, Math.min(100, pct))}%"><div class="runner-avatar ${r.shield ? "shield" : ""} ${lock ? "locked" : ""}" style="background:${COLORS[r.index]}">${r.icon}${lock ? `<span class="lock-badge">🔒 ${Math.ceil((r.lockUntil - Date.now()) / 1000)}s</span>` : ""}${r.items.length ? `<span class="item-chip">${r.items[r.items.length - 1].icon}</span>` : ""}</div></div>
          </div></div></div>`;
      }).join("");
      const leader = [...racers].sort((a, b) => b.step - a.step || a.index - b.index)[0];
      $("leader-display").textContent = leader ? `Pemimpin: ${leader.name} (${leader.step})` : "Pemimpin: -";
      renderDock();
    }
    function renderDock() {
      if (mode === "solo") {
        const player = racers[0];
        const locked = player && player.lockUntil > Date.now();
        const remaining = player && player.items.length ? player.items[player.items.length - 1] : null;
        $("dock").innerHTML = `<div class="dock-inner">
          <button class="run-btn ${locked ? "locked" : ""}" id="run-player" ${!gameRunning || locked || player.step >= FINISH ? "disabled" : ""}>${locked ? "🔒 TUNGGU..." : "🏃 LARI! (Spasi)"}</button>
          <button class="item-btn" id="use-item" ${!gameRunning || !remaining ? "disabled" : ""}>${remaining ? `${remaining.icon} ${remaining.name}: ${remaining.description} (E)` : "🎒 Tas Item Kosong · Capai kelipatan 3 langkah"}</button>
          <div class="stats-row"><div class="stat-item"><span>Langkah</span><strong class="tabular">${player.step} / ${FINISH}</strong></div><div class="stat-item"><span>Kuis Benar</span><strong>${player.correct}</strong></div><div class="stat-item"><span>Waktu</span><strong class="tabular" id="elapsed-time">00.0s</strong></div></div>
        </div>`;
        $("run-player").addEventListener("click", () => requestMove(player));
        $("use-item").addEventListener("click", () => useItem(player));
        updateElapsed();
      } else {
        $("dock").innerHTML = `<div class="dock-4p">${racers.map(r => {
          const item = r.items[r.items.length - 1];
          const locked = r.lockUntil > Date.now();
          return `<div class="p-card"><div class="p-card-top"><span style="color:${COLORS[r.index]}">${r.name}${r.team ? ` · ${r.team}` : ""} · ${r.step}/${FINISH}</span><span>Lari ${r.key} · Item ${r.itemKey}</span></div><div class="p-card-btns"><button class="p-run-btn ${locked ? "locked" : ""}" data-run="${r.index}" style="background:${COLORS[r.index]}" ${!gameRunning || locked || r.step >= FINISH ? "disabled" : ""}>🏃 LARI${locked ? ` · ${Math.ceil((r.lockUntil - Date.now()) / 1000)}s` : ""}</button><button class="p-item-btn" data-item="${r.index}" title="${item ? `${item.name}: ${item.description}` : "Belum ada item"} · tekan ${r.itemKey}" aria-label="${item ? `Gunakan ${item.name}` : "Tas item kosong"} dengan tombol ${r.itemKey}" ${!gameRunning || !item ? "disabled" : ""}>${item ? item.icon : "🎒"}</button></div></div>`;
        }).join("")}</div>`;
        document.querySelectorAll("[data-run]").forEach(button => button.addEventListener("click", () => requestMove(racers[Number(button.dataset.run)])));
        document.querySelectorAll("[data-item]").forEach(button => button.addEventListener("click", () => useItem(racers[Number(button.dataset.item)])));
      }
    }
    function startGame() {
      stopTimers();
      racers = createRacers();
      activeQuiz = null; quizQueue = []; gameRunning = true; raceStartedAt = Date.now();
      $("screen-title").classList.add("hidden");
      $("screen-game").classList.remove("hidden");
      $("result-overlay").classList.add("hidden");
      renderRuler(); renderTrack();
      $("game-rules").textContent = `📝 Kuis tiap ${quizInterval()} langkah${difficulty === "hard" ? ` (salah: terkunci ${lockDuration() / 1000} detik)` : ""}  |  🎁 Item tiap ${ITEM_INTERVAL} langkah`;
      setToast(mode === "solo" ? "Siap... Bersedia... Lari! Tekan Spasi untuk bergerak." : `Siap! ${modeName()} — tombol gerak A/F/J/L, item Q/W/O/P.`);
      clockTimer = window.setInterval(updateElapsed, 100);
      if (mode === "solo") botTimer = window.setInterval(moveBots, difficulty === "hard" ? 450 : 700);
    }
    function stopTimers() {
      window.clearInterval(clockTimer); window.clearInterval(botTimer);
      clockTimer = 0; botTimer = 0;
    }
    function updateElapsed() {
      const target = $("elapsed-time");
      if (!target || !raceStartedAt) return;
      target.textContent = `${((Date.now() - raceStartedAt) / 1000).toFixed(1)}s`;
    }
    function requestMove(racer) {
      if (!gameRunning || !racer || racer.step >= FINISH || racer.quizPending || activeQuiz) return;
      if (racer.lockUntil > Date.now()) {
        setToast(`${racer.name} masih terkunci. Tunggu ${Math.ceil((racer.lockUntil - Date.now()) / 1000)} detik.`, "bad");
        return;
      }
      const nextStep = racer.step + 1;
      if (nextStep % quizInterval() === 0) {
        openQuiz(racer, nextStep);
        return;
      }
      advanceRunner(racer, nextStep);
    }
    function advanceRunner(racer, step) {
      racer.step = Math.min(FINISH, step);
      if (racer.step % ITEM_INTERVAL === 0 && racer.step > 0 && racer.step < FINISH) {
        const item = ITEM_TYPES[Math.floor(Math.random() * ITEM_TYPES.length)];
        racer.items.push(item);
        setToast(`${racer.name} menemukan ${item.icon} ${item.name}! ${item.description}.`, "good");
      }
      if (racer.step >= FINISH) {
        racer.finishedAt = Date.now();
        setToast(`${racer.name} mencapai garis finis!`, "good");
      }
      renderTrack();
      if (racers.every(r => r.step >= FINISH)) finishRace();
    }
    function moveBots() {
      if (!gameRunning || activeQuiz) return;
      const bots = racers.filter(r => r.bot && r.step < FINISH);
      if (!bots.length) return;
      const racer = bots[botTick % bots.length];
      botTick++;
      if (racer.lockUntil <= Date.now()) requestMove(racer);
      else renderTrack();
    }
    function openQuiz(racer, step) {
      const pool = filteredWords();
      const word = pool[Math.floor(Math.random() * pool.length)];
      const wrong = MUFRODAT_DB.filter(item => item.id !== word.id);
      const options = [word, ...wrong.sort(() => Math.random() - .5).slice(0, 3)].sort(() => Math.random() - .5);
      if (racer.bot) {
        racer.quizPending = true;
        window.setTimeout(() => {
          if (!gameRunning || !racers.includes(racer) || racer.step + 1 !== step) return;
          racer.quizPending = false;
          resolveQuiz(racer, step, word, Math.random() < (difficulty === "hard" ? .96 : .88));
        }, difficulty === "hard" ? 500 : 600);
        return;
      }
      currentQuestion = { racer, step, word, options };
      $("quiz-title").textContent = `📝 Kuis Mufrodat — ${racer.name}`;
      $("quiz-step").textContent = `Langkah ${step}`;
      $("quiz-arabic").textContent = word.ar;
      $("quiz-latin").textContent = showReading ? word.latin : "";
      $("quiz-options").innerHTML = options.map((item, index) =>
        `<button class="quiz-opt" data-answer="${index}"><span class="opt-num">${index + 1}</span><span>${item.id}</span></button>`
      ).join("");
      document.querySelectorAll("[data-answer]").forEach(button => button.addEventListener("click", () => answerQuiz(Number(button.dataset.answer))));
      $("quiz-overlay").classList.remove("hidden");
      activeQuiz = racer;
    }
    function answerQuiz(index) {
      if (!currentQuestion) return;
      const { racer, step, word, options } = currentQuestion;
      const correct = options[index] === word;
      currentQuestion = null; activeQuiz = null;
      $("quiz-overlay").classList.add("hidden");
      resolveQuiz(racer, step, word, correct);
    }
    function resolveQuiz(racer, step, word, correct) {
      if (correct) {
        racer.correct++;
        setToast(racer.bot ? `${racer.name} menjawab kuis dengan benar dan maju ke langkah ${step}.` : `Benar! ${word.ar} berarti “${word.id}”. ${racer.name} maju ke langkah ${step}.`, "good");
        advanceRunner(racer, step);
      } else {
        racer.lockUntil = Date.now() + lockDuration();
        setToast(`Belum tepat. ${racer.name} terkunci selama ${lockDuration() / 1000} detik. Coba lagi setelahnya.`, "bad");
        renderTrack();
        window.setTimeout(() => { if (gameRunning) renderTrack(); }, lockDuration() + 50);
      }
    }
    function useItem(racer) {
      if (!gameRunning || !racer || !racer.items.length || racer.step >= FINISH) return;
      const item = racer.items.pop();
      const target = racers.filter(other => other !== racer && other.step < FINISH).sort((a, b) => a.step - b.step)[0];
      item.use(racer, target);
      if (target && target.lockUntil > Date.now()) {
        window.setTimeout(() => { if (gameRunning) renderTrack(); }, lockDuration() + 50);
      }
      setToast(item.name === "Jebakan" && target ? `${racer.name} menggunakan Jebakan pada ${target.name}!` : `${racer.name} menggunakan ${item.icon} ${item.name}: ${item.description}.`, "good");
      if (racer.step >= FINISH) racer.finishedAt = Date.now();
      renderTrack();
      if (racers.every(r => r.step >= FINISH)) finishRace();
    }
    function finishRace() {
      if (!gameRunning) return;
      gameRunning = false; stopTimers(); $("quiz-overlay").classList.add("hidden");
      const ranked = [...racers].sort((a, b) => a.finishedAt - b.finishedAt || b.step - a.step);
      const teamResult = $("team-result");
      teamResult.classList.toggle("hidden", mode !== "teams");
      if (mode === "teams") {
        const teamTimes = ["Tim A", "Tim B"].map(team => ({
          name: team,
          average: racers.filter(r => r.team === team).reduce((total, r) => total + r.finishedAt, 0) /
            racers.filter(r => r.team === team).length
        })).sort((a, b) => a.average - b.average);
        const winner = teamTimes[0];
        $("result-title").textContent = `🏆 ${winner.name} Menang!`;
        teamResult.textContent = `${winner.name} menang dengan rata-rata waktu finis ${((winner.average - raceStartedAt) / 1000).toFixed(1)} detik.`;
      } else {
        $("result-title").textContent = "🏆 Hasil Akhir Maraton";
      }
      const podiumOrder = ranked.slice(0, 3);
      $("podium").innerHTML = [podiumOrder[1], podiumOrder[0], podiumOrder[2]].filter(Boolean).map((r, i) => {
        const heights = [88, 112, 72];
        const places = [2, 1, 3];
        return `<div class="podium-step" style="height:${heights[i]}px;background:${["#E8D5A5", "#F5C451", "#D9A77E"][i]}"><span>${places[i] === 1 ? "🥇" : places[i] === 2 ? "🥈" : "🥉"}</span><span>${r.name}</span><small>${r.step} langkah</small></div>`;
      }).join("");
      $("results-body").innerHTML = ranked.map((r, i) =>
        `<tr class="${i === 0 ? "winner-row" : ""}"><td>${i + 1}</td><td>${r.name}${r.bot ? " (Bot)" : ""}</td><td>${r.team || "—"}</td><td>${r.step}</td><td>${r.correct}</td><td>${r.step >= FINISH ? "Selesai" : "Belum finis"}</td></tr>`
      ).join("");
      $("result-overlay").classList.remove("hidden");
    }
    function openDictionary() {
      $("dictionary-search").value = "";
      $("dictionary-category").innerHTML = categories.map(cat => `<option value="${cat}">${cat}</option>`).join("");
      $("dictionary-category").value = selectedCategory;
      renderDictionary();
      $("dictionary-overlay").classList.remove("hidden");
      $("dictionary-search").focus();
    }
    function renderDictionary() {
      const search = $("dictionary-search").value.trim().toLocaleLowerCase("id");
      const cat = $("dictionary-category").value || "Semua";
      const words = MUFRODAT_DB.filter(word => (cat === "Semua" || word.cat === cat) &&
        `${word.ar} ${word.latin} ${word.id} ${word.cat}`.toLocaleLowerCase("id").includes(search));
      $("dictionary-grid").innerHTML = words.length ? words.map(word =>
        `<article class="dict-card"><div><strong class="font-arabic" lang="ar" dir="rtl">${word.ar}</strong><small>${word.id}</small><small>${word.cat}${showReading ? ` · ${word.latin}` : ""}</small></div></article>`
      ).join("") : `<p>Tidak ada mufrodat yang cocok.</p>`;
    }
    function exportResults() {
      const ranked = [...racers].sort((a, b) => b.step - a.step || b.correct - a.correct);
      const rows = [["Peringkat", "Peserta", "Tim", "Langkah", "Kuis Benar", "Status"], ...ranked.map((r, i) => [i + 1, r.name, r.team || "", r.step, r.correct, r.step >= FINISH ? "Selesai" : "Belum finis"])];
      const csv = "\uFEFF" + rows.map(row => row.map(value => `"${String(value).replaceAll('"', '""')}"`).join(",")).join("\r\n");
      const link = document.createElement("a");
      link.href = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
      link.download = "hasil-mufrodat-maraton.csv";
      link.click();
      URL.revokeObjectURL(link.href);
    }
    function showMenu() {
      gameRunning = false; stopTimers();
      $("quiz-overlay").classList.add("hidden"); $("result-overlay").classList.add("hidden");
      $("screen-game").classList.add("hidden"); $("screen-title").classList.remove("hidden");
    }
    function confirmReset() {
      if (!racers.length) return;
      if (window.confirm("Ulangi maraton dari awal?")) startGame();
    }

    renderCategoryButtons();
    $("category-buttons").addEventListener("click", event => {
      const button = event.target.closest("[data-category]");
      if (!button) return;
      selectedCategory = button.dataset.category; renderCategoryButtons();
    });
    document.querySelectorAll("[data-mode]").forEach(button => button.addEventListener("click", () => {
      mode = button.dataset.mode;
      document.querySelectorAll("[data-mode]").forEach(item => {
        const active = item === button;
        item.classList.toggle("active", active);
        item.setAttribute("aria-pressed", String(active));
      });
    }));
    $("hard-mode").addEventListener("change", event => {
      difficulty = event.target.checked ? "hard" : "normal";
    });
    $("show-reading").addEventListener("change", event => { showReading = event.target.checked; });
    $("start-game").addEventListener("click", startGame);
    $("open-dictionary-title").addEventListener("click", openDictionary);
    $("open-dictionary-game").addEventListener("click", openDictionary);
    $("dictionary-close").addEventListener("click", () => $("dictionary-overlay").classList.add("hidden"));
    $("dictionary-search").addEventListener("input", renderDictionary);
    $("dictionary-category").addEventListener("change", renderDictionary);
    $("quiz-close").addEventListener("click", () => { if (activeQuiz && !activeQuiz.bot) { $("quiz-overlay").classList.add("hidden"); currentQuestion = null; activeQuiz = null; } });
    $("result-close").addEventListener("click", () => $("result-overlay").classList.add("hidden"));
    $("export-results").addEventListener("click", exportResults);
    $("play-again").addEventListener("click", startGame);
    $("result-menu").addEventListener("click", showMenu);
    $("back-menu").addEventListener("click", showMenu);
    $("reset-game").addEventListener("click", confirmReset);
    document.addEventListener("keydown", event => {
      if (event.key === "Escape") {
        if (!$("dictionary-overlay").classList.contains("hidden")) $("dictionary-overlay").classList.add("hidden");
        else if (!$("result-overlay").classList.contains("hidden")) $("result-overlay").classList.add("hidden");
        else if (activeQuiz && !activeQuiz.bot) { $("quiz-overlay").classList.add("hidden"); currentQuestion = null; activeQuiz = null; }
        return;
      }
      if (!gameRunning || $("dictionary-overlay").classList.contains("hidden") === false || $("result-overlay").classList.contains("hidden") === false) return;
      if (mode === "solo") {
        if (event.code === "Space") { event.preventDefault(); requestMove(racers[0]); }
        if (event.key.toLowerCase() === "e") useItem(racers[0]);
      } else {
        const key = event.key.toLowerCase();
        const racer = racers.find(item => item.key.toLowerCase() === key);
        const itemRacer = racers.find(item => item.itemKey.toLowerCase() === key);
        if (racer) requestMove(racer);
        else if (itemRacer) useItem(itemRacer);
      }
    });
  </script>
</body>
</html>
