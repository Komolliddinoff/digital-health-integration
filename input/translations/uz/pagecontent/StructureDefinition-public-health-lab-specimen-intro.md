> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Public Health Laboratory Specimen - sanitariya-epidemiologiya xizmati (SEX) xodimi obyektda olgan va sanitariya laboratoriyasi tekshiradigan bitta suv, havo, tuproq yoki oziq-ovqat namunasi. Profil [UZ Core Specimen](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-specimen.html) asosida tuzilgan. Namuna bemorga emas, namuna olish obyektiga, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), tegishli va o'z namuna olish dalolatnomasiga, [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), havola qiladi. To'rtta profil qanday bog'lanishi [Public Health Laboratory](public-health-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Public Health Laboratory Specimen quyidagilarga ega bo'lishi shart

Har bir namunada namuna raqami (`identifier`), `status`, [Substance names](ValueSet-substance-names-vs.html) dan namuna nomi (`type`), namuna olish obyekti (`subject`), namuna olish dalolatnomasi (`request`) va namuna olingan vaqt (`collection.collectedDateTime`) bo'ladi.

#### Har bir Public Health Laboratory Specimen quyidagilarni qo'llab-quvvatlashi shart

- laboratoriya dalolatnomani qabul qilishda beradigan ro'yxatga olish raqami (`accessionIdentifier`), `assigner` da SES bilan, va qabul qilingan vaqt (`receivedTime`);
- holat: olinganda yoki qabul qilinganda `available`, rad etilganda `unavailable`;
- `type.text` dagi SEX LIS namuna nomi;
- namunani kim olgani (`collection.collector`) va qancha olingani (`collection.quantity`);
- yetkazish va saqlash shartlari, konservatsiya, qadoqlash, marka va partiya (`note`).

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxalar - [ichimlik suvi namunasi](Specimen-example-public-health-lab-specimen.html) va [rad etilgan namuna](Specimen-example-public-health-lab-specimen-rejected.html).

#### Eng kichik namuna

<!-- CORE-RELEASE #227 -->

Namuna raqami, idishdagi QR kod, qat'iy belgilangan [namuna raqami](NamingSystem-sanitary-sample-number-system.html) tizimida uzatiladi:

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "status": "available",
  "type": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
    "code": "sbnam-0031-00001"
  } ] },
  "subject": { "display": "[obyekt manzili]" },
  "request": [ { "reference": "ServiceRequest/[id]" } ],
  "collection": { "collectedDateTime": "2026-12-01T09:30:00+05:00" }
}
```

`type` mos kelsa SNOMED CT moddasini, aks holda milliy [Substance name](CodeSystem-substance-names-cs.html) kodini oladi. SEX LIS dagi nomni `type.text` da yuboring.

#### Laboratoriya qabul qilgan namuna

Qabul qilishda laboratoriya o'z ro'yxatga olish raqamini va qabul qilingan vaqtni qo'shadi. Har bir laboratoriya dalolatnomalarni o'z ro'yxatga olish jurnalida raqamlaydi, shuning uchun [laboratoriyada ro'yxatga olish raqami](NamingSystem-sanitary-lab-accession-number-system.html) tizimi SES ning STIR i va laboratoriya bo'limi kodi bilan tugaydi:

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "accessionIdentifier": {
    "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001",
    "value": "26",
    "assigner": { "reference": "Organization/example-public-health-ses-laboratory" }
  },
  "status": "available",
  "type": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
      "code": "sbnam-0031-00001",
      "display": "Suv ta'minoti tarmog'i (iste'molchi krani)"
    } ],
    "text": "Suv ta'minoti tarmog'i (iste'molchi krani)"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "receivedTime": "2026-12-01T11:10:00+05:00",
  "request": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "collection": {
    "collector": { "reference": "PractitionerRole/example-public-health-sampler-role" },
    "collectedDateTime": "2026-12-01T09:30:00+05:00",
    "quantity": { "value": 1, "unit": "litre", "system": "http://unitsofmeasure.org", "code": "L" }
  },
  "note": [ { "text": "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." } ]
}
```

Laboratoriya namunani rad etganda `status` ni `unavailable` ga o'rnating va namuna olish dalolatnomasini bekor qiling.

#### Identifikator slaysi {#identifier-slices}

Identifikator o'zining `system` URI si bo'yicha tanlanadi, shuning uchun u aniq mos kelishi shart:

| Slays | Identifikator | `system` | Misol |
|---|---|---|---|
| `sampleNumber` | Namuna raqami (QR kod) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | `247-1` |

`accessionIdentifier` slays emas: uning `system` i dalolatnomani ro'yxatga oladigan laboratoriya bilan cheklangan, `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/{soliq-id}/{department-code}`.

[Tez boshlash](#quick-start) bo'limiga qarang.
