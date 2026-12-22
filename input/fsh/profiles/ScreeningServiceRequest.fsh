Profile: ScreeningServiceRequest
Parent: ServiceRequest
Id: screening-service-request
Title: "Screening Service Request"
Description: "Profile for creating referrals for laboratory and diagnostic investigations within the cervical and breast cancer screening program."
* ^experimental = true
* ^status = #active
* insert ScreeningMetaSource

* identifier MS
* status MS
* intent MS
* code MS
* subject MS
* authoredOn MS
* requester MS
* performer MS

* status from http://hl7.org/fhir/ValueSet/request-status (required)
* intent from http://hl7.org/fhir/ValueSet/request-intent (required)
* code from ScreeningServiceRequestCodesVS (preferred)

Instance: ServiceRequest-cytology
InstanceOf: ScreeningServiceRequest
Usage: #example
Description: "Referral for liquid-based cytology"
* meta.source = "https://dhp.uz/fhir/source/screening"
* identifier[0].system = $screening-local-id
* identifier[=].value = "233"
* identifier[=].use = #usual
* identifier[+].system = $screening-local-id
* identifier[=].value = "26-95-01-1-00065"
* identifier[=].use = #usual
* identifier[+].system = $screening-program-type-id
* identifier[=].value = "171149006"
* status = #completed
* intent = #order
* code = $loinc#18500-9 "Microscopic observation [Identifier] in Cervix by Cyto stain.thin prep" 
* subject = Reference(Patient/lola-oripova)
* subject.display = "Lola Oripova Shakhzodovna"
* authoredOn = "2025-11-10T13:28:17-05:00"
* requester = Reference(PractitionerRole/practitioner-role-gynecologist)
* requester.display = "Lyuba Dadaeva Yuldashevna"
* performer[0] = Reference(Organization/xonobod-medical-association)
* performer[=].display = "Xonobod City Medical Association"


Instance: ServiceRequest-hpv
InstanceOf: ScreeningServiceRequest
Usage: #example
Description: "Referral for HPV testing"
* meta.source = "https://dhp.uz/fhir/source/screening"
* identifier[0].system = $screening-local-id
* identifier[=].value = "236"
* identifier[=].use = #usual
* identifier[+].system = $screening-program-type-id
* identifier[=].value = "171149006"
* status = #completed
* intent = #order
* code =  $loinc#82675-0 "HPV I/H Risk 4 DNA Cvx Ql NAA+probe" 
* subject = Reference(Patient/lola-oripova)
* subject.display = "Lola Oripova Shakhzodovna"
* authoredOn = "2025-11-10T13:28:17-05:00"
* requester = Reference(PractitionerRole/practitioner-role-gynecologist)
* requester.display = "Lyuba Dadaeva Yuldashevna"
* performer[0] = Reference(Organization/xonobod-medical-association)
* performer[=].display = "Xonobod City Medical Association"


Instance: ServiceRequest-colposcopy
InstanceOf: ScreeningServiceRequest
Usage: #example
Description: "Referral for colposcopy"
* meta.source = "https://dhp.uz/fhir/source/screening"
* identifier[0].system = $screening-local-id
* identifier[=].value = "234"
* identifier[=].use = #usual
* identifier[+].system = $screening-program-type-id
* identifier[=].value = "171149006"
* status = #completed
* intent = #order
* code = $sct#392003006 "Colposcopy"
* subject = Reference(Patient/lola-oripova)
* subject.display = "Lola Oripova Shakhzodovna"
* authoredOn = "2025-11-10T13:28:17-05:00"
* requester = Reference(PractitionerRole/practitioner-role-gynecologist)
* requester.display = "Lyuba Dadaeva Yuldashevna"
* performer[0] = Reference(Organization/xonobod-medical-association)
* performer[=].display = "Xonobod City Medical Association"


Instance: ServiceRequest-mammography
InstanceOf: ScreeningServiceRequest
Usage: #example
Description: "Referral for mammography"
* meta.source = "https://dhp.uz/fhir/source/screening"
* identifier[0].system = $screening-local-id
* identifier[=].value = "235"
* identifier[=].use = #usual
* identifier[+].system = $screening-program-type-id
* identifier[=].value = "268547008"
* status = #completed
* intent = #order
* code = $sct#71651007 "Mammography"
* subject = Reference(Patient/lola-oripova)
* subject.display = "Lola Oripova Shakhzodovna"
* authoredOn = "2025-11-10T13:28:17-05:00"
* requester = Reference(PractitionerRole/practitioner-role-gynecologist)
* requester.display = "Lyuba Dadaeva Yuldashevna"
* performer[0] = Reference(Organization/xonobod-medical-association)
* performer[=].display = "Xonobod City Medical Association"


Instance: ServiceRequest-screening-invitation-cervical
InstanceOf: UZCoreServiceRequest
Usage: #example
Description: "Invitation of the national cervical cancer screening program, not yet accepted. The category marks it as a screening invitation; the program identifier names the program."
* intent = #plan
* category[dhpCategory] = $sct#310422005 "Prevention/screening invitation"
* identifier[0].system = $screening-program-type-id
* identifier[0].value = "171149006"
* instantiatesCanonical = "https://dhp.uz/fhir/integrations/PlanDefinition/example-hpv-cervical-plan|1.0.0"
* status = #draft
* code = $sct#171149006 "Screening for malignant neoplasm of cervix"
* subject = Reference(Patient/lola-oripova)
* subject.display = "Lola Oripova Shakhzodovna"
* authoredOn = "2025-11-01T09:00:00+05:00"
* performer[0] = Reference(Organization/xonobod-medical-association)
