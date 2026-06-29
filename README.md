# ✈️ HavaYolu Rezervasyon ve Filo Yönetim Sistemi

Bu proje, bir havayolu şirketinin operasyonel uçuş verilerini, personel görevlendirmelerini, bilet satışlarını ve filo durumunu yönetmek amacıyla geliştirilmiş gelişmiş bir **İlişkisel Veritabanı (OLTP)** ve **Veri Ambarı (OLAP)** modelidir.

## 📌 Proje Mimarisi ve Bileşenleri

Proje, yazılım mühendisliği ve veritabanı yönetim ilkelerine (ACID) uygun olarak katmanlı bir yapıda tasarlanmıştır:

### 1. Çekirdek Şema (OLTP)
* **Tablolar:** `Ucaklar`, `Ucuslar`, `Yolcular`, `Biletler` ve `Personeller` arasındaki ilişkisel model.
* **Veri Bütünlüğü:** `TC_No` (11 Karakter) kontrolü, benzersiz e-posta kısıtları ve dinamik `CHECK` constraint yapıları.
* **Performans:** Arama hızını optimize eden `IX_Ucuslar_Rota` ve `IX_Yolcular_TCNo` Non-Clustered indeksleri.

### 2. Gelişmiş Veritabanı Programlama (T-SQL)
* **Eşzamanlılık Kontrolü (Concurrency):** Çift koltuk satışını (Overbooking) donanımsal olarak engelleyen `UC_Koltuk` bileşik benzersizlik kısıtı ve `READ COMMITTED` izolasyon seviyesi.
* **Hareket Yönetimi (TCL):** `BEGIN TRANSACTION ... COMMIT / ROLLBACK` ve `TRY...CATCH` blokları ile zırhlanmış kararlı satış ve iptal senaryoları.
* **Gelişmiş Tetikleyiciler (Triggers):** Kapasite kontrolü ve veri güvenliği için otomatik tetiklenen arka plan motorları.

### 3. İş Zekası ve Veri Ambarı (OLAP)
* **Yıldız Şeması (Star Schema):** Stratejik kararlar için tasarlanmış `Fact_Satislar`, `Dim_Musteriler` ve `Dim_Seferler` tabloları.
* **ETL Süreçleri:** Operasyonel verilerin `UPPER()` ve metinsel dönüşümlerle analitik ortama aktarılması (`INSERT / SELECT`).
* **Analitik Sorgular:** `ROLLUP` fonksiyonu kullanılarak hazırlanan rota bazlı net hasılat ve performans raporları.

## 🛠️ Kurulum ve Çalıştırma

1. Projedeki ana şema scriptini ve ardından sırasıyla gelişmiş T-SQL scriptlerini SQL Server Management Studio (SSMS) üzerinde açın.
2. Hedef veritabanını seçerek `F5` ile scriptleri sırasıyla execute edin.
3. OLAP klasöründeki ETL kodlarını çalıştırarak veri ambarı modelini hazır hale getirebilirsiniz.

---
Developed by **aliseren1** 🚀
