> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Public Health Laboratory DiagnosticReport - SEX LIS dagi bitta namunani tekshirish bayonnomasi: u namuna natijasiga havola qiladi, unda har bir ko'rsatkich alohida component, va ularni tasdiqlagan sanitariya vrachining xulosasini o'z ichiga oladi. Profil [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-diagnostic-report.html) asosida tuzilgan. Bayonnoma namuna olish obyektiga, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), tegishli va [namuna olish dalolatnomasi](StructureDefinition-public-health-lab-servicerequest.html), [namuna](StructureDefinition-public-health-lab-specimen.html) hamda uning [ko'rsatkichlar natijalari](StructureDefinition-public-health-lab-result-observation.html)ni bog'laydi. To'rtta profil qanday bog'lanishi [Public Health Laboratory](public-health-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Public Health Laboratory DiagnosticReport quyidagilarga ega bo'lishi shart

Har bir bayonnomada bayonnoma raqami (`identifier`), namuna olish dalolatnomasi (`basedOn`), `status`, `LAB` kategoriyasi va [Public health research types](ValueSet-public-health-research-type-vs.html) dan tadqiqot turi kategoriyasi, bayonnoma turi (`code`), namuna olish obyekti (`subject`), sanitariya vrachi tasdiqlagan vaqt (`issued`), SEX laboratoriyasi (`performer`), sanitariya vrachi (`resultsInterpreter`), namuna (`specimen`) va namuna natijasi (`result`) bo'ladi.

#### Har bir Public Health Laboratory DiagnosticReport quyidagilarni qo'llab-quvvatlashi shart

- holat: sanitariya vrachi tasdiqlagandan keyin `final`; tasdiqlangan natija SEX LIS da tuzatilmaydi;
- [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) dan bayonnoma turi, SEX LIS jurnal shabloni nomi `code.text` da;
- namuna olingan vaqt (`effectiveDateTime`);
- sanitariya vrachining xulosasi (`conclusion`).

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxa - [ichimlik suvi bayonnomasi](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

#### Eng kichik bayonnoma

Bayonnoma raqami qat'iy belgilangan [sanitariya laboratoriyasi bayonnoma raqami](NamingSystem-sanitary-lab-report-number-system.html) tizimida uzatiladi:

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
    "code": "lab-rep-132"
  } ] },
  "subject": { "display": "[obyekt manzili]" },
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ],
  "result": [ { "reference": "Observation/[id]" } ]
}
```

Suv, havo, tuproq va oziq-ovqat bayonnomalari UZ Core [laboratoriya hisobotlari turlari](https://dhp.uz/fhir/core/uz/CodeSystem-lab-report-types-cs.html) dan foydalanadi; havo bayonnomasi - `lab-rep-152`.

#### Xulosali ichimlik suvi bayonnomasi

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-132",
      "display": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
    } ],
    "text": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/example-public-health-ses-laboratory" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/example-public-health-doctor-role" } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "result": [
    { "reference": "Observation/example-public-health-lab-result-drinking-water" }
  ],
  "conclusion": "Qoldiq xlor me'yordan past, O'z DSt 950:2011 ga mos emas. Nitrat me'yorda."
}
```

Bayonnoma, uning natijalari va yangilangan namuna olish dalolatnomasini bitta tranzaksiya Bundle da yuboring va sanitariya vrachi bayonnomani tasdiqlagandan keyin namuna olish dalolatnomasini `completed` ga o'rnating.

#### Identifikator slaysi {#identifier-slices}

Identifikator o'zining `system` URI si bo'yicha tanlanadi, shuning uchun u aniq mos kelishi shart:

| Slays | Identifikator | `system` | Misol |
|---|---|---|---|
| `reportNumber` | Bayonnoma raqami | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report` | `247-26` |

[Tez boshlash](#quick-start) bo'limiga qarang.
