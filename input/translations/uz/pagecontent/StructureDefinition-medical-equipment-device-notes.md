> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tezkor boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. Profil Device asosida qurilgan, shuning uchun Device endpointidan foydalaning. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` tizimni uning qiymatidan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Server identifikatori bo'yicha o'qish**

```
GET [base]/Device/[id]
```

**Uskunalarni topish** (JihozMed karta UUIDsi (`doc_id`), JihozMed yoki UzASBO inventar raqami, balansda saqlovchi tashkilot, bo'lim, tasnif, seriya raqami bo'yicha)

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
GET [base]/Device?organization=Organization/[id]&status=active
GET [base]/Device?location=Location/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
GET [base]/Device?serial-number=AOP188527
```

**Yaratish**

```
POST [base]/Device
{
  "resourceType": "Device",
  "meta": {
    "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device" ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
      "value": "10001922"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
      "value": "22122230006286"
    }
  ],
  "status": "active",
  ...
}
```

Avval doimiy JihozMed karta UUIDsi bo'yicha qidiring va hech narsa topilmasagina uskunani yarating. Inventar raqami o'zgarganda UUID o'zgarmaydi. DHP serveri hozircha o'z CapabilityStatement ida Device uchun `create` ni e'lon qilmaydi, shuning uchun ishga tushirishdan oldin buni DHP jamoasi bilan aniqlang.

**Yangilash** (masalan, karta JihozMed da o'zgarganda yoki uskuna `damaged` deb belgilanganda) - to'liq resursni PUT qiling:

```
PUT [base]/Device/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
```

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#Device1-17) da keltirilgan.

### Aloqador materiallar

- [Medical Equipment](medical-equipment.html)
- [UZ Core Device](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-device.html)
- [Tibbiy uskunalar tasnifi](ValueSet-device-classification-vs.html) &middot; [Moliyalashtirish manbalari](ValueSet-acquisition-funding-source-vs.html)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy ko'rsatmalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
