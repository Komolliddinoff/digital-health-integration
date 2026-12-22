Profile: PublicHealthLabResultObservation
Parent: UZCoreObservation
Id: public-health-lab-result-observation
Title: "Public Health Laboratory Result Observation"
Description: "Result of the examination of one sample in a public health laboratory of the LIS SES; each measured indicator is a component."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains resultNumber 1..1 MS
* identifier[resultNumber]
  * ^short = "Result ID of the sample in the LIS SES, such as 247-26-01"
  * system 1..1 MS
  * system = $sanitary-lab-result-number
  * value 1..1 MS
* status MS
* status ^short = "final once the public health doctor confirms; a confirmed result is not corrected in the LIS SES"
* category MS
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $observation-category#laboratory
* category contains researchType 1..1 MS
* category[researchType] from PublicHealthResearchTypeVS (required)
* category[researchType] ^short = "What the laboratory examines: food, air, soil or water"
* code MS
* code ^short = "The sample examination; the LIS SES builds the text from the inspection type and the sample name"
* code.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object: the LIS SES sends the object address in display; the PHR manager adds the Location reference"
* subject.display MS
* basedOn 1..* MS
* basedOn only Reference(PublicHealthLabServiceRequest)
* specimen 1..1 MS
* specimen only Reference(PublicHealthLabSpecimen)
// comment will be deleted after Substance is implemented in the FHIR core
// * focus MS
// * focus only Reference(UZCoreSubstance)
// * focus ^short = "Substance or product examined in the sample, such as drinking water or a food product"
* effective[x] only dateTime
* effective[x] MS
* effective[x] ^short = "When the sample was taken"
* issued 1..1 MS
* issued ^short = "When the public health doctor confirmed the result"
* performer 1..* MS
* performer only Reference(UZCoreOrganization or UZCorePractitionerRole)
* performer ^short = "Laboratory and laboratory technician"
* value[x] ^short = "Not sent by the LIS SES; the PHR manager adds the alert level of the result"
* component 1..* MS
* component ^short = "One indicator measured in the sample"
* component.code MS
* component.code from PublicHealthLabIndicatorVS (extensible)
* component.code ^short = "Indicator from the LIS SES indicator dictionary, with its LIS SES name in text"
* component.code.text MS
* component.value[x] only Quantity or string
* component.value[x] MS
* component.value[x] ^short = "Numeric result, or text for organoleptic results"
* component.interpretation 0..1 MS
* component.interpretation ^short = "Compliance with the norm, mapped from the LIS SES complianceStatus"
* component.interpretation ^comment = "Map the LIS SES complianceStatus with the public-health-lab-compliance-status-to-interpretation ConceptMap: COMPLIANT → N, BELOW → L, ABOVE → H, NON_COMPLIANT → A, UNCERTAIN → IND. Send no interpretation for UNKNOWN, NOT_APPLICABLE or an empty status."
* component.dataAbsentReason MS
* component.dataAbsentReason ^short = "not-performed when the result is missing or invalid; value[x] is then not sent"
* component.referenceRange MS
* component.referenceRange.low MS
* component.referenceRange.high MS
* component.referenceRange.text MS
* component.referenceRange.text ^short = "Standard from the LIS SES norm (Standartlar), such as the test method standard"
