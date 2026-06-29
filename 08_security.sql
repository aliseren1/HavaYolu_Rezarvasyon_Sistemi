USE HavaYolu_Rezervasyonu
GO

IF DATABASE_PRINCIPAL_ID('db_okuma') IS NOT NULL DROP ROLE db_okuma;
IF DATABASE_PRINCIPAL_ID('db_operator') IS NOT NULL DROP ROLE db_operator;
GO

CREATE ROLE db_okuma;
PRINT 'OKUMA ROLÜ OLUŞTURULDU';

CREATE ROLE db_operator;
PRINT  'OPERATÖR ROLU OLUŞTURULDU';
GO

-- GRANT İLE YETKİLERİN OLUŞTURULMASI

GRANT SELECT ON dbo.Biletler TO db_okuma;
GRANT SELECT ON dbo.Ucuslar TO db_okuma;
GRANT SELECT ON dbo.Ucaklar TO db_okuma;
GRANT SELECT ON dbo.Yolcular TO db_okuma;
GRANT SELECT ON dbo.Personeller TO db_okuma;

GRANT SELECT ON dbo.vw_KullanilabilirUcaklar TO db_okuma;
GRANT SELECT ON dbo.vw_YolcuKoltukListesi TO db_okuma;
GRANT SELECT ON dbo.vw_FiloDurumOzeti TO db_okuma;

PRINT 'DB_OKUMA ROLÜNE TABLOLAR VE VIEWLAR İÇİN SELECT ROLÜ VERİLDİ';

GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Biletler TO db_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Ucuslar TO db_operator;
GRANT SELECT ON dbo.Ucaklar TO db_operator;
GRANT SELECT ON dbo.Yolcular TO db_operator;

GRANT SELECT ON dbo.vw_KullanilabilirUcaklar TO db_operator;
GRANT SELECT ON dbo.vw_YolcuKoltukListesi TO db_operator;
GRANT SELECT ON dbo.vw_FiloDurumOzeti TO db_operator;

PRINT 'DB_OPERATOR ROLÜNE YAZMA VE VIEW OKUMA ROLÜ VERİLDİ';

--REVOKE İLE YETKİNİN GERİ ALINMASI

GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.Personeller TO db_operator;
GO

REVOKE INSERT, DELETE ON dbo.Personeller TO db_operator;
PRINT'REVOKE İŞLEMİ BAŞARILI ÖNEMLİ YETKİLER GERİ ALINDI';
GO