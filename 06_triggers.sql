USE HavaYolu_Rezervasyonu;
GO

-- Loglama için gerekli tabloyu gerekli log tablosu oluşturmsı

IF OBJECT_ID('dbo.UcakDurumuLog', 'U') IS NOT NULL 
DROP TABLE dbo.UcakDurumuLog;
GO

CREATE TABLE UcakDurumuLog (
LogID INT PRIMARY KEY IDENTITY(1,1),
UcakID INT,
EskiDurum VARCHAR(10),
YeniDurum VARCHAR(10),
IslemTarihi DATETIME DEFAULT GETDATE(),
IslemYapanKullanıcı VARCHAR(50) DEFAULT SUSER_NAME()
);
GO 

-- After update loglama uçaklar her güncellendiğinde eski ve yeni durumu log tablosuna atar

IF OBJECT_ID('dbo.trg_UcakDurumuLogla', 'TR') IS NOT NULL 
DROP TRIGGER dbo.trg_UcakDurumuLogla;
GO

CREATE TRIGGER trg_UcakDurumuLogla
ON Ucaklar
AFTER UPDATE
AS
BEGIN
INSERT INTO UcakDurumuLog (UcakID, EskiDurum, YeniDurum)
SELECT d.UcakID, d.UcakDurumu, i.UcakDurumu
FROM deleted d
INNER JOIN inserted i ON d.UcakID = i.UcakID;
END;
GO


--  İş kuralı Bilet fiyatı 0 veya bedava olamaz

IF OBJECT_ID('dbo.trg_BedavaBiletiEngelle', 'TR') IS NOT NULL 
DROP TRIGGER dbo.trg_BedavaBiletiEngelle;
GO

CREATE TRIGGER trg_BedavaBiletiEngelle
ON Biletler
AFTER INSERT
AS 
BEGIN
IF EXISTS (SELECT 1 FROM inserted WHERE Fiyat <=0 )
BEGIN
RAISERROR('HATA: SİSTEMDE 0 TL VEYA ALTINDA BİR FİYATA BİLET SATIŞI YAPILAMAZ!', 16, 1);
END
END;
GO