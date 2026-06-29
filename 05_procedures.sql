USE HavaYolu_Rezervasyonu;
GO

-- 1.Girilen model adına göreuçakları listeleyen procedure

IF OBJECT_ID('dbo.procedure_ModelineGoreGetir', 'P') IS NOT NULL 
DROP PROCEDURE dbo.procedure_ModelineGoreGetir;
GO

CREATE PROCEDURE procedure_ModelineGoreGetir 
@ModelAdi NVARCHAR(50)
AS
BEGIN 
SELECT * FROM Ucaklar
WHERE UcakModel = @ModelAdi;
END;
GO

-- 2. Uçak id sine göre durum güncelleyen procedure

IF OBJECT_ID('dbo.procedure_UcakDurumuGuncelle', 'P') IS NOT NULL 
DROP PROCEDURE dbo.procedure_UcakDurumuGuncelle;
GO

CREATE PROCEDURE procedure_UcakDurumuGuncelle
@ID INT, 
@YeniDurum NVARCHAR(50)
AS
BEGIN 
UPDATE Ucaklar
SET UcakDurumu = @YeniDurum
WHERE UcakID = @ID;
END;
GO