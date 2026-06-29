USE HavaYolu_Rezervasyonu
GO 

--DİM TABLOSU OLUŞTURULMASI 

IF OBJECT_ID('dbo.Fact_Satislar', 'U') IS NOT NULL DROP TABLE dbo.Fact_Satislar;
IF OBJECT_ID('dbo.Dim_Musteriler', 'U') IS NOT NULL DROP TABLE dbo.Dim_Musteriler;
IF OBJECT_ID('dbo.Dim_Seferler', 'U') IS NOT NULL DROP TABLE dbo.Dim_Seferler;
GO

CREATE TABLE Dim_Musteriler(
MusteriKey INT PRIMARY KEY,
AdSoyad NVARCHAR(100)
);

CREATE TABLE Dim_Seferler(
SeferKey INT PRIMARY KEY,
Rota NVARCHAR(100)
);
PRINT 'DIM TABLOLARI OLUŞTURULDU';
GO 

--FACT TABLE OLUŞTURULMASI 

CREATE TABLE Fact_Satislar(
SatisID INT IDENTITY(1,1) PRIMARY KEY,
MusteriKey INT FOREIGN KEY REFERENCES Dim_Musteriler(MusteriKey),
SeferKey INT FOREIGN KEY REFERENCES Dim_Seferler(SeferKey),
BiletFiyati DECIMAL(18,2),
SatisAdedi INT DEFAULT 1
);
PRINT'FACT TABLE KEY YAPISIYLA OLUŞTU';
GO

--ETL SÜRECİ

INSERT INTO Dim_Musteriler (MusteriKey, AdSoyad)
SELECT YolcuID, UPPER (Ad + ' ' + Soyad) FROM Yolcular;

INSERT INTO Dim_Seferler(SeferKey, Rota)
SELECT UcusID, KalkisYeri + ' -> ' + VarisYeri FROM Ucuslar;

INSERT INTO  Fact_Satislar (MusteriKey, SeferKey, BiletFiyati)
SELECT YolcuID, UcusID, Fiyat 
FROM Biletler;
PRINT'İSİMLER KARIŞMADAN ETL TAMAMLANDI';
GO

--VERİ AMBARI ANALİTİK SORGUSU

PRINT 'ROTA BAZLI NET HASILAT ANALİZİ';

SELECT ISNULL(S.Rota, 'TOPLAM GENEL HASILAT') AS Rota_Bilgisi,
SUM(F.BiletFiyati) AS Toplam_Hasılat,
SUM(F.SatisAdedi) AS ToplamBiletAdedi
FROM Fact_Satislar F
INNER JOIN Dim_Seferler S ON F.SeferKey = S.SeferKey
GROUP BY ROLLUP (S.Rota);
GO