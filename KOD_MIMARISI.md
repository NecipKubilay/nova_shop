# NovaShop · Kod mimarisi

[README ve kurulum rehberi](README.md)

**Bir kulaklığın fiyatı JSON dosyasında 12990 yazarken sepette iki kulaklık nasıl 259,80 TL oluyor?**

Bu rehberde aynı ürünü dosyadan ekrana, ekrandan sepete kadar takip edeceğiz.
Her bölümdeki dosya adına tıklayarak ilgili kodu açabilirsiniz.

## İçindekiler

1. [Proje haritası](#harita)
2. [Uygulamanın açılışı](#acilis)
3. [JSON dosyasından ürün listesine](#veri)
4. [Ana sayfa ve katalog](#katalog)
5. [Ekranlar arasında veri taşıma](#gecis)
6. [Adet seçimi ve sepet](#sepet)
7. [Kodu adım adım izleme](#izleme)
8. [Sorun bulma ve testler](#testler)

<a id="harita"></a>

## 1. Proje haritası

**Dart** uygulamanın yazıldığı programlama dilidir.
**Flutter** ise Dart ile ekranları oluşturmamızı ve kullanıcı etkileşimlerini yönetmemizi sağlar.

### Hangi klasörde ne var?

```text
nova_shop/
├── pubspec.yaml        Bağımlılıklar ve yerel dosya yolları
├── android/            Android derleme ayarları
├── assets/
│   ├── data/           Ürün kayıtları
│   └── images/         Banner ve ürün fotoğrafları
├── lib/                Uygulamanın Dart kodu
│   ├── main.dart       Başlangıç
│   ├── app.dart        Uygulama ayarları ve ortak sepet
│   ├── core/           Sabitler, rotalar ve tema
│   ├── models/         Ürünün alanları ve fiyat hesabı
│   ├── services/       JSON okuma ve doğrulama
│   ├── screens/        Sayfalar
│   ├── widgets/        Ortak arayüz parçaları
│   └── state/          Sepet kuralları
├── test/               Otomatik testler
└── docs/screenshots/   Uygulama ekran görüntüleri
```

### İlk kez okuyorsanız

Önce şu üç dosyayı açın. Her biri farklı bir soruya cevap verir.

1. [main.dart](lib/main.dart) — Uygulama nereden başlıyor?
2. [app.dart](lib/app.dart) — İlk ekranı kim seçiyor?
3. [home_screen.dart](lib/screens/home_screen.dart) — İlk ekranda neler görünüyor?

> **VS Code ipucu** · Bir sınıfın veya fonksiyonun adına tıklayıp **F12** tuşuna basın.
> VS Code sizi tanımın yazıldığı dosyaya götürür. **Alt + ←** ile geri dönebilirsiniz.

<a id="acilis"></a>

## 2. Uygulamanın açılışı

### 2.1. İlk çalışan kod

Dart, [main.dart](lib/main.dart) içindeki `main()` fonksiyonundan başlar.
Fonksiyon, bir işlemi adıyla çağırmamızı sağlayan kod bloğudur.

```dart
void main() {
  runApp(const NovaShopApp());
}
```

- `void` bu fonksiyonun bir sonuç değeri döndürmediğini belirtir.
- `runApp` Flutter'a ilk gösterilecek bileşeni verir.
- `const` bileşenin başlangıç ayarlarının sabit olduğunu belirtir. Ekran daha sonra değişebilir.

### 2.2. Ekranın parçaları nasıl birleşiyor?

Flutter'da bir metin, düğme veya sayfa bir **widget** olabilir.
Widget'lar iç içe yerleşir. Bu hiyerarşiye **widget ağacı** denir.

Aşağıdaki şema açılış ekranının temel parçalarını gösterir.
Girintili her satır, üstündeki parçanın içinde yer alır.

```text
NovaShopApp
└── CartScope                   Ortak sepete erişim
    └── MaterialApp             Tema ve ekran geçişleri
        └── HomeScreen          Ana sayfa
            └── Scaffold        Sayfa düzeni
                ├── AppBar
                │   ├── NovaShop başlığı
                │   └── CartIcon
                ├── Gövde
                │   ├── Arama alanı
                │   ├── Banner
                │   └── FutureBuilder
                │       ├── Kategoriler
                │       ├── Öne çıkanlar
                │       └── Senin için
                └── ShopNavigation
                    ├── Ana sayfa
                    ├── Katalog
                    └── Sepet
```

### 2.3. Kodda sık göreceğiniz iki kavram

**`build`** bir widget'ın o anda hangi alt parçaları göstereceğini tarif eder.
Örneğin ürünler yüklenirken ilerleme çubuğu, yüklenince ürün kartları gösterilir.

**`BuildContext`** bir widget'ın ağaçtaki konumunu temsil eder.
`Theme.of(context)` o konumdan erişilen temayı bulur.
`Navigator.of(context)` ise sayfa geçmişini yöneten yapıya ulaşır.

[AppTheme](lib/core/theme/app_theme.dart) açık ve koyu temaları oluşturur.
[NovaShopApp](lib/app.dart) içindeki `ThemeMode.system` telefonun tema tercihini izler.

<a id="veri"></a>

## 3. JSON dosyasından ürün listesine

### 3.1. Ürün nerede saklanıyor?

**Asset**, uygulama paketindeki yerel dosyadır.
[pubspec.yaml](pubspec.yaml) hangi dosyaların pakete ekleneceğini belirtir.
[AssetPaths](lib/core/constants/asset_paths.dart) ürün dosyasının yolunu tutar.

**JSON**, verileri metin olarak saklamaya yarayan bir biçimdir.
[products.json](assets/data/products.json) dosyasının ilk kaydını inceleyelim.

```json
{
  "id": "demo-headphones",
  "name": "Kulaklık",
  "category": "Ses ve müzik",
  "description": "Günlük kullanım için yumuşak kulak yastıklı kablosuz kulaklık.",
  "unitPriceMinor": 12990,
  "stock": 3
}
```

`id` aynı ürünü tekrar bulmayı sağlar. `stock` en fazla kaç adet seçilebileceğini belirtir.
Bu kayıtta `currency` alanı bulunmadığı için model varsayılan olarak `TRY` kullanır.

### 3.2. Metni kim okuyor?

[ProductService](lib/services/product_service.dart) dosyayı okur ve içeriğini ürünlere dönüştürür.
Oklar işlemlerin hangi sırayla gerçekleştiğini gösterir.

```text
assets/data/products.json
          │
          ▼
rootBundle.loadString     Dosyayı metin olarak oku
          │
          ▼
jsonDecode                Metni Dart listesine dönüştür
          │
          ▼
Product.fromJson          Her kayıttan bir ürün oluştur
          │
          ▼
List<Product>             Kullanıma hazır ürünler
          ├── HomeScreen
          └── CatalogScreen
```

Serviste bu akışı başlatan fonksiyon şöyledir.

```dart
Future<List<Product>> loadProducts() async {
  final source = await rootBundle.loadString(AssetPaths.products);
  return parseProducts(source);
}
```

1. `Future<List<Product>>` ürün listesinin daha sonra hazır olacağını bildirir.
2. `async` bu fonksiyonda `await` kullanmaya izin verir.
3. `await` dosya okunana kadar fonksiyonun devamını bekletir. Flutter bu sırada ekranı çizebilir.
4. `parseProducts` metni çözer ve aynı ürün kodunun iki kez kullanılmadığını denetler.

### 3.3. Model ne işe yarıyor?

Bir **sınıf**, aynı türdeki nesnelerin alanlarını ve işlemlerini tanımlar.
[Product](lib/models/product.dart) sınıfından oluşturulan kulaklık bir **nesnedir**.
`product.name` ile adına, `product.stock` ile stoğuna ulaşırız.

- `Product.fromJson` bir kaydı doğrular ve ürün nesnesi oluşturur.
- `product.toJson()` ürünün alanlarını anahtar-değer çiftlerine dönüştürür. Dosyaya yazma işlemi yapmaz.

<details>
<summary>Dart veri tiplerini örneklerle incele</summary>

| Tip | NovaShop örneği |
| --- | --- |
| `String` | Ürün adı gibi bir metin |
| `int` | Stok veya kuruş cinsinden fiyat |
| `bool` | Izgara görünümünün açık olup olmadığı |
| `String?` | Değeri bulunmayabilen görsel yolu |
| `List<Product>` | Sıralı ürün listesi |
| `Set<String>` | Tekrar etmeyen kategori adları |
| `Map<String, int>` | Her para biriminin ayrı toplamı |

`null` bir değerin bulunmadığını ifade eder. Örneğin stok değerinin sıfır olması, stoğun bilinmemesinden farklıdır.

</details>

<a id="katalog"></a>

## 4. Ana sayfa ve katalog

[Ana sayfa](lib/screens/home_screen.dart) ve [katalog](lib/screens/catalog_screen.dart) aynı servisi kullanır.
Her ekran yüklemeyi ayrı başlatır ve sonucu `FutureBuilder` ile izler.

### 4.1. Ana sayfada neden kulaklık kartı yok?

Ana sayfa her kategoriden fotoğrafı bulunan ilk ürünü seçer.
İlk iki seçim **Öne çıkanlar**, kalanlar **Senin için** bölümünde görünür.
Sıralamayı JSON dosyasındaki ürün sırası belirler.

Kulaklığın fotoğraf yolu yoktur. Bu nedenle kulaklık katalogda bir simgeyle görünür.
[ProductImage](lib/widgets/product_quantity_card.dart) fotoğrafı olan ürünlerde `Image.asset` kullanır.
Görsel yüklenemezse yedek bir simge gösterir.

### 4.2. Katalog ne göstereceğine nasıl karar veriyor?

```text
CatalogScreen
└── FutureBuilder
    ├── Yükleniyor      → İlerleme göstergesi
    ├── Okuma hatası    → Tekrar dene
    ├── Liste boş       → Henüz ürün yok
    └── Ürünler hazır
        ├── Arama metni ve kategori filtresi
        ├── Eşleşme yok → Ürün bulunamadı
        └── Eşleşme var
            ├── GridView.builder  → Izgara
            └── ListView.builder  → Liste
```

Her iki görünümde de [ProductTile](lib/widgets/product_tile.dart) ürünün görselini, adını ve fiyatını gösterir.
Görünümü değiştirmek için aynı veriler farklı biçimde yerleştirilir.

### 4.3. Arama ve filtre birlikte nasıl çalışıyor?

- `_query` kullanıcının aradığı metni tutar.
- `_category` seçilen kategori adını tutar. `null` tüm kategorileri kapsar.
- `_grid` sonuçların ızgarada mı listede mi görüneceğini belirler.

**Deneyin.** Katalogda **Ses ve müzik** kategorisini seçip `klav` yazın.
Klavye bu kategoride olmadığı için sonuç çıkmaz. Metni silmeden **Tümü** seçeneğine dokunun.
Klavye görünür. Filtreler değişirken JSON dosyası tekrar okunmaz.

<a id="gecis"></a>

## 5. Ekranlar arasında veri taşıma

**Rota**, Flutter'ın açacağı sayfayı tanımlar.
[AppRoutes](lib/core/routes/app_routes.dart) sayfaların adlarını tek yerde toplar.
[app.dart](lib/app.dart) ise her rota açıldığında hangi ekranın oluşturulacağını belirler.

### 5.1. Hangi ekrandan nereye gidilir?

```text
Ana sayfa
├── Arama veya kategori  → Katalog   /catalog
│   └── Ürün kartı       → Detay     /product
│       └── Sepet simgesi → Sepet    /cart
├── Fotoğraflı kart      → Detay     /product
└── Sepet simgesi        → Sepet     /cart
```

[Alt menü](lib/widgets/shop_navigation.dart) ana sayfa, katalog ve sepete erişim sağlar.
Önceden açılan kataloğa dönüldüğünde o ekranın arama metni ve kategori seçimi korunabilir.

### 5.2. Detay ekranı seçilen ürünü nasıl tanıyor?

Kullanıcı **Katalog → Kulaklık** yolunu izlediğinde ürün kartı şu çağrıyı yapar.

```dart
Navigator.pushNamed<void>(
  context,
  AppRoutes.detail,
  arguments: product,
)
```

- `pushNamed` verilen ada sahip sayfayı geçmişe ekler.
- `arguments` yeni sayfaya gönderilen veridir. Burada kulaklığın `Product` nesnesidir.
- `onGenerateRoute` bu nesneyi `settings.arguments` üzerinden alır ve kontrol eder.

Veri geçerliyse `MaterialPageRoute` ile [ProductDetailScreen](lib/screens/product_detail_screen.dart) açılır.
Veri eksikse veya gereken koşulları sağlamıyorsa kullanıcı hata mesajı görür.

Ana sayfadaki arama da aynı taşıma yöntemini kullanır. Bu kez `CatalogFilter` nesnesi kataloğa
arama metnini veya seçilen kategoriyi götürür.

### 5.3. Geri dönünce ne oluyor?

```text
Sepet açıkken             Geri düğmesinden sonra
──────────────            ──────────────────────
Sepet                     Ürün detayı
Ürün detayı               Katalog
Katalog                   Ana sayfa
Ana sayfa
```

`Navigator.pop(context)` en üstteki ekranı kapatır.
Detay ekranı geçmişte durduğu için orada seçtiğiniz adet korunur.

<a id="sepet"></a>

## 6. Adet seçimi ve sepet

**Durum** veya **state**, kullanıcı işlem yaptıkça değişen bilgidir.
Ürün detayında gördüğünüz adet ve sepetteki adet iki farklı yerde tutulur.

```text
NovaShopApp
├── Ortak durum
│   └── Cart                  Sepete eklenmiş ürünler
│       ├── CartIcon          Toplam adet
│       └── CartScreen        Satırlar ve tutarlar
└── Ekrana özel durum
    ├── CatalogScreen         Arama ve kategori
    └── ProductQuantityCard   Kartta seçilen adet
```

Bu şema verinin kime ait olduğunu gösterir. Tek bir sepeti birden fazla ekran kullanabilir.

### 6.1. Artı düğmesine basınca

[ProductQuantityCard](lib/widgets/product_quantity_card.dart) içindeki `_quantity` başlangıçta 1'dir.
Artı düğmesi `_changeQuantity(1)` çağrısını yapar.

```dart
void _changeQuantity(int delta) {
  setState(() {
    _quantity += delta;
  });
}
```

`delta` değişim miktarıdır. Artı düğmesi 1, eksi düğmesi −1 gönderir.
`setState` değişikliği uygular ve Flutter'a ilgili bölümün yeniden çizilmesi gerektiğini bildirir.

[Product.priceFor](lib/models/product.dart) toplamı tam sayı olarak hesaplar.
`formatPrice` bu değeri para birimiyle birlikte ekranda gösterir.

```text
Birim fiyat       12.990 kuruş
Seçilen adet           2
Toplam            25.980 kuruş  →  259,80 TL
```

**Bu noktada kartta iki adet seçilidir. Başlangıçta boş olan sepet hâlâ boştur.**

### 6.2. Sepete ekle düğmesine basınca

```text
ProductQuantityCard._addToCart
            │  Ürün ve seçilen adet
            ▼
CartScope.change
            │  İsteği uygulamaya iletir
            ▼
NovaShopApp içindeki _change
            │  setState
            ▼
Cart.change
    ├── Stok aşılırsa    → İsteği reddet
    ├── Adet sıfırsa     → Ürün satırını sil
    └── Diğer durumlarda → Satırı ekle veya güncelle
```

[Cart](lib/state/cart.dart) ürünleri `id` değerine göre saklar.
İki kulaklık eklediğinizde sepette bir ürün satırı bulunur. Rozette **2** görünür.

[CartScreen](lib/screens/cart_screen.dart) satır tutarlarını ve `Cart.totals` değerlerini gösterir.
TL ile USD ayrı ayrı toplanır. Kur dönüşümü yapılmaz.

### 6.3. Sepet ekran değişince nasıl korunuyor?

Sepeti [NovaShopApp](lib/app.dart) oluşturur. Bu bileşen ekranların üstünde kaldığından
katalogdan detaya geçerken aynı sepet kullanılmaya devam eder.
Uygulama yeniden başlatıldığında bellekte yeni bir sepet oluşur.

<details>
<summary>StatelessWidget, StatefulWidget ve InheritedWidget arasındaki fark</summary>

- **StatelessWidget** kendisine verilen bilgileri gösterir. Örneğin `ProductTile`, hangi ürünü çizeceğini üst bileşenden alır.
- **StatefulWidget** kendisine bağlı bir `State` nesnesiyle çalışır. Örneğin `ProductQuantityCard` seçilen adedi burada saklar.
- **InheritedWidget** alt bileşenlerin ortak bir bilgiye erişmesini sağlar. NovaShop'ta `CartScope` bu görevi üstlenir.

</details>

<a id="izleme"></a>

## 7. Kodu adım adım izleme

### 7.1. Uygulamada deneyin

1. Boş bir sepetle başlayın. **Katalog → Kulaklık** yolunu izleyin.
2. **+** düğmesine bir kez basın. Kartta **2 adet** ve **259,80 TL** görünür.
3. Ürünü eklemeden sepet simgesine dokunun. Sepet boştur.
4. Geri dönün. Detay ekranında iki adet hâlâ seçilidir.
5. **Sepete ekle** düğmesine iki kez basın. İlk işlem iki adet ekler. İkinci işlem stok sınırına takılır.
6. Sepeti açın. Üç adet stok bulunduğundan dört adet eklenemez. Toplam **259,80 TL** olarak kalır.

### 7.2. Aynı işlemi VS Code'da izleyin

**Kesme noktası**, programın çalışmasını seçtiğiniz satırda durdurur.
Satır numarasının soluna tıklayın ve **F5** ile hata ayıklamayı başlatın.
Program durduğunda **Variables** panelini inceleyin. Devam etmek için **F5** tuşuna tekrar basın.

| Duracağınız yer | İncelenecek değer |
| --- | --- |
| `Product.fromJson` | `json['id']` |
| `onGenerateRoute` | `settings.arguments` |
| `_changeQuantity` | `delta` ve `_quantity` |
| `Cart.change` | `product.id` ve yeni adet |

İlk ürün kaydını inceledikten sonra ilk kesme noktasını kaldırın.
Böylece uygulama kalan her ürün için yeniden durmaz.

Terminalde `flutter run` açıkken küçük bir metin değişikliği yapıp kaydedin.
**r** ile Hot Reload yaptığınızda seçili adet korunur.
**R** ile Hot Restart yaptığınızda uygulama ve bellek içindeki sepet yeniden oluşturulur.

<a id="testler"></a>

## 8. Sorun bulma ve testler

**Ürünler görünmüyorsa** önce dosya yolunu, JSON biçimini ve tekrarlanan ürün kodlarını kontrol edin.
[Servis testlerini açın](test/product_service_test.dart).

**Fiyat yanlışsa** `unitPriceMinor`, `currency` ve `priceFor` alanlarını inceleyin.
[Model testlerini açın](test/product_test.dart).

**Sepet adedi veya toplamı yanlışsa** `Cart.change` ve `Cart.totals` işlemlerini izleyin.
[Sepet testlerini açın](test/cart_test.dart).

**Bir düğme ya da ekran geçişi beklediğiniz gibi çalışmıyorsa** düğmenin hangi fonksiyonu çağırdığına bakın.
[Arayüz ve navigasyon testlerini açın](test/widget_test.dart).

Proje kökünde yalnızca sepet testlerini çalıştırmak için şu komutu kullanın.

```powershell
flutter test test/cart_test.dart
```

Tüm testleri çalıştırmak için `flutter test` yazın.

Dart'a yeni başladıysanız [temel Dart örnekleri](test/dart_basics_test.dart) ile devam edebilirsiniz.
[Ürün adedi eğitim ekranı](lib/screens/product_quantity_screen.dart) önceki alıştırmalardan kalmıştır.
Uygulamanın açılış ekranı `HomeScreen` olduğu için bu eğitim ekranı alt menüde yer almaz.

[Başa dön](#harita) · [Kurulum rehberine dön](README.md#kurulum)
