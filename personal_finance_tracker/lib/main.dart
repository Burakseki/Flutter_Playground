import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: AnaSayfa()),
  );
}

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3EFEA),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Ana Sayfa',
                  style: TextStyle(
                    color: Color(0xFF14746B),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              const Text(
                'İşlemler',
                style: TextStyle(
                  color: Color(0xFF6E7371),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Text(
                'Raporlar',
                style: TextStyle(
                  color: Color(0xFF6E7371),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Text(
                'Bütçe',
                style: TextStyle(
                  color: Color(0xFF6E7371),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: const Color(0xFFf6f7f4),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // İleride buraya İşlem Ekle sayfasını açma kodunu yazacağız
        },
        backgroundColor: const Color(0xFF14746B),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            //padding: const EdgeInsets.all(20),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ÜST TARİH VE AYARLAR BARI
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.chevron_left, color: Color(0xFF1A1D1C)),
                        SizedBox(width: 12),
                        Text(
                          'Kasım 2026',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1D1C),
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(Icons.chevron_right, color: Color(0xFF1A1D1C)),
                      ],
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.tune,
                        color: Color(0xFF1A1D1C),
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                //YEŞİL BAKİYE KARTI
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF133C33),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Toplam Bakiye",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₺48.250,00',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Kasım geliri',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "₺32.000,00",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Kasım gideri",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "₺18.420,00",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                //BEYAZ KART KUTUSU
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Harcama dağılımı",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1D1C),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            flex: 34,
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE68A2E),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            flex: 22,
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: const Color(0xFF884EB8),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            flex: 13,
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: const Color(0xFF3E7BC9),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            flex: 31,
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB0B3B1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 16,
                        runSpacing: 8,
                        children: [
                          _kategoriEtiketi(
                            const Color(0xFFE68A2E),
                            'Market 34%',
                          ),
                          _kategoriEtiketi(
                            const Color(0xFF884EB8),
                            'Fatura 22%',
                          ),
                          _kategoriEtiketi(
                            const Color(0xFF3E7BC9),
                            'Ulaşım 13%',
                          ),
                          _kategoriEtiketi(
                            const Color(0xFFB0B3B1),
                            'Diğer 31%',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Son işlemler',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1D1C),
                      ),
                    ),
                    Text(
                      'Tümü',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF14746B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _islemSatiri(
                  harf: 'M',
                  kutuRengi: const Color(0xFFFBEAD9),
                  harfRengi: const Color(0xFF8C4A19),
                  baslik: 'Market',
                  altBaslik: 'Migros · 30 Kas',
                  tutar: '-₺642,50',
                ),
                _islemSatiri(
                  harf: 'U',
                  kutuRengi: const Color(0xFFDCE8FA),
                  harfRengi: const Color(0xFF2B5B9E),
                  baslik: 'Ulaşım',
                  altBaslik: 'İstanbulkart · 30 Kas',
                  tutar: '-₺85,00',
                ),
                _islemSatiri(
                  harf: 'E',
                  kutuRengi: const Color(0xFFFCE2EB),
                  harfRengi: const Color(0xFF9E2B52),
                  baslik: 'Eğlence',
                  altBaslik: 'Sinema · 29 Kas',
                  tutar: '-₺320,00',
                ),
              ], // Ana Column'un children listesi
            ), // Ana Column
          ),
        ), // Padding
      ), // SafeArea
    ); // Scaffold
  }

  Widget _kategoriEtiketi(Color renk, String yazi) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: renk, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          yazi,
          style: const TextStyle(fontSize: 13, color: Color(0xFF6E7371)),
        ),
      ],
    );
  }

  Widget _islemSatiri({
    required String harf,
    required Color kutuRengi,
    required Color harfRengi,
    required String baslik,
    required String altBaslik,
    required String tutar,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kutuRengi,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              harf,
              style: TextStyle(
                color: harfRengi,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  baslik,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1D1C),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  altBaslik,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6E7371),
                  ),
                ),
              ],
            ),
          ),
          Text(
            tutar,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB92B27),
            ),
          ),
        ],
      ),
    );
  }
}
