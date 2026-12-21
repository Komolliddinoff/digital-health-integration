> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

IS EMIZ AdverseEvent 058 yoki 058-1-shakl xabarnomasidagi kasallik nima bilan bog'liqligini qayd etadi: infeksiyaning taxminiy manbai yoki hayvon bilan kontakt. Profil [UZ Core AdverseEvent](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-adverse-event.html) asosida qurilgan, shuning uchun AdverseEvent manzili orqali o'qiladi va qidiriladi. Subyekt - [UZ Core Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html), `resultingEffect` esa tasdiqlangan tashxisga, [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html) ga havola qiladi. IS EMIZ yoki DMEDning qaysi maydoni qaysi elementga tushishi [moslashtirish sahifasida](is-emiz.html) ko'rsatilgan. Ta'sir ikki marta yozilmasligi uchun yaratishdan oldin shu tashxisga havola qiladigan yozuv bor-yo'qligini tekshiring.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir IS EMIZ AdverseEvent quyidagilarga ega bo'lishi shart

Har bir IS EMIZ AdverseEvent identifikatorlari orasida `use` qiymati `official` bo'lgan IS EMIZ yoki DMED xabarnoma raqami (har bir tizimdan ko'pi bilan bitta), `completed` holati, `actuality` da `actual`, `subject` da bemor, `resultingEffect` da kamida bitta tashxis va `recordedDate` da xabarnoma tasdiqlangan sana bo'lishi shart. `subject` da yo Patient ga havola, yo `TEMP-` bilan boshlanadigan IS EMIZ vaqtinchalik identifikatori yuboriladi, ikkalasi birga emas.

#### Har bir IS EMIZ AdverseEvent quyidagilarni qo'llab-quvvatlashi shart

- xabarnoma raqami (`identifier`);
- havola yoki vaqtinchalik identifikator bilan bemor (`subject`);
- tishlash qachon yuz bergani (`occurrenceDateTime`, 058-1-shakl);
- ta'sir olib kelgan tashxis (`resultingEffect`);
- xabarnoma qachon tasdiqlangani (`recordedDate`);
- taxminiy sabab, hayvon turi, hodisa joyi va epidemiolog aniqlagan manba (`note`);
- UZ Core AdverseEvent dan meros qolgan boshqa Must Support elementlari.

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli yozuvdan hayvon tishlashigacha boradi. Mosini nusxalab, o'zgartiring. To'liq namunaviy nusxalar: 058-shakl bo'yicha [infeksiya manbai](AdverseEvent-example-is-emiz-058-adverse-event.html), 058-1-shakl bo'yicha [hayvon bilan kontakt](AdverseEvent-example-is-emiz-058-1-adverse-event.html), [xorijiy bemor](AdverseEvent-example-is-emiz-058-foreign-patient-adverseevent.html) va [DMED xabarnomasi](AdverseEvent-example-dmed-058-adverseevent.html).

#### Yuborilishi kerak bo'lgan eng kichik yozuv

Avval Condition yarating, chunki `resultingEffect` uchun uning `id` si kerak. `status` va `actuality` profilda belgilab qo'yilgan:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### Infeksiya manbai (058-shakl)

Birinchi `note` - shifokor yozgan taxminiy sabab. Ikkinchisi epidemiologik karta tasdiqlanganda qo'shiladi: u `Epidemiolog: ` bilan boshlanadi, `time` esa karta yakunlangan sana:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00",
  "note": [
    {
      "text": "Bog‘cha oshxonasidagi sut mahsuloti"
    },
    {
      "time": "2026-12-07",
      "text": "Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi"
    }
  ]
}
```

#### Hayvon bilan kontakt (058-1-shakl)

Tishlash sanasi va vaqti `occurrenceDateTime` ga yoziladi. Hayvon turi va hodisa joyi alohida izohlar, har biri o'z prefiksi bilan:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-1-3",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "occurrenceDateTime": "2026-11-20T09:40:00+05:00",
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-1-condition"
    }
  ],
  "recordedDate": "2026-11-21T16:20:05+05:00",
  "note": [
    {
      "text": "Hayvon turi: Kemiruvchilar"
    },
    {
      "text": "Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi"
    }
  ]
}
```

#### Identifikatorlar {#identifier-slices}

Har bir identifikator `system` dagi URI bo'yicha aniqlanadi, shuning uchun u aynan mos kelishi kerak. Xabarnoma raqami bilan birga boshqa tizimlar identifikatorlarini ham yuborish mumkin:

| Element | `system` | Qiymat |
|---|---|---|
| `identifier[isEmiz]` | `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz` | `058-` yoki `058-1-` va IS EMIZ xabarnoma raqami |
| `identifier[dmed]` | `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification` | `058-` va DMED xabarnoma raqami |
| `subject.identifier` | `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp` | `TEMP-` va IS EMIZdagi raqam |

API chaqiruvlari misollari uchun ushbu sahifaning pastidagi [Tez boshlash](#quick-start) bo'limiga qarang.
