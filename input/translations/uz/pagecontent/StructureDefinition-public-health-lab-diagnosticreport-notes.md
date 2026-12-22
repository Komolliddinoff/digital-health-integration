> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Bayonnomani server id bo'yicha o'qish**

```
GET [base]/DiagnosticReport/[id]
```

**Qidiruv**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]
GET [base]/DiagnosticReport?based-on=ServiceRequest/[id]
GET [base]/DiagnosticReport?subject=Location/[id]&issued=ge2026-12-01
```

**Bayonnomani natijalari bilan olish**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]&_include=DiagnosticReport:result
```

**Bayonnomani natijalari bilan yaratish** (tranzaksiya Bundle)

```
POST [base]
```

Yangilashda `If-Match` da serverdan olingan versiyani ko'rsating. Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#DiagnosticReport1-18) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-diagnostic-report.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) &middot; [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html)
- [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) &middot; [Public health research types](ValueSet-public-health-research-type-vs.html) &middot; [Sanitariya laboratoriyasi bayonnoma raqami](NamingSystem-sanitary-lab-report-number-system.html) &middot; [Sanitariya-epidemiologiya shakllari](forms-volume-11-sanitary-epidemiology.html)
