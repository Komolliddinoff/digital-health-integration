> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun umumiy API amallari. U AdverseEvent asosida qurilgan, shuning uchun AdverseEvent manzilidan foydalaning. So'rovlar JWT kirish tokenini talab qiladi - [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security) ga qarang. `[base]` - [FHIR serverining asosiy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` tizimni qiymatidan ajratadi va URL da `%7C` sifatida kodlanishi kerak.

**Server id bo'yicha o'qish va oldingi versiyalar**

```
GET [base]/AdverseEvent/[id]
GET [base]/AdverseEvent/[id]/_history
```

**Qidirish** (xabarnoma raqami, tashxis, bemor va sana bo'yicha)

```
GET [base]/AdverseEvent?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/AdverseEvent?subject=Patient/[id]&resultingeffect=Condition/[id]
GET [base]/AdverseEvent?patient=Patient/[id]&date=ge2026-11-01
```

**Yaratish** - `If-None-Exist` shu tashxisli yozuv qidiruvini takrorlaydi, shuning uchun qayta yuborilgan so'rov dublikat yaratmaydi

```
POST [base]/AdverseEvent
If-None-Exist: subject=Patient/[id]&resultingeffect=Condition/[id]
{
  "resourceType": "AdverseEvent",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "subject": { "reference": "Patient/[id]" },
  "resultingEffect": [ { "reference": "Condition/[id]" } ],
  ...
}
```

**Yangilash**: epidemiolog aniqlagan manbani qo'shish uchun mavjud izohlarni saqlang va resursni to'liq holda PUT bilan qaytaring

```
PUT [base]/AdverseEvent/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#AdverseEvent1-2) da keltirilgan.

### Bog'liq bo'limlar

- [IS EMIZ moslashtirish sahifasi](is-emiz.html) &middot; [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html)
- [UZ Core AdverseEvent](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-adverse-event.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
