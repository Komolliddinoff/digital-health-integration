> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Namunani server id bo'yicha o'qish**

```
GET [base]/Specimen/[id]
```

**Qidiruv**

```
GET [base]/Specimen?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C[value]
GET [base]/Specimen?accession=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/[soliq-id]/[department-code]%7C[value]
GET [base]/Specimen?subject=Location/[id]&status=available
```

**Namuna yaratish**

```
POST [base]/Specimen
```

**Namunani yangilash** (masalan, qabul qilishda ro'yxatga olish raqamini qo'shish yoki `status` ni `unavailable` ga o'rnatish)

```
PUT [base]/Specimen/[id]
If-Match: W/"2"
```

Yangilashda `If-Match` da serverdan olingan versiyani ko'rsating. Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#Specimen1-61) da keltirilgan.

### Bog'liq bo'limlar

<!-- CORE-RELEASE #227 -->

- [UZ Core Specimen](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) &middot; [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html)
- [Substance names](ValueSet-substance-names-vs.html) &middot; [Namuna raqami](NamingSystem-sanitary-sample-number-system.html) &middot; [Laboratoriyada ro'yxatga olish raqami](NamingSystem-sanitary-lab-accession-number-system.html)
