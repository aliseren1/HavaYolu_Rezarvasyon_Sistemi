USE HavaYolu_Rezervasyonu;
GO

-- GROUP BY VE AVG KULLANIMI
SELECT 
KalkisYeri, VarisYeri, 
COUNT(*) AS ToplamUcusSayisi
FROM Ucuslar
GROUP BY KalkisYeri, VarisYeri;

SELECT UcusID, AVG(Fiyat) AS OrtalamaFiyat
FROM Biletler
GROUP BY UcusID
HAVING AVG(Fiyat) < 2500;



-- INNER JOIN , LEFT JOIN VE FULL JOIN KULLANIMI
SELECT Y.Ad, Y.Soyad,B.KoltukNo
FROM Yolcular Y
INNER JOIN Biletler B ON Y.YolcuID = B.YolcuID;

SELECT UC.UcakModel, 
ISNULL(U.KalkisYeri, 'Uçuşu Yok / Park Halinde') AS KalkisYeri
FROM Ucaklar UC
LEFT JOIN Ucuslar U ON UC.UcakID = U.UcakID;

SELECT Ucaklar.UcakModel, Ucuslar.VarisYeri
FROM Ucaklar
FULL JOIN Ucuslar ON Ucaklar.UcakID = Ucuslar.UcakID;



-- TEKİL KAYIT VE ÇOK KAYIT SORGULARI
SELECT * FROM Ucuslar 
WHERE PersonelID IN(SELECT PersonelID FROM Personeller WHERE Gorev = 'Pilot');

SELECT * FROM Ucuslar
WHERE EXISTS (SELECT 1 FROM Biletler WHERE Biletler.UcusID = Ucuslar.UcusID);

