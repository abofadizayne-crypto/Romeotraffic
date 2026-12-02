# Romeotraffic

**Romeotraffic** هو نموذج أولي لتطبيق iPhone لمتابعة السفن على خريطة Apple MapKit. المشروع يستخدم SwiftUI، ويعرض بيانات تجريبية محلية قابلة للاستبدال بمزوّد AIS مرخّص.

> مهم: بيانات السفن في النسخة الحالية تجريبية وليست بثاً مباشراً ولا تمثل تغطية AIS عالمية. صور MapKit الفضائية ليست صوراً آنية. لا تستخدم التطبيق للملاحة أو لاتخاذ قرارات سلامة.

## ما يتضمنه المشروع

- تطبيق iOS فعلي بصيغة Xcode project: `Romeotraffic.xcodeproj`
- خريطة هجينة (صور فضائية + معالم) من MapKit مع علامات السفن التجريبية
- بحث محلي باسم السفينة أو MMSI
- صفحة تفاصيل فيها الإحداثيات والسرعة والاتجاه ووقت بيانات العينة
- واجهة `AISServiceProtocol` لفصل التطبيق عن مزوّد البيانات
- إعدادات بناء Debug وRelease على iOS 17+
- إعدادات API لا تحتوي أسراراً؛ لا تضع مفاتيح داخل Git

## التشغيل

1. نزّل أو استنسخ المستودع على جهاز Mac.
2. افتح `Romeotraffic.xcodeproj` في Xcode 15 أو أحدث.
3. اختر محاكي iPhone واضغط **Run**.
4. للتشغيل على جهاز حقيقي، عيّن Apple Development Team وBundle Identifier خاصاً بك من إعدادات Target في Xcode.

لا يحتاج العرض التجريبي إلى مفتاح AIS أو إذن موقع أو حساب إعلانات.

## ربط AIS لاحقاً

نفّذ `AISServiceProtocol` في `Romeotraffic/Core/Services/AISService.swift` باستخدام مزوّد يسمح صراحةً بالعرض داخل تطبيق تجاري. يفضّل أن يمرّ الاتصال عبر backend لحماية أسرار المزوّد وتطبيق حدود الاستخدام. لا تضع API keys في التطبيق أو المستودع. تأكد من شروط الترخيص والتغطية وفترة التحديث قبل تقديم الخدمة كمباشرة.

## الإعلانات

لم تُدمج الإعلانات في هذه النسخة. يلزم اختيار شبكة إعلانات، إعداد حسابها ومراجعة متطلبات الخصوصية وموافقة المستخدم. لا تعرض إعلاناً فوق الخريطة أو ما قد يشتت الانتباه عن معلومات السلامة.

## هيكل الملفات

```text
Romeotraffic.xcodeproj/
Romeotraffic/
  App/RomeotrafficApp.swift
  Core/Models/Vessel.swift
  Core/Services/AISService.swift
  Core/ViewModels/RomeotrafficViewModel.swift
  Features/Map/MapView.swift
  Features/Map/RomeotrafficMapScreen.swift
  Features/Vessel/VesselDetailView.swift
  Info.plist
```

## English

Romeotraffic is an iPhone SwiftUI prototype using Apple MapKit. It currently displays local sample vessel data, supports local search by vessel name or MMSI, and shows vessel details. Sample positions are not live AIS data and do not imply global coverage. Map imagery is not real-time and the app must not be used for navigation or safety decisions.

Open `Romeotraffic.xcodeproj` with Xcode 15+ on macOS, select an iPhone simulator, and run. A licensed AIS provider and ad network are not configured. Keep provider credentials out of source control; use a secured backend for commercial integrations.
