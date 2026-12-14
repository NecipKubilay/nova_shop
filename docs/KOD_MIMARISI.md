# NovaShop kod mimarisi · İlk satırdan sepete

[Kök README ve çalıştırma adımları](../README.md)

**Bir kulaklığın fiyatı dosyada 12990 yazarken sepette nasıl 259,80 TL oluyor?** Bu rehberde uygulamayı açıp iki adet kulaklık ekleyen bir kullanıcının adımlarını izleyeceğiz. Her bölümde ilgili dosyayı açarak ekranda gördüğünüz davranışın kodunu bulabilirsiniz.

İlk okumada uygulamayı çalıştırmanız şart değil. Dosya bağlantılarını sırayla açın. VS Code'da bir isim aramak için **Ctrl+F**, tüm projede aramak için **Ctrl+Shift+F** kullanın. Bir sınıfın üzerine gelip **F12** tuşuna basarak tanımına gidebilirsiniz.

## 1. Önce uygulamanın haritasını çıkaralım

**Dart** kodu yazdığımız dil, **Flutter** ise bu koddan mobil arayüz oluşturan araç takımıdır. Bir **widget**, ekranda ne gösterileceğini tarif eden yapı taşıdır. Bir yazı, bir düğme veya bütün bir sayfa widget olabilir.

Bir dosyanın görevi, genellikle bulunduğu klasörden anlaşılır.

| Konum | Hangi soruya cevap verir? | İlk bakılacak dosya |
| --- | --- | --- |
| `lib/` | Uygulama nereden başlar? | [main.dart](../lib/main.dart) |
| `lib/core/` | Rota adları, renkler ve dosya yolları nerede tanımlı? | [app_routes.dart](../lib/core/routes/app_routes.dart), [app_theme.dart](../lib/core/theme/app_theme.dart), [asset_paths.dart](../lib/core/constants/asset_paths.dart) |
| `assets/` | Ürün kayıtları ve görseller nerede? | [products.json](../assets/data/products.json) |
| `lib/models/` | Bir ürünün hangi bilgileri var? | [product.dart](../lib/models/product.dart) |
| `lib/services/` | Dosyayı kim okur ve hatalı kayıtları kim denetler? | [product_service.dart](../lib/services/product_service.dart) |
| `lib/screens/` | Ekranda hangi parçalar yan yana gelir? | [catalog_screen.dart](../lib/screens/catalog_screen.dart) |
| `lib/widgets/` | Farklı ekranlarda aynı kartı nasıl kullanırız? | [product_tile.dart](../lib/widgets/product_tile.dart) |
| `lib/state/` | Ekran değişince sepet nasıl korunur? | [cart.dart](../lib/state/cart.dart) |
| `test/` | Beklenen davranışları nasıl kontrol ederiz? | [widget_test.dart](../test/widget_test.dart) |

**Mimari**, bu sorumlulukların dosyalar arasında nasıl paylaşıldığını ve parçaların nasıl iletişim kurduğunu anlatır. Örneğin ürünün fiyatını düzenlemek için veriye, fiyatın yazım biçimini değiştirmek için modele, yazının büyüklüğünü değiştirmek için arayüze bakarız.

## 2. Uygulama nasıl açılıyor?

[main.dart](../lib/main.dart) içindeki başlangıç fonksiyonu yalnızca şu işi yapar.

```dart
void main() {
  runApp(const NovaShopApp());
}
```

- **Fonksiyon**, adıyla çağrılabilen bir işlem grubudur. Dart çalışmaya `main()` fonksiyonundan başlar. `void`, fonksiyonun çağırana bir sonuç değeri vermediğini belirtir.
- `runApp`, Flutter'a ekrana yerleştirilecek ilk widget'ı verir.
- `const`, burada widget'ın başlangıç ayarlarının derleme sırasında sabit olduğunu belirtir. Kullanıcı işlem yaptığında ekran yine değişebilir.

[NovaShopApp](../lib/app.dart), uygulamanın en üstteki widget'ıdır. Widget'ların birbirinin içine yerleştirilmesiyle oluşan yapıya **widget ağacı** denir. Aşağıdaki çizim ilk açılışı sadeleştirir.

```text
NovaShopApp
└── CartScope                  Ortak sepete erişim
    └── MaterialApp            Tema ve sayfalar arası geçiş
        └── HomeScreen         İlk açılan sayfa
            └── Scaffold       Sayfanın yerleşimi
                ├── AppBar                 Üst başlık
                ├── body                   Banner ve ürünler
                └── ShopNavigation         Alt menü
```

Bir widget'ın `build(BuildContext context)` fonksiyonu, o anda gösterilecek alt parçaları tarif eder. **BuildContext**, widget'ın ağaçtaki konumunu temsil eder. Örneğin `Theme.of(context)` bu konumdan erişilen temayı, `Navigator.of(context)` sayfa geçişlerini yöneten yapıyı bulur.

[AppTheme](../lib/core/theme/app_theme.dart), açık ve koyu renkleri üretir. `MaterialApp` içindeki `ThemeMode.system` seçimi telefonun tema tercihini izler.

## 3. Bir JSON kaydı nasıl ürüne dönüşüyor?

**Asset**, uygulama paketine eklenen yerel dosyadır. [pubspec.yaml](../pubspec.yaml), Flutter'a JSON dosyasını ve görsel klasörlerini pakete eklemesini söyler. **JSON**, veriyi anahtar ve değerlerle saklayan metin biçimidir. [Kataloğun](../assets/data/products.json) ilk kaydına bakalım.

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

**Sınıf**, benzer nesnelerin taşıdığı bilgileri ve yapabildiği işlemleri tarif eder. [Product](../lib/models/product.dart) bir sınıftır. Bu kayıttan üretilen kulaklık, o sınıfın bir örneğidir. `product.name` ile ürün adına, `product.stock` ile stok sayısına erişilir.

| Kodda gördüğünüz tip | Anlamı | Örnek |
| --- | --- | --- |
| `String` | Metin | `'Kulaklık'` |
| `int` | Tam sayı | `12990` |
| `String?` | Metin veya değer bulunmadığını belirten `null` | `imagePath` |
| `List<Product>` | Sıralı ürün listesi | Katalog |
| `Set<String>` | Tekrar etmeyen metinler | Ürün kodları |
| `Map<String, int>` | Bir metin anahtarına karşılık bir tam sayı | Para birimine göre toplamlar |

[ProductService](../lib/services/product_service.dart) içindeki iki işlemi sırayla izleyin.

```dart
Future<List<Product>> loadProducts() async {
  final source = await rootBundle.loadString(AssetPaths.products);
  return parseProducts(source);
}
```

1. `AssetPaths.products`, JSON dosyasının yoludur. `rootBundle.loadString` paketteki dosyayı metin olarak okur.
2. Okuma zaman alabilir. `Future<List<Product>>` daha sonra hazır olacak bir ürün listesini temsil eder. `async` fonksiyon içinde `await` kullanmamızı sağlar. `await` okuma tamamlanana kadar bu fonksiyonun devamını bekletir. Flutter bu sırada ekranı çizebilir.
3. `parseProducts`, Dart'ın `dart:convert` kütüphanesindeki `jsonDecode` ile metni liste ve anahtar-değer yapılarına dönüştürür.
4. `Product.fromJson` her kaydın alanlarını kontrol eder ve bir ürün oluşturur. Servis aynı ürün kodunu ikinci kez görürse `FormatException` ile veri hatasını bildirir.
5. Ters yönde `product.toJson()` alanları bir Dart haritasına dönüştürür. Bu işlem tek başına diske yazmaz. Sepetteki değişiklikler ürün dosyasını değiştirmez.

Kulaklık kaydında `currency` bulunmadığı için model `TRY` kullanır. `imagePath` eksik olduğu için [ProductImage](../lib/widgets/product_quantity_card.dart) bir kulaklık simgesi gösterir. Görselli ürünlerde aynı bileşen `Image.asset` ile yerel dosyayı açar.

## 4. Liste ekrana nasıl geliyor?

[Ana sayfa](../lib/screens/home_screen.dart) ve [katalog](../lib/screens/catalog_screen.dart) aynı servisi kullanır. Her biri kendi yükleme işlemini başlatır. `FutureBuilder`, işlemin durumuna bakıp hangi widget'ın gösterileceğine karar verir.

- **Ana sayfa**, veriler yüklenirken ilerleme çubuğu gösterir. Her kategoriden fotoğrafı olan ilk ürünü seçer. İlk iki ürün “Öne çıkanlar”, kalanlar “Senin için” bölümünde iki sütun halinde görünür. Seçim JSON sırasına dayanır. Kullanıcı geçmişi tutulmaz. Ürün kartına dokununca adet seçebileceğiniz detay ekranı açılır.
- **Arama ve kategori kısayolları**, kataloğa bir `CatalogFilter` nesnesi gönderir. Örneğin ana sayfada “klav” yazıp aramayı gönderdiğinizde katalog bu metinle açılır. [app.dart](../lib/app.dart) içindeki katalog rotası filtreyi okur. Alt menüden filtre göndermeden açılan yeni katalog tüm ürünleri gösterir.
- **Katalog**, yüklenirken bekleme göstergesi sunar. Okuma başarısız olursa tekrar deneme düğmesi görünür. Geçerli ama boş bir liste gelirse “Henüz ürün yok.” mesajı gösterilir.

Katalogda `_query` arama metnini, `_category` seçilen kategoriyi, `_grid` görünüm tercihini tutar. Dart'ta adın başındaki `_`, bu ismin tanımlandığı kütüphaneye özel olduğunu belirtir.

Örneğin **Ses ve müzik** kategorisinde **klav** ararsanız ürün bulunmaz. **Tümü** seçildiğinde klavye görünür. İki koşulun birlikte sağlanması gerekir. Filtreleme bellekte yapılır. Her tuşta JSON dosyası tekrar okunmaz.

`GridView.builder` sonuçları ızgarada, `ListView.builder` liste halinde gösterir. Her ikisi de ihtiyaç duyulan sıradaki ürünü [ProductTile](../lib/widgets/product_tile.dart) bileşenine verir. Bu nedenle iki görünüm de aynı ürüne dokunulduğunda aynı detayı açar.

## 5. Detay ekranı hangi ürünün seçildiğini nasıl biliyor?

**Rota**, açılacak sayfanın tanımıdır. [AppRoutes](../lib/core/routes/app_routes.dart) katalog için `/catalog`, detay için `/product`, sepet için `/cart` adlarını tutar.

Ürün kartına dokunulduğunda [product_tile.dart](../lib/widgets/product_tile.dart) içinde şu çağrı yapılır.

```dart
Navigator.pushNamed<void>(
  context,
  AppRoutes.detail,
  arguments: product,
)
```

`pushNamed` adı verilen sayfayı geçmişe ekler. `arguments` o sayfaya taşınan veridir. Kullanıcı kulaklığa dokunduysa, gönderilen değer kulaklığın `Product` nesnesidir.

[app.dart](../lib/app.dart) içindeki `onGenerateRoute`, `settings.arguments` değerini alır. Beklenen ürün ve gerekli alanlar geçerliyse `MaterialPageRoute` aracılığıyla [ProductDetailScreen](../lib/screens/product_detail_screen.dart) açılır. Eksik veya uygunsuz veri geldiğinde hata mesajı gösterilir.

```text
Ana sayfa → Katalog → Kulaklık detayı → Sepet
                                         │
                        Kulaklık detayı ←┘  Geri
```

`Navigator.pop(context)` en üstteki sayfayı kapatır. Alttaki detay sayfası korunduğundan seçilen adet de korunur. [Alt menü](../lib/widgets/shop_navigation.dart) ana sayfaya dönerken `popUntil` ile aradaki sayfaları kapatabilir.

## 6. İki adet seçmekle sepete eklemek arasında ne oluyor?

**State**, kullanıcının işlemleriyle değişebilen ve ekranda gösterileni etkileyen bilgidir. `StatelessWidget` kendine ait değişken bir durum tutmaz. Örneğin `ProductTile` kendisine verilen ürünü çizer. `StatefulWidget` ise bir `State` nesnesiyle birlikte çalışır. Ürün kartındaki adet buna örnektir.

### İlk dokunuş · Adedi artır

[ProductQuantityCard](../lib/widgets/product_quantity_card.dart) içinde `_quantity` başlangıçta 1'dir. Artı düğmesi `_changeQuantity(1)` çağrısını yapar.

```dart
void _changeQuantity(int delta) {
  setState(() {
    _quantity += delta;
  });
}
```

`delta` değişim miktarıdır. Artı düğmesi 1, eksi düğmesi −1 gönderir. `setState`, değişikliği yapıp Flutter'a bu bölümün yeniden çizilmesi gerektiğini bildirir. Adet 1 olduğunda eksi, 3 olduğunda artı düğmesi devre dışı kalır.

[Product.priceFor](../lib/models/product.dart) fiyatı en küçük para birimiyle hesaplar. Böylece çarpma işlemi tam sayılarla yapılır.

```text
1 kulaklık   12.990 kuruş                 129,90 TL
2 kulaklık   12.990 × 2 = 25.980 kuruş    259,80 TL
```

Şu anda kartta iki adet seçili. Başlangıçta boş olan sepet hâlâ boştur.

### İkinci dokunuş · Sepete ekle

1. Kartın `_addToCart` fonksiyonu ürünü ve seçilen adedi [CartScope](../lib/state/cart.dart) üzerinden iletir.
2. [NovaShopApp](../lib/app.dart) içindeki `_change`, `setState` içinde `Cart.change` çağırır.
3. `Cart`, ürünün `id` değerine göre sepetteki mevcut adedi bulur. Yeni toplam stok sınırını aşarsa değişikliği reddeder. Örneğin sepette iki kulaklık varken iki tane daha eklemek üç adetlik stoğu aşar. Sepette iki adet kalır.
4. İşlem geçerliyse ilgili satır güncellenir. Adet sıfıra düştüğünde satır silinir. `Cart.count` tüm adetleri toplar. Aynı üründen iki adet alındığında tek satır ve iki adet vardır.
5. [CartIcon](../lib/widgets/shop_navigation.dart) rozeti, [CartScreen](../lib/screens/cart_screen.dart) satırları ve toplamları gösterir. `Cart.totals` TL ile USD değerlerini ayrı anahtarlarda tutar.

**Sepet neden ekran değişince kaybolmuyor?** Sepetin sahibi `NovaShopApp` her iki sayfanın da üzerindedir. `CartScope`, Flutter'ın `InheritedWidget` yapısıyla alt widget'ların aynı sepete erişmesini sağlar. Uygulama baştan başlatılınca bellekte yeni bir sepet oluşturulur.

| Bilgi | Nerede tutulur? | Ne zaman sıfırlanır? |
| --- | --- | --- |
| Seçili adet | Ürün kartının `State` nesnesi | Kart kaldırılıp yeniden oluşturulduğunda |
| Arama ve kategori | Katalog ekranı | Katalog kapatılıp yeniden açıldığında |
| Sepetteki ürünler | Uygulama kökündeki `Cart` | Uygulama yeniden başlatıldığında |
| Ürün fiyatı ve stok | Paketlenmiş JSON | Yeni verilerle uygulama yeniden paketlendiğinde değişir |

## 7. Kodu kendiniz nasıl takip edebilirsiniz?

VS Code'da aşağıdaki fonksiyonların bulunduğu satırın soluna tıklayarak bir **kesme noktası** koyabilirsiniz. Kesme noktası, hata ayıklama sırasında programı o satırda durdurur. **F5** ile başlatın. Durduğunda **Variables** bölümündeki değerlere bakın. Devam etmek için tekrar **F5** kullanın.

| Sırayla yapacağınız işlem | Kesme noktası | Bakılacak değer |
| --- | --- | --- |
| Uygulamayı açın | `Product.fromJson` | `json['id']` ve `json['unitPriceMinor']` |
| Kulaklığın detayını açın | `onGenerateRoute` | `settings.name` ve `settings.arguments` |
| Artıya basın | `_changeQuantity` | `delta` ve `_quantity` |
| Sepete ekleyin | `Cart.change` | Ürün kimliği, önceki adet ve yeni adet |

İlk durakta her ürün için tekrar durmamak için ilk kaydı inceledikten sonra o kesme noktasını kaldırın.

### Küçük bir deney

İki adet seçin. Sepete eklemeden önce sepet simgesine dokunun. Boş sepetten geri dönün. İki adet hâlâ seçili olmalıdır. Şimdi sepete ekleyin ve aynı işlemi ikinci kez deneyin. Beklenen sonuç stok mesajı, iki adet ve **259,80 TL** toplamdır.

Terminalde `flutter run` açıkken küçük bir metin değişikliğini kaydedip **r** ile Hot Reload yapabilirsiniz. Seçili adet korunur. **R** ile Hot Restart yaptığınızda uygulama ve bellek içindeki sepet baştan oluşturulur.

## 8. Bir sorun olduğunda nereden başlamalı?

| Belirti | İlk kontrol | İlgili test |
| --- | --- | --- |
| Ürünler yüklenmiyor | Dosya yolu, JSON biçimi, tekrarlanan ürün kodları | [product_service_test.dart](../test/product_service_test.dart) |
| Fiyat yanlış görünüyor | `unitPriceMinor`, `currency`, `priceFor` | [product_test.dart](../test/product_test.dart) |
| Sepet adedi veya toplam yanlış | `Cart.change`, `Cart.totals` | [cart_test.dart](../test/cart_test.dart) |
| Düğme, arama veya sayfa geçişi beklenenden farklı | İlgili ekranın `build` fonksiyonu ve düğme olayları | [widget_test.dart](../test/widget_test.dart) |

Proje kökünde yalnızca sepet kurallarını çalıştırmak için `flutter test test/cart_test.dart`, bütün testler için `flutter test` kullanın. Dart sözdizimi ve koleksiyonları yeni geliyorsa [dart_basics_test.dart](../test/dart_basics_test.dart) içindeki üç küçük örnekten başlayabilirsiniz.

[Ürün adedi eğitim ekranı](../lib/screens/product_quantity_screen.dart) önceki öğrenme adımlarından korunmuştur. Güncel uygulamanın başlangıç ekranı `HomeScreen` olduğu için bu eğitim ekranını alt menüde görmezsiniz.

[README'ye dön](../README.md)
