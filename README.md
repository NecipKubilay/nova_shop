# NovaShop

NovaShop, Android’de 22 ürünü internet bağlantısı olmadan inceleyebileceğiniz bir mini katalog uygulamasıdır. Ürünleri arayabilir, fiyatlarını karşılaştırabilir ve sepetinizi düzenleyebilirsiniz. Sepet uygulama yeniden başlatıldığında sıfırlanır. Gerçek sipariş veya ödeme işlemi yapılmaz.

**[Sıfırdan kurulum ve çalıştırma rehberine git](#kurulum)**

## 1. Ana sayfa

NovaShop’u açtığınızda **Öne çıkanlar** ve **Senin için** bölümlerinde farklı kategorilerden ürünler görürsünüz. Bir ürüne dokunarak detaylarını inceleyebilir, arama çubuğuna ürün adını yazabilir veya **Tümünü gör** ile kataloğu açabilirsiniz.

<p align="center">
  <a href="docs/screenshots/home.png"><img src="docs/screenshots/home.png" width="250" alt="Ana sayfada kategori kısayolları ve öne çıkan ürünler"></a>
</p>

## 2. Ürün kataloğu

Katalogda her kartta ürünün görseli, adı ve fiyatı yer alır. Sağ üstteki simgeye dokunarak iki sütunlu kart görünümü ile liste görünümü arasında geçiş yapabilirsiniz.

<p align="center">
  <a href="docs/screenshots/catalog.png"><img src="docs/screenshots/catalog.png" width="250" alt="Ürünlerin fotoğraf, ad ve fiyatlarıyla iki sütunda gösterildiği katalog"></a>
</p>

## 3. Arama ve kategori filtresi

Kategorilerden **Telefon** seçildiğinde katalogda yalnızca telefonlar görünür. Arama çubuğuna “Pro” yazarsanız sonuçlar bu kategoride adında “Pro” geçen modellerle sınırlanır. Tüm ürünlere dönmek için arama metnini silip **Tümü** seçeneğine dokunabilirsiniz.

<p align="center">
  <a href="docs/screenshots/filter.png"><img src="docs/screenshots/filter.png" width="250" alt="Telefon kategorisi seçildiğinde listelenen iPhone modelleri"></a>
</p>

## 4. Ürün detayı

Bir ürün kartına dokunduğunuzda ürünün büyük görseli, açıklaması, birim fiyatı ve stok bilgisi açılır. Sayfayı aşağı kaydırıp **+** ve **−** düğmeleriyle adedi değiştirdiğinizde toplam tutar güncellenir. **Sepete ekle** düğmesiyle seçtiğiniz miktarı sepete aktarabilirsiniz.

<p align="center">
  <a href="docs/screenshots/detail.png"><img src="docs/screenshots/detail.png" width="250" alt="iPhone 15 Pro görseli, açıklaması, fiyatı ve stok bilgisi"></a>
</p>

## 5. Sepetim

Sepette ürünlerin adetlerini değiştirebilir veya çöp kutusu simgesiyle bir ürünü tamamen çıkarabilirsiniz. Her değişiklikte sepet toplamı güncellenir. Sepetinizde hem TL hem de USD ile fiyatlandırılan ürünler varsa her para biriminin toplamı ayrı gösterilir.

<p align="center">
  <a href="docs/screenshots/cart_items.png"><img src="docs/screenshots/cart_items.png" width="250" alt="Sepette bir adet iPhone 15 Pro ve 999,00 USD toplam tutar"></a>
</p>

## 6. Boş sepet

Henüz ürün eklemediğinizde veya son ürünü çıkardığınızda **Sepetin boş** mesajı görünür. **Alışverişe devam et** düğmesi sizi önceki ekrana götürür. Alt menüdeki **Katalog** seçeneğiyle de ürünlere dönebilirsiniz.

<p align="center">
  <a href="docs/screenshots/cart.png"><img src="docs/screenshots/cart.png" width="250" alt="Sepetin boş mesajı ve Alışverişe devam et düğmesi"></a>
</p>

<a id="kurulum"></a>

## Sıfırdan kurulum ve çalıştırma

Bu rehber Windows’ta PowerShell ve VS Code kullanarak NovaShop’u bir Android emülatöründe veya telefonda çalıştırmayı anlatır. Proje **Flutter 3.50.3 Stable** ve **Dart 3.14.3** ile geliştirildi. İlk kurulum ve derleme için internet bağlantısı gerekir.

Flutter ve Android ortamınız hazırsa [projeyi indirme adımına](#4-projeyi-indirin) geçebilirsiniz.

### 1. Flutter ve VS Code’u kurun

1. [Git for Windows](https://git-scm.com/download/win) ve [Visual Studio Code](https://code.visualstudio.com/download) uygulamalarını kurun.
2. VS Code’da `Ctrl + Shift + X` ile eklentileri açın. **Dart Code** tarafından yayımlanan **Flutter** eklentisini kurun. Dart eklentisi de birlikte kurulur.
3. `Ctrl + Shift + P` ile komut paletini açıp **Flutter: New Project** komutunu seçin. SDK konumu sorulduğunda **Download SDK** seçeneğine basın.
4. Kullanıcı hesabınızın yazma izni olan bir klasör seçin. **Clone Flutter** ile indirmeyi başlatın. Ardından **Add SDK to PATH** seçeneğini kullanın. Proje şablonu ekranını `Esc` ile kapatın. NovaShop’un mevcut dosyalarını kullanacağız.
5. VS Code’u ve açık terminalleri kapatıp yeniden açın. **Terminal → New Terminal** menüsünden bir PowerShell terminali açın.

```powershell
git --version
flutter --version
```

İki komut da sürüm bilgisi göstermelidir. Flutter SDK, Dart’ı da içerir. [pubspec.yaml](pubspec.yaml) dosyasındaki `^3.14.3` koşulu Dart 3.14.3 veya daha yeni bir Dart 3 sürümü gerektirir.

[Flutter’ın resmî VS Code kurulum rehberi](https://docs.flutter.dev/install/with-vs-code)

### 2. Android geliştirme araçlarını hazırlayın

[Android Studio](https://developer.android.com/studio) uygulamasını kurup ilk açılıştaki kurulum sihirbazını tamamlayın. Karşılama ekranında **More Actions → SDK Manager** yolunu izleyin. Bir proje açıksa **Tools → SDK Manager** menüsünü kullanın.

- **SDK Platforms** sekmesinde Android 16 (API 36) platformunu seçin.
- **SDK Tools** sekmesinde Android SDK Build-Tools, Android SDK Command-line Tools, Android SDK Platform-Tools, Android Emulator, CMake ve NDK (Side by side) bileşenlerini seçin.
- **Apply** ile kurulumu tamamlayın.

PowerShell’de ilk komutu çalıştırın ve lisansları okuyup kabul edin. Ardından ikinci komutla kurulumu kontrol edin.

```powershell
flutter doctor --android-licenses
flutter doctor -v
```

Çıktıda özellikle **Flutter** ve **Android toolchain** satırlarını kontrol edin. Yalnızca Android için çalışıyorsanız Windows masaüstü geliştirmesine ait Visual Studio uyarısı bu adımı engellemez.

[Flutter’ın resmî Android kurulum rehberi](https://docs.flutter.dev/platform-integration/android/setup)

### 3. Bir Android cihaz hazırlayın

Aşağıdaki iki seçenekten birini kullanın.

**Emülatörle çalıştırmak için** Android Studio’nun karşılama ekranında **More Actions → Virtual Device Manager** menüsünü açın. Bir proje açıksa **Tools → Device Manager** yolunu izleyin. **Create Virtual Device** ile bir telefon modeli seçin. Android 16 (API 36) sistem görüntüsünü indirip **Finish** ile cihazı oluşturun. Cihazın yanındaki ▶ düğmesine basın ve Android ana ekranı açılana kadar bekleyin.

**Kendi telefonunuzda çalıştırmak için** geliştirici seçeneklerinden USB hata ayıklamayı açın. Telefonunuzu veri aktarabilen bir USB kablosuyla bilgisayara bağlayın. Telefonda çıkan hata ayıklama iznini kendi bilgisayarınız için onaylayın.

### 4. Projeyi indirin

PowerShell’de projeyi saklamak istediğiniz klasörü açın ve şu komutları çalıştırın.

```powershell
git clone https://github.com/NecipKubilay/nova_shop.git
cd nova_shop
```

Alternatif olarak GitHub’da **Code → Download ZIP** seçeneğiyle projeyi indirip arşivi çıkarabilirsiniz. Bu durumda klonlama komutlarını atlayın.

VS Code’da **File → Open Folder** ile içinde `pubspec.yaml`, `lib` ve `assets` bulunan klasörü açın. **Terminal → New Terminal** ile bu klasörde bir terminal başlatın.

### 5. Bağımlılıkları hazırlayın ve uygulamayı başlatın

```powershell
flutter pub get
flutter devices
```

İlk komut projenin bağımlılıklarını hazırlar. İkinci komut bağlı cihazları listeler. Android satırındaki cihaz kimliğini bulun. Örneğin kimlik `emulator-5554` ise şu komutu çalıştırın.

```powershell
flutter run -d emulator-5554
```

Cihazınızın kimliği farklıysa komuttaki `emulator-5554` değerini değiştirin. İlk derlemede Gradle gerekli dosyaları indirirken birkaç dakika bekleyebilirsiniz.

**NovaShop açıldığında** ana sayfadaki arama alanını, kategorileri ve ürün kartlarını görmelisiniz. **Telefon** kategorisine dokunarak filtrelenmiş kataloğu açabilirsiniz. Uygulamayı durdurmak için terminalde `q` tuşuna basın.

<details>
<summary>Kurulum sırasında sorun yaşarsanız</summary>

| Sorun | Çözüm |
| --- | --- |
| PowerShell `flutter` komutunu tanımıyor | Flutter SDK’nın `bin` klasörünün Windows kullanıcı değişkenlerindeki `Path` listesine eklendiğini kontrol edin. VS Code’u yeniden açın. |
| `No pubspec.yaml file found` mesajı çıkıyor | Terminalde `Get-Location` ile bulunduğunuz klasörü kontrol edin. `pubspec.yaml` dosyasının yer aldığı klasöre geçin. |
| Android cihaz listede görünmüyor | Emülatörün tamamen açıldığını veya telefonda USB izninin verildiğini kontrol edip `flutter devices` komutunu tekrar çalıştırın. |
| Android lisansları kabul edilemiyor | SDK Manager’da Android SDK Command-line Tools bileşenini kurup `flutter doctor --android-licenses` komutunu tekrarlayın. |

</details>
