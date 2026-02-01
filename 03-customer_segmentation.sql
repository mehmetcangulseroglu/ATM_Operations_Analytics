-- Rapor 4: Basit Müşteri Segmentasyonu 
SELECT 
    musteri_id,
    COUNT(*) as toplam_islem_sayisi,   -- Kaç kere gelmiş?
    SUM(miktar) as toplam_harcanan_para, -- Bize kaç para kazandırmış?
    MAX(islem_zamani) as son_gorulme_tarihi, -- En son ne zaman buradaydı?
    
    
    CASE 
        WHEN SUM(miktar) > 300000 THEN 'VIP Müşteri'   -- 50 Bin TL üstü bırakanlar
        WHEN COUNT(*) > 110 THEN 'Sadık Müşteri'       -- 15 kereden fazla gelenler
        ELSE 'Normal Müşteri'                         -- Diğerleri
    END as musteri_sinifi
    
FROM operasyon.atm_hareketleri
GROUP BY musteri_id -- Her müşteri için tek satır olsun diye grupluyoruz
ORDER BY toplam_harcanan_para DESC; -- En zenginleri en üste diz

