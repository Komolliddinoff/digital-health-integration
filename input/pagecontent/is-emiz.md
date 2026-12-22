<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how a confirmed infectious disease notification from IS EMIZ or DMED is represented as FHIR resources.

### Overview {#overview}

IS EMIZ is the national information system for epidemiological monitoring of infectious diseases. Health facilities use it to send the sanitary-epidemiological service two urgent notifications: Form 058 for an infectious disease, acute poisoning or unusual reaction to a vaccine, and Form 058-1 for an animal bite, scratch or contact with animal saliva with suspected rabies. When a notification is approved with a final diagnosis, IS EMIZ adds the diagnosis and what caused it to the DHP as individual, atomic FHIR resources. Resources conform to the IS EMIZ profiles linked in each section, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

Standard codes are used directly: ICD-10 for the final diagnosis and the HL7 code systems for the statuses. No local codes are needed. The probable cause of the disease, the kind of animal and the place of the incident are free text in IS EMIZ or names from its own reference lists, so they are sent as notes.

A typical record links together: the [patient](#finding-the-patient), who already exists in the DHP, the [confirmed diagnosis](#recording-the-diagnosis) and the [exposure](#recording-the-exposure) that led to it. When an epidemiologist later finds the source of the infection, it is [added to the exposure](#adding-the-source). The section on [when data is sent](#when-data-is-sent) lists which notifications reach the DHP. DMED sends the Form 058 notifications created in it itself: see [Notifications from DMED](#notifications-from-dmed).

<div>{% include is-emiz-model-en.svg %}</div><br clear="all"/>

### Finding the patient (Patient) {#finding-the-patient}

IS EMIZ does not create or change patients. It looks the patient up by the identity documents recorded in the notification (`patient.identifiers[]`), in the order of the table, and takes the first match.

Profile: [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html)

Example: [example-salim](Patient-example-salim.html)

| Document | IS EMIZ `typeCode` | Identifier system | Stored in |
| :--- | :--- | :--- | :--- |
| Personal identification number (PINFL) | `NNUZB` | `https://dhp.uz/fhir/core/sid/pid/uz/ni` | `identifier[nationalId]` |
| ID card | `CZ` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Passport | `PPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Biometric passport for travel abroad | `TPPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/intl` | `identifier[passportInternational]` |
| Birth certificate | `BCT` | `https://dhp.uz/fhir/core/sid/pid/uz/bct` | `identifier[birthCertificate]` |
| Driver's license | `DL` | `https://dhp.uz/fhir/core/sid/pid/uz/dl` | `identifier[driversLicense]` |
| Foreign passport | `FPPN` | Not searched, a temporary identifier is sent instead | - |

The search is `GET [base]/Patient?identifier=[system]%7C[number]`. The ID card and the passport share one identifier system in the DHP, so both are searched in the same way.

A patient identified by a foreign passport is not looked up in the DHP. The Condition and the AdverseEvent carry a [temporary IS EMIZ identifier](NamingSystem-is-emiz-temporary-patient.html) instead of a reference: `subject.identifier` with the system `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp` and a value that starts with `TEMP-`. `subject` carries either the reference or this identifier, never both. See [example-is-emiz-058-foreign-patient-condition](Condition-example-is-emiz-058-foreign-patient-condition.html).

### Recording the confirmed diagnosis (Condition) {#recording-the-diagnosis}

The final diagnosis chosen when the notification is approved. One notification gives one Condition. The preliminary diagnosis is not sent.

Profile: [IsEmizCondition](StructureDefinition-is-emiz-condition.html)

Example: [example-is-emiz-058-condition](Condition-example-is-emiz-058-condition.html) (Form 058), [example-is-emiz-058-1-condition](Condition-example-is-emiz-058-1-condition.html) (Form 058-1)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Notification number (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, value `058-273` or `058-1-3`, use `official` | `identifier[isEmiz]` |
| Clinical status | [ClinicalStatusVS](https://dhp.uz/fhir/core/ValueSet-clinical-status-vs.html) | `condition-clinical#active` (Active, fixed) | `clinicalStatus` |
| Notification approved (`status` = `APPROVED`) | [ConditionVerificationStatusVS](https://dhp.uz/fhir/core/ValueSet-condition-verification-status-vs.html) | `condition-ver-status#confirmed` (Confirmed, fixed) | `verificationStatus` |
| Final diagnosis code (`diagnosisInfo.finalIcd10Code`) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#A08.0` (Rotaviral enteritis) | `code.coding` |
| Final diagnosis name (`diagnosisInfo.finalIcd10Name`) | - | `Rotavirusli enterit` | `code.text` |
| Patient | - | reference to [Patient](#finding-the-patient) or a temporary identifier | `subject` |
| Form 058: date of illness (`dateInfo.diseaseDate`) | - | `2026-11-24` | `onsetDateTime` |
| Form 058-1: date and time of the bite (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `onsetDateTime` |
| Date and time of approval (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |

All rows except the diagnosis name and `onsetDateTime` are required. The name IS EMIZ holds for the diagnosis goes in `code.text`, in the language it was entered in. `code.coding.display` is optional and, when sent, must be the ICD-10 name of the code: a name in Uzbek or Russian there is a validation error.

The DHP does not look for duplicate diagnoses, so before creating a Condition, search the patient's active diagnoses with the same ICD-10 code:

- If one is found, for example from DMED, update it. Add the notification number to its identifiers and fill in only the elements that are empty. Values another system entered are not replaced, and an earlier `onsetDateTime` or `recordedDate` stays.
- If none is found, create a new Condition.

For a patient with a foreign passport there is no Patient to search by, so the Condition is created without this search.

IS EMIZ stores the date and time of the bite without a time zone, so the Tashkent offset `+05:00` is added.

### Recording the exposure (AdverseEvent) {#recording-the-exposure}

What the disease is linked to: the probable source of the infection for Form 058, or the contact with an animal for Form 058-1. It points to the diagnosis through `resultingEffect`.

Profile: [IsEmizAdverseEvent](StructureDefinition-is-emiz-adverseevent.html)

Example: [example-is-emiz-058-adverseevent](AdverseEvent-example-is-emiz-058-adverseevent.html) (Form 058), [example-is-emiz-058-1-adverseevent](AdverseEvent-example-is-emiz-058-1-adverseevent.html) (Form 058-1)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Notification number (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, value `058-273` or `058-1-3`, use `official` | `identifier[isEmiz]` |
| Status | [AdverseEventStatusVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-status-vs.html) | `event-status#completed` (Completed, fixed) | `status` |
| Actual or potential event | [AdverseEventActualityVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-actuality-vs.html) | `adverse-event-actuality#actual` (Adverse Event, fixed) | `actuality` |
| Patient | - | reference to [Patient](#finding-the-patient) or a temporary identifier | `subject` |
| Diagnosis | - | reference to [Condition](#recording-the-diagnosis) | `resultingEffect` |
| Date and time of approval (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |
| Form 058: probable cause of the disease (`epidemicInfo.diseaseCause`) | - | `Bog‘cha oshxonasidagi sut mahsuloti` | `note.text` |
| Form 058-1: date and time of the bite (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `occurrenceDateTime` |
| Form 058-1: kind of animal (`animalInfo.animalType`) | - | `Hayvon turi: Kemiruvchilar` | `note.text`, with the prefix `Hayvon turi: ` |
| Form 058-1: place of the incident (`incidentInfo.injuryRegionCode`, `injuryDistrictCode`, `injuryAddress`) | - | `Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi` | `note.text`, with the prefix `Hodisa joyi: ` |

The identifier, `status`, `actuality`, `subject`, `resultingEffect` and `recordedDate` are required. The animal, region and district are sent by name; their IS EMIZ codes are not sent. Each piece of information goes in its own `note`.

Before creating an AdverseEvent, search for one that already points to the same Condition. If another system has recorded it, do not create a second one: keep its `id` with the notification.

### Adding the source found by the epidemiologist {#adding-the-source}

The doctor's probable cause cannot be edited after the notification is sent. The source the epidemiologist finds is recorded in the epidemiological card attached to a Form 058 notification, and it is added to the AdverseEvent when the card is approved.

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Information about the source of the disease (card: `diseaseSourceInfo`) | - | `Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi` | new `note.text`, with the prefix `Epidemiolog: ` |
| Date the card was completed (card: `completedDate`) | - | `2026-12-07` | `note.time` of the same note |

Read the AdverseEvent, add the note after the existing ones and send the whole resource back with `PUT` and `If-Match`. Nothing else in it changes. If several cards are attached, each approved card adds its own note. If the card was approved before the notification, the note is included when the AdverseEvent is created. A card without information about the source sends nothing.

### When data is sent {#when-data-is-sent}

Only notifications created in IS EMIZ itself (`source` = `MANUAL`) are sent, automatically and once. An approved notification can no longer be edited, cancelled or deleted.

| Event in IS EMIZ | Sent to the DHP |
| :--- | :--- |
| Notification is new, sent, accepted or has cards attached (`NEW`, `SENT`, `ACCEPTED`, `CARD_LINKED`) | Nothing, the diagnosis is not confirmed yet |
| Notification is cancelled (`CANCELED`) or deleted | Nothing |
| Notification is approved (`APPROVED`) | Patient search (except for a foreign passport), then Condition, then AdverseEvent |
| Epidemiological card of a Form 058 notification is approved (`APPROVED`) | New note in the AdverseEvent |
| Notification came from DMED (`source` = `DMED`) | Nothing, DMED sends the diagnosis itself, with [its own notification number](#notifications-from-dmed) |
| Notification came from another source (`INTEGRATION`, `LOCAL`, `HEPATITIS`) | Nothing |

Send the requests in this order, because each resource refers to the one before it. Keep the `id` the DHP returns for each resource with the notification: if the chain breaks, resume from the first resource that was not sent.

### Notifications from DMED {#notifications-from-dmed}

DMED sends the final diagnosis and the cause of the Form 058 notifications created in it, in the same two profiles. It sends them once, when the clinician has entered the final diagnosis and approved the form (`data.current_status.status` = `approved`): an approved form can no longer be changed. Nothing is sent in the statuses `created`, `waiting_approve` and `canceled`. `data.patient_document.status` is the status of the printed document and does not matter here.

Each system numbers its own notifications, so DMED numbers have their own identifier system. Do not send a DMED number in the IS EMIZ system, because both systems can assign `058-273` to different notifications. Each resource needs an IS EMIZ or a DMED number, and carries both when the two systems have recorded the same diagnosis.

Example: [example-dmed-058-condition](Condition-example-dmed-058-condition.html), [example-dmed-058-adverseevent](AdverseEvent-example-dmed-058-adverseevent.html)

#### Finding the patient {#dmed-patient}

DMED does not create or change patients. It searches by PINFL, and by the MED-ID only when the PINFL is empty:

| Information | DMED field | Identifier system | Stored in |
| :--- | :--- | :--- | :--- |
| Personal identification number (PINFL) | `data.patient.pinfl` | `https://dhp.uz/fhir/core/sid/pid/uz/ni` | `identifier[nationalId]` |
| MED-ID | `data.patient.number_med_card` | `https://dhp.uz/fhir/core/sid/pid/uz/hc` | `identifier[healthCardId]` |

The [temporary identifier](NamingSystem-is-emiz-temporary-patient.html) is assigned only by IS EMIZ. DMED always sends `subject` as a reference to the patient it found.

#### Final diagnosis (Condition) {#dmed-diagnosis}

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Notification number (`data.id`) | [NamingSystem](NamingSystem-dmed-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification`, value `058-4`, use `official` | `identifier[dmed]` |
| Clinical status | [ClinicalStatusVS](https://dhp.uz/fhir/core/ValueSet-clinical-status-vs.html) | `condition-clinical#active` (Active, fixed) | `clinicalStatus` |
| Form approved | [ConditionVerificationStatusVS](https://dhp.uz/fhir/core/ValueSet-condition-verification-status-vs.html) | `condition-ver-status#confirmed` (Confirmed, fixed) | `verificationStatus` |
| Final diagnosis code (`data.final_diagnosis.code`) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#A02.0` (Salmonella enteritis) | `code.coding` |
| Final diagnosis name (`data.final_diagnosis.title`) | - | `Salmonellali enterit` | `code.text`, without the `A02.0: ` prefix DMED puts before the name |
| Patient | - | reference to [Patient](#dmed-patient) | `subject` |
| Date of illness (`data.disease_date`) | - | `2026-12-07` | `onsetDateTime` |
| Date of the final diagnosis (`data.final_diagnosis_date`) | - | `2026-12-12` | `recordedDate` |

All rows except the diagnosis name and `onsetDateTime` are required. `recordedDate` is the date the clinician made the diagnosis, not the time the form was approved. `data.final_diagnosis_confirmed` says whether a laboratory confirmed the diagnosis. It is not sent and does not change `verificationStatus`.

The search for an existing diagnosis and the rules for updating it are [the same as for IS EMIZ](#recording-the-diagnosis), with one addition: if the diagnosis found is not `confirmed` yet, for example `provisional`, set `verificationStatus` to `confirmed`.

#### Cause and place (AdverseEvent) {#dmed-exposure}

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Notification number (`data.id`) | [NamingSystem](NamingSystem-dmed-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification`, value `058-4`, use `official` | `identifier[dmed]` |
| Status | [AdverseEventStatusVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-status-vs.html) | `event-status#completed` (Completed, fixed) | `status` |
| Actual or potential event | [AdverseEventActualityVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-actuality-vs.html) | `adverse-event-actuality#actual` (Adverse Event, fixed) | `actuality` |
| Patient | - | reference to [Patient](#dmed-patient) | `subject` |
| Diagnosis | - | reference to [Condition](#dmed-diagnosis) | `resultingEffect` |
| Date of the final diagnosis (`data.final_diagnosis_date`) | - | `2026-12-12` | `recordedDate` |
| Cause of the poisoning or infection (`data.poisoning_reason`) | - | `Sababi: Yaxshi pishirilmagan tuxum` | `note.text`, with the prefix `Sababi: ` |
| Place of the poisoning or infection (`data.poisoning_place`) | - | `Joyi: Uyda` | `note.text`, with the prefix `Joyi: ` |

All rows except the cause and the place are required. An empty field sends no note. The place is sent by name, not by its DMED code:

| DMED code | `note.text` |
| :--- | :--- |
| `home` | `Joyi: Uyda` |
| `in_kindergarten` | `Joyi: Maktabgacha ta’lim muassasasida` |
| `in_school` | `Joyi: Maktabda` |
| `in_medical_institution` | `Joyi: Davolash-profilaktika muassasasida` |
| `chkg` | `Joyi: Chetga chiqib kelganda` |
| `in_another_place` | `Joyi: Boshqa joyda` |

If an AdverseEvent already points to the same Condition, DMED does not create a second one and keeps the `id` of the existing one with the form.

### Supporting resources {#supporting-resources}

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-salim](Patient-example-salim.html) | The person the notification is about (`subject` of the Condition and the AdverseEvent) |
