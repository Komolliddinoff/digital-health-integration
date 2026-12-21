> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun umumiy API amallari. U Condition asosida qurilgan, shuning uchun Condition manzilidan foydalaning. So'rovlar JWT kirish tokenini talab qiladi - [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security) ga qarang. `[base]` - [FHIR serverining asosiy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` tizimni qiymatidan ajratadi va URL da `%7C` sifatida kodlanishi kerak.

**Server id bo'yicha o'qish va oldingi versiyalar**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Qidirish** (xabarnoma raqami, bemor va tashxis, bemor va sana bo'yicha)

```
GET [base]/Condition?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
GET [base]/Condition?patient=Patient/[id]&recorded-date=ge2026-12-01
```

**Yaratish** - `If-None-Exist` shu faol tashxis qidiruvini takrorlaydi, shuning uchun qayta yuborilgan so'rov dublikat yaratmaydi

```
POST [base]/Condition
If-None-Exist: patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "A08.0" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Yangilash**: boshqa tizim yozgan tashxisga xabarnoma raqamini qo'shing, mavjud qiymatlarni saqlang va resursni to'liq holda PUT bilan qaytaring

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15) da keltirilgan.

### Bog'liq bo'limlar

- [IS EMIZ moslashtirish sahifasi](is-emiz.html) &middot; [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html)
- [UZ Core Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
