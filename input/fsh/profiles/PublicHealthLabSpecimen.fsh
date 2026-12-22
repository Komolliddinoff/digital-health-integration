Profile: PublicHealthLabSpecimen
Parent: UZCoreSpecimen
Id: public-health-lab-specimen
Title: "Public Health Laboratory Specimen"
Description: "Sample of water, air, soil or food taken by the SES at a sampling object and examined in a public health laboratory."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains sampleNumber 1..1 MS
* identifier[sampleNumber]
  * ^short = "Sample number (QR code) in the LIS SES, such as 247-1"
  * system 1..1 MS
  * system = $sanitary-sample-number
  * value 1..1 MS
* accessionIdentifier MS
* accessionIdentifier ^short = "Registration number of the act in the laboratory (Dalolatnoma tartib raqami), set when the laboratory receives the sample"
* accessionIdentifier ^comment = "Each laboratory numbers the acts in its own registration journal, so the system is scoped by the laboratory: https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/{soliq-id}/{department-code}, with the tax ID of the SES and the laboratory department code from PublicHealthLabDepartmentVS."
* accessionIdentifier.system 1..1 MS
* accessionIdentifier.value 1..1 MS
* accessionIdentifier.assigner 1..1 MS
* accessionIdentifier.assigner only Reference(UZCoreOrganization)
* status 1..1 MS
* status ^short = "available when taken or received; unavailable when rejected"
* type 1..1 MS
* type from SubstanceNamesVS (extensible)
* type ^short = "Sample name: a SNOMED CT concept or a national substance-names-cs code, with the LIS SES name in text"
* type.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object: the LIS SES sends the object address in display; the PHR manager adds the Location reference"
* subject.display MS
* receivedTime MS
* request 1..* MS
* request only Reference(PublicHealthLabServiceRequest)
* request ^short = "Sampling act"
* collection 1..1 MS
* collection.collector MS
* collection.collector only Reference(UZCorePractitionerRole)
* collection.collected[x] 1..1 MS
* collection.collected[x] only dateTime
* collection.quantity MS
* note MS
* note ^short = "Delivery and storage conditions, preservation, packaging, brand and batch"
