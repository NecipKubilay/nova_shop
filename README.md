# NovaShop

NovaShop, Flutter ve Dart ile Android için geliştirilen bir **mini katalog uygulamasıdır**. Kullanıcılar 22 ürünü inceleyebilir, ada ve kategoriye göre arayabilir, ürün detayından adet seçebilir ve sepetlerini düzenleyebilir. Ürün verileri ve görseller uygulamayla birlikte gelir. Katalog çevrimdışı çalışır.

**[Kod mimarisini sıfırdan öğren →](docs/KOD_MIMARISI.md)**

## Ekran görüntüleri

| Ana sayfa | Katalog | Telefon filtresi |
| :---: | :---: | :---: |
| ![Ana sayfa](docs/screenshots/home.png) | ![Ürün kataloğu](docs/screenshots/catalog.png) | ![Telefon kategorisi](docs/screenshots/filter.png) |
| **Ürün detayı** | **Sepet** | **Boş sepet** |
| ![iPhone 15 Pro detayı](docs/screenshots/detail.png) | ![Sepet toplamı](docs/screenshots/cart_items.png) | ![Boş sepet](docs/screenshots/cart.png) |

## Uygulamada neler var?

| Ekran | Yapılabilecekler |
| --- | --- |
| Ana sayfa | Arama yapma, kategori kısayollarıyla kataloğu açma, fotoğraflı ürünleri inceleme ve sepete erişme |
| Katalog | Ürün adına göre arama, kategori filtresi, kartlı ızgara ve liste arasında geçiş |
| Ürün detayı | Görseli, açıklamayı, fiyatı ve stoğu inceleme, adet seçerek sepete ekleme |
| Sepet | Adet değiştirme, ürün çıkarma, TL ve USD toplamlarını ayrı görme |

Sepet bellekte tutulur ve uygulama yeniden başlatıldığında sıfırlanır. Ödeme ve sipariş işlemleri kapsam dışıdır.

## Geliştirme ortamı

| Bileşen | Kullanılan sürüm veya yapı |
| --- | --- |
| Flutter | 3.50.3 Stable |
| Dart | 3.14.3 |
| Uygulama | 1.0.0+1 |
| Test cihazı | Android 16 emülatörü, API 36 |
| Arayüz | Material 3, sistem tercihine göre açık ve koyu tema |
| Bağımlılıklar | Flutter SDK ve testler için SDK içindeki `flutter_test` |

## Android'de çalıştırma

1. Flutter SDK ve Android SDK'nın kurulu olduğundan emin olun. Android Studio'da **Device Manager** üzerinden bir emülatör başlatın veya USB hata ayıklaması açık bir Android cihaz bağlayın.
2. [GitHub deposunu](https://github.com/NecipKubilay/nova_shop) ZIP olarak indirip çıkarın veya `git clone https://github.com/NecipKubilay/nova_shop.git` komutuyla klonlayın. VS Code'da [pubspec.yaml](pubspec.yaml) dosyasının bulunduğu klasörü açın.
3. Bu klasörde bir terminal açıp aşağıdaki komutları sırayla çalıştırın.

```powershell
flutter doctor
flutter pub get
flutter devices
```

4. Android cihazın kimliğini `flutter devices` çıktısından bulun. Örneğin cihaz kimliği `emulator-5554` ise şu komutu çalıştırın.

```powershell
flutter run -d emulator-5554
```

Cihaz kimliği farklıysa komuttaki `emulator-5554` değerini değiştirin. İlk kurulum ve derleme için internet erişimi gerekebilir.

### İlk kullanım kontrolü

**Katalog → Kulaklık** yolunu izleyin. **+** düğmesine bir kez dokunun ve **Sepete ekle** düğmesine basın. Sağ üstteki sepet simgesini açtığınızda iki adet kulaklık için **259,80 TL** görmelisiniz. Çöp kutusu simgesine dokunduğunuzda boş sepet ekranı açılır.

## Test ve derleme

Proje kökünde aşağıdaki komutları ayrı ayrı çalıştırabilirsiniz.

| Komut | İşlev |
| --- | --- |
| `flutter test` | Model, veri okuma, ekran, navigasyon ve sepet testlerini çalıştırır. |
| `flutter analyze` | Statik kod analizi yapar. |
| `flutter build apk --release` | Android APK dosyasını oluşturur. |

13 Aralık 2026 doğrulamasında 26 test geçti. Analiz, `material.dart` için 11 kullanımdan kaldırma bildirimi verdi. Eğitim yönergesindeki paket kısıtı gereği SDK'nın Material kütüphanesi kullanılıyor.

APK çıktısı `build/app/outputs/flutter-apk/app-release.apk` konumundadır. Mevcut Android yapılandırması yerel denemeler için debug anahtarıyla imzalar.

## Veri ve görsel kaynakları

- [WantAPI ürün verileri](https://wantapi.com/products.php) üzerinden alınan 20 ürünün fiyatları USD olarak korundu. Kategoriler ürün türünden türetildi ve her ürüne eğitim amacıyla üç adet stok verildi.
- Kulaklık ve klavye, TL fiyatlı iki eğitim örneğidir. Para birimleri arasında kur dönüşümü yapılmaz.
- [Banner](https://wantapi.com/assets/banner.png) ve ürün görselleri [assets/images](assets/images) altında, ürün kayıtları [products.json](assets/data/products.json) dosyasında bulunur.

## Kaynak kodu

Uygulama [main.dart](lib/main.dart) ile başlar. [app.dart](lib/app.dart) tema, yönlendirme ve ortak sepet durumunu yönetir. Bir ürünün JSON dosyasından ekrana ve sepete nasıl ulaştığını [mimari rehberindeki](docs/KOD_MIMARISI.md) örnek üzerinden takip edebilirsiniz.
