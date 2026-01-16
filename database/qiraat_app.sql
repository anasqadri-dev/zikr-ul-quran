CREATE DATABASE qiraat_app;
USE qiraat_app;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);

CREATE TABLE surahs (
    surah_id INT PRIMARY KEY,
    surah_name_en VARCHAR(100) NOT NULL
);

CREATE INDEX idx_surahs_name_en ON surahs(surah_name_en);

CREATE TABLE playlists (
    playlist_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    playlist_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_playlists_user ON playlists(user_id);

CREATE TABLE playlist_items (
    item_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    playlist_id BIGINT NOT NULL,
    surah_id INT NOT NULL,
    language VARCHAR(20) NOT NULL DEFAULT 'arabic',
    position INT NOT NULL,
    FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id) ON DELETE CASCADE,
    FOREIGN KEY (surah_id) REFERENCES surahs(surah_id),
    UNIQUE KEY unique_playlist_surah_language (playlist_id, surah_id, language),
    UNIQUE KEY unique_playlist_position (playlist_id, position)
);

CREATE INDEX idx_playlist_items_playlist ON playlist_items(playlist_id);
CREATE INDEX idx_playlist_items_position ON playlist_items(playlist_id, position);
CREATE INDEX idx_playlist_items_language ON playlist_items(language);

INSERT INTO surahs (surah_id, surah_name_en) VALUES
(1, 'Al-Fatiha (The Opening)'),
(2, 'Al-Baqarah (The Cow)'),
(3, 'Aal-Imran (The Family of Imran)'),
(4, 'An-Nisa (The Women)'),
(5, 'Al-Maidah (The Table Spread)'),
(6, 'Al-Anam (The Cattle)'),
(7, 'Al-Araf (The Heights)'),
(8, 'Al-Anfal (The Spoils of War)'),
(9, 'At-Tawbah (The Repentance)'),
(10, 'Yunus (Jonah)'),
(11, 'Hud (Hud)'),
(12, 'Yusuf (Joseph)'),
(13, 'Ar-Rad (The Thunder)'),
(14, 'Ibrahim (Abraham)'),
(15, 'Al-Hijr (The Rocky Tract)'),
(16, 'An-Nahl (The Bee)'),
(17, 'Al-Isra (The Night Journey)'),
(18, 'Al-Kahf (The Cave)'),
(19, 'Maryam (Mary)'),
(20, 'Taha (Taha)'),
(21, 'Al-Anbiya (The Prophets)'),
(22, 'Al-Hajj (The Pilgrimage)'),
(23, 'Al-Muminun (The Believers)'),
(24, 'An-Nur (The Light)'),
(25, 'Al-Furqan (The Criterion)'),
(26, 'Ash-Shuara (The Poets)'),
(27, 'An-Naml (The Ant)'),
(28, 'Al-Qasas (The Stories)'),
(29, 'Al-Ankabut (The Spider)'),
(30, 'Ar-Rum (The Romans)'),
(31, 'Luqman (Luqman)'),
(32, 'As-Sajdah (The Prostration)'),
(33, 'Al-Ahzab (The Confederates)'),
(34, 'Saba (Sheba)'),
(35, 'Fatir (The Originator)'),
(36, 'Yaseen (Yaseen)'),
(37, 'As-Saffat (Those Who Set The Ranks)'),
(38, 'Sad (Sad)'),
(39, 'Az-Zumar (The Groups)'),
(40, 'Ghafir (The Forgiver)'),
(41, 'Fussilat (Explained in Detail)'),
(42, 'Ash-Shura (The Consultation)'),
(43, 'Az-Zukhruf (The Gold Adornments)'),
(44, 'Ad-Dukhan (The Smoke)'),
(45, 'Al-Jathiyah (The Kneeling)'),
(46, 'Al-Ahqaf (The Wind-Curved Sandhills)'),
(47, 'Muhammad (Muhammad)'),
(48, 'Al-Fath (The Victory)'),
(49, 'Al-Hujurat (The Rooms)'),
(50, 'Qaf (Qaf)'),
(51, 'Adh-Dhariyat (The Winnowing Winds)'),
(52, 'At-Tur (The Mount)'),
(53, 'An-Najm (The Star)'),
(54, 'Al-Qamar (The Moon)'),
(55, 'Ar-Rahman (The Most Merciful)'),
(56, 'Al-Waqiah (The Event)'),
(57, 'Al-Hadid (The Iron)'),
(58, 'Al-Mujadilah (The Pleading Woman)'),
(59, 'Al-Hashr (The Exile)'),
(60, 'Al-Mumtahanah (The Examined Woman)'),
(61, 'As-Saff (The Ranks)'),
(62, 'Al-Jumuah (The Friday)'),
(63, 'Al-Munafiqun (The Hypocrites)'),
(64, 'At-Taghabun (The Mutual Disillusion)'),
(65, 'At-Talaq (The Divorce)'),
(66, 'At-Tahrim (The Prohibition)'),
(67, 'Al-Mulk (The Sovereignty)'),
(68, 'Al-Qalam (The Pen)'),
(69, 'Al-Haqqah (The Inevitable)'),
(70, 'Al-Maarij (The Ascending Stairways)'),
(71, 'Nuh (Noah)'),
(72, 'Al-Jinn (The Jinn)'),
(73, 'Al-Muzzammil (The Enshrouded One)'),
(74, 'Al-Muddathir (The Cloaked One)'),
(75, 'Al-Qiyamah (The Resurrection)'),
(76, 'Al-Insan (The Human)'),
(77, 'Al-Mursalat (Those Sent Forth)'),
(78, 'An-Naba (The Announcement)'),
(79, 'An-Naziat (Those Who Drag Forth)'),
(80, 'Abasa (He Frowned)'),
(81, 'At-Takwir (The Overthrowing)'),
(82, 'Al-Infitar (The Cleaving)'),
(83, 'Al-Mutaffifin (Defrauders)'),
(84, 'Al-Inshiqaq (The Splitting Asunder)'),
(85, 'Al-Buruj (The Mansions of the Stars)'),
(86, 'At-Tariq (The Nightcomer)'),
(87, 'Al-Ala (The Most High)'),
(88, 'Al-Ghashiyah (The Overwhelming)'),
(89, 'Al-Fajr (The Dawn)'),
(90, 'Al-Balad (The City)'),
(91, 'Ash-Shams (The Sun)'),
(92, 'Al-Layl (The Night)'),
(93, 'Ad-Duha (The Morning Brightness)'),
(94, 'Ash-Sharh (The Relief)'),
(95, 'At-Tin (The Fig)'),
(96, 'Al-Alaq (The Clot)'),
(97, 'Al-Qadr (The Decree)'),
(98, 'Al-Bayyinah (The Clear Proof)'),
(99, 'Az-Zalzalah (The Earthquake)'),
(100, 'Al-Adiyat (The Courser)'),
(101, 'Al-Qariah (The Striking Calamity)'),
(102, 'At-Takathur (The Competition in Increase)'),
(103, 'Al-Asr (The Declining Day)'),
(104, 'Al-Humazah (The Slanderer)'),
(105, 'Al-Fil (The Elephant)'),
(106, 'Quraish (Quraish)'),
(107, 'Al-Maun (Small Kindnesses)'),
(108, 'Al-Kawthar (Abundance)'),
(109, 'Al-Kafirun (The Disbelievers)'),
(110, 'An-Nasr (The Divine Support)'),
(111, 'Al-Masad (The Palm Fiber)'),
(112, 'Al-Ikhlas (The Sincerity)'),
(113, 'Al-Falaq (The Daybreak)'),
(114, 'An-Nas (The Mankind)');