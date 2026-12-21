> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

IS EMIZ Condition - 058 yoki 058-1-shakl xabarnomasining yakuniy tashxisi, u xabarnoma IS EMIZ yoki DMEDda tasdiqlanganda yuboriladi. Profil [UZ Core Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html) asosida qurilgan, shuning uchun Condition manzili orqali o'qiladi va qidiriladi. Subyekt - [UZ Core Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html), ta'sirni tavsiflovchi [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html) esa shu tashxisga havola qiladi. IS EMIZ yoki DMEDning qaysi maydoni qaysi elementga tushishi [moslashtirish sahifasida](is-emiz.html) ko'rsatilgan. Yaratishdan oldin bemorning shu XKT-10 kodli faol tashxislarini qidiring: boshqa tizim uni allaqachon yozgan bo'lsa, o'shani yangilang.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir IS EMIZ Condition quyidagilarga ega bo'lishi shart

Har bir IS EMIZ Condition identifikatorlari orasida `use` qiymati `official` bo'lgan kamida bitta IS EMIZ yoki DMED xabarnoma raqami, `active` klinik holati, `confirmed` tasdiqlanish holati, `code` da tashxis, `subject` da bemor va `recordedDate` da tashxis tasdiqlangan sana bo'lishi shart. `subject` da yo Patient ga havola, yo `TEMP-` bilan boshlanadigan IS EMIZ vaqtinchalik identifikatori yuboriladi, ikkalasi birga emas.

#### Har bir IS EMIZ Condition quyidagilarni qo'llab-quvvatlashi shart

- xabarnoma raqami (`identifier`);
- XKT-10 kodi bilan yakuniy tashxis (`code`);
- havola yoki vaqtinchalik identifikator bilan bemor (`subject`);
- kasallik qachon boshlangani yoki tishlash qachon yuz bergani (`onsetDateTime`);
- xabarnoma qachon tasdiqlangani (`recordedDate`);
- UZ Core Condition dan meros qolgan boshqa Must Support elementlari.

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli tashxisdan xorijiy bemor tashxisigacha boradi. Mosini nusxalab, o'zgartiring. To'liq namunaviy nusxalar: 058-shakl bo'yicha [rotavirusli enterit](Condition-example-is-emiz-058-condition.html), 058-1-shakl bo'yicha [hayvon tishlashi](Condition-example-is-emiz-058-1-condition.html), [xorijiy bemor](Condition-example-is-emiz-058-foreign-patient-condition.html) va [DMED xabarnomasi](Condition-example-dmed-058-condition.html).

#### Yuborilishi kerak bo'lgan eng kichik tashxis

Butun yozuv oltita elementdan iborat. Ikkala holat ham profilda belgilab qo'yilgan:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### To'liq tashxis

`onsetDateTime` ga kasallik boshlangan sanani, `code.text` ga IS EMIZdagi tashxis nomini qo'shing. `display` majburiy emas va kodning XKT-10 dagi nomi bo'lishi kerak, shuning uchun u yerga o'zbekcha yoki ruscha nom yozmang:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0",
        "display": "Rotaviral enteritis"
      }
    ],
    "text": "Rotavirusli enterit"
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "onsetDateTime": "2026-11-24",
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### Xorijiy pasportli bemor

IS EMIZ bunday bemorni DHPda qidirmaydi. Vaqtinchalik identifikatorni `subject.identifier` da yuboring, `subject.reference` ni esa yozmang:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-274",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "identifier": {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp",
      "value": "TEMP-274"
    }
  },
  "onsetDateTime": "2026-11-25",
  "recordedDate": "2026-12-04T11:20:00+05:00"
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
