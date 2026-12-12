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

- [ ] Ekranların oluşturulması
- [ ] Navigator.push
- [ ] Navigator.pop
- [ ] MaterialPageRoute
- [ ] Named Routes
- [ ] Route Arguments
- [ ] Navigasyon testleri

### Aşama 4 — Veri Yapıları ve Listeleme

- [ ] Ürün verilerinin incelenmesi
- [ ] Product modeli
- [ ] Yerel JSON veri kaynağı
- [ ] fromJson
- [ ] toJson
- [ ] ProductService
- [ ] Asset yapılandırması
- [ ] ListView.builder
- [ ] Image.asset
- [ ] Ürün arama
- [ ] Ürün filtreleme
- [ ] Veri okuma testleri

### Aşama 5 — Mini Katalog Uygulaması

- [ ] Ekran tasarım planı
- [ ] Ana sayfa
- [ ] Banner
- [ ] Ürün kataloğu
- [ ] GridView
- [ ] Tekrar kullanılabilir ürün kartları
- [ ] Ürün detay ekranı
- [ ] Sepet ekranı
- [ ] Sepete ürün ekleme
- [ ] Sepetten ürün çıkarma
- [ ] Sepet toplam tutarı
- [ ] State yönetimi
- [ ] Boş durumların yönetimi
- [ ] Hata durumlarının yönetimi
- [ ] Nihai UI tasarımı

### Aşama 6 — Test ve Optimizasyon

- [ ] Fonksiyonel testler
- [ ] Model ve servis testleri
- [ ] Widget testleri
- [ ] Navigasyon testleri
- [ ] Sepet testleri
- [ ] Arama ve filtreleme testleri
- [ ] Flutter Analyze
- [ ] Kod formatlama
- [ ] Hata kontrolleri
- [ ] APK derleme
- [ ] Release uygulama testi

### Aşama 7 — GitHub ve Ödev Teslimi

- [ ] README.md hazırlanması
- [ ] Proje adı ve açıklaması
- [ ] Flutter sürümünün belirtilmesi
- [ ] Çalıştırma adımlarının yazılması
- [ ] Uygulama ekran görüntülerinin alınması
- [ ] Public GitHub repository oluşturulması
- [ ] GitHub push işlemi
- [ ] Repository içeriğinin doğrulanması
- [ ] Yönerge gereksinimlerinin son kontrolü
- [ ] GitHub URL teslimi

## 13. Mevcut Proje Durumu

Son güncelleme 12.12.2026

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

Sıradaki konu Aşama 3 kapsamında ekranların oluşturulması ve navigasyon. Eğitim maddelerindeki işaretler örneklerin işlendiğini gösterir. Öğrenme düzeyi ayrıca doğrulanmadı.

## 14. Çalışma Yöntemi

- Her geliştirme öncesi kapsam ve dosyalar açıklanır, kullanıcı onayı alınır.
- Kodun sorumlulukları Türkçe açıklanır ve doğrulanan sonuçlar kaydedilir.
- Sonraki aşama ve Git işlemleri için kullanıcı onayı beklenir.
- Her commit öncesinde git diff --cached ile dosyalar ve içerikler gizli anahtarlar, parolalar ve kişisel bilgiler açısından kontrol edilir. .env.example yalnızca örnek değerler içermelidir.
