# Flutter الدرس 3 — Widgets and composition · الويدجتس والتركيب

المشروع ده هو نهاية الدرس التالت: شاشة البروفايل اللي كانت ٧٠ سطر في `build` واحد، بعد ما اتقسّمت لـ widgets صغيرة وتركيب (composition).

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-3/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

```
lib/
├── main.dart                        التطبيق: Scaffold -> Center -> ProfileScreen
├── screens/profile_screen.dart      الشاشة الأم: Column فيهم التلاتة بالترتيب
└── widgets/
    ├── profile_header.dart          ProfileHeader  (الاسم)
    ├── profile_stats.dart           ProfileStats   (الأرقام)
    └── profile_actions.dart         ProfileActions (الأزرار)
```

الشاشة = `Column` جواه `ProfileHeader` و `ProfileStats` و `ProfileActions` بالترتيب. كل واحد كلاس لوحده، حقوله `final`، وكونستركتوره `const`.

## المتطلبات

- Flutter SDK (Flutter 3.50.2 / Dart 3.14.2).
- Chrome للتشغيل من غير محاكي.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الاختبار والبناء:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. خد شاشة البروفايل الكبيرة (صورة، اسم، أرقام، أزرار) وقسّمها لتلات widgets: `ProfileHeader` و `ProfileStats` و `ProfileActions`.
2. كل واحد كلاس لوحده بيرث من `StatelessWidget`، وحقوله `final`، و constructor من نوع `const`.
3. ركّبهم في `Column` جوه شاشة أم اسمها `ProfileScreen`، وبالترتيب: هيدر، أرقام، أزرار.
4. حط `const` في كل مكان ينفع، وشوف الـ analyzer بيقولك إيه على السطور اللي فاتتك.
5. لو لقيت تركيب متداخل أكتر من تلات طبقات، استخرج الطبقة الداخلية في widget باسم واضح.

## ملاحظات

- واجهة المشروع بالإنجليزي زي كود الدرس نفسه. العربي و RTL ليهم الدرس 6.
- غلطتين الدرس: ميثود جوه الكلاس بترجع `Widget` (ميثود مش widget)، وتركيب متداخل أوي في نفس الملف.

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
