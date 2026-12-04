import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const CimEnerjiApp());
}

class CimEnerjiApp extends StatelessWidget {
  const CimEnerjiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CİM ENERJİ - Aslan',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF060911),
      ),
      home: const RobotSahaKontrolEkrani(),
    );
  }
}

// GERÇEKÇİ ORGANİK HATLI VE GÖLGELİ ASLAN BAŞI ARMASI
class GercekciAslanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Dış Yele Kütlesi (Koyu Kestane - Altın Kürk Geçişi)
    final outerMane = Path()
      ..moveTo(w * 0.50, h * 0.03)
      ..cubicTo(w * 0.68, h * 0.03, w * 0.86, h * 0.12, w * 0.93, h * 0.30)
      ..cubicTo(w * 0.99, h * 0.46, w * 0.95, h * 0.68, w * 0.82, h * 0.83)
      ..cubicTo(w * 0.72, h * 0.93, w * 0.60, h * 0.98, w * 0.50, h * 0.98)
      ..cubicTo(w * 0.40, h * 0.98, w * 0.28, h * 0.93, w * 0.18, h * 0.83)
      ..cubicTo(w * 0.05, h * 0.68, w * 0.01, h * 0.46, w * 0.07, h * 0.30)
      ..cubicTo(w * 0.14, h * 0.12, w * 0.32, h * 0.03, w * 0.50, h * 0.03)
      ..close();

    canvas.drawShadow(outerMane, const Color(0xFFF59E0B).withOpacity(0.45), 6, true);
    canvas.drawPath(
      outerMane,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.0, -0.2),
          radius: 0.85,
          colors: [Color(0xFFD97706), Color(0xFF78350F), Color(0xFF291103)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // 2. İç Yele Işık Katmanı
    final midMane = Path()
      ..moveTo(w * 0.50, h * 0.10)
      ..cubicTo(w * 0.66, h * 0.10, w * 0.80, h * 0.20, w * 0.85, h * 0.36)
      ..cubicTo(w * 0.89, h * 0.52, w * 0.82, h * 0.72, w * 0.68, h * 0.84)
      ..cubicTo(w * 0.58, h * 0.91, w * 0.42, h * 0.91, w * 0.32, h * 0.84)
      ..cubicTo(w * 0.18, h * 0.72, w * 0.11, h * 0.52, w * 0.15, h * 0.36)
      ..cubicTo(w * 0.20, h * 0.20, w * 0.34, h * 0.10, w * 0.50, h * 0.10)
      ..close();

    canvas.drawPath(
      midMane,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFDE68A), Color(0xFFB45309), Color(0xFF451A03)],
        ).createShader(Rect.fromLTWH(w * 0.1, h * 0.1, w * 0.8, h * 0.8)),
    );

    // 3. Yuvarlak Kulaklar
    final earDark = Paint()..color = const Color(0xFF271104);
    final earRim = Paint()
      ..color = const Color(0xFFFBBF24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawCircle(Offset(w * 0.26, h * 0.23), w * 0.075, earDark);
    canvas.drawCircle(Offset(w * 0.26, h * 0.23), w * 0.075, earRim);
    canvas.drawCircle(Offset(w * 0.74, h * 0.23), w * 0.075, earDark);
    canvas.drawCircle(Offset(w * 0.74, h * 0.23), w * 0.075, earRim);

    // 4. Anatomik Aslan Yüzü ve Elmacık Kemikleri
    final headPath = Path()
      ..moveTo(w * 0.50, h * 0.18)
      ..cubicTo(w * 0.64, h * 0.18, w * 0.73, h * 0.27, w * 0.74, h * 0.40)
      ..cubicTo(w * 0.76, h * 0.52, w * 0.71, h * 0.62, w * 0.63, h * 0.69)
      ..cubicTo(w * 0.59, h * 0.78, w * 0.41, h * 0.78, w * 0.37, h * 0.69)
      ..cubicTo(w * 0.29, h * 0.62, w * 0.24, h * 0.52, w * 0.26, h * 0.40)
      ..cubicTo(w * 0.27, h * 0.27, w * 0.36, h * 0.18, w * 0.50, h * 0.18)
      ..close();

    canvas.drawPath(
      headPath,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.0, -0.1),
          radius: 0.75,
          colors: [Color(0xFFFCD34D), Color(0xFFD97706), Color(0xFF78350F)],
        ).createShader(Rect.fromLTWH(w * 0.24, h * 0.18, w * 0.52, h * 0.60)),
    );

    // 5. Kaş Kemeri Gölgeleri
    final browShadow = Paint()
      ..color = const Color(0xFF451A03).withOpacity(0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    final browPath = Path()
      ..moveTo(w * 0.30, h * 0.38)
      ..quadraticBezierTo(w * 0.38, h * 0.34, w * 0.45, h * 0.40)
      ..moveTo(w * 0.70, h * 0.38)
      ..quadraticBezierTo(w * 0.62, h * 0.34, w * 0.55, h * 0.40);
    canvas.drawPath(browPath, browShadow);

    // 6. Gerçekçi Gözler (Göz Çukuru + Kehribar İris + Siyah Göz Bebeği + Beyaz Işık Parıltısı)
    void drawRealEye(double cx, double cy) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: w * 0.11, height: h * 0.065),
        Paint()..color = const Color(0xFF1C0A00),
      );
      canvas.drawCircle(
        Offset(cx, cy),
        w * 0.032,
        Paint()..color = const Color(0xFFF59E0B),
      );
      canvas.drawCircle(
        Offset(cx, cy),
        w * 0.017,
        Paint()..color = Colors.black,
      );
      canvas.drawCircle(
        Offset(cx - w * 0.01, cy - h * 0.008),
        w * 0.008,
        Paint()..color = Colors.white,
      );
    }

    drawRealEye(w * 0.37, h * 0.42);
    drawRealEye(w * 0.63, h * 0.42);

    // 7. Burun Sırtı ve Islak Burun Ucu
    final snoutBridge = Path()
      ..moveTo(w * 0.45, h * 0.41)
      ..lineTo(w * 0.55, h * 0.41)
      ..lineTo(w * 0.57, h * 0.56)
      ..lineTo(w * 0.43, h * 0.56)
      ..close();
    canvas.drawPath(
      snoutBridge,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFB45309), Color(0xFFFEF08A), Color(0xFFB45309)],
        ).createShader(Rect.fromLTWH(w * 0.43, h * 0.41, w * 0.14, h * 0.15)),
    );

    final nosePad = Path()
      ..moveTo(w * 0.43, h * 0.56)
      ..quadraticBezierTo(w * 0.50, h * 0.54, w * 0.57, h * 0.56)
      ..cubicTo(w * 0.57, h * 0.61, w * 0.52, h * 0.64, w * 0.50, h * 0.64)
      ..cubicTo(w * 0.48, h * 0.64, w * 0.43, h * 0.61, w * 0.43, h * 0.56)
      ..close();
    canvas.drawPath(nosePad, Paint()..color = const Color(0xFF2A0E05));

    // 8. Ağız, Bıyık Yastıkları ve Çene Sakalı
    final muzzlePaint = Paint()..color = const Color(0xFFFEF3C7).withOpacity(0.85);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.44, h * 0.67), width: w * 0.13, height: h * 0.08), muzzlePaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.56, h * 0.67), width: w * 0.13, height: h * 0.08), muzzlePaint);

    final mouthStroke = Paint()
      ..color = const Color(0xFF2A0E05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final mouthPath = Path()
      ..moveTo(w * 0.50, h * 0.64)
      ..lineTo(w * 0.50, h * 0.69)
      ..moveTo(w * 0.40, h * 0.70)
      ..quadraticBezierTo(w * 0.46, h * 0.71, w * 0.50, h * 0.69)
      ..quadraticBezierTo(w * 0.54, h * 0.71, w * 0.60, h * 0.70);
    canvas.drawPath(mouthPath, mouthStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class RobotSahaKontrolEkrani extends StatefulWidget {
  const RobotSahaKontrolEkrani({super.key});

  @override
  State<RobotSahaKontrolEkrani> createState() => _RobotSahaKontrolEkraniState();
}

class _RobotSahaKontrolEkraniState extends State<RobotSahaKontrolEkrani> {
  WebSocketChannel? _channel;
  final AudioPlayer _alarmPlayer = AudioPlayer();
  File? _ozelAslanFoto;

  bool _espBagli = false;
  String _bagliAgAdi = "Bağlı Değil";
  String _espIpAdresi = "192.168.4.1:81";
  bool _kontrolSayfasi = false;

  // Wi-Fi Tarama
  List<WiFiAccessPoint> _etraftakiAglar = [];
  bool _taramaYapiliyor = false;
  String _taramaMesaji = "";

  // YALNIZCA ESP32'DEN GELEN CANLI TELEMETRİ DEĞERLERİ (Sıfır Sahte Veri)
  int? _gercekPil;
  bool _espAktif = false;
  bool _btsSolAktif = false;
  bool _btsSagAktif = false;
  bool _fircaSuAktif = false;
  bool _onLazerAlarm = false;
  bool _arkaLazerAlarm = false;
  String _espSurusModu = "DUR";
  String _espHizKademesi = "";

  // Zamanlayıcılar ve Watchdog (Bağlantı Kopma Denetleyicisi)
  int _calismaSaniyesi = 0;
  DateTime? _sonVeriZamani;
  Timer? _saatVeWatchdogTimer;
  Timer? _sesDonguTimer;
  String _durumMesaji = "Sistem Kapalı — ESP32 Wi-Fi bağlantısı bekleniyor";

  @override
  void initState() {
    super.initState();
    _saatVeWatchdogTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_espBagli) {
        // ESP32'den 4 saniyedir veri akışı kesildiyse bağlantıyı düşür ve tüm motorları "Çalışmıyor" yap
        if (_sonVeriZamani != null && DateTime.now().difference(_sonVeriZamani!).inSeconds > 4) {
          _tumSistemiSifirla("ESP32 veri akışı kesildi (Zaman aşımı)");
          return;
        }
        setState(() => _calismaSaniyesi++);
      }
    });
  }

  @override
  void dispose() {
    _saatVeWatchdogTimer?.cancel();
    _sesDonguTimer?.cancel();
    _alarmPlayer.dispose();
    _channel?.sink.close();
    super.dispose();
  }

  // GERÇEK "TÜÜ TÜÜ TÜÜ" SESLİ UYARI
  Future<void> _tuuTuuTuuCal() async {
    try {
      await _alarmPlayer.stop();
      await _alarmPlayer.play(AssetSource('tuu_alarm.wav'));
      HapticFeedback.heavyImpact();
    } catch (_) {}
  }

  void _lazerDurumuGuncelle(bool onLazer, bool arkaLazer) {
    final alarmVar = onLazer || arkaLazer;
    final oncekiAlarm = _onLazerAlarm || _arkaLazerAlarm;

    setState(() {
      _onLazerAlarm = onLazer;
      _arkaLazerAlarm = arkaLazer;
    });

    if (alarmVar && !oncekiAlarm) {
      _tuuTuuTuuCal();
      _sesDonguTimer?.cancel();
      _sesDonguTimer = Timer.periodic(const Duration(milliseconds: 1400), (_) {
        if (_onLazerAlarm || _arkaLazerAlarm) {
          _tuuTuuTuuCal();
        } else {
          _sesDonguTimer?.cancel();
        }
      });
    } else if (!alarmVar) {
      _sesDonguTimer?.cancel();
      _alarmPlayer.stop();
    }
  }

  // GALERİDEN GERÇEK ASLAN FOTOĞRAFI SEÇME İMKANI
  Future<void> _aslanLogoSec() async {
    final picker = ImagePicker();
    final secilen = await picker.pickImage(source: ImageSource.gallery, maxWidth: 400);
    if (secilen != null && mounted) {
      setState(() => _ozelAslanFoto = File(secilen.path));
    }
  }

  // ETRAFTAKİ GERÇEK WI-FI AĞLARINI TARA
  Future<void> _wifiTara(StateSetter? modalUpdate) async {
    setState(() {
      _taramaYapiliyor = true;
      _etraftakiAglar = [];
      _taramaMesaji = "Etraftaki Wi-Fi sinyalleri taranıyor...";
    });
    modalUpdate?.call(() {});

    final canScan = await WiFiScan.instance.canStartScan(askPermissions: true);
    if (canScan != CanStartScan.yes) {
      setState(() {
        _taramaYapiliyor = false;
        _taramaMesaji = "Telefonun Konum (GPS) ve Wi-Fi iznini açın.";
      });
      modalUpdate?.call(() {});
      return;
    }

    await WiFiScan.instance.startScan();
    await Future.delayed(const Duration(seconds: 3));

    final canGet = await WiFiScan.instance.canGetScannedResults(askPermissions: true);
    if (canGet == CanGetScannedResults.yes) {
      final liste = await WiFiScan.instance.getScannedResults();
      final temiz = liste.where((ap) => ap.ssid.trim().isNotEmpty).toList()
        ..sort((a, b) => b.level.compareTo(a.level));

      setState(() {
        _etraftakiAglar = temiz;
        _taramaYapiliyor = false;
        _taramaMesaji = temiz.isEmpty ? "Aktif Wi-Fi ağı bulunamadı." : "${temiz.length} ağ bulundu.";
      });
    } else {
      setState(() {
        _taramaYapiliyor = false;
        _taramaMesaji = "Wi-Fi listesi okunamadı.";
      });
    }
    modalUpdate?.call(() {});
  }

  // ESP32 WEBSOCKET SUNUCUSUNA GERÇEK BAĞLANTI KUR
  Future<void> _espSoketineBaglan(String secilenAgAdi) async {
    setState(() => _durumMesaji = "ws://$_espIpAdresi adresine bağlanılıyor...");

    try {
      _channel?.sink.close();
      final soket = WebSocketChannel.connect(Uri.parse('ws://$_espIpAdresi'));
      await soket.ready.timeout(const Duration(seconds: 4));

      setState(() {
        _channel = soket;
        _espBagli = true;
        _espAktif = true;
        _bagliAgAdi = secilenAgAdi;
        _calismaSaniyesi = 0;
        _sonVeriZamani = DateTime.now();
        _durumMesaji = "ESP32 Bağlandı ($secilenAgAdi) — Canlı veri bekleniyor";
      });

      soket.sink.add("DURUM_SOR");

      soket.stream.listen(
        (hamVeri) {
          _sonVeriZamani = DateTime.now();
          try {
            final veri = jsonDecode(hamVeri);
            setState(() {
              _espBagli = true;
              if (veri.containsKey('pil')) _gercekPil = (veri['pil'] as num).toInt();
              if (veri.containsKey('esp')) _espAktif = veri['esp'] == true;
              if (veri.containsKey('bts_sol')) _btsSolAktif = veri['bts_sol'] == true;
              if (veri.containsKey('bts_sag')) _btsSagAktif = veri['bts_sag'] == true;
              if (veri.containsKey('firca_su')) _fircaSuAktif = veri['firca_su'] == true;
              if (veri.containsKey('mod')) _espSurusModu = veri['mod'].toString();
              if (veri.containsKey('hiz')) _espHizKademesi = veri['hiz'].toString();
              _durumMesaji = "ESP32 Canlı Veri Akışı Aktif";
            });

            if (veri.containsKey('on_lazer') || veri.containsKey('arka_lazer')) {
              _lazerDurumuGuncelle(
                veri['on_lazer'] == true,
                veri['arka_lazer'] == true,
              );
            }
          } catch (_) {
            setState(() => _durumMesaji = "ESP32 Mesajı: $hamVeri");
          }
        },
        onDone: () => _tumSistemiSifirla("ESP32 bağlantısı kesildi"),
        onError: (_) => _tumSistemiSifirla("ESP32 iletişim hatası"),
      );
    } catch (_) {
      _tumSistemiSifirla("ESP32 yanıt vermedi! Telefon Wi-Fi ayarından robot ağına bağlanın.");
    }
  }

  void _tumSistemiSifirla(String sebep) {
    if (!mounted) return;
    _sesDonguTimer?.cancel();
    _alarmPlayer.stop();
    setState(() {
      _espBagli = false;
      _bagliAgAdi = "Bağlı Değil";
      _gercekPil = null;
      _espAktif = false;
      _btsSolAktif = false;
      _btsSagAktif = false;
      _fircaSuAktif = false;
      _onLazerAlarm = false;
      _arkaLazerAlarm = false;
      _espSurusModu = "DUR";
      _espHizKademesi = "";
      _durumMesaji = sebep;
    });
  }

  // SADECE ESP32 BAĞLIYSA KOMUT İLETİR — ASLA KENDİ KENDİNE "ÇALIŞIYOR" DEMEZ
  void _komutGonder(String komut) {
    if (!_espBagli || _channel == null) {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("ESP32 Wi-Fi bağlantısı yok! '$komut' komutu gönderilemedi."),
          backgroundColor: const Color(0xFF991B1B),
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _durumMesaji = "BAĞLANTI YOK: $komut engellendi");
      return;
    }

    try {
      _channel!.sink.add(komut);
      setState(() => _durumMesaji = "Emir gönderildi ➔ $komut (ESP32 onayı bekleniyor)");
    } catch (_) {
      _tumSistemiSifirla("Komut gönderilirken bağlantı koptu");
    }
  }

  void _ortakSurusKomutu(String hedefMod) {
    if (_espSurusModu == hedefMod) {
      _komutGonder("DUR");
    } else {
      _komutGonder(hedefMod);
    }
  }

  void _baglantiPenceresiAc() {
    final ipCtrl = TextEditingController(text: _espIpAdresi);
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          if (!_taramaYapiliyor && _etraftakiAglar.isEmpty && _taramaMesaji.isEmpty) {
            Future.microtask(() => _wifiTara(setModalState));
          }

          return AlertDialog(
            backgroundColor: const Color(0xFF0F172A),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("ESP32 Wi-Fi Bağlantısı", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.greenAccent),
                  onPressed: _taramaYapiliyor ? null : () => _wifiTara(setModalState),
                ),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              height: 330,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: ipCtrl,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      labelText: "ESP32 WebSocket Adresi",
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => _espIpAdresi = v.trim(),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.link, size: 18),
                      label: const Text("ESP32 Soketine Doğrudan Bağlan", style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _espSoketineBaglan("CimEnerji_Arslan");
                      },
                    ),
                  ),
                  const Divider(color: Colors.white24, height: 16),
                  const Text("Etraftaki Wi-Fi Ağları (Bağlanmak için seçin):",
                      style: TextStyle(fontSize: 11, color: Colors.white70)),
                  const SizedBox(height: 6),
                  Expanded(
                    child: _taramaYapiliyor
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircularProgressIndicator(color: Colors.amber),
                                const SizedBox(height: 8),
                                Text(_taramaMesaji, style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          )
                        : _etraftakiAglar.isEmpty
                            ? Center(child: Text(_taramaMesaji, textAlign: TextAlign.center))
                            : ListView.separated(
                                itemCount: _etraftakiAglar.length,
                                separatorBuilder: (_, __) => const Divider(color: Colors.white12, height: 1),
                                itemBuilder: (_, i) {
                                  final ap = _etraftakiAglar[i];
                                  return ListTile(
                                    dense: true,
                                    leading: const Icon(Icons.wifi, color: Colors.amber, size: 20),
                                    title: Text(ap.ssid, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    subtitle: Text("${ap.level} dBm"),
                                    onTap: () {
                                      Navigator.pop(ctx);
                                      _espSoketineBaglan(ap.ssid);
                                    },
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Column(
            children: [
              // ÜST BAŞLIK: CİM ENERJİ + GERÇEK ASLAN LOGOSU + BAĞLAN & KONTROL
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.withOpacity(0.35)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "CİM ENERJİ",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: _aslanLogoSec,
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFFBBF24), width: 2),
                            ),
                            child: ClipOval(
                              child: _ozelAslanFoto != null
                                  ? Image.file(_ozelAslanFoto!, fit: BoxFit.cover)
                                  : CustomPaint(size: const Size(48, 48), painter: GercekciAslanPainter()),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          '"Aslan"',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFFFBBF24)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.wifi, size: 17),
                            label: Text(_espBagli ? "Bağlı" : "Bağlan",
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _espBagli ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                              foregroundColor: Colors.white,
                              side: BorderSide(color: _espBagli ? Colors.greenAccent : Colors.amber, width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {
                              _taramaMesaji = "";
                              _baglantiPenceresiAc();
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: Icon(_kontrolSayfasi ? Icons.dashboard_rounded : Icons.gamepad_rounded, size: 17),
                            label: Text(_kontrolSayfasi ? "Ana Ekran" : "Kontrol",
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kontrolSayfasi ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                              foregroundColor: Colors.white,
                              side: BorderSide(color: _kontrolSayfasi ? Colors.greenAccent : Colors.white24, width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () => setState(() => _kontrolSayfasi = !_kontrolSayfasi),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // PİL SEVİYESİ & ÇALIŞMA SÜRESİ
              Row(
                children: [
                  Expanded(
                    child: _telemetriKutu(
                      "Pil Seviyesi",
                      (_espBagli && _gercekPil != null) ? "%$_gercekPil" : "-- %",
                      Icons.battery_charging_full,
                      (_espBagli && _gercekPil != null) ? Colors.greenAccent : Colors.white38,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _telemetriKutu(
                      "Çalışma Süresi",
                      "${(_calismaSaniyesi ~/ 60).toString().padLeft(2, '0')}:${(_calismaSaniyesi % 60).toString().padLeft(2, '0')}",
                      Icons.timer_outlined,
                      _espBagli ? Colors.greenAccent : Colors.white38,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ANA EKRAN VEYA KONTROL EKRANI
              Expanded(child: _kontrolSayfasi ? _kontrolSayfasiWidget() : _anaEkranWidget()),

              const SizedBox(height: 6),
              // ALT BİLGİ ÇUBUĞU
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: _espBagli ? Colors.greenAccent.withOpacity(0.4) : Colors.redAccent.withOpacity(0.4)),
                ),
                child: Text(
                  "Ağ: $_bagliAgAdi  |  $_durumMesaji",
                  style: TextStyle(fontSize: 11, color: _espBagli ? Colors.greenAccent : Colors.redAccent),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _telemetriKutu(String baslik, String deger, IconData ikon, Color renk) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(ikon, color: renk, size: 26),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(baslik, style: const TextStyle(fontSize: 11, color: Colors.white60, fontWeight: FontWeight.bold)),
              Text(deger, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            ],
          ),
        ],
      ),
    );
  }

  // 1. SAYFA: ANA DURUM EKRANI
  Widget _anaEkranWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Robot Anlık Durum",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.amber)),
                  Text(
                    _espBagli ? "WI-FI CANLI" : "BAĞLI DEĞİL",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: _espBagli ? Colors.greenAccent : Colors.redAccent,
                    ),
                  ),
                ],
              ),
              const Divider(color: Colors.white12, height: 14),
              _durumSatiri("ESP32", _espAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sol Motor", _btsSolAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sağ Motor", _btsSagAktif),
              const SizedBox(height: 7),
              _durumSatiri("Fırça ve Su", _fircaSuAktif),
            ],
          ),
        ),

        // FIRÇA VE SU ÇALIŞTIR / DURDUR
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _fircaSuAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: BorderSide(color: _fircaSuAktif ? Colors.greenAccent : Colors.white24, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("FIRCA_SU_BASLAT"),
                child: Text(
                  _fircaSuAktif ? "Fırça ve Su\n(Çalışıyor)" : "Fırça ve Su\nÇalıştır",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("FIRCA_SU_DURDUR"),
                child: const Text(
                  "Fırça ve Su\nDurdur",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                ),
              ),
            ),
          ],
        ),

        // ÖN LAZER & ARKA LAZER KUTULARI
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: (_onLazerAlarm || _arkaLazerAlarm) ? Colors.redAccent : Colors.white12,
              width: (_onLazerAlarm || _arkaLazerAlarm) ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(child: _lazerKutu("Ön Lazer", _onLazerAlarm)),
              const SizedBox(width: 10),
              Expanded(child: _lazerKutu("Arka Lazer", _arkaLazerAlarm)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _lazerKutu(String baslik, bool alarmVar) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: alarmVar ? const Color(0xFFDC2626) : const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: alarmVar ? Colors.redAccent.shade100 : Colors.white24,
          width: alarmVar ? 2.5 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(baslik, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          const SizedBox(height: 3),
          Text(
            !_espBagli
                ? "ESP32 Bekleniyor"
                : (alarmVar ? "ALGILADI! (TÜÜ TÜÜ TÜÜ)" : "Normal"),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: !_espBagli ? Colors.white38 : (alarmVar ? Colors.yellowAccent : Colors.greenAccent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _durumSatiri(String isim, bool aktifMi) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("$isim  ➔", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: aktifMi ? const Color(0xFF16A34A).withOpacity(0.25) : Colors.white10,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: aktifMi ? Colors.greenAccent : Colors.white24),
          ),
          child: Text(
            aktifMi ? "Çalışıyor" : "Çalışmıyor",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: aktifMi ? Colors.greenAccent : Colors.white54,
            ),
          ),
        ),
      ],
    );
  }

  // 2. SAYFA: KONTROL EKRANI
  Widget _kontrolSayfasiWidget() {
    bool devamAktif = _espSurusModu == "OTONOM";
    bool ortakIleriAktif = _espSurusModu == "ORTAK_ILERI";
    bool ortakGeriAktif = _espSurusModu == "ORTAK_GERI";

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // STOP & DEVAM
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDC2626),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("STOP"),
                child: const Text("STOP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: devamAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                  foregroundColor: _espBagli ? Colors.white : Colors.white38,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: BorderSide(color: devamAktif ? Colors.greenAccent : Colors.white24, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("DEVAM_BASLAT"),
                child: Text(
                  devamAktif ? "Devam (Aktif)" : "Devam",
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),

        // SOL MOTOR & SAĞ MOTOR
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    const Text("Sol Motor", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.amber)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SOL_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SOL_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    const Text("Sağ Motor", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.amber)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SAG_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SAG_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // ORTAK BUTON (İLERİ / GERİ)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            children: [
              const Text("Ortak Buton", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.white70)),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakIleriAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                    foregroundColor: _espBagli ? Colors.white : Colors.white38,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: ortakIleriAktif ? Colors.greenAccent : Colors.white24),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusKomutu("ORTAK_ILERI"),
                  child: Column(
                    children: [
                      const Icon(Icons.keyboard_arrow_up_rounded, size: 24),
                      Text(ortakIleriAktif ? "İleri (Aktif)" : "İleri",
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakGeriAktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
                    foregroundColor: _espBagli ? Colors.white : Colors.white38,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: ortakGeriAktif ? Colors.greenAccent : Colors.white24),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusKomutu("ORTAK_GERI"),
                  child: Column(
                    children: [
                      Text(ortakGeriAktif ? "Geri (Aktif)" : "Geri",
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // HIZ KADEMELERİ
        Row(
          children: [
            _hizButonu("Hız Max", "MAX"),
            const SizedBox(width: 8),
            _hizButonu("Hız Orta", "ORTA"),
            const SizedBox(width: 8),
            _hizButonu("Hız Düşük", "DUSUK"),
          ],
        ),
      ],
    );
  }

  Widget _motorButon(String etiket, IconData ikon, String komut, bool ustOk) {
    bool aktif = _espSurusModu == komut;
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => _komutGonder(komut),
        onTapUp: (_) => _komutGonder("DUR"),
        onTapCancel: () => _komutGonder("DUR"),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: aktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: aktif ? Colors.greenAccent : Colors.white24),
          ),
          child: Column(
            children: [
              if (ustOk) Icon(ikon, size: 22, color: _espBagli ? Colors.greenAccent : Colors.white24),
              Text(
                etiket,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  color: _espBagli ? Colors.white : Colors.white38,
                ),
              ),
              if (!ustOk) Icon(ikon, size: 22, color: _espBagli ? Colors.amber : Colors.white24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hizButonu(String etiket, String kod) {
    bool aktif = _espBagli && _espHizKademesi == kod;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: aktif ? const Color(0xFF16A34A) : const Color(0xFF1E293B),
          foregroundColor: _espBagli ? Colors.white : Colors.white38,
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: aktif ? Colors.greenAccent : Colors.white24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => _komutGonder("HIZ_$kod"),
        child: Text(etiket, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
      ),
    );
  }
}
