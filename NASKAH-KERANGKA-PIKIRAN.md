# MemePassport, Naskah dan Kerangka Pikiran

Track: Four.meme, Private Moves, Public Memes
Hackathon: BNB Chain Privacy Hackathon, HackQuest
Status: naskah untuk dinilai Mas dulu. Belum build, belum submit.
Aturan teks: anti-slop, bahasa manusia konkret, tanpa em dash, tanpa emoji,
tanpa nama asli. Batas jujur disebut di depan, bukan disembunyikan.

Satu kalimat proyek:
Private buyer, public fairness.
Pembeli tetap privat, aturan fairness tetap publik dan bisa diverifikasi.

---

## 1. Kerangka pikiran

Pertanyaan awalnya sederhana. Di launch memecoin, siapa yang dipaksa membuka
diri, dan siapa yang boleh sembunyi?

Hari ini jawabannya terbalik. Pembeli jujur membuka wallet utama untuk
membuktikan bukan bot, pernah hold, atau layak dapat alokasi. Sekali wallet
itu terbuka, siapa pun bisa membaca saldo, riwayat beli, token lain, dan
kebiasaan tradingnya. Sementara itu dev dan sniper menyembunyikan dev buy,
wallet terkait, dan rencana dump di balik wallet baru yang bersih.

MemePassport membalik beban itu ke tempat yang benar.

- Intent dan identitas pembeli tetap privat.
- Aturan fairness tetap publik.
- Kepatuhan terhadap aturan bisa diverifikasi tanpa membuka riwayat wallet.

Prinsip desainnya tiga, dan semua keputusan teknis turun dari sini.

1. Buktikan kelayakan, bukan identitas.
   Sistem cukup tahu seseorang layak dan belum klaim. Sistem tidak perlu tahu
   wallet utamanya yang mana.
2. Aturan ditulis sebelum launch, bukan sesudah drama.
   Cap per tier, dev buy maksimum, tax maksimum, dan waktu reveal dikunci
   sebagai commitment publik sebelum alokasi dibuka.
3. Setiap klaim harus bisa dicek ulang orang lain.
   Commitment, nullifier, dan receipt tersimpan di registry testnet. Publik
   tidak perlu percaya kata dev. Publik memeriksa sendiri.

Kalau tiga prinsip ini pegang, proyeknya bukan sekadar fitur privasi.
Proyeknya alat fairness yang kebetulan memakai privasi dengan benar.

---

## 2. Problem

Launch memecoin punya tiga luka yang semua orang kenal.

Pertama, bot dan multi wallet menghabiskan alokasi.
Satu orang dengan seratus wallet baru terlihat seperti seratus pembeli.
Pembeli manusia datang, kuota sudah habis, harga sudah lari.

Kedua, pembeli jujur membayar dengan privasinya.
Untuk membuktikan layak, ia menautkan wallet utama. Sesudah launch, wallet
itu jadi target. Orang tahu ia pegang berapa, beli di harga berapa, dan
biasanya jual kapan. Di pasar memecoin, informasi itu senjata.

Ketiga, dev tidak terikat aturan yang bisa dicek.
Dev buy, tax, dan alokasi tim sering baru ketahuan sesudah token jalan.
Komunitas marah, tapi tidak ada catatan aturan awal yang bisa ditunjuk.
Semua jadi debat screenshot.

Alat yang ada sekarang menyelesaikan sebagian saja. Auction menyelesaikan
harga, bukan kelayakan manusia. Guardrail agen menyelesaikan perilaku bot,
bukan privasi pembeli. Simulator anonim menyelesaikan rasa penasaran, bukan
fairness alokasi yang terverifikasi.

Celahnya jelas: belum ada paspor kelayakan privat yang mengikat pembeli dan
dev ke aturan publik yang sama. Itu MemePassport.

---

## 3. Solusi

MemePassport adalah paspor reputasi privat untuk peserta launch memecoin.

Pengguna membuat passport dari wallet agen atau wallet testnet, bukan wallet
utama. Passport membuktikan tiga hal tanpa membuka wallet utama:

- wallet cukup umur,
- pernah hold melewati ambang waktu yang ditentukan launch,
- belum pernah klaim alokasi launch ini.

Dari bukti itu sistem memberi tier alokasi, misalnya Bronze, Silver, Gold,
dengan cap berbeda. Tier bukan status sosial. Tier adalah batas beli yang
adil dan tertulis.

Launch page menampilkan aturan publik sebelum alokasi dibuka:

- cap per tier,
- dev buy maksimum,
- tax maksimum,
- waktu reveal,
- jumlah passport yang eligible.

Sesudah launch, pengguna memegang receipt selektif. Receipt membuktikan tier
dan kepatuhan cap tanpa membuka riwayat wallet. Nullifier mencegah satu
passport klaim berkali kali. Auditor dan publik memverifikasi commitment,
nullifier, dan aturan cap dari registry testnet.

Yang privat:
- wallet utama pengguna,
- riwayat holding yang persis,
- ukuran intent sebelum reveal,
- hubungan antar launch yang diikuti orang yang sama.

Yang publik:
- aturan cap per tier,
- dev buy dan tax maksimum yang dijanjikan,
- jumlah passport eligible,
- commitment dan nullifier yang sudah terpakai.

Yang bisa diverifikasi siapa pun:
- commitment cocok saat reveal,
- nullifier belum pernah dipakai,
- cap tier tidak dilanggar,
- aturan launch tidak berubah sesudah dikunci,
- kontrak registry berjalan di BSC testnet.

---

## 4. Alur pengguna

Alur pembeli, target di bawah dua menit:

1. Buka launch page, baca aturan publik. Cap, dev buy, tax, waktu reveal.
2. Buat passport dari wallet agen atau testnet. Wallet utama tidak disentuh.
3. Sistem memeriksa umur wallet dan riwayat hold, lalu memberi tier.
4. Pengguna mengunci intent sebagai commitment. Ukuran intent belum terbuka.
5. Saat alokasi dibuka, passport klaim satu kali. Nullifier tercatat.
6. Pengguna menerima receipt. Receipt bisa ditunjukkan ke komunitas atau
   auditor tanpa membuka riwayat wallet.

Alur dev launch:

1. Tulis aturan fairness, kunci sebagai commitment publik.
2. Lihat jumlah passport eligible per tier, tanpa melihat wallet mereka.
3. Buka alokasi. Sistem menolak klaim di atas cap dan klaim berulang.
4. Sesudah launch, publik memeriksa dev buy dan tax terhadap janji awal.

Alur publik dan auditor:

1. Buka registry testnet.
2. Periksa commitment aturan, daftar nullifier, dan receipt contoh.
3. Jalankan verifier. Hasilnya cocok atau tidak cocok, tanpa perlu akun.

---

## 5. Manfaat per persona

### Pembeli manusia

Yang didapat: kesempatan alokasi yang adil tanpa membuka wallet utama.
Ia tidak lagi bersaing melawan seratus wallet bot dalam antrean yang sama,
karena tier dan nullifier membatasi klaim berulang. Sesudah beli, posisinya
tidak jadi tontonan. Orang tidak tahu ia pegang berapa dan biasanya jual
kapan. Kalau ada sengketa, receipt membuktikan ia ikut aturan.

Kenapa terasa cepat: passport dibuat sekali, dipakai di launch berikutnya.
Tidak ada formulir panjang, tidak ada KYC, tidak ada deposit untuk membuktikan
layak.

### Dev launch

Yang didapat: launch yang lebih dipercaya sejak menit pertama.
Aturan fairness tertulis dan terkunci sebelum alokasi, jadi tuduhan dev buy
diam diam bisa dijawab dengan catatan, bukan screenshot. Jumlah eligible per
tier memberi gambaran permintaan nyata, bukan angka bot. Komunitas yang
percaya bertahan lebih lama daripada komunitas yang merasa ditipu di hari
pertama.

### Publik dan komunitas

Yang didapat: kemampuan memeriksa, bukan sekadar percaya.
Cap, dev buy, tax, dan jumlah eligible terbuka. Kalau aturan dilanggar,
buktinya ada di registry. Kalau aturan dipatuhi, dev juga terlindungi dari
tuduhan palsu.

### Auditor dan juri

Yang didapat: permukaan verifikasi yang kecil dan jelas.
Commitment, nullifier, tier, reveal, cap check. Semua bisa diuji dengan test
otomatis dan dibaca di kontrak testnet. Tidak perlu percaya klaim presentasi.

---

## 6. Kenapa proyek ini menarik

Pertama, masalahnya dirasakan semua peserta launch, bukan masalah karangan.
Bot menghabiskan alokasi dan wallet utama yang terbuka adalah pengalaman
nyata komunitas memecoin.

Kedua, sudutnya berbeda dari peserta lain. Auction mengatur harga.
Guardrail mengatur agen. Simulator mengatur rasa penasaran. MemePassport
mengatur kelayakan manusia dan fairness alokasi. Itu sudut yang belum jadi
judul utama.

Ketiga, ceritanya selesai dalam tiga puluh detik. Private buyer, public
fairness. Juri langsung paham siapa yang dilindungi dan apa yang tetap
terbuka.

Keempat, buktinya bisa nyata di testnet. Registry kontrak, commitment,
nullifier, receipt, dan verifier berjalan sungguhan. Ini menutup kelemahan
terbesar entri kita sebelumnya, yaitu settlement yang masih mock berlabel.

Kelima, proyek ini tidak butuh dana nyata untuk membuktikan nilai.
Testnet gratis, wallet agen, tanpa launch token sungguhan, tanpa deposit
pengguna. Risiko uang nol, bukti teknis tetap ada.

---

## 7. Kenapa bisa cepat membantu

Kecepatan membantu datang dari tiga hal.

Satu, tidak ada migrasi besar. Dev launch cukup memasang aturan dan registry
di depan launch yang sudah direncanakan. Pembeli cukup membuat passport
sekali.

Dua, keputusan kelayakan otomatis. Tier, cap, dan nullifier diperiksa sistem,
bukan admin yang membaca chat satu per satu. Antrean manual hilang.

Tiga, sengketa selesai dengan catatan. Receipt dan registry menjawab
pertanyaan yang biasanya memakan hari debat di komunitas. Aturan awal ada,
klaim tercatat, pelanggaran terlihat.

Dalam skala hackathon, versi pertama cukup membuktikan alur penuh di
testnet: buat passport, dapat tier, kunci intent, klaim satu kali, tolak
klaim berulang, tolak cap berlebih, verifikasi receipt. Itu demo yang utuh,
bukan janji roadmap.

---

## 8. Model privasi

MemePassport memakai commitment hash dan nullifier. Sebut apa adanya.

Commitment: intent dan data kelayakan diikat dengan hash SHA-256 bersama
salt acak. Yang tersimpan publik hanya hash. Saat reveal, data dan salt
dibuka, hash dihitung ulang, cocok atau tidak cocok.

Nullifier: penanda satu kali pakai yang diturunkan dari passport dan id
launch. Nullifier yang sama tidak bisa klaim dua kali. Nullifier tidak
menunjuk wallet utama.

Tier receipt: bukti selektif bahwa passport berada di tier tertentu dan
klaimnya di dalam cap, tanpa membuka riwayat holding persis.

Batas jujur, wajib ditulis di README, app, dan video:

- Ini hash commitment, bukan zero knowledge proof. Jangan klaim ZK.
- Tier membuktikan ambang terpenuhi, bukan membuktikan kemanusiaan mutlak.
  Orang yang sabar tetap bisa menyiapkan wallet lama. Sistem menaikkan biaya
  serangan, bukan menghapusnya.
- Integrasi Four.meme bersifat read only pada versi hackathon. Sistem
  membaca konfigurasi launch publik dan menampilkan dev buy serta tax.
  Jangan klaim integrasi live penuh dan jangan launch token nyata.
- Privasi jaringan di luar cakupan. IP dan metadata browser tidak dilindungi
  proyek ini.

Kejujuran batas ini justru nilai jual ke juri. Proyek yang tahu batasnya
lebih dipercaya daripada proyek yang mengklaim semua hal.

---

## 9. Threat model dan keamanan

Aset yang dilindungi: wallet utama pengguna, ukuran intent sebelum reveal,
keadilan alokasi, dan integritas aturan launch.

Musuh dan serangan yang dipikirkan:

1. Bot multi wallet.
   Serangan: seratus wallet baru klaim alokasi.
   Lawan: syarat umur wallet dan hold, tier cap, nullifier satu kali.
   Sisa risiko: wallet lama yang disiapkan jauh hari tetap lolos ambang.
   Biaya serangan naik, bukan hilang.

2. Klaim berulang dari passport yang sama.
   Serangan: klaim, ganti tampilan, klaim lagi.
   Lawan: nullifier tercatat di registry, klaim kedua ditolak kontrak.
   Diuji otomatis sebagai replay test.

3. Dev mengubah aturan sesudah alokasi.
   Serangan: naikkan dev buy atau tax diam diam.
   Lawan: aturan dikunci commitment publik sebelum alokasi dibuka.
   Perubahan terlihat sebagai ketidakcocokan commitment.

4. Pengguna melanggar cap tier.
   Serangan: intent kecil di commitment, klaim besar saat reveal.
   Lawan: cap check di registry saat klaim dan reveal. Reveal yang tidak
   cocok dengan commitment ditolak.

5. Menghubungkan passport ke wallet utama.
   Serangan: analisis waktu, jumlah, dan pola klaim antar launch.
   Lawan: wallet agen terpisah, salt acak per commitment, receipt selektif
   tanpa riwayat. Sisa risiko: korelasi waktu tetap mungkin, disebut jujur.

6. Salt bocor atau intent ditebak.
   Serangan: menebak isi commitment dari hash.
   Lawan: salt acak panjang per commitment, intent tidak disimpan polos.
   Hash tanpa salt tidak dipakai.

7. Kontrak registry disalahgunakan.
   Serangan: fungsi admin mengubah tier atau nullifier.
   Lawan: kontrak kecil, tanpa fungsi ubah sepihak sesudah kunci aturan,
   test otomatis untuk replay, cap violation, dan reveal salah.
   Deploy hanya BSC testnet, tanpa dana nyata.

Aturan keamanan operasional kita sendiri, tidak bisa ditawar:

- Wallet lama yang kompromi tidak pernah dipakai.
- Wallet utama baru hanya typed atau connect teks murni bila field payout
  membutuhkannya. Tanpa sign bernilai, approve, delegation, permit,
  gasless, atau transfer.
- Passport demo memakai wallet agen atau testnet.
- Tidak ada deposit, KYC, kartu, atau launch token nyata.
- Tidak ada nama asli di app, README, video, dan post X.
- API key dan invite code tidak pernah ditulis di chat atau repo.

---

## 10. Pemetaan rubrik Four.meme

Rubrik: Innovation and Originality 25, Integration and Execution 25,
Ecosystem Fit 20, Privacy Implementation 20, Presentation and
Documentation 10.

### Innovation and Originality, 25, target 23

Paspor kelayakan privat adalah sudut baru di track ini. Bukan auction lagi,
bukan guardrail agen lagi, bukan simulator lagi. Kebaruan terletak pada
pembalikan beban privasi: pembeli dilindungi, aturan dibuka. Risiko
kehilangan poin: juri bisa melihat tier sebagai whitelist biasa. Jawaban di
presentasi: whitelist biasa membuka identitas, passport membuktikan ambang
tanpa identitas, dan mengikat dev ke aturan yang sama.

### Integration and Execution, 25, target 21

Bukti eksekusi nyata di BSC testnet: kontrak registry, commitment,
nullifier, tier, reveal, cap check, receipt verifier, test otomatis.
Integrasi Four.meme read only membaca konfigurasi launch publik, dev buy,
dan tax, ditampilkan di launch simulator. Risiko: integrasi belum live
penuh. Mitigasi: sebut read only dengan jujur, tunjukkan permukaan data yang
dibaca, dan buat alur penuh berjalan tanpa token nyata.

### Ecosystem Fit, 20, target 19

Masalahnya langsung masalah launch memecoin di Four.meme: bot, sniper,
dev buy, tax, dan kepercayaan komunitas. Proyek tidak menempelkan privasi ke
tempat acak. Privasi dipakai persis di titik sakit ekosistem.

### Privacy Implementation, 20, target 18

Commitment bersalt, nullifier satu kali, tier receipt selektif, wallet agen
terpisah dari wallet utama, aturan publik terverifikasi. Risiko: hash bukan
ZK. Mitigasi: batas disebut jujur, threat model lengkap, sisa risiko
korelasi dan wallet lama diakui. Juri privasi menghargai kejujuran batas
lebih daripada klaim besar tanpa bukti.

### Presentation and Documentation, 10, target 9

Video infografis animasi style v6 yang sudah disukai Mas, subtitle sinkron
per frasa, anti-slop, direct mp4 yang bisa diputar di player HackQuest.
Logo, empat gambar proyek, team intro tanpa nama asli, deployment details,
wallet typed, target skor proyek 100 persen seperti entri pertama.

Total target 90 dari 100. Angka ini target kerja, bukan janji menang.

---

## 11. Rencana build

Sesudah Mas menilai naskah ini. Urutan build:

1. Kontrak registry BSC testnet.
   Fungsi inti: kunci aturan launch sebagai commitment, catat passport tier,
   catat nullifier, klaim dengan cap check, reveal dan verifikasi receipt.
   Kontrak kecil, tanpa fungsi admin ubah sepihak sesudah aturan terkunci.

2. App web statis.
   Halaman: buat passport, cek tier, launch simulator dengan aturan publik,
   klaim satu kali, receipt verifier, threat model visual.
   Wallet demo agen atau testnet. Tanpa connect wallet utama.

3. Integrasi read only Four.meme.
   Baca konfigurasi launch publik, tampilkan dev buy dan tax di simulator.
   Tidak launch token nyata, tidak transaksi bernilai.

4. Test otomatis.
   Commitment cocok dan tidak cocok, nullifier replay ditolak, cap violation
   ditolak, reveal salah ditolak, tier receipt terverifikasi.
   Semua test hijau sebelum video dibuat.

5. Aset presentasi.
   Logo persegi, empat gambar 1600x900, team intro tanpa nama asli,
   deployment details app, repo, video, post X, wallet typed.

6. Video dan submit.
   Video infografis animasi style v6, subtitle sinkron, anti-slop, direct
   mp4. Post X satu kali versi pendek. Submit HackQuest track Four.meme,
   lengkapi sampai skor 100 persen, verifikasi player video bisa diputar.
   Tenggat submit 16 Jan 2027 06.59 WIB, angka cek ulang saat submit.

Di luar cakupan versi hackathon: ZK proof sungguhan, integrasi live penuh
Four.meme, launch token nyata, privasi jaringan, KYC, deposit pengguna.

---

## 12. Script video

Format: infografis animasi explainer style v6. Kartu pop berurutan, ikon
besar, diagram alur, highlight kuning kata kunci, progress bar, nomor scene.
Durasi target 80 sampai 95 detik, 1280x720. Narasi Inggris energik, musik
pop ringan, efek pop tiap scene, chime akhir. Subtitle sinkron persis per
frasa, timing diukur dari file audio tiap frasa. Anti-slop: kalimat konkret,
tanpa em dash, tanpa emoji, tanpa nama asli. Mock dan batas jujur berlabel.

Scene 1, hook, 0 sampai 6 detik.
Visual: antrean launch, seratus wallet bot menyerbu, satu manusia tertinggal.
Narasi: "A memecoin launch opens. A hundred bot wallets rush in. You are
still reading the rules."
Subtitle sama persis dengan narasi.

Scene 2, problem privasi, 6 sampai 16 detik.
Visual: wallet utama terbuka, saldo dan riwayat terlihat semua orang.
Narasi: "To prove you are real, you link your main wallet. Now everyone can
read your balance, your buys, and when you usually sell."
Highlight: main wallet, balance, usually sell.

Scene 3, problem dev, 16 sampai 26 detik.
Visual: dev buy dan tax tersembunyi di balik tirai, tanda tanya besar.
Narasi: "Meanwhile the dev buy and the tax stay hidden until after the
launch. Nobody can check the rules, because the rules were never locked."

Scene 4, solusi, 26 sampai 38 detik.
Visual: kartu passport muncul, perisai kecil, tulisan private buyer public
fairness.
Narasi: "MemePassport flips it. Private buyer, public fairness. Prove you
qualify, without showing your main wallet."

Scene 5, cara kerja passport, 38 sampai 52 detik.
Visual: tiga ceklist, wallet age, holding history, not claimed yet, lalu
tier Bronze Silver Gold.
Narasi: "Your passport proves three things. Your wallet is old enough. You
held long enough. You have not claimed this launch. Then it sets your tier
and your cap."

Scene 6, aturan publik, 52 sampai 64 detik.
Visual: papan aturan terkunci, cap, dev buy max, tax max, eligible count.
Narasi: "The launch rules are locked in public first. Cap per tier, max dev
buy, max tax, and how many passports qualify."

Scene 7, klaim dan nullifier, 64 sampai 76 detik.
Visual: klaim satu kali hijau, klaim kedua ditolak merah, receipt terbit.
Narasi: "You claim once. A nullifier stops the second claim. Your receipt
proves your tier and your cap, not your wallet history."

Scene 8, batas jujur, 76 sampai 86 detik.
Visual: label hash commitment not ZK, testnet registry.
Narasi: "Honest scope. This is a salted hash commitment on BSC testnet, not
a zero knowledge proof. The registry, nullifier, and verifier are real."

Scene 9, closing, 86 sampai 95 detik.
Visual: passport dan papan aturan berdampingan, logo MemePassport.
Narasi: "MemePassport. Private buyer, public fairness. Built for Four.meme
launches on BNB Chain."
Chime akhir, logo tahan dua detik.

Catatan produksi: direct mp4 untuk player HackQuest, bukan halaman release.
Verifikasi subtitle sinkron, loudness, dan frame kunci sebelum upload.

---

## 13. Draft post X pendek

Satu post, di bawah 280 karakter, anti-flop, tanpa em dash, tanpa emoji,
tanpa nama asli. Link app dimasukkan saat nyata.

MemePassport for BNB Chain Privacy Hackathon, Four.meme track. Private
buyer, public fairness. Prove you qualify for a memecoin launch without
showing your main wallet. Caps and dev rules locked in public. [APP_URL]

Hitung karakter ulang sebelum post. Jangan upgrade berbayar. Satu post saja,
tanpa burst.

---

## 14. Checklist submit 100 persen

Sebelum build:
- Mas menilai naskah ini, setuju atau revisi.
- Cek ulang prize, rubrik, dan tenggat track Four.meme di HackQuest.

Build:
- Kontrak registry BSC testnet terdeploy, alamat tercatat.
- App web live, alur passport sampai receipt berjalan.
- Integrasi read only Four.meme terbukti membaca data publik.
- Test otomatis hijau semua.

Aset:
- Logo persegi terupload.
- Empat gambar proyek terupload.
- Team intro tanpa nama asli, di bawah batas karakter situs.
- Deployment details lengkap: app, code, video direct mp4, post X, track,
  test, batas jujur.
- Wallet typed payout only, connect teks murni hanya bila perlu skor.
  Tanpa sign, approve, delegation, permit, gasless, transfer.

Submit:
- Post X satu kali, URL post tercatat.
- Video direct mp4, player HackQuest bisa diputar, durasi tampil.
- Form submit track Four.meme terisi codebase, app, X post, video.
- Submit Readiness semua hijau, skor 100 persen, status Submitted.
- Tab browser ditutup, inventaris angka dilaporkan.

Keamanan sepanjang jalan:
- Wallet lama kompromi tidak dipakai.
- Tidak ada deposit, KYC, kartu, launch token nyata.
- Tidak ada nama asli di semua permukaan publik.
- Rahasia tidak ditulis di chat, repo, atau laporan.

---

## 15. Kesimpulan untuk Mas

MemePassport layak jadi submit kedua karena tiga alasan yang saling menguatkan.

Masalahnya nyata dan dirasakan komunitas launch. Solusinya berbeda dari
peserta lain dan selesai diceritakan dalam tiga puluh detik. Buktinya bisa
nyata di testnet, menutup kelemahan mock pada entri pertama.

Pengguna mendapat alokasi yang lebih adil tanpa membuka wallet utama. Dev
mendapat kepercayaan yang bisa diperiksa. Publik mendapat catatan, bukan
debat. Semua itu cepat membantu karena passport dibuat sekali, kelayakan
otomatis, dan sengketa dijawab registry.

Keamanannya jujur: commitment bersalt, nullifier satu kali, cap check,
aturan terkunci, wallet agen terpisah, dan batas hash bukan ZK disebut di
depan. Tidak ada dana nyata, tidak ada wallet lama, tidak ada nama asli.

Menunggu penilaian Mas atas naskah ini sebelum build dimulai.
