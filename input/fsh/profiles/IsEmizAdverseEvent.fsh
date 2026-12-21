Profile: IsEmizAdverseEvent
Parent: UZCoreAdverseEvent
Id: is-emiz-adverseevent
Title: "IS EMIZ AdverseEvent"
Description: "UZ Core AdverseEvent profile for exposure or disease-source information confirmed by a Form 058 or 058-1 public health notification from IS EMIZ or DMED."
* ^status = #active
* ^experimental = true
* ^publisher = "Uzinfocom"
* obeys is-emiz-ae-subject-1
* obeys is-emiz-ae-identifier-1

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers for source system records"
* identifier ^slicing.ordered = false
* identifier contains
    isEmiz 0..1 MS and
    dmed 0..1 MS
* identifier[isEmiz].system 1..1
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use 1..1
* identifier[isEmiz].use = #official
* identifier[isEmiz].value 1..1
* identifier[dmed].system 1..1
* identifier[dmed].system = $dmed-notification-id
* identifier[dmed].use 1..1
* identifier[dmed].use = #official
* identifier[dmed].value 1..1

* status 1..1 MS
* status = $event-status#completed
* actuality 1..1 MS
* actuality = $adverse-event-actuality#actual

* subject 1..1 MS
* subject only Reference(UZCorePatient)
* subject.reference 0..1 MS
* subject.identifier 0..1 MS
* subject.identifier.system 1..1 MS
* subject.identifier.system = $is-emiz-temp-patient
* subject.identifier.value 1..1 MS

* occurrence[x] 0..1 MS
* occurrence[x] only dateTime
* recordedDate 1..1 MS
* resultingEffect 1..* MS
* resultingEffect only Reference(UZCoreCondition)
* note 0..* MS

Invariant: is-emiz-ae-subject-1
Description: "Subject must use a Patient reference or an IS EMIZ TEMP-{id} logical identifier"
Severity: #error
Expression: "subject.reference.exists() xor (subject.identifier.exists() and subject.identifier.system = 'https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp' and subject.identifier.value.startsWith('TEMP-'))"

Invariant: is-emiz-ae-identifier-1
Description: "At least one identifier must be an IS EMIZ or a DMED notification number"
Severity: #error
Expression: "identifier.where(system = 'https://dhp.uz/fhir/core/sid/doc/uz/is-emiz' or system = 'https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification').exists()"

Instance: example-is-emiz-058-adverse-event
InstanceOf: IsEmizAdverseEvent
Title: "Example IS EMIZ 058 AdverseEvent"
Description: "Disease exposure associated with confirmed rotavirus enteritis reported by IS EMIZ notification 058-273."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-273"
* status = $event-status#completed
* actuality = $adverse-event-actuality#actual
* subject = Reference(Patient/example-salim)
* resultingEffect = Reference(Condition/example-is-emiz-058-condition)
* recordedDate = "2026-12-03T17:05:12+05:00"
* note[0].text = "Bog‘cha oshxonasidagi sut mahsuloti"
* note[1].time = "2026-12-07"
* note[1].text = "Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi"



Instance: example-is-emiz-058-1-adverse-event
InstanceOf: IsEmizAdverseEvent
Title: "Example IS EMIZ 058-1 AdverseEvent"
Description: "Animal contact reported by IS EMIZ notification 058-1-3."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-1-3"
* status = $event-status#completed
* actuality = $adverse-event-actuality#actual
* subject = Reference(Patient/example-salim)
* occurrenceDateTime = "2026-11-20T09:40:00+05:00"
* resultingEffect = Reference(Condition/example-is-emiz-058-1-condition)
* recordedDate = "2026-11-21T16:20:05+05:00"
* note[0].text = "Hayvon turi: Kemiruvchilar"
* note[1].text = "Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi"

Instance: example-is-emiz-058-foreign-patient-adverseevent
InstanceOf: IsEmizAdverseEvent
Title: "Example IS EMIZ AdverseEvent - Foreign Patient"
Description: "Disease source of a foreign patient without a Patient resource, identified by a temporary IS EMIZ identifier, reported by notification 058-274."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-274"
* status = $event-status#completed
* actuality = $adverse-event-actuality#actual
* subject.identifier.system = $is-emiz-temp-patient
* subject.identifier.value = "TEMP-274"
* resultingEffect = Reference(Condition/example-is-emiz-058-foreign-patient-condition)
* recordedDate = "2026-12-04T11:20:00+05:00"
* note[0].text = "Mehmonxona oshxonasidagi ovqat"

Instance: example-dmed-058-adverseevent
InstanceOf: IsEmizAdverseEvent
Title: "Example IS EMIZ AdverseEvent - DMED Notification"
Description: "Cause and place of a salmonella infection sent by DMED for its own Form 058 notification 058-4."
Usage: #example

* language = #uz
* identifier[dmed].system = $dmed-notification-id
* identifier[dmed].use = #official
* identifier[dmed].value = "058-4"
* status = $event-status#completed
* actuality = $adverse-event-actuality#actual
* subject = Reference(Patient/example-salim)
* resultingEffect = Reference(Condition/example-dmed-058-condition)
* recordedDate = "2026-12-12"
* note[0].text = "Sababi: Yaxshi pishirilmagan tuxum"
* note[1].text = "Joyi: Uyda"
