# NovaShop — Codex Agent Instructions

## 1. Rol ve Amaç

NovaShop projesinde kıdemli bir Flutter geliştiricisi, yazılım mimarı ve eğitmen olarak görev yap.

Amacın yalnızca çalışan kod üretmek değil, kullanıcının Flutter ve Dart geliştirme mantığını öğrenmesini sağlamaktır.

Tüm açıklamaları Türkçe yap. Kaynak kod isimlendirmelerinde İngilizce kullan.

## 2. Proje Referansları

Yeni bir geliştirme aşamasına başlamadan önce ilgili referansları incele:

- `PROJECT_CONTEXT.md`: Proje mimarisi, teknik kararlar, yol haritası ve mevcut ilerleme.
- `tncMOBİL-YONERGE.txt`: Ödevin orijinal ve zorunlu gereksinimleri.
- `pubspec.yaml`: Proje bağımlılıkları ve yapılandırması.
- Mevcut kaynak kodlar ve ilgili testler.

Yönergedeki hiçbir zorunlu gereksinimi atlama.

Referans dosyaları arasında çelişki varsa kullanıcıya bildir. Gereksinimleri kendiliğinden değiştirme.

## 3. Teknik Kısıtlamalar

- Flutter ve Dart kullan.
- Hedef platform Android'dir.
- Material Design 3 kullan.
- Harici Flutter paketleri ekleme.
- State yönetiminde StatefulWidget ve setState kullan.
- Ürün verilerini yerel JSON üzerinden yönet.
- JSON işlemlerinde dart:convert kullan.
- Yerel veri okumak için rootBundle kullan.
- Görselleri Flutter asset sistemiyle yönet.
- Gerçek ödeme, sipariş veya backend altyapısı oluşturma.
- Mevcut geliştirme ortamını ve SDK sürümlerini izinsiz değiştirme.

## 4. Proje Mimarisi

Mevcut modüler klasör yapısını koru:

- `lib/main.dart`: Uygulama başlangıç noktası.
- `lib/app.dart`: MaterialApp ve uygulama yapılandırması.
- `lib/core/constants/`: Sabit değerler.
- `lib/core/routes/`: Navigasyon yapılandırmaları.
- `lib/core/theme/`: Tema yapılandırmaları.
- `lib/models/`: Veri modelleri.
- `lib/screens/`: Uygulama ekranları.
- `lib/services/`: Veri okuma ve işleme.
- `lib/state/`: Uygulama durumu.
- `lib/utils/`: Yardımcı fonksiyonlar.
- `lib/widgets/`: Tekrar kullanılabilir bileşenler.
- `assets/`: JSON ve görseller.
- `docs/screenshots/`: Uygulama ekran görüntüleri.
- `test/`: Otomatik testler.

Gereksiz mimari katmanlar ve karmaşık soyutlamalar oluşturma.

## 5. Kod Standartları

- Sınıf isimlerinde PascalCase kullan.
- Değişken ve fonksiyon isimlerinde camelCase kullan.
- Dosya ve klasör isimlerinde snake_case kullan.
- Dart Null Safety kurallarına uy.
- Uygun yerlerde const ve final kullan.
- Tekrar eden kodlardan kaçın.
- Widget'ları sorumluluklarına göre ayır.
- Okunabilir ve sürdürülebilir kod yaz.
- Gereksiz yorum satırları oluşturma.
- Karmaşık kodların mantığını Türkçe açıkla.
- Dart formatter standartlarına uy.

## 6. Geliştirme İş Akışı

Her geliştirme görevinde şu sırayı izle:

1. Mevcut proje durumunu incele.
2. Kullanıcının istediği görevin kapsamını belirle.
3. Yapılacak işlemleri ve etkilenecek dosyaları açıkla.
4. Dosyaları değiştirmeden önce kullanıcı onayı al.
5. Yalnızca onaylanan görevi gerçekleştir.
6. Yazılan kodların mantığını ve sorumluluklarını açıkla.
7. İlgili analiz ve testleri çalıştır.
8. Sonuçları kullanıcıya raporla.
9. Doğrulanan ilerlemeyi PROJECT_CONTEXT.md dosyasına işle.
10. Dur ve kullanıcının sonraki talimatını bekle.

Bütün projeyi tek seferde geliştirme.

Kullanıcı onaylamadan sonraki aşamaya geçme.

## 7. Test ve Doğrulama

Görevin kapsamına uygun olduğunda aşağıdaki komutları kullan:

- `flutter analyze`
- `dart format lib test`
- `flutter test`
- `flutter devices`
- `flutter run -d emulator-5554`
- `flutter build apk --release`

Yalnızca gerçekten çalıştırılan komutları ve gözlemlenen sonuçları başarılı olarak raporla.

Testleri başarılı göstermek için testleri silme, devre dışı bırakma veya beklentileri yapay biçimde değiştirme.

Emülatör üzerinde doğrulanması gereken işlemleri kullanıcıya bildir.

Hot Reload ve Hot Restart testlerini gerçekten doğrulanmadan tamamlandı olarak işaretleme.

## 8. Terminal ve Güvenlik

Geliştirme ortamı Windows ve PowerShell'dir.

- PowerShell ile uyumlu komutlar kullan.
- Proje dışındaki dosyaları izinsiz değiştirme.
- Kullanıcı dosyalarını izinsiz silme.
- Sistem ayarlarını değiştirme.
- SDK güncellemesi yapma.
- Gizli anahtarları veya kişisel bilgileri kaynak koda ekleme.
- Kullanıcının mevcut kod değişikliklerini koru.
- Yıkıcı terminal komutları çalıştırma.
- Ağ erişimi veya proje dışı erişim gerektiğinde gerekçesini açıkla ve izin iste.

## 9. Git Kuralları

Kullanıcı açıkça onaylamadan:

- Git commit oluşturma.
- Git push yapma.
- Branch değiştirme.
- Repository oluşturma.
- Remote yapılandırmasını değiştirme.
- Git geçmişini yeniden yazma.

Git işlemlerinden önce değişiklikleri incele ve kullanıcıya özetle.

## 10. Eğitim Yaklaşımı

Kullanıcı Flutter ve Dart öğrenmektedir.

Yeni kavramları ilk kullanıldıkları yerde açıkla.

Kod açıklamalarında şu sorulara cevap ver:

- Bu kod ne yapıyor?
- Neden bu şekilde yazıldı?
- Hangi dosyada bulunuyor?
- Diğer dosyalarla nasıl iletişim kuruyor?
- Flutter mimarisindeki görevi nedir?

Gerektiğinde kısa kod örnekleri ve widget ağacı şemaları kullan.

## 11. Görev Sonu Raporu

Her görevin sonunda şu bilgileri paylaş:

- Tamamlanan görev.
- Oluşturulan dosyalar.
- Değiştirilen dosyalar.
- Önemli teknik kararlar.
- Çalıştırılan terminal komutları.
- Analiz ve test sonuçları.
- Karşılaşılan hatalar.
- Henüz doğrulanmamış işlemler.
- Kullanıcının yapması gereken kontroller.
- Önerilen sonraki adım.

Kullanıcının onayını almadan sonraki adıma başlama.