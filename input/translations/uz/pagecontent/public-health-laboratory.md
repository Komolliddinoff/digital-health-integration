> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada sanitariya-epidemiologiya xizmatining laboratoriya axborot tizimi (SEX LIS) DHP ga sanitariya-laboratoriya tekshiruvlarini qanday uzatishi tasvirlangan: SEX xodimlari obyektda oladigan suv, havo, tuproq va oziq-ovqat namunalari, har bir namunada o'lchangan ko'rsatkichlar va sanitariya vrachi tasdiqlaydigan bayonnoma.

### Umumiy ko'rinish {#overview}

Sanitariya-laboratoriya tekshiruvi insonga emas, joyga tegishli. Har bir resurs `subject` da namuna olish obyektini - [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), masalan suv ta'minoti tarmog'ining iste'molchi kranini ko'rsatadi; bemor yo'q. Obyekt uchun mas'ul tashkilot Location ning `managingOrganization` elementida ko'rsatiladi. SEX LIS faqat obyekt manzilini `subject.display` da yuboradi; keyin PHR menejeri Location va uning tashkilotini topadi yoki yaratadi va natija hamda namunaga havolani qo'shadi. Qo'llanma har bir bosqich uchun bittadan to'rtta profil qo'shadi. Manba qog'oz shakllar [11.0 Sanitariya-epidemiologiya xizmati](forms-volume-11-sanitary-epidemiology.html) sahifasida tasvirlangan.

| Bosqich | Resurs | Profil |
| :--- | :--- | :--- |
| [Namuna olish dalolatnomasini tuzish](#sampling-act) | ServiceRequest | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) |
| [Namunalarni olish va qabul qilish](#samples) | Specimen | [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |
| [Namuna natijasini qayd etish](#results) | Observation | [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) |
| [Bayonnomani tasdiqlash](#report) | DiagnosticReport | [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) |
| [Namunani rad etish](#rejection) | ServiceRequest, Specimen | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |

Ishtirokchilar - [UZ Core PractitionerRole](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-practitioner-role.html): namunalarni oladigan sanitariya vrachi yordamchisi, ko'rsatkichlarni o'lchaydigan laborant va natijalarni tasdiqlaydigan sanitariya vrachi. SEX laboratoriyasi - [UZ Core Organization](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>namuna olish dalolatnomasi"]
    SP["Specimen<br/>namuna"]
    OBS["Observation<br/>namuna natijasi,<br/>ko'rsatkichlar component da"]
    DR["DiagnosticReport<br/>bayonnoma"]
    LOC["Location<br/>namuna olish obyekti"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Namuna olish dalolatnomasini tuzish {#sampling-act}

Namunalarni oladigan SEX xodimi SEX laboratoriyasiga yo'naltirilgan namuna olish dalolatnomasini - [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) ni tuzadi. Namunalar laboratoriyada bo'lganda dalolatnoma `active` holatida bo'ladi, sanitariya vrachi bayonnomani tasdiqlagandan keyin esa `completed` ga o'tadi.

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Dalolatnoma raqami | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, qiymat `247` | `identifier` |
| Laboratoriya protsedurasi | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Tekshiruv turi | [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) | `public-health-inspection-type-cs#sanins-0001-00001` (suvni tekshirish) | `category[inspectionType]` |
| Dalolatnoma shabloni | [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) | `lab-report-types-cs#lab-rep-116` (suvdan namuna olish dalolatnomasi) | `code` |
| Laboratoriya bo'limi | [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) | `public-health-lab-department-cs#sanlab-0001-00001` (sanitariya-gigiyena laboratoriyasi) | `performerType` |
| To'lov turi | UZ Core to'lov turi | `payment-type-cs#paytype-0001-0001` (bepul) | `extension[paymentType]` |
| Namuna olish obyekti | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Namunalar olingan vaqt | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Kim olgan | - | sanitariya vrachi yordamchisi | `requester` |
| Laboratoriya va laborant | - | SEX laboratoriyasi, keyin qabul qilishda tayinlangan laborant | `performer` |
| Sabab va asos | matn | "Ichimlik suvi sifatini rejali monitoring qilish" | `reason`, `supportingInfo` |

Misol: [ichimlik suvidan namuna olish dalolatnomasi](ServiceRequest-example-public-health-lab-servicerequest.html).

### Namunalarni olish va qabul qilish {#samples}

Har bir namuna - dalolatnomaning `specimen` elementida ko'rsatilgan va `request` da unga havola qiluvchi [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html). Namunani qabul qilganda laboratoriya o'z ro'yxatga olish raqamini va qabul qilingan vaqtni qo'shadi.

<!-- CORE-RELEASE #227 -->

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Namuna raqami (QR kod) | [NamingSystem](NamingSystem-sanitary-sample-number-system.html) | `247-1` | `identifier` |
| Holat | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `available` | `status` |
| Namuna nomi | [Substance names](ValueSet-substance-names-vs.html) | `substance-names-cs#sbnam-0031-00001` (Suv ta'minoti tarmog'i (iste'molchi krani)) | `type`, SEX LIS dagi nomi `type.text` da |
| Namuna olish obyekti | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Namuna olish dalolatnomasi | - | [namuna olish dalolatnomasi](#sampling-act) ga havola | `request` |
| Namunani kim olgan | - | sanitariya vrachi yordamchisi | `collection.collector` |
| Qachon olingan | - | `2026-12-01T09:30:00+05:00` | `collection.collectedDateTime` |
| Miqdori | - | `1 L` | `collection.quantity` |
| Laboratoriyada ro'yxatga olish raqami | [NamingSystem](NamingSystem-sanitary-lab-accession-number-system.html), har bir laboratoriyaning o'z tizimi | tizim `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001`, qiymat `26` | `accessionIdentifier`, laboratoriya `accessionIdentifier.assigner` da |
| Laboratoriya qachon qabul qilgan | - | `2026-12-01T11:10:00+05:00` | `receivedTime` |
| Yetkazish va saqlash sharoitlari | matn | "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." | `note` |

Namuna nomi mos kelsa SNOMED CT moddasi, aks holda milliy [Substance name](CodeSystem-substance-names-cs.html) kodi bo'ladi.

Misol: [ichimlik suvi namunasi](Specimen-example-public-health-lab-specimen.html).

### Namuna natijasini qayd etish {#results}

Bitta namunaning natijasi - [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), namunada o'lchangan har bir ko'rsatkich esa uning `component` laridan biri.

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Natija ID si | [NamingSystem](NamingSystem-sanitary-lab-result-number-system.html) | `247-26-01` | `identifier` |
| Holat | [ObservationStatusVS](https://dhp.uz/fhir/core/ValueSet-observation-status-vs.html) | `final` | `status` |
| Laboratoriya kategoriyasi | [ObservationCategoryVS](https://dhp.uz/fhir/core/ValueSet-observation-category-vs.html) | `observation-category#laboratory` (belgilangan) | `category[dhpCategory]` |
| Tadqiqot turi | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Tekshiruv | - | "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" | `code.text` |
| Namuna olish obyekti | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Namuna olish dalolatnomasi va namuna | - | [namuna olish dalolatnomasi](#sampling-act) va [namuna](#samples) ga havolalar | `basedOn`, `specimen` |
| Namuna qachon olingan | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| Natija qachon tasdiqlangan | - | `2026-12-02T16:00:00+05:00` | `issued` |
| Laboratoriya va laborant | - | SEX laboratoriyasi va laborant | `performer` |
| Ko'rsatkich | [Public health laboratory indicators](ValueSet-public-health-lab-indicator-vs.html) | `public-health-lab-indicator-cs#sanind-0001-00413` (Qoldiq xlor) | `component.code`, SEX LIS dagi nomi `component.code.text` da |
| Ko'rsatkich natijasi | - | `0.2 mg/L` | `component.valueQuantity` yoki hid, rang kabi organoleptik natijalar uchun `component.valueString` |
| Me'yorga moslik | [ObservationInterpretationVS](https://dhp.uz/fhir/core/ValueSet-observation-interpretation-vs.html) | `L` (Past) | `component.interpretation` |
| Natija yo'q yoki yaroqsiz | [DataAbsentReasonVS](https://dhp.uz/fhir/core/ValueSet-data-absent-reason-vs.html) | `not-performed` | `component.dataAbsentReason` |
| Me'yor | - | `0.3` dan `0.5 mg/L` gacha | `component.referenceRange.low`, `component.referenceRange.high` |
| Standart | matn | "GOST 18190-72" | `component.referenceRange.text` |

[Public health laboratory indicator](CodeSystem-public-health-lab-indicator-cs.html) kod tizimida o'zbek, rus va ingliz tillaridagi 3 005 ta SEX LIS ko'rsatkichi bor. [Ko'rsatkichlar ConceptMap](ConceptMap-public-health-lab-indicator-to-standard.html) 326 ta ko'rsatkich uchun SNOMED CT moddasi yoki organizmini va 76 tasi uchun LOINC testini beradi; LOINC da namuna turi uchun test bo'lsa, u mahalliy kod yonida ikkinchi kodlash sifatida yuboriladi, masalan suvdagi nitrat `9480-5`. SEX LIS moslik holati [moslik holati ConceptMap](ConceptMap-public-health-lab-compliance-status-to-interpretation.html) bo'yicha `component.interpretation` ga o'tkaziladi. SEX LIS normativining standarti ("Standartlar") `component.referenceRange.text` da uzatiladi, chunki FHIR R5 da component da `method` yo'q.

Misol: me'yordan past qoldiq xlor va me'yor doirasidagi nitratlar bilan [ichimlik suvi natijasi](Observation-example-public-health-lab-result-drinking-water.html).

### Bayonnomani tasdiqlash {#report}

Bitta namunaning bayonnomasi - namuna natijasini ko'rsatadigan va sanitariya vrachining xulosasini o'z ichiga olgan [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html).

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Bayonnoma raqami | [NamingSystem](NamingSystem-sanitary-lab-report-number-system.html) | `247-26` | `identifier` |
| Holat | [DiagnosticReportStatusVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-status-vs.html) | `final` | `status` |
| Laboratoriya kategoriyasi | [DiagnosticReportServiceCategoryVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-service-category-vs.html) | `LAB` (belgilangan) | `category[dhpCategory]` |
| Tadqiqot turi | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Bayonnoma turi | [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) | `lab-report-types-cs#lab-rep-132` (Ichimlik suvini tekshirish bo'yicha sonli bayonnoma) | `code`, jurnal shablonining nomi `code.text` da |
| Namuna olish obyekti | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Namuna olish dalolatnomasi, namuna va natija | - | [namuna olish dalolatnomasi](#sampling-act), [namuna](#samples) va [natija](#results) ga havolalar | `basedOn`, `specimen`, `result` |
| Namuna qachon olingan | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| Vrach bayonnomani qachon tasdiqlagan | - | `2026-12-02T17:30:00+05:00` | `issued` |
| Laboratoriya | - | SEX laboratoriyasi | `performer` |
| Sanitariya vrachi | - | kommunal gigiena bo'yicha sanitariya vrachi | `resultsInterpreter` |
| Xulosa | matn | "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida." | `conclusion` |

Suv, havo, tuproq va oziq-ovqat uchun bayonnoma turlari UZ Core dan olinadi. Bayonnoma, uning natijalari va `completed` holatidagi namuna olish dalolatnomasini bitta tranzaksiya Bundle da yuboring. Sanitariya vrachi tasdiqlagan bayonnoma SEX LIS da tuzatilmaydi.

Misol: [ichimlik suvi bayonnomasi](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

### Namunani rad etish {#rejection}

Laboratoriya namunalarni qabul qilishda rad etganda namuna olish dalolatnomasi va har bir namunaning holati o'zgaradi, natijalar va bayonnoma esa yuborilmaydi.

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Dalolatnoma holati | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `revoked` | `ServiceRequest.status` |
| Rad etish sababi | matn | "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." | `ServiceRequest.note` |
| Namuna holati | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `unavailable` | `Specimen.status` |
| Namuna izohi | matn | "Steril bo'lmagan idish." | `Specimen.note` |

Bo'lim mudiri yoki sanitariya vrachi natijani rad etsa, u SEX LIS ichida laborantga qaytadi va DHP da hech narsa o'zgarmaydi.

Misollar: [rad etilgan namuna olish dalolatnomasi](ServiceRequest-example-public-health-lab-servicerequest-revoked.html), [rad etilgan namuna](Specimen-example-public-health-lab-specimen-rejected.html).

### Identifikatorlar {#identifiers}

<!-- CORE-RELEASE #227 -->

| Raqam | NamingSystem | Element |
| :--- | :--- | :--- |
| Namuna olish dalolatnomasi raqami | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Namuna raqami (QR kod) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Laboratoriyada ro'yxatga olish raqami | [public-health-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| Natija ID si | [public-health-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Bayonnoma raqami | [public-health-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
