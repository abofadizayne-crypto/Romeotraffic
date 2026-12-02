# Romeotraffic

نظام iOS لتتبع الحركة البحرية باستخدام SwiftUI وMapKit. يوفّر هذا المستودع نسخة Scaffold قابلة للتوسعة ببيانات AIS، مع فصل واضح بين واجهة الخريطة ومصدر البيانات والإعلانات.

> لا يضمن التطبيق تغطية عالمية أو تحديثاً لحظياً لجميع السفن. سرعة التحديث تعتمد على مزوّد AIS وصنف المنطقة ومسار البيانات.

## البنية المقترحة

- `Romeotraffic/` - مشروع تطبيق iOS
- `Romeotraffic/Core/Services/AISService.swift` - واجهة مزوّد AIS
- `Romeotraffic/Core/Models/Vessel.swift` - نموذج السفينة
- `Romeotraffic/Features/Map/MapView.swift` - خريطة MapKit
- `Romeotraffic/Features/Vessel/VesselDetailView.swift` - تفاصيل السفينة
- `Romeotraffic/Configuration/Info.xcconfig.example` - قالب إعدادات التطبيق غير السري

## المتطلبات

- macOS مع Xcode 15 أو أحدث
- iPhone SDK حديث
- حساب Apple Developer لنشر التطبيق
- مفتاح SDK فقط عند ربط مزوّد تجاري بالإعلانات أو AIS

## التشغيل الأولي

1. افتح المشروع في Xcode.
2. اختر Team وتغيير Bundle Identifier.
3. شغل الخريطة على محاكي أو iPhone.
4. ربط مزوّد AIS عبر تنفيذ `AISServiceProtocol` دون وضع مفاتيح داخل Git.

## التكاملات المستقبلية

- MapKit satellite/hybrid map
- مزوّد AIS ثانوي لتقليل فجوات التغطية
- تتبع أخير موضع للسفن
- بحث بالاسم أو MMSI
- مناطق الاهتمام والتنبيهات
- AdMob أو شبكة إعلانات نظامية مع حجب واجهات الملاحة الحساسة

## الأمان

لا تخزن مفاتيح API أو tokens في ملفات المصدر. استخدم متغيرات بيئة أو `.xcconfig` غير متابع في Git، وراجع مزوّدي البيانات قبل عرض بياناتهم تجارياً.
