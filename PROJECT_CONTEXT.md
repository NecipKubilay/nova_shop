# NovaShop — Project Context

## 1. Proje Bilgileri

- Proje adı: NovaShop
- Flutter proje adı: nova_shop
- Proje türü: Mini Katalog Mobil Uygulaması
- Programlama dili: Dart
- Framework: Flutter
- Hedef platform: Android
- Tasarım sistemi: Material Design 3
- State Management: StatefulWidget / setState
- Veri kaynağı: Yerel JSON
- Harici paket kullanımı: Yok
- Ana Git dalı: main (yerel)

## 2. Proje Amacı

Flutter kullanarak profesyonel, modüler, sürdürülebilir ve kullanıcı dostu bir mini ürün katalog uygulaması geliştirmek.

Proje eğitim amaçlıdır. Gerçek bir e-ticaret altyapısı, ödeme sistemi veya backend sunucusu içermez.

## 3. Ödev Gereksinimleri

Referans yönerge: tncMOBİL-YONERGE.txt

### Teknik Gereksinimler

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Android Studio
- Android Emulator veya fiziksel Android cihaz
- Material widget kütüphanesi
- Harici Flutter paketlerinin kullanılmaması

### Öğrenme Gereksinimleri

- Flutter mimarisi
- Dart syntax
- Değişkenler ve veri tipleri
- Fonksiyonlar
- List, Set, Map
- Null Safety
- StatelessWidget
- StatefulWidget
- Widget ağacı ve BuildContext
- Text, Container, Row, Column
- Padding, Margin, Expanded, Align
- Card, ListTile ve butonlar
- Navigator.push ve Navigator.pop
- MaterialPageRoute
- Named Routes
- Route Arguments
- JSON veri modelleme
- fromJson ve toJson
- ListView.builder
- GridView
- Image.asset
- Arama ve filtreleme
- Basit state güncelleme
- Asset yönetimi
- Proje klasörleme mantığı

### Teslim Gereksinimleri

- Çalışan mini katalog uygulaması
- Public GitHub repository
- README.md
- Proje adı ve kısa açıklaması
- Kullanılan Flutter sürümü
- Çalıştırma adımları
- Uygulama ekran görüntüleri
- GitHub repository URL

## 4. Geliştirme Ortamı

- İşletim sistemi: Windows 10 Pro 64-bit
- IDE: Visual Studio Code
- Terminal: PowerShell
- Flutter: 3.50.3 Stable
- Dart: 3.14.3
- DevTools: 2.61.0
- Git: 2.48.1
- Android NDK: 28.2.13676358
- Emülatör: Google Pixel 7
- Android: Android 16 (API 36)
- Emülatör RAM: 3 GB
- Emülatör CPU: 4 çekirdek
- Emülatör depolama: 6 GB

## 5. Proje Mimarisi

```text
nova_shop/
├── android/
├── assets/
│   ├── data/
│   │   └── products.json
│   └── images/
│       ├── banners/
│       └── products/
├── docs/
│   └── screenshots/
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   ├── routes/
│   │   └── theme/
│   ├── models/
│   ├── screens/
│   ├── services/
│   ├── state/
│   ├── utils/
│   ├── widgets/
│   ├── app.dart
│   └── main.dart
├── test/
├── .gitignore
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
├── PROJECT_CONTEXT.md
└── README.md
```

Not: Bu yapı hedef mimariyi göstermektedir. Dosyalar ilgili geliştirme aşamalarında oluşturulacaktır.

## 6. Klasör ve Dosya Sorumlulukları

| Dosya veya klasör | Sorumluluk |
|---|---|
| main.dart | Uygulamanın başlangıç noktası |
| app.dart | MaterialApp ve genel uygulama yapılandırması |
| core/constants | Sabit değerler ve asset yolları |
| core/routes | Navigasyon ve route yapılandırmaları |
| core/theme | Material Design 3 tema yapılandırması |
| models | Veri modelleri ve JSON dönüşümleri |
| screens | Uygulama ekranları |
| services | JSON okuma ve veri işlemleri |
| state | Uygulamanın değişebilir durumuna ilişkin yapı |
| utils | Yardımcı fonksiyonlar |
| widgets | Tekrar kullanılabilir UI bileşenleri |
| assets/data | Yerel JSON dosyaları |
| assets/images | Uygulama görselleri |
| docs/screenshots | Uygulama ekran görüntüleri |
| test | Otomatik testler |
| pubspec.yaml | Proje yapılandırması ve asset tanımları |

## 7. Planlanan Uygulama Ekranları

- HomeScreen
- CatalogScreen
- ProductDetailScreen
- CartScreen

Ekranların nihai tasarımı ve navigasyon yapısı ilgili geliştirme aşamalarında belirlenecektir.

## 8. Uygulama Özellikleri

### Temel Özellikler

- Ana sayfa
- Banner görseli
- Ürün katalog ekranı
- GridView ile ürün kartları
- ListView.builder ile dinamik listeleme
- Ürün detay ekranı
- Yerel ürün görselleri
- Product veri modeli
- JSON veri okuma
- fromJson ve toJson
- Material Design 3 teması
- Asset yönetimi

### Etkileşim Özellikleri

- Ürün arama
- Kategoriye göre filtreleme
- Sepete ürün ekleme
- Sepetten ürün çıkarma
- Sepet toplam tutarının hesaplanması
- StatefulWidget ve setState ile durum güncelleme
- Sayfalar arası veri taşıma

### Kalite Hedefleri

- Tekrar kullanılabilir widget yapısı
- Modüler kod mimarisi
- Farklı ekran boyutlarına uyum
- Boş veri durumlarının yönetimi
- Hata durumlarının yönetimi
- Tutarlı kullanıcı arayüzü
- Temiz ve okunabilir kod

## 9. Veri Kaynakları

### Yönergede Belirtilen Kaynaklar

- Banner: https://wantapi.com/assets/banner.png
- Ürün verileri: https://wantapi.com/products.php

### Opsiyonel Alternatifler

- https://fakestoreapi.com/products
- https://dummyjson.com/products

### Veri Yönetimi Kararları

- Ürün verileri yerel JSON dosyasında saklanacaktır.
- JSON dosyası assets/data/products.json konumunda bulunacaktır.
- Görseller yerel asset olarak kullanılacaktır.
- JSON okuma işlemlerinde Flutter rootBundle kullanılacaktır.
- JSON dönüştürme işlemlerinde dart:convert kullanılacaktır.
- Harici HTTP veya state management paketi kullanılmayacaktır.
- Sepet sistemi başlangıçta bellek üzerinde çalışacaktır.
- Gerçek ödeme ve sipariş altyapısı bulunmayacaktır.

## 10. Kod Standartları

- Dart ve Flutter isimlendirme standartlarına uyulacaktır.
- Sınıf isimleri PascalCase olacaktır.
- Değişken ve fonksiyon isimleri camelCase olacaktır.
- Dosya ve klasör isimleri snake_case olacaktır.
- Sabit isimleri Dart lowerCamelCase standardına uygun olacaktır.
- Girintiler Dart formatter tarafından düzenlenecektir.
- Uygun yerlerde const kullanılacaktır.
- Değişmemesi gereken değişkenlerde final kullanılacaktır.
- Null Safety kurallarına uyulacaktır.
- Tekrar eden kodlardan kaçınılacaktır.
- Widget'lar mümkün olduğunca tekrar kullanılabilir olacaktır.
- Dosyaların sorumlulukları birbirinden ayrılacaktır.
- Gereksiz bağımlılık ve karmaşıklık oluşturulmayacaktır.
- Flutter Analyze uyarıları ve hataları giderilecektir.

## 11. Terminal Komutları

```powershell
# Flutter sürüm kontrolü
flutter --version

# Geliştirme ortamı kontrolü
flutter doctor

# Bağlı cihazları listeleme
flutter devices

# Bağımlılıkları yükleme
flutter pub get

# Android emülatörde çalıştırma
flutter run -d emulator-5554

# Statik kod analizi
flutter analyze

# Kod formatlama
dart format lib test

# Otomatik testleri çalıştırma
flutter test

# Release APK oluşturma
flutter build apk --release

# Klasör mimarisini görüntüleme
tree lib /F /A

# Git durumunu kontrol etme
git status
```

Flutter terminal üzerinden çalışırken:

- r: Hot Reload
- R: Hot Restart
- q: Uygulamayı durdurma

## 12. Geliştirme Yol Haritası

### Aşama 1 — Kurulum ve Temel Yapı

- [x] Git kurulumu
- [x] Flutter ve Dart SDK kurulumu
- [x] PATH yapılandırması
- [x] Flutter Doctor kontrolü
- [x] Android Studio kurulumu
- [x] Android SDK kurulumu
- [x] Android lisanslarının onaylanması
- [x] Donanımsal sanallaştırma kontrolü
- [x] AVD dosyalarının D diskine yönlendirilmesi
- [x] Pixel 7 emülatörünün oluşturulması
- [x] ADB bağlantısının doğrulanması
- [x] VS Code Flutter ve Dart eklentileri
- [x] Flutter projesinin oluşturulması
- [x] Android NDK kurulum hatasının çözülmesi
- [x] İlk Flutter sayaç uygulamasının çalıştırılması
- [ ] Flutter mimarisinin kavranması
- [ ] Widget mantığının kavranması
- [x] Hello World temel ekranı
- [x] Hot Reload testi
- [x] Hot Restart testi

### Aşama 2 — Dart ve UI Temelleri

- [x] Profesyonel proje klasör mimarisi
- [x] Klasör mimarisi doğrulaması
- [x] İlk Flutter Analyze kontrolü
- [x] PROJECT_CONTEXT.md
- [x] main.dart yapılandırması
- [x] app.dart yapılandırması
- [x] Git yapılandırması ve ilk commit
- [x] Dart syntax
- [x] Değişkenler ve veri tipleri
- [x] Fonksiyonlar
- [x] List, Set, Map
- [x] Null Safety
- [x] StatelessWidget
- [x] StatefulWidget
- [x] MaterialApp
- [x] Scaffold
- [x] Widget ağacı
- [x] BuildContext
- [x] Text ve Container
- [x] Row ve Column
- [x] Padding ve Margin
- [x] Expanded ve Align
- [x] Card ve ListTile
- [x] Butonlar ve ikonlar
- [x] Material Design 3 tema yapılandırması

### Aşama 3 — Sayfalar ve Navigasyon

- [x] Ekranların oluşturulması
- [x] Navigator.push
- [x] Navigator.pop
- [x] MaterialPageRoute
- [x] Named Routes
- [x] Route Arguments
- [x] Navigasyon testleri

### Aşama 4 — Veri Yapıları ve Listeleme

- [x] Ürün verilerinin incelenmesi
- [x] Product modeli
- [x] Yerel JSON veri kaynağı
- [x] fromJson
- [x] toJson
- [x] ProductService
- [x] Asset yapılandırması
- [x] ListView.builder
- [x] Image.asset
- [x] Ürün arama
- [x] Ürün filtreleme
- [x] Veri okuma testleri

### Aşama 5 — Mini Katalog Uygulaması

- [x] Ekran tasarım planı
- [x] Ana sayfa
- [x] Banner
- [x] Ürün kataloğu
- [x] GridView
- [x] Tekrar kullanılabilir ürün kartları
- [x] Ürün detay ekranı
- [x] Sepet ekranı
- [x] Sepete ürün ekleme
- [x] Sepetten ürün çıkarma
- [x] Sepet toplam tutarı
- [x] State yönetimi
- [x] Boş durumların yönetimi
- [x] Hata durumlarının yönetimi
- [x] Nihai UI tasarımı

### Aşama 6 — Test ve Optimizasyon

- [x] Fonksiyonel testler
- [x] Model ve servis testleri
- [x] Widget testleri
- [x] Navigasyon testleri
- [x] Sepet testleri
- [x] Arama ve filtreleme testleri
- [x] Flutter Analyze
- [x] Kod formatlama
- [x] Hata kontrolleri
- [x] APK derleme
- [x] Release uygulama testi

### Aşama 7 — GitHub ve Ödev Teslimi

- [x] README.md hazırlanması
- [x] Proje adı ve açıklaması
- [x] Flutter sürümünün belirtilmesi
- [x] Çalıştırma adımlarının yazılması
- [x] Uygulama ekran görüntülerinin alınması
- [x] Public GitHub repository oluşturulması
- [ ] GitHub push işlemi
- [ ] Repository içeriğinin doğrulanması
- [ ] Yönerge gereksinimlerinin son kontrolü
- [ ] GitHub URL teslimi

## 13. Mevcut Proje Durumu

Son güncelleme 13.12.2026

- Aşama 2.1 kapsamında main.dart uygulamayı başlatır. app.dart içinde NovaShopApp, Material 3 teması ve Hello World ekranı bulunur.
- Doğrudan bağımlılıklar Flutter ve flutter_test SDK bileşenleridir. Lint kuralları analysis_options.yaml içinde tanımlıdır.
- flutter test --no-pub ile bir widget testi geçti.
- flutter analyze --no-pub iki bilgi bildirimi verdi. SDK, app.dart ve widget_test.dart içindeki flutter/material.dart için material_ui öneriyor. Yönerge gereği SDK kütüphanesi korundu.
- Android 16 emulator-5554 üzerinde debug APK çalıştı. Hot Reload değişiklik olmadan tamamlandı (0 kütüphane). Hot Restart başarılı oldu. Görsel değişiklik ve durum koruma sınanmadı.
- Katalog ekranları, JSON ve görseller henüz hazırlanmadı.

- Aşama 2.2 kapsamında yerel main dalı oluşturuldu. GitHub bağlantısı ve push teslim aşamasına bırakıldı.
- git check-ignore ile .env, imzalama dosyaları ve servis hesabı örneklerinin dışlandığı, .env.example ve assets/data/products.json yollarının izlenebilir olduğu doğrulandı.

- Aşama 2.3 kapsamında test/dart_basics_test.dart içinde fiyat, kategori ve stok örnekleriyle Dart temelleri işlendi. Üç eğitim testi ve mevcut widget testi geçti. Analizde önceki iki Material bildirimi devam ediyor.

- Aşama 2.4 kapsamında NovaShopApp, ProductQuantityScreen ekranını açıyor. Kulaklık adedi setState ile güncelleniyor ve en az 1 olarak tutuluyor. Örnek ekran yerel ürün verisine veya sepete bağlı değil.
- Beş test geçti. Analizde flutter/material.dart için üç bilgi bildirimi var. Debug uygulaması emulator-5554 üzerinde başlatıldı. Düğme davranışları widget testiyle doğrulandı.

- Aşama 2.5 kapsamında ürün kartında kategori, açıklama, birim fiyat, stok sınırı, toplam ve geçici sepet mesajı uygulandı. Eğitim verileri sabit. Sepet kaydı yapılmıyor.
- 320 × 480 ekran testi dahil altı test geçti. Analizde üç Material bildirimi sürüyor. Debug uygulaması emulator-5554 üzerinde başlatıldı.

- Aşama 2.6 kapsamında lib/core/theme/app_theme.dart içinde indigo tabanlı açık ve koyu temalar tanımlandı. Uygulama sistem tercihini izliyor.
- Yedi test geçti. Widget testinde tema değiştiğinde adet ve toplam korundu. Analizde dört Material bildirimi sürüyor. Debug uygulaması emulator-5554 üzerinde başlatıldı.

- Aşama 3.1 kapsamında HomeScreen başlangıç ekranı oldu. CatalogScreen örnek ürünü, CartScreen boş sepeti gösteriyor. HomeScreen, ProductDetailScreen ve korunan ProductQuantityScreen ortak ProductQuantityCard bileşenini kullanıyor.
- On test geçti. Analiz dokuz Material kullanım bildirimi verdi. Debug uygulaması emulator-5554 üzerinde başlatıldı. Ekranlar arası geçiş ve sepet kaydı henüz uygulanmadı.

- Aşama 3.2 ve 3.3 kapsamında ana sayfa → katalog → detay → sepet geçişleri Navigator.push ve MaterialPageRoute ile kuruldu. Sepetteki alışverişe devam düğmesi Navigator.pop ile detaya döner. Sepet kaydı henüz yok.
- 11 test geçti. Yeni widget testi dönüşte detay adedinin korunduğunu doğruladı. Analizde 9 Material bilgi bildirimi sürüyor. Android 16 emulator-5554 üzerinde debug uygulamasında ileri geçişler ve Android geri tuşuyla üç adımda ana sayfaya dönüş ADB ile doğrulandı. Manuel görsel inceleme bekliyor.

- Aşama 3.4–3.6 tamamlandı. AppRoutes rota adlarını tutuyor. MaterialApp içinde routes ve onGenerateRoute geçişleri yönetiyor. Katalog, örnek ürünün beş alanını ProductArguments ile detay kartına iletiyor. Sepet hâlâ önizleme aşamasında.
- 13 test geçti. Rota adları, farklı ürün bilgileri, eksik ve yanlış tipte argümanlar ile geri dönüşler sınandı. Analizde dokuz Material bilgi bildirimi sürüyor. Android 16 emulator-5554 üzerinde ADB ile ana sayfadan sepete geçiş ve üç geri tuşuyla dönüş doğrulandı. Manuel görsel inceleme bekliyor.

- Aşama 4 tamamlandı. ProductService, yerel JSON dosyasını rootBundle ve dart:convert ile okuyor. Product modeli rota argümanı olarak kullanılıyor. ListView.builder ile katalog, Image.asset ile görseller, ada göre arama ve kategori filtresi uygulandı.
- WantAPI üzerinden alınan 20 ürünün USD fiyatları korundu. Kategoriler ürün türünden türetildi, stoklar örnek olarak 3 seçildi. İki TL eğitim ürünü de katalogda tutuldu. Fiyatlar en küçük para biriminde saklanıyor. Sepet toplamları için farklı para birimleri ayrı ele alınmalı.
- 19 test geçti. Analizde 9 Material bilgi bildirimi sürüyor. Android 16 emülatöründe katalog, Telefon filtresi ve iPhone 15 Pro detayı ADB ile doğrulandı. Banner indirildi, ana sayfada gösterimi Aşama 5 kapsamında.
- Kullanıcı commit işlemini proje sonuna erteledi. Git geçmişinde değişiklik yapılmadı.

- Aşama 5 tamamlandı. Ana sayfada banner, öne çıkan ürün ve yatay ürün seçkisi var. Katalog GridView ve liste arasında geçişi destekliyor. Ürün detayı, alt navigasyon, sepet rozeti, stok sınırı ve bellek içi sepet uygulandı. NovaShopApp setState ile CartScope üzerinden ekranları güncelliyor. TL ve USD toplamları ayrı hesaplanıyor.
- 21 test geçti. 21 Dart dosyası biçimlendirildi. Analizde 11 Material bilgi bildirimi var. Android 16 emülatöründe sepete ekleme, iki adet için 259,80 TL toplam, rozet ve silme sonrası boş sepet doğrulandı. Manuel görsel inceleme ve release testi bekliyor.

- 13.12.2026 Aşama 6 tamamlandı. Yeniden yüklemede setState, kısa ekranda klavye, başlık boyutları ve sepet değişince eski mesajın temizlenmesi düzeltildi. 25 test geçti. 21 Dart dosyası biçim kontrolünden geçti. flutter analyze --no-pub yalnızca 11 material.dart deprecated_member_use bildirimiyle kod 1 döndürdü. Yönerge gereği paket eklenmedi.
- Android 16 API 36 üzerinde Hot Reload ile başlık ve bağlantı güncellendi, 2 adet ve 259,80 TL korundu. Hot Restart sonrasında 1 adet ve 129,90 TL doğrulandı. Ana sayfa, katalog, detay, dolu ve boş sepet görsel olarak incelendi. Koyu tema ve 320 × 480 görünüm widget testleriyle kontrol edildi.
- build/app/outputs/flutter-apk/app-release.apk (57,7 MB) mevcut debug anahtarıyla derlendi. Emülatöre kuruldu ve çalıştırıldı. Son düzeltmeden sonra ekleme, silme ve geçici mesajın kaybolması tekrar doğrulandı. Fiziksel cihaz testi yapılmadı.

- 13.12.2026 Aşama 7 kapsamında Türkçe README.md ve başlangıç düzeyinde docs/KOD_MIMARISI.md hazırlandı. Flutter 3.50.3 Stable ve Dart 3.14.3 sürümleri, 48 yerel bağlantı ve örnek JSON kaydı doğrulandı. Uygulama kodu değişmedi.

- 13.12.2026 Ana sayfa, katalog ve detay kartlarında 1024 × 1024 fotoğraflar kart genişliğinde kare alana yerleştirildi. Gri dolgu kaldırıldı. 25 test geçti, analizde 11 Material bildirimi sürüyor. Android emülatöründe açık ve koyu temada debug sürümü görsel olarak kontrol edildi. Önceki release APK bu düzenlemeyi içermiyor.

- 13.12.2026 Ana sayfadaki örnek ürün kartı kaldırıldı. Arama ve kategori kısayolları CatalogFilter ile kataloğa aktarılıyor. Fotoğraflı ürünler iki sütunda gösteriliyor. Adet seçimi detay ekranında. 26 test geçti. Analizde 11 Material bildirimi sürüyor. Android emülatöründe açık ve koyu tema ile Telefon filtresi kontrol edildi. Release APK henüz güncellenmedi.

- 14.12.2026 Android emülatöründen alınan altı ekran görüntüsü README'ye eklendi. Public depo https://github.com/NecipKubilay/nova_shop adresinde oluşturuldu.

## 14. Çalışma Yöntemi

- Her geliştirme öncesi kapsam ve dosyalar açıklanır, kullanıcı onayı alınır.
- Kodun sorumlulukları Türkçe açıklanır ve doğrulanan sonuçlar kaydedilir.
- Sonraki aşama ve Git işlemleri için kullanıcı onayı beklenir.
- Her commit öncesinde git diff --cached ile dosyalar ve içerikler gizli anahtarlar, parolalar ve kişisel bilgiler açısından kontrol edilir. .env.example yalnızca örnek değerler içermelidir.
