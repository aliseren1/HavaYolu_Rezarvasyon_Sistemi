USE HavaYolu_Rezervasyonu
GO

-- SENARYO 1: YENİ BİLET SATILDIĞINDA UCAK KAPASİTESİ 1 DÜŞÜRÜLMELİ

BEGIN TRANSACTION;
BEGIN TRY

INSERT INTO Biletler (YolcuID, UcusID, KoltukNo, Fiyat)
VALUES (1, 5, '12A', 1500.00);

UPDATE Uc
SET Uc.UcakKapasite = Uc.UcakKapasite - 1 
FROM Ucaklar Uc
INNER JOIN Ucuslar U ON Uc.UcakID = U.UcakID
WHERE U.UcusID = 5; 

COMMIT TRANSACTION;
PRINT 'Bilet satışı ve UcakKapasite güncellemesi kaydedildi';
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
PRINT 'HATA: İşlem tamamlanamadı değişiklikler geri alındı';
END CATCH;
GO

-- SENARYO 2: BİR UÇUŞ İPTAL EDİLİRSE O UÇUŞA KESİLEN BİLETLER DE İPTAL EDİLMELİ

BEGIN TRANSACTION;
BEGIN TRY 

DELETE FROM Biletler 
WHERE UcusID = 3;
DELETE FROM Ucuslar 
WHERE UcusID = 3;

COMMIT TRANSACTION;
PRINT 'Ucuş ve bağlı biletler silindi';
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
PRINT 'Silme işlemi sırasında hata çıktı değişiklikler geri alındı';
END CATCH;
GO

-- SENARYO 3: BİR UÇAK ARIZALIYSA DURUMU BAKIMDAYA GETİRİLİNCE UÇUŞLARDAN VE BİLETLERDEN TAMAMEN SİLİNMELİDİR

BEGIN TRANSACTION;
BEGIN TRY
DELETE Biletler
FROM Biletler B
INNER JOIN Ucuslar U ON B.UcusID = U.UcusID
WHERE U.UcakID = 7;
DELETE FROM Ucuslar
WHERE UcakID = 7;
UPDATE Ucaklar
SET UcakDurumu = 'Bakimda'
WHERE UcakID = 7;
COMMIT TRANSACTION;
PRINT 'UÇAK ARIZALANDIĞINDA BAĞLI UÇUŞLAR VE BİLETLER İPTAL EDİLDİ';
END TRY 
BEGIN CATCH
ROLLBACK TRANSACTION;
PRINT 'OPERASYON SIRASINDA HATA OLUŞTU VERİLER KORUNDU';
END CATCH;
GO


-- HATA YÖNETİMİNDE BİLEREK HATA ÇIKARMA TRY CATCH İLE YAKALAMA

BEGIN TRANSACTION;
BEGIN TRY

PRINT '--1. Adım çalışıyor.(Uçak Kapasitesi Azaltılıyor)--';
UPDATE Ucaklar
SET UcakKapasite = UcakKapasite - 1
WHERE UcakID = 3;

PRINT '--2. Adım çalışıyor(Olmayan Yolcu ID ile Hata Tetikleniyor)--';
INSERT INTO Biletler (YolcuID, UcusID, KoltukNo, Fiyat)
VALUES (-76, 5, '77B', 3200.00);

COMMIT TRANSACTION;
PRINT '--İşlem başarılı--';
END TRY
BEGIN CATCH
PRINT '-CATCH BLOĞU DEVREYE GİRDİ-';
PRINT 'Sistem hatayı yakaladı. Hata Mesajı: ' + ERROR_MESSAGE();
ROLLBACK TRANSACTION;
PRINT '1. adımdaki kapasite değişimi geri alındı, veri korundu';
END CATCH;
GO