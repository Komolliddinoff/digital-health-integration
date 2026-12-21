Profile: IsEmizCondition
Parent: UZCoreCondition
Id: is-emiz-condition
Title: "IS EMIZ Condition"
Description: "UZ Core Condition profile for an infectious disease diagnosis confirmed by a Form 058 or 058-1 public health notification from IS EMIZ or DMED."
* ^status = #active
* ^experimental = true
* ^publisher = "Uzinfocom"
* obeys is-emiz-con-subject-1
* obeys is-emiz-con-identifier-1

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers for source system records"
* identifier ^slicing.ordered = false
* identifier contains
    isEmiz 0..* MS and
    dmed 0..* MS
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

* clinicalStatus 1..1 MS
* clinicalStatus = $condition-clinical#active
* verificationStatus 1..1 MS
* verificationStatus = $condition-verification-status#confirmed

* code 1..1 MS
* code from $condition-code-vs (extensible)

* subject 1..1 MS
* subject only Reference(UZCorePatient)
* subject.reference 0..1 MS
* subject.identifier 0..1 MS
* subject.identifier.system 1..1 MS
* subject.identifier.system = $is-emiz-temp-patient
* subject.identifier.value 1..1 MS

* onset[x] MS
* onset[x] only dateTime
* recordedDate 1..1 MS

Invariant: is-emiz-con-subject-1
Description: "Subject must use a Patient reference or an IS EMIZ TEMP-{id} logical identifier"
Severity: #error
Expression: "subject.reference.exists() xor (subject.identifier.exists() and subject.identifier.system = 'https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp' and subject.identifier.value.startsWith('TEMP-'))"

Invariant: is-emiz-con-identifier-1
Description: "At least one identifier must be an IS EMIZ or a DMED notification number"
Severity: #error
Expression: "identifier.where(system = 'https://dhp.uz/fhir/core/sid/doc/uz/is-emiz' or system = 'https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification').exists()"

Instance: example-is-emiz-058-condition
InstanceOf: IsEmizCondition
Title: "Example IS EMIZ 058 Condition"
Description: "Confirmed rotavirus enteritis reported by IS EMIZ notification 058-273."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-273"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-verification-status#confirmed
* code = $icd-10#A08.0 "Rotaviral enteritis"
* code.text = "Rotavirusli enterit"
* subject = Reference(Patient/example-salim)
* onsetDateTime = "2026-11-24"
* recordedDate = "2026-12-03T17:05:12+05:00"

Instance: example-is-emiz-058-1-condition
InstanceOf: IsEmizCondition
Title: "Example IS EMIZ 058-1 Condition"
Description: "Confirmed diagnosis reported by IS EMIZ notification 058-1-3 after an animal bite."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-1-3"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-verification-status#confirmed
* code = $icd-10#A82.9 "Rabies, unspecified"
* subject = Reference(Patient/example-salim)
* onsetDateTime = "2026-11-20T09:40:00+05:00"
* recordedDate = "2026-11-21T16:20:05+05:00"

Instance: example-is-emiz-058-foreign-patient-condition
InstanceOf: IsEmizCondition
Title: "Example IS EMIZ Condition - Foreign Patient"
Description: "Confirmed rotavirus enteritis of a foreign patient without a Patient resource, identified by a temporary IS EMIZ identifier, reported by notification 058-274."
Usage: #example

* language = #uz
* identifier[isEmiz].system = $is-emiz
* identifier[isEmiz].use = #official
* identifier[isEmiz].value = "058-274"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-verification-status#confirmed
* code = $icd-10#A08.0 "Rotaviral enteritis"
* code.text = "Rotavirusli enterit"
* subject.identifier.system = $is-emiz-temp-patient
* subject.identifier.value = "TEMP-274"
* onsetDateTime = "2026-11-25"
* recordedDate = "2026-12-04T11:20:00+05:00"

Instance: example-dmed-058-condition
InstanceOf: IsEmizCondition
Title: "Example IS EMIZ Condition - DMED Notification"
Description: "Confirmed salmonella enteritis sent by DMED for its own Form 058 notification 058-4, approved by the clinician."
Usage: #example

* language = #uz
* identifier[dmed].system = $dmed-notification-id
* identifier[dmed].use = #official
* identifier[dmed].value = "058-4"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-verification-status#confirmed
* code = $icd-10#A02.0 "Salmonella enteritis"
* code.text = "Salmonellali enterit"
* subject = Reference(Patient/example-salim)
* onsetDateTime = "2026-12-07"
* recordedDate = "2026-12-12"
