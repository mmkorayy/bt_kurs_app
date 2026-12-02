/// Ekranda gösterilen durum. `soon`, başlamasına 60 dakika ya da daha az kalan
/// planlı randevudur; diğerleri API'deki durum adlarıyla aynıdır.
enum ChipStatus {
  scheduled('Planlandı'),
  soon('Yaklaşıyor'),
  completed('Tamamlandı'),
  cancelled('İptal');

  const ChipStatus(this.label);
  final String label;
}
