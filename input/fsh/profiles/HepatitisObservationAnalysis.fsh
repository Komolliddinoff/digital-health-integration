Profile: HepatitisObservationAnalysis
Parent: UZCoreObservation
Id: hepatitis-observation-analysis
Title: "Hepatitis Observation Analysis"
Description: "Profile for representing hepatitis observation analysis in the context of a digital health integration project. This profile extends the base Observation resource to include specific elements and extensions relevant to hepatitis observation analysis, such as laboratory result types, clinical significance, and associated notes."

* ^status = #active
* ^experimental = true


* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains hepatitisRegistry 1..1 MS
* identifier[hepatitisRegistry].system = "https://dhp.uz/fhir/core/sid/reg/uz/hepatitis"
* identifier[hepatitisRegistry].value 1..1


* subject MS
* subject only Reference(HepatitisPatient)

* effective[x]  MS
* effective[x] only dateTime or Period


* value[x] MS
* value[x] only Attachment or Quantity or CodeableConcept


* component.value[x] MS
* component.value[x] only string or CodeableConcept or Quantity

* component.dataAbsentReason MS
* component.interpretation 0..1 MS




// Instance Example
Instance: example-hepatitis-observation-analysis
InstanceOf: HepatitisObservationAnalysis
Description: "Sample Hepatitis A IgM Antibody Test"
Usage: #example
* language = #en
* status = #final

* identifier[hepatitisRegistry].system = "https://dhp.uz/fhir/core/sid/reg/uz/hepatitis"
* identifier[hepatitisRegistry].value = "85dcdd0a-5a68-4cc6-8503-5ab15a42c63b"

* code = $loinc#22314-9 "Hepatitis A virus IgM Ab [Presence] in Serum"
* subject = Reference(Patient/hepatitis-patient-example)
* effectiveDateTime = "2026-09-18T10:00:00+05:00"

* valueCodeableConcept = $observation-interpretation#NEG "Negative"

* performer[0] = Reference(PractitionerRole/example-hepatologist-role)
* performer[1] = Reference(Organization/samarkand-infectious-hospital)

