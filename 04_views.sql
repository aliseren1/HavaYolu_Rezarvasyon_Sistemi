USE HavaYolu_Rezervasyonu;
GO

-- 1. Kullanılabilir uçakları ve kapasitelerini gösteren view

IF OBJECT_ID('dbo.vw_KullanilabilirUcaklar', 'V') IS NOT NULL 
    DROP VIEW dbo.vw_KullanilabilirUcaklar;
GO

CREATE VIEW vw_KullanilabilirUcaklar AS
SELECT UcakModel, UcakKapasite
FROM Ucaklar
WHERE UcakDurumu = 'Aktif';
GO


-- 2. Hangi yolcunun hangi koltukta oturduğunu ve bilet fiyatını gösteren view

IF OBJECT_ID('dbo.vw_YolcuKoltukListesi', 'V') IS NOT NULL 
    DROP VIEW dbo.vw_YolcuKoltukListesi;
GO

CREATE VIEW vw_YolcuKoltukListesi AS
SELECT Y.Ad, Y.Soyad, B.KoltukNo, B.Fiyat
FROM Yolcular Y
INNER JOIN Biletler B ON Y.YolcuID = B.YolcuID;
GO


-- 3. Uçak durumlarına göre toplam adet,kapasite ve ortalama kapasite gösteren view

IF OBJECT_ID('dbo.vw_FiloDurumOzeti', 'V') IS NOT NULL 
    DROP VIEW dbo.vw_FiloDurumOzeti;
GO

CREATE VIEW vw_FiloDurumOzeti AS
SELECT UcakDurumu, 
COUNT(*) AS UcakAdedi,
SUM(UcakKapasite) AS ToplamKoltukKapasitesi,
AVG(UcakKapasite) AS OrtalamaKapasite
FROM Ucaklar
GROUP BY UcakDurumu;
GO
