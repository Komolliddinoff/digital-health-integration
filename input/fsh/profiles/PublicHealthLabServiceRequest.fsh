Profile: PublicHealthLabServiceRequest
Parent: UZCoreServiceRequest
Id: public-health-lab-servicerequest
Title: "Public Health Laboratory ServiceRequest"
Description: "Sampling act of the LIS SES: an order to a public health laboratory to examine the samples taken at one sampling object."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains actNumber 1..1 MS
* identifier[actNumber]
  * ^short = "Act ID in the LIS SES, such as 247"
  * system 1..1 MS
  * system = $sanitary-sampling-act-number
  * value 1..1 MS
* status MS
* status ^short = "active while the samples are in the laboratory; completed once the public health doctor confirms; revoked when the laboratory rejects the samples on receipt"
* intent = #order
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category ^short = "Laboratory procedure and the LIS SES inspection type"
* category contains inspectionType 1..1 MS
* category[inspectionType] from PublicHealthInspectionTypeVS (required)
* category[inspectionType] ^short = "Inspection type chosen in the LIS SES (Tekshiruv turi), such as water testing"
* extension[paymentType] MS
* priority MS
* code 1..1 MS
* code.concept.text MS
* code from PublicHealthSamplingActTemplateVS (extensible)
* code ^short = "Act template chosen in the LIS SES (Akt namunasi), with its name in text"
* subject only Reference(UZCoreLocation)
* subject MS
* subject ^short = "Sampling object: the LIS SES sends the object address in display; the PHR manager adds the Location reference"
* subject.display MS
* occurrence[x] only dateTime
* occurrence[x] MS
* occurrence[x] ^short = "When the sample was taken"
* authoredOn 1..1 MS
* requester 1..1 MS
* requester only Reference(UZCorePractitionerRole)
* requester ^short = "SES employee who took the samples"
* performerType MS
* performerType from PublicHealthLabDepartmentVS (extensible)
* performerType ^short = "Laboratory department: lab-categories-cs or public-health-lab-department-cs code"
* performer 1..* MS
* performer only Reference(UZCoreOrganization or UZCorePractitionerRole)
* performer ^short = "SES laboratory, then the laboratory technician assigned when the sample is received"
* reason MS
* reason ^short = "Reason for taking the samples, as text"
* supportingInfo MS
* supportingInfo ^short = "Document that is the basis for taking the samples, as text"
* specimen 1..* MS
* specimen only Reference(PublicHealthLabSpecimen)
* note MS
* note ^short = "Special sampling conditions and additional information; the rejection reason when status is revoked"
