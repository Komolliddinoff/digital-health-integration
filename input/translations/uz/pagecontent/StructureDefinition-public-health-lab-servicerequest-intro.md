> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Public Health Laboratory ServiceRequest - SEX LIS ning namuna olish dalolatnomasi: sanitariya-epidemiologiya xizmati (SEX) xodimi bitta obyektda olgan suv, havo, tuproq yoki oziq-ovqat namunalarini tekshirish uchun sanitariya laboratoriyasiga yo'llanma. Profil [UZ Core ServiceRequest](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-servicerequest.html) asosida tuzilgan. Bemor yo'q: `subject` - namuna olish obyekti, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html). Namunalar [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html), har bir ko'rsatkich natijasi [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), tasdiqlangan bayonnoma esa [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) sifatida uzatiladi. Manba shakllar [Sanitariya-epidemiologiya shakllari](forms-volume-11-sanitary-epidemiology.html) sahifasida keltirilgan. To'rtta profil qanday bog'lanishi [Public Health Laboratory](public-health-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Public Health Laboratory ServiceRequest quyidagilarga ega bo'lishi shart

Har bir namuna olish dalolatnomasida dalolatnoma raqami (`identifier`), `status`, `order` maqsadi, "Laboratory procedure" kategoriyasi (SNOMED CT `108252007`), [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) to'plamidan tekshiruv turi (`category[inspectionType]`), dalolatnoma shabloni (`code`), namuna olish obyekti (`subject`), dalolatnoma tuzilgan sana (`authoredOn`), namunalarni olgan SEX xodimi (`requester`), SEX laboratoriyasi (`performer`) va kamida bitta namuna (`specimen`) bo'ladi.

#### Har bir Public Health Laboratory ServiceRequest quyidagilarni qo'llab-quvvatlashi shart

- holat: namunalar laboratoriyada bo'lganda `active`, sanitariya vrachi natijalarni tasdiqlagandan keyin `completed`, laboratoriya namunalarni qabul qilishda rad etganda `revoked`;
- to'lov turi kengaytmasi va shoshilinchlik (`priority`);
- [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) to'plamidan kodlangan dalolatnoma shabloni, nomi `code.concept.text` da;
- namunalar olingan vaqt (`occurrenceDateTime`);
- [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) to'plamidan laboratoriya bo'limi (`performerType`) va namuna qabul qilinganda tayinlangan laborant, ikkinchi `performer` sifatida;
- namuna olish sababi (`reason`) va unga asos bo'lgan hujjat (`supportingInfo`), ikkalasi ham matn sifatida;
- namuna olishning maxsus shartlari va rad etilgan dalolatnoma uchun rad etish sababi (`note`).

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxalar - [ichimlik suvidan namuna olish dalolatnomasi](ServiceRequest-example-public-health-lab-servicerequest.html) va [laboratoriya rad etgan dalolatnoma](ServiceRequest-example-public-health-lab-servicerequest-revoked.html).

#### Eng kichik namuna olish dalolatnomasi

Dalolatnoma raqami qat'iy belgilangan [namuna olish dalolatnomasi raqami](NamingSystem-sanitary-sampling-act-number-system.html) tizimida uzatiladi va har bir resurs o'z profilini `meta.profile` da ko'rsatadi:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "[obyekt manzili]" },
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/[id]" },
  "performer": [ { "reference": "Organization/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ]
}
```

SEX LIS faqat tanlangan tekshiruv turiga mos dalolatnoma shablonlarini taklif qiladi. Dalolatnomalar UZ Core [laboratoriya hisobotlari turlari](https://dhp.uz/fhir/core/uz/CodeSystem-lab-report-types-cs.html) dan olinadi: suv va oziq-ovqat uchun `lab-rep-116` va `lab-rep-117`, havo, mikroiqlim va tuproq uchun `lab-rep-153`, `lab-rep-154` va `lab-rep-155`.

#### Ichimlik suvidan namuna olish dalolatnomasi

To'lov turi, namuna olish vaqti, laboratoriya bo'limi, laborant, sabab va asosni qo'shing:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "language": "uz",
  "extension": [ {
    "url": "https://dhp.uz/fhir/core/StructureDefinition/payment-type",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs",
      "code": "paytype-0001-0001", "display": "Bepul"
    } ] }
  } ],
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "priority": "routine",
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "occurrenceDateTime": "2026-12-01T09:30:00+05:00",
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/example-public-health-sampler-role" },
  "performerType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-department-cs",
    "code": "sanlab-0001-00001", "display": "Sanitariya-gigiyena laboratoriyasi"
  } ] },
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "reason": [ { "concept": { "text": "Ichimlik suvi sifatini rejali monitoring qilish" } } ],
  "supportingInfo": [ { "concept": { "text": "2026-yil uchun laboratoriya nazorati ish rejasi" } } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "note": [ { "text": "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi." } ]
}
```

Laboratoriya bo'limi milliy laboratoriya bo'limlaridan yoki sanitariya-gigiyena, radiologiya hamda o'ta xavfli infeksiyalar laboratoriyalari uchun [Public health laboratory department](CodeSystem-public-health-lab-department-cs.html) kod tizimidan olinadi. `performer` da birinchi bo'lib SEX laboratoriyasini yuboring, laborantni esa laboratoriya namunani qabul qilgandan keyin qo'shing.

#### Rad etilgan namuna olish dalolatnomasi

Laboratoriya namunalarni qabul qilishda rad etganda `status` ni `revoked` ga o'rnating, sababni `note` ga yozing va har bir namunaning `status` ini `unavailable` ga o'rnating:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

#### Identifikator slaysi {#identifier-slices}

Identifikator o'zining `system` URI si bo'yicha tanlanadi, shuning uchun u aniq mos kelishi shart:

| Slays | Identifikator | `system` | Misol |
|---|---|---|---|
| `actNumber` | Dalolatnoma ID si | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act` | `247` |

[Tez boshlash](#quick-start) bo'limiga qarang.
