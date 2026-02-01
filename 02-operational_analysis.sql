-- Rapor 1: Hangi ATM ne kadar yoğun? (Ciro ve İşlem Adedi)
SELECT 
    c.atm_adi,                      -- ATM'nin İsmi
    c.lokasyon,                     -- Konumu
    COUNT(*) as toplam_islem,       -- Toplam kaç kişi kullanmış?
    SUM(h.miktar) as toplam_hacim,  -- Toplam kaç TL dönmüş?
    ROUND(AVG(h.miktar), 2) as ortalama_tutar -- İşlem başı ortalama tutar
FROM operasyon.atm_hareketleri h
JOIN operasyon.atm_cihazlari c ON h.atm_id = c.atm_id 
GROUP BY c.atm_adi, c.lokasyon
ORDER BY toplam_hacim DESC;



-- Rapor 2: Saatlik Yoğunluk Analizi (Rush Hour Tespiti)
SELECT 
    EXTRACT(HOUR FROM islem_zamani) as saat, -- 1. Tarihin içinden sadece SAATİ (0-23) çek
    COUNT(*) as islem_sayisi,                -- 2. O saatte kaç işlem olmuş?
    SUM(miktar) as toplam_para               -- 3. O saatte ne kadar para dönmüş?
FROM operasyon.atm_hareketleri
GROUP BY 1                                   
ORDER BY islem_sayisi DESC;        

-- Rapor 3: Bir ATM'nin Günlük Nakit Akışı (Kümülatif Toplam)
select islem_zamani,islem_turu,miktar,
sum(miktar) over(order by islem_zamani) as kumulatif_toplam
from operasyon.atm_hareketleri

where atm_id=1
order by islem_zamani
limit 20
