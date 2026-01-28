import 'package:flutter/material.dart';

import '../widgets/map/map_bg.dart';
import '../widgets/map/map_path.dart';
import '../widgets/map/level_layer.dart';
import '../widgets/layout/top_status_bar.dart';
import '../widgets/layout/bottom_nav_bar.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ekranın toplam yüksekliğini alıyoruz
    final screenHeight = MediaQuery.of(context).size.height;
    
    // Haritanın toplam uzunluğu ne kadar olsun?
    // Ekranın 1.2 katı (yani %20 daha uzun) olsun ki aşağı kaydırabilelim.
    // Level sayısı arttıkça bu sayıyı 1.5, 2.0 diye artırabilirsin.
    final double totalMapHeight = screenHeight * 1.2; 

    return Scaffold(
      body: Stack(
        children: [
          // 1. KATMAN: Arka Plan (SABİT)
          // Arka planın kaymasını istemeyiz, o yüzden en arkada sabit duruyor.
          const Positioned.fill(
            child: MapBackground(),
          ),

          // 2. KATMAN: Kaydırılabilir İçerik (Yol + Leveller)
          Positioned.fill(
            child: SingleChildScrollView(
              // "ClampingScrollPhysics" sayesinde Android'de o mavi hare oluşmaz,
              // "BouncingScrollPhysics" ile iOS gibi yaylanır.
              physics: const BouncingScrollPhysics(),
              
              // Alt barın (Nav Bar) arkasında kalan alan görünsün diye
              // en alta boşluk (padding) ekliyoruz.
              padding: const EdgeInsets.only(bottom: 120), 

              child: SizedBox(
                height: totalMapHeight, // Sanal uzunluk
                child: const Stack(
                  children: [
                    // Yolu Çiz (Artık daha uzun bir alana çizilecek)
                    MapPath(),

                    // Levelleri Diz (Onlar da bu uzun alana yayılacak)
                    LevelLayer(),
                  ],
                ),
              ),
            ),
          ),

          // 3. KATMAN: Üst Bilgi Barı (SABİT)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopStatusBar(),
          ),

          // 4. KATMAN: Alt Menü (SABİT)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomNavBar(),
          ),
        ],
      ),
    );
  }
}