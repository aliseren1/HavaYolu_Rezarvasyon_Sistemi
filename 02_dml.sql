USE HavaYolu_Rezervasyonu;
GO

INSERT INTO Ucaklar (UcakModel, UcakKapasite, UcakDurumu) VALUES 
('Yolcu Uçağı1', 100, 'Aktif'),   
('Yolcu Uçağı2', 100, 'Aktif'),   
('Özel Jet', 10, 'Aktif'),        
('Kargo Uçağı1', 400, 'Aktif'),  
('Mavi Uçak', 75, 'Aktif'),      
('Beyaz Uçak', 80, 'Aktif'),      
('Boeing76', 150, 'Aktif'),     
('Kargo Uçağı2', 400, 'Aktif'),   
('Askeri Uçak', 50, 'Aktif'),     
('Yeni Uçak', 200, 'Aktif'),  
('Fırtına Uçağı', 120, 'Bakimda'), 
('Şimşek Jet', 15, 'Bakimda'),    
('Atlas Kargo', 350, 'Pasif'),    
('Anka Yolcu', 180, 'Pasif');     

INSERT INTO Personeller (Ad, Soyad, Gorev, Maas, Email) VALUES 
('Furkan', 'Yıldız', 'Pilot', 120000, 'furkanyildiz@gmail.com'),
('Doğukan', 'Bağış', 'Pilot', 110000, 'dogukanbagis@gmail.com'),
('Ayşe', 'Kaya', 'Hostes', 45000, 'aysekaya@gmail.com'),
('Fatma', 'Şahin', 'Hostes', 44000, 'fatmasahin@gmail.com'),
('Selin', 'Yılmaz', 'Hostes', 46000, 'selinyilmaz@gmail.com'),
('Hasan', 'Kaya', 'Mühendis', 50000, 'hasankaya@gmail.com'),
('Enis', 'Akada', 'Pilot', 115000, 'enisakada@gmail.com'),
('Ali', 'Şeren', 'Müdür', 80000, 'aliseren@gmail.com'),
('Hakan', 'Öztürk', 'Yer Hizmetleri', 35000, 'hakanozturk@gmail.com'),
('Merve', 'Arslan', 'Hostes', 45000, 'mervearslan@gmail.com');

INSERT INTO Yolcular (Ad, Soyad, TC_No) VALUES 
('Enhar', 'Kayar', '11111111111'),
('Deniz', 'Güngörmüş', '22222222222'),
('Samet', 'Ağbaş', '33333333333'),
('Berkay', 'Mamak', '44444444444'),
('Alemdar', 'Oğuz', '55555555555'),
('Mehdi', 'Yağmur', '66666666666'),
('Abdullah', 'Erdem', '77777777777'),
('Can', 'Aydoğmuş', '88888888888'),
('Abbas', 'Kıran', '99999999999'),
('Ali', 'Akdemir', '10101010101');

INSERT INTO Ucuslar (UcakID, PersonelID, KalkisYeri, VarisYeri) VALUES 
(1, 1, 'İstanbul', 'Ankara'),
(2, 2, 'İstanbul', 'İzmir'),
(3, 7, 'Ankara', 'Antalya'),
(4, 1, 'İzmir', 'Adana'),
(5, 2, 'Antalya', 'Trabzon'),
(6, 7, 'İstanbul', 'Gaziantep'),
(7, 1, 'Ankara', 'Iğdır'),
(8, 2, 'Antalya', 'Konya'),
(9, 7, 'Trabzon', 'İstanbul'),
(10, 1, 'Rize', 'İzmir');

INSERT INTO Biletler (UcusID, YolcuID, KoltukNo, Fiyat) VALUES 
(1, 1, '10A', 2500),
(2, 2, '12B', 1701),
(3, 3, '15C', 1881),
(4, 4, '05A', 2003),
(5, 5, '08D', 1145),
(6, 6, '20F', 1300),
(7, 7, '01A', 4670),
(8, 8, '03B', 1453),
(9, 9, '11C', 1071),
(10, 10, '14E', 1924);
GO