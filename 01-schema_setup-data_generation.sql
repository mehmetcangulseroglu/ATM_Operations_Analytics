create schema operasyon --ilk şema 

--ilk tablomuz operasyon şeması içine 
create table operasyon.atm_cihazlari (
	atm_id SERIAL PRIMARY KEY,
	atm_adi VARCHAR(50) NOT NULL,
	sube_kodu VARCHAR(10),
	lokasyon VARCHAR(100),
	durum VARCHAR(20) CHECK (durum IN ('Aktif','Pasif','Bakımda')),
	kurulum_tarihi DATE DEFAULT CURRENT_DATE

)

--operasyon.atm_cihazları tablosuna 5 adet ATM eklendi
INSERT INTO operasyon.atm_cihazlari(atm_adi,sube_kodu,lokasyon,durum)
VALUES ('Kadıköy Merkez-1', 'SUB-001', 'Kadıköy Rıhtım Şube Önü', 'Aktif'),
       ('Akasya AVM Zemin', 'SUB-002', 'Akasya AVM Giriş Kat', 'Aktif'),
       ('Kartal Metro', 'SUB-003', 'Kartal Metro İstasyonu', 'Bakımda'),
       ('Ümraniye Sanayi', 'SUB-004', 'İMES Sanayi Sitesi', 'Aktif'),
       ('Boğaziçi Kampüs', 'SUB-005', 'Kuzey Kampüs Kafeterya', 'Pasif')
returning * --amaç eklenen kayıtları tablo olarak geri döndürmek 

create table operasyon.atm_hareketleri (
	hareket_id SERIAL PRIMARY KEY,
	atm_id INT REFERENCES operasyon.atm_cihazlari(atm_id),--foreign key zinciri
	musteri_id INT,
	islem_turu VARCHAR(20) CHECK (islem_turu IN('Para Çekme','Para Yatırma', 'Transfer')),
	miktar NUMERIC(10, 2),
    islem_zamani TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hata_kodu VARCHAR(10) -- İşlem başarılıysa NULL kalacak
)

--verilerimizi sql içinde kendi otomatik fonksiyonlarıyla oluşturuyoruz
--bulk insert veya insert into select yapısı tek tek elle veri eklemek yerine bir sorgunun sonucunu al direkt ekle 
INSERT INTO operasyon.atm_hareketleri (atm_id, musteri_id, islem_turu, miktar, islem_zamani)
SELECT
    -- 1. Rastgele bir ATM ID seç (1 ile 5 arası)
    FLOOR(RANDOM() * 5 + 1)::INT as atm_id,

    -- 2. Rastgele bir Müşteri ID uydur (1 ile 1000 arası)
    FLOOR(RANDOM() * 1000 + 1)::INT as musteri_id,

    -- 3. Rastgele İşlem Türü Seç 
    CASE 
        WHEN RANDOM() < 0.6 THEN 'Para Çekme'   -- %60 ihtimalle Para Çekme
        WHEN RANDOM() < 0.9 THEN 'Para Yatırma' -- %30 ihtimalle Para Yatırma
        ELSE 'Transfer'                         -- %10 ihtimalle Transfer
    END as islem_turu,

    -- 4. Rastgele Tutar (10 TL ile 5000 TL arası)
    (RANDOM() * 4990 + 10)::NUMERIC(10, 2) as miktar,

    -- 5. Rastgele Tarih (Son 30 gün içinden rastgele bir an)
    NOW() - (RANDOM() * INTERVAL '30 days') as islem_zamani

FROM GENERATE_SERIES(1, 100); --işlemi 100 kere tekrarla


select * from operasyon.atm_hareketleri




-- 1. İşlemi Başlatıyoruz yüklü veri transc ile
BEGIN;

INSERT INTO operasyon.atm_hareketleri (atm_id, musteri_id, islem_turu, miktar, islem_zamani)
SELECT
    FLOOR(RANDOM() * 5 + 1)::INT,
    FLOOR(RANDOM() * 1000 + 1)::INT,
    CASE 
        WHEN RANDOM() < 0.6 THEN 'Para Çekme'
        WHEN RANDOM() < 0.9 THEN 'Para Yatırma'
        ELSE 'Transfer'
    END,
    (RANDOM() * 4990 + 10)::NUMERIC(10, 2),
    NOW() - (RANDOM() * INTERVAL '90 days')
FROM GENERATE_SERIES(1, 100000);

COMMIT;


select * from operasyon.atm_hareketleri

select islem_turu,
       count(*) as adet 
from operasyon.atm_hareketleri
group by islem_turu
