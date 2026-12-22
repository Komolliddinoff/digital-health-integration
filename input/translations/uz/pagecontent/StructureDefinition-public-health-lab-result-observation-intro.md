> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Public Health Laboratory Result Observation - SEX LIS ning sanitariya laboratoriyasida suv, havo, tuproq yoki oziq-ovqat mahsulotining bitta namunasini tekshirish natijasi. Namunada o'lchangan har bir ko'rsatkich, masalan ichimlik suvidagi qoldiq xlor yoki nitratlar, shu Observation ning alohida `component` i. Profil [UZ Core Observation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-observation.html) asosida qurilgan. Natija namuna olish obyektiga, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html) ga tegishli, [namuna olish dalolatnomasi](StructureDefinition-public-health-lab-servicerequest.html) va [namuna](StructureDefinition-public-health-lab-specimen.html) ga havola qiladi hamda shu namunaning [bayonnomasi](StructureDefinition-public-health-lab-diagnosticreport.html) da ko'rsatiladi. [Public Health Laboratory](public-health-laboratory.html) sahifasi to'rtta profil qanday bog'langanini ko'rsatadi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi majburiy emas, lekin tizimingiz ma'lumot bo'lganda har bir Must Support elementini to'ldirishi va qabul qilganda uni qayta ishlashi kerak. Bu inson uchun qisqacha tavsif; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinallik, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Public Health Laboratory Result Observation quyidagilarga ega bo'lishi shart

Har bir natijada SEX LIS dagi natija ID si (`identifier`), `status`, `laboratory` kategoriyasi va [Public health research types](ValueSet-public-health-research-type-vs.html) dan tadqiqot turi kategoriyasi (oziq-ovqat, havo, tuproq yoki suv), tekshiruv (`code`), namuna olish obyekti (`subject`), namuna olish dalolatnomasi (`basedOn`), namuna (`specimen`), sanitariya vrachi tasdiqlagan vaqt (`issued`), laboratoriya (`performer`) va kamida bitta ko'rsatkich (`component`) bo'ladi.

#### Har bir Public Health Laboratory Result Observation quyidagilarni qo'llab-quvvatlashi shart

- holat: sanitariya vrachi tasdiqlagandan keyin `final`; tasdiqlangan natija SEX LIS da tuzatilmaydi;
- tekshiruv nomi `code.text` da: SEX LIS da buning uchun alohida maydon yo'q, SEX LIS uni tekshiruv turi va namuna nomidan tuzadi, masalan "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)";
- namuna olingan vaqt (`effectiveDateTime`) va laborant, ikkinchi `performer` sifatida;
- har bir ko'rsatkich uchun, `component` da:
  - [Public health laboratory indicator](ValueSet-public-health-lab-indicator-vs.html) qiymatlar to'plamidan ko'rsatkich, uning SEX LIS dagi nomi `code.text` da;
  - natija: Quantity yoki organoleptik natijalar uchun matn (`value[x]`), natija yo'q yoki yaroqsiz bo'lsa `dataAbsentReason` `not-performed`;
  - me'yorga moslik (`interpretation`);
  - me'yor: `referenceRange.low` va `referenceRange.high`, hamda SEX LIS normativining standarti ("Standartlar") `referenceRange.text` da.

SEX LIS Observation ning o'zining `value[x]` ini yubormaydi: natijaning ogohlantirish darajasini keyinroq PHR menejeri qo'shadi. FHIR R5 da component da `method` yo'q, shuning uchun standart `referenceRange.text` ga yoziladi.

### Me'yorga moslik

Har bir ko'rsatkichning SEX LIS dagi `complianceStatus` ini [moslik holati ConceptMap](ConceptMap-public-health-lab-compliance-status-to-interpretation.html) bo'yicha `component.interpretation` ga o'giring:

| SEX LIS `complianceStatus` | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, faqat tekshiruv tasniflay olmagan sifat natijasi uchun |
| `UNKNOWN`, `NOT_APPLICABLE` yoki bo'sh | interpretatsiya yuborilmaydi |

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxa - [ichimlik suvi natijasi](Observation-example-public-health-lab-result-drinking-water.html).

#### Eng kichik natija

Natija ID si [sanitariya laboratoriyasi natija raqami](NamingSystem-sanitary-lab-result-number-system.html) ning qat'iy tizimidan foydalanadi. Bitta ko'rsatkich yetarli:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "[obyekt manzili]" },
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "specimen": { "reference": "Specimen/[id]" },
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "component": [ {
    "code": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
      "code": "sanind-0001-00001"
    } ] },
    "valueQuantity": {
      "value": 12.4, "unit": "mg/l",
      "system": "http://unitsofmeasure.org",
      "code": "mg/L"
    }
  } ]
}
```

#### Ikki ko'rsatkichli natija

Laborantni va har bir ko'rsatkich uchun me'yor, standart va interpretatsiyani qo'shing. 0,3-0,5 mg/l me'yorda 0,2 mg/l qoldiq xlor `complianceStatus` `BELOW` ga ega va `L` sifatida yuboriladi; 12,4 mg/l nitratlar me'yor doirasida, `N` sifatida yuboriladi. Suvdagi nitrat uchun LOINC `9480-5` testi bor, u ikkinchi kodlash sifatida yuboriladi:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "specimen": { "reference": "Specimen/example-public-health-lab-specimen" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "component": [
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00413", "display": "Qoldiq xlor"
        } ],
        "text": "Qoldiq xlor"
      },
      "valueQuantity": {
        "value": 0.2, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "L"
      } ] } ],
      "referenceRange": [ {
        "low": {
          "value": 0.3, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "high": {
          "value": 0.5, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 18190-72"
      } ]
    },
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00001", "display": "Nitrat"
        }, {
          "system": "http://loinc.org",
          "code": "9480-5", "display": "Nitrate [Mass/volume] in Water"
        } ],
        "text": "Nitrat"
      },
      "valueQuantity": {
        "value": 12.4, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "N"
      } ] } ],
      "referenceRange": [ {
        "high": {
          "value": 45, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 33045-2014"
      } ]
    }
  ]
}
```

Hid yoki rang kabi organoleptik ko'rsatkichni `component.valueString` da matn sifatida yuboring. Ko'rsatkich natijasi yo'q yoki yaroqsiz bo'lsa, uning `value[x]` ini yubormang va `component.dataAbsentReason` `not-performed` ni yuboring.

#### Identifikator slaysi {#identifier-slices}

Identifikator o'zining `system` URI si bo'yicha tanlanadi, shuning uchun u aniq mos kelishi shart:

| Slays | Identifikator | `system` | Misol |
|---|---|---|---|
| `resultNumber` | Namuna natijasi ID si | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result` | `247-26-01` |

[Tez boshlash](#quick-start) bo'limiga qarang.
