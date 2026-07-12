-- =========================================================
-- SKEMA DATABASE: Panduan Sholat Interaktif
-- Database: MySQL / MariaDB
-- =========================================================

CREATE DATABASE IF NOT EXISTS panduan_sholat
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE panduan_sholat;

-- ---------------------------------------------------------
-- Tabel: pengaturan (identitas kelompok, ditampilkan di header)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS pengaturan (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nama_kelompok VARCHAR(150) NOT NULL DEFAULT 'Nama Kelompok',
  program_studi VARCHAR(150) NOT NULL DEFAULT 'Program Studi',
  mata_kuliah VARCHAR(150) NOT NULL DEFAULT 'Mata Kuliah',
  nama_dosen VARCHAR(150) NOT NULL DEFAULT 'Nama Dosen',
  judul_aplikasi VARCHAR(200) NOT NULL DEFAULT 'Panduan Sholat Interaktif'
);

INSERT INTO pengaturan (nama_kelompok, program_studi, mata_kuliah, nama_dosen, judul_aplikasi)
VALUES ('Kelompok 1', 'Sistem Informasi', 'Pemrograman Web', 'Bapak/Ibu Dosen Pengampu', 'Panduan Sholat Interaktif');

-- ---------------------------------------------------------
-- Tabel: gerakan (urutan gerakan sholat, niat -> salam)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS gerakan (
  id INT PRIMARY KEY AUTO_INCREMENT,
  urutan INT NOT NULL UNIQUE,
  nama_dewasa VARCHAR(150) NOT NULL,
  nama_anak VARCHAR(150) NOT NULL,
  deskripsi_dewasa TEXT NOT NULL,
  deskripsi_anak TEXT NOT NULL,
  gambar VARCHAR(255) NOT NULL,
  video_url VARCHAR(255) DEFAULT NULL
);

-- ---------------------------------------------------------
-- Tabel: bacaan (bisa lebih dari satu bacaan per gerakan)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS bacaan (
  id INT PRIMARY KEY AUTO_INCREMENT,
  gerakan_id INT NOT NULL,
  urutan_bacaan INT NOT NULL DEFAULT 1,
  teks_arab TEXT NOT NULL,
  transliterasi TEXT NOT NULL,
  terjemahan_dewasa TEXT NOT NULL,
  terjemahan_anak TEXT NOT NULL,
  audio_file VARCHAR(255) NOT NULL,
  FOREIGN KEY (gerakan_id) REFERENCES gerakan(id) ON DELETE CASCADE
);

-- =========================================================
-- DATA GERAKAN (13 langkah, niat sampai salam)
-- =========================================================
INSERT INTO gerakan (urutan, nama_dewasa, nama_anak, deskripsi_dewasa, deskripsi_anak, gambar, video_url) VALUES
(1, 'Niat', 'Niat di Dalam Hati',
 'Berdiri tegak menghadap kiblat, niat sholat diucapkan di dalam hati sesuai jenis sholat yang dikerjakan.',
 'Berdiri yang rapi menghadap kiblat, terus bilang di dalam hati mau sholat apa.',
 'assets/images/g01-niat.svg', NULL),

(2, 'Takbiratul Ihram', 'Takbir Pembuka',
 'Mengangkat kedua tangan sejajar bahu atau telinga sambil mengucapkan "Allahu Akbar" sebagai pembuka sholat.',
 'Angkat kedua tangan ke atas dekat telinga sambil bilang "Allahu Akbar".',
 'assets/images/g02-takbir.svg', NULL),

(3, 'Doa Iftitah', 'Doa Pembuka',
 'Setelah takbiratul ihram, membaca doa iftitah dengan posisi tangan bersedekap di atas dada.',
 'Tangan dilipat di depan dada, terus baca doa pembuka pelan-pelan.',
 'assets/images/g03-iftitah.svg', NULL),

(4, 'Membaca Al-Fatihah', 'Baca Surat Al-Fatihah',
 'Membaca surat Al-Fatihah pada setiap rakaat sebagai rukun sholat yang wajib dibaca.',
 'Baca surat Al-Fatihah, surat yang paling sering dibaca setiap sholat.',
 'assets/images/g04-fatihah.svg', NULL),

(5, 'Membaca Surah Pendek', 'Baca Surat Pendek',
 'Setelah Al-Fatihah pada dua rakaat pertama, dianjurkan membaca surah atau ayat Al-Qur''an, contohnya surat Al-Ikhlas.',
 'Habis Al-Fatihah, boleh baca surat pendek, contohnya surat Al-Ikhlas.',
 'assets/images/g05-surah.svg', NULL),

(6, 'Ruku''', 'Ruku'' (Membungkuk)',
 'Membungkukkan badan hingga punggung rata dengan kedua tangan memegang lutut, kepala sejajar punggung.',
 'Badan dibungkukkan, tangan pegang lutut, punggung diratakan seperti meja.',
 'assets/images/g06-ruku.svg', NULL),

(7, 'I''tidal', 'Bangun dari Ruku''',
 'Bangkit dari ruku'' ke posisi berdiri tegak kembali sambil mengangkat kedua tangan sejajar bahu.',
 'Bangun lagi dari membungkuk sampai berdiri tegak, tangan diangkat sebentar.',
 'assets/images/g07-itidal.svg', NULL),

(8, 'Sujud Pertama', 'Sujud Pertama',
 'Meletakkan dahi, hidung, kedua telapak tangan, kedua lutut, dan ujung jari kaki ke lantai dalam posisi sujud.',
 'Nempelin jidat, hidung, kedua tangan, lutut, dan ujung jari kaki ke lantai.',
 'assets/images/g08-sujud1.svg', NULL),

(9, 'Duduk di Antara Dua Sujud', 'Duduk Sebentar',
 'Duduk di antara dua sujud dengan posisi iftirasy (duduk di atas kaki kiri, kaki kanan ditegakkan).',
 'Duduk sebentar di antara dua kali sujud, sebelum sujud yang kedua.',
 'assets/images/g09-duduk.svg', NULL),

(10, 'Sujud Kedua', 'Sujud Kedua',
 'Melakukan sujud kedua dengan posisi yang sama seperti sujud pertama, sebagai penutup satu rakaat.',
 'Sujud lagi sekali lagi, sama seperti sujud yang pertama tadi.',
 'assets/images/g10-sujud2.svg', NULL),

(11, 'Duduk Tasyahud Awal', 'Duduk Tasyahud Awal',
 'Dilakukan pada rakaat kedua sholat yang jumlah rakaatnya lebih dari dua, membaca bacaan tasyahud awal.',
 'Duduk di rakaat kedua (kalau sholatnya lebih dari dua rakaat), baca bacaan tasyahud.',
 'assets/images/g11-tasyahud-awal.svg', NULL),

(12, 'Duduk Tasyahud Akhir', 'Duduk Tasyahud Akhir',
 'Dilakukan pada rakaat terakhir dengan posisi tawarruk, membaca bacaan tasyahud akhir dan sholawat.',
 'Duduk di rakaat terakhir, baca bacaan tasyahud dan sholawat untuk Nabi Muhammad.',
 'assets/images/g12-tasyahud-akhir.svg', NULL),

(13, 'Salam', 'Salam Penutup',
 'Menoleh ke kanan lalu ke kiri sambil mengucapkan salam sebagai penutup rangkaian sholat.',
 'Nengok ke kanan dulu, terus ke kiri, sambil ucapkan salam. Sholat selesai!',
 'assets/images/g13-salam.svg', NULL);

-- =========================================================
-- DATA BACAAN
-- =========================================================
INSERT INTO bacaan (gerakan_id, urutan_bacaan, teks_arab, transliterasi, terjemahan_dewasa, terjemahan_anak, audio_file) VALUES

(2, 1, 'اللَّهُ أَكْبَرُ', 'Allahu Akbar',
 'Allah Maha Besar.', 'Allah itu paling besar dan paling hebat.',
 'assets/audio/02-takbir.mp3'),

(3, 1, 'اللَّهُمَّ بَاعِدْ بَيْنِي وَبَيْنَ خَطَايَايَ كَمَا بَاعَدْتَ بَيْنَ الْمَشْرِقِ وَالْمَغْرِبِ',
 'Allahumma ba''id bainii wa baina khathaayaaya kamaa baa''adta bainal masyriqi wal maghrib',
 'Ya Allah, jauhkanlah antara diriku dan kesalahan-kesalahanku, sebagaimana Engkau menjauhkan antara timur dan barat.',
 'Ya Allah, tolong jauhin aku dari kesalahan, sejauh timur dan barat.',
 'assets/audio/03-iftitah.mp3'),

(4, 1, 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ * الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ * الرَّحْمَٰنِ الرَّحِيمِ * مَالِكِ يَوْمِ الدِّينِ * إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ * اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ * صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
 'Bismillaahir rahmaanir rahiim. Alhamdu lillaahi rabbil ''aalamiin. Ar-rahmaanir rahiim. Maaliki yaumid diin. Iyyaaka na''budu wa iyyaaka nasta''iin. Ihdinash shiraathal mustaqiim. Shiraathal ladziina an''amta ''alaihim ghairil maghdhuubi ''alaihim walad dhaalliin.',
 'Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang. Segala puji bagi Allah, Tuhan seluruh alam. Yang Maha Pengasih lagi Maha Penyayang. Penguasa hari pembalasan. Hanya kepada-Mu kami menyembah dan hanya kepada-Mu kami memohon pertolongan. Tunjukilah kami jalan yang lurus. Jalan orang-orang yang telah Engkau beri nikmat, bukan jalan orang yang dimurkai dan bukan jalan orang yang sesat.',
 'Dengan nama Allah yang sayang dan baik hati. Terima kasih ya Allah, yang menjaga seluruh alam. Yang sayang dan baik hati. Yang punya hari akhir nanti. Cuma kepada Allah kita menyembah dan minta tolong. Tunjukkan kami jalan yang benar, jalan orang-orang baik, bukan jalan orang yang salah.',
 'assets/audio/04-fatihah.mp3'),

(5, 1, 'قُلْ هُوَ اللَّهُ أَحَدٌ * اللَّهُ الصَّمَدُ * لَمْ يَلِدْ وَلَمْ يُولَدْ * وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
 'Qul huwallaahu ahad. Allaahush shamad. Lam yalid wa lam yuulad. Wa lam yakul lahuu kufuwan ahad.',
 'Katakanlah: Dialah Allah, Yang Maha Esa. Allah tempat bergantung segala sesuatu. Dia tidak beranak dan tidak pula diperanakkan. Dan tidak ada sesuatu pun yang setara dengan Dia.',
 'Bilang gini: Allah itu cuma satu. Allah tempat semua makhluk minta tolong. Allah nggak punya anak dan nggak dilahirkan. Nggak ada yang sama kayak Allah.',
 'assets/audio/05-ikhlas.mp3'),

(6, 1, 'سُبْحَانَ رَبِّيَ الْعَظِيمِ وَبِحَمْدِهِ',
 'Subhaana rabbiyal ''azhiimi wa bihamdih (dibaca 3 kali)',
 'Maha Suci Tuhanku Yang Maha Agung, dan segala puji bagi-Nya.',
 'Allah itu suci dan hebat banget, kita puji Dia.',
 'assets/audio/06-ruku.mp3'),

(7, 1, 'سَمِعَ اللَّهُ لِمَنْ حَمِدَهُ رَبَّنَا وَلَكَ الْحَمْدُ',
 'Sami''allaahu liman hamidah, rabbanaa wa lakal hamd',
 'Allah mendengar orang yang memuji-Nya. Ya Tuhan kami, bagi-Mu segala puji.',
 'Allah dengar kalau kita puji Dia. Ya Allah, semua pujian buat Kamu.',
 'assets/audio/07-itidal.mp3'),

(8, 1, 'سُبْحَانَ رَبِّيَ الْأَعْلَى وَبِحَمْدِهِ',
 'Subhaana rabbiyal a''laa wa bihamdih (dibaca 3 kali)',
 'Maha Suci Tuhanku Yang Maha Tinggi, dan segala puji bagi-Nya.',
 'Allah itu suci dan paling tinggi, kita puji Dia.',
 'assets/audio/08-sujud1.mp3'),

(9, 1, 'رَبِّ اغْفِرْ لِي وَارْحَمْنِي وَاجْبُرْنِي وَارْفَعْنِي وَارْزُقْنِي وَاهْدِنِي وَعَافِنِي وَاعْفُ عَنِّي',
 'Rabbighfirlii warhamnii wajburnii warfa''nii warzuqnii wahdinii wa ''aafinii wa''fu ''annii',
 'Ya Tuhanku, ampunilah aku, sayangilah aku, cukupkanlah kekuranganku, angkatlah derajatku, berilah aku rezeki, berilah aku petunjuk, sehatkanlah aku, dan maafkanlah aku.',
 'Ya Allah, maafin aku, sayang aku, cukupin yang kurang dariku, kasih aku rezeki dan petunjuk, sehatkan aku ya Allah.',
 'assets/audio/09-duduk-antara-sujud.mp3'),

(10, 1, 'سُبْحَانَ رَبِّيَ الْأَعْلَى وَبِحَمْدِهِ',
 'Subhaana rabbiyal a''laa wa bihamdih (dibaca 3 kali)',
 'Maha Suci Tuhanku Yang Maha Tinggi, dan segala puji bagi-Nya.',
 'Allah itu suci dan paling tinggi, kita puji Dia lagi.',
 'assets/audio/10-sujud2.mp3'),

(11, 1, 'التَّحِيَّاتُ الْمُبَارَكَاتُ الصَّلَوَاتُ الطَّيِّبَاتُ لِلَّهِ',
 'At-tahiyyaatul mubaarakaatush shalawaatuth thayyibaatu lillaah',
 'Segala penghormatan, keberkahan, kebahagiaan, dan kebaikan hanya milik Allah.',
 'Semua pujian dan kebaikan itu cuma milik Allah.',
 'assets/audio/11-tasyahud-awal.mp3'),

(12, 1, 'التَّحِيَّاتُ الْمُبَارَكَاتُ الصَّلَوَاتُ الطَّيِّبَاتُ لِلَّهِ ... اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ',
 'At-tahiyyaatul mubaarakaatush shalawaatuth thayyibaatu lillaah ... Allaahumma shalli ''alaa Muhammad, wa ''alaa aali Muhammad',
 'Segala penghormatan dan kebaikan milik Allah ... Ya Allah, limpahkanlah rahmat kepada Nabi Muhammad dan keluarganya.',
 'Semua kebaikan itu punya Allah ... Ya Allah, sayangi Nabi Muhammad dan keluarganya ya.',
 'assets/audio/12-tasyahud-akhir.mp3'),

(13, 1, 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
 'Assalaamu ''alaikum warahmatullaah (menoleh kanan lalu kiri)',
 'Semoga keselamatan dan rahmat Allah tercurah untuk kalian.',
 'Semoga kalian selamat dan disayang Allah ya.',
 'assets/audio/13-salam.mp3');
