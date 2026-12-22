Instance: example-public-health-ses-laboratory
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - SES Laboratory"
Description: "Synthetic sanitary-epidemiological service laboratory that examines the samples."
Usage: #example
* language = #uz
* identifier[taxId].type = $identifier-type#TAX "Tax ID number"
* identifier[taxId].system = $organization-tax-id-system-dhp
* identifier[taxId].value = "200935935"
* active = true
* name = "Toshkent shahar sanitariya-epidemiologik osoyishtalik va jamoat salomatligi boshqarmasi laboratoriyasi"

Instance: example-public-health-water-utility
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - Water Utility"
Description: "Synthetic water supply company that manages the sampling object."
Usage: #example
* language = #uz
* active = true
* name = "Toshkent shahar suv ta'minoti korxonasi"

Instance: example-public-health-sampling-point
InstanceOf: UZCoreLocation
Title: "Example UZ Core Location - Sampling Point"
Description: "Consumer tap of the drinking water supply network where the SES takes water samples. The PHR manager creates this Location from the object address sent by the LIS SES and links the results and samples to it."
Usage: #example
* language = #uz
* status = #active
* mode = #instance
* name = "Chilonzor tumani 9-mavze, 12-uy, iste'molchi krani"
* address.text = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* managingOrganization = Reference(Organization/example-public-health-water-utility)

Instance: example-public-health-sampler
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Public Health Doctor Assistant"
Description: "Synthetic SES employee who takes the samples."
Usage: #example
* language = #uz
* active = true
* name.text = "Rustamov Jasur Akmalovich"
* name.family = "Rustamov"
* name.given = "Jasur"

Instance: example-public-health-lab-technician
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Laboratory Technician"
Description: "Synthetic laboratory technician who measures the indicators."
Usage: #example
* language = #uz
* active = true
* name.text = "Yusupova Dilnoza Botirovna"
* name.family = "Yusupova"
* name.given = "Dilnoza"

Instance: example-public-health-doctor
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Public Health Doctor"
Description: "Synthetic public health doctor who confirms the results."
Usage: #example
* language = #uz
* active = true
* name.text = "Qodirov Anvar Shavkatovich"
* name.family = "Qodirov"
* name.given = "Anvar"

Instance: example-public-health-sampler-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Public Health Doctor Assistant"
Description: "Public health doctor assistant at the SES who takes the samples."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-public-health-sampler)
* organization = Reference(Organization/example-public-health-ses-laboratory)
* code = $position-and-profession-cs#3212.6 "Sanitariya vrachi yordamchisi"

Instance: example-public-health-lab-technician-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Laboratory Technician"
Description: "Laboratory technician of the SES laboratory."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-public-health-lab-technician)
* organization = Reference(Organization/example-public-health-ses-laboratory)
* code = $position-and-profession-cs#2212.56 "Shifokor sanitariya laboranti / toksikologik / rentgenologik / parazitologik va boshqa laboratoriyalar"

Instance: example-public-health-doctor-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Public Health Doctor"
Description: "Public health doctor for communal hygiene who confirms the results."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-public-health-doctor)
* organization = Reference(Organization/example-public-health-ses-laboratory)
* code = $position-and-profession-cs#2212.162 "Kommunal gigiena bo'yicha sanitariya vrachi"

// ---------------- Sampling act

Instance: example-public-health-lab-servicerequest
InstanceOf: PublicHealthLabServiceRequest
Title: "Example Public Health Laboratory ServiceRequest - Drinking Water"
Description: "Sampling act for a drinking water sample taken at a consumer tap during scheduled monitoring, completed once the public health doctor confirmed the results."
Usage: #example
* language = #uz
* identifier[actNumber].system = $sanitary-sampling-act-number
* identifier[actNumber].value = "247"
* status = #completed
* intent = #order
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category[inspectionType] = PublicHealthInspectionTypeCS#sanins-0001-00001 "Suvni tekshirish"
* extension[paymentType].valueCodeableConcept = https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs#paytype-0001-0001 "Bepul"
* priority = #routine
* code.concept = $lab-report-types-cs#lab-rep-116 "Suv namunasini olish dalolatnomasi"
* code.concept.text = "Suvdan namuna olish dalolatnomasi"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* occurrenceDateTime = "2026-12-01T09:30:00+05:00"
* authoredOn = "2026-12-01T09:45:00+05:00"
* requester = Reference(PractitionerRole/example-public-health-sampler-role)
* performerType = PublicHealthLabDepartmentCS#sanlab-0001-00001 "Sanitariya-gigiyena laboratoriyasi"
* performer[0] = Reference(Organization/example-public-health-ses-laboratory)
* performer[+] = Reference(PractitionerRole/example-public-health-lab-technician-role)
* reason.concept.text = "Ichimlik suvi sifatini rejali monitoring qilish"
* supportingInfo.concept.text = "2026-yil uchun laboratoriya nazorati ish rejasi"
* specimen = Reference(Specimen/example-public-health-lab-specimen)
* note.text = "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi."

// ---------------- Sample

Instance: example-public-health-lab-specimen
InstanceOf: PublicHealthLabSpecimen
Title: "Example Public Health Laboratory Specimen - Drinking Water"
Description: "Drinking water sample taken at a consumer tap and received by the laboratory."
Usage: #example
* language = #uz
* identifier[sampleNumber].system = $sanitary-sample-number
* identifier[sampleNumber].value = "247-1"
* accessionIdentifier.system = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001"
* accessionIdentifier.value = "26"
* accessionIdentifier.assigner = Reference(Organization/example-public-health-ses-laboratory)
* status = #available
* type = SubstanceNamesCS#sbnam-0031-00001 "Suv ta'minoti tarmog'i (iste'molchi krani)"
* type.text = "Suv ta'minoti tarmog'i (iste'molchi krani)"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* receivedTime = "2026-12-01T11:10:00+05:00"
* request = Reference(ServiceRequest/example-public-health-lab-servicerequest)
* collection.collector = Reference(PractitionerRole/example-public-health-sampler-role)
* collection.collectedDateTime = "2026-12-01T09:30:00+05:00"
* collection.quantity = 1 'L' "litre"
* note.text = "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi."

// ---------------- Examined substance
// comment will be deleted after Substance is implemented in the FHIR core
// Instance: example-public-health-substance-drinking-water
// InstanceOf: UZCoreSubstance
// Title: "Example UZ Core Substance - Drinking Water"
// Description: "Drinking water from the consumer tap examined in sample 247-1."
// Usage: #example
// * language = #uz
// * identifier[sanitarySample].system = $sanitary-sample-number
// * identifier[sanitarySample].value = "247-1"
// * instance = true
// * status = #active
// * category[substanceCategory] = http://terminology.hl7.org/CodeSystem/substance-category#food "Dietary Substance"
// * code.concept = $sct#11713004 "Water"
// * code.concept.text = "Ichimlik suvi"

// ---------------- Sample result

Instance: example-public-health-lab-result-drinking-water
InstanceOf: PublicHealthLabResultObservation
Title: "Example Public Health Laboratory Result Observation - Drinking Water"
Description: "Drinking water sample result with two indicators: residual chlorine below the normative range (complianceStatus BELOW, sent as interpretation L) and nitrates within the norm (COMPLIANT, sent as N)."
Usage: #example
* language = #uz
* identifier[resultNumber].system = $sanitary-lab-result-number
* identifier[resultNumber].value = "247-26-01"
* status = #final
* category[dhpCategory] = $observation-category#laboratory
* category[researchType] = $sct#11713004 "Water"
* code.text = "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* basedOn = Reference(ServiceRequest/example-public-health-lab-servicerequest)
* specimen = Reference(Specimen/example-public-health-lab-specimen)
// * focus = Reference(Substance/example-public-health-substance-drinking-water)
* effectiveDateTime = "2026-12-01T09:30:00+05:00"
* issued = "2026-12-02T16:00:00+05:00"
* performer[0] = Reference(Organization/example-public-health-ses-laboratory)
* performer[+] = Reference(PractitionerRole/example-public-health-lab-technician-role)
* component[0].code = PublicHealthLabIndicatorCS#sanind-0001-00413 "Qoldiq xlor"
* component[=].code.text = "Qoldiq xlor"
* component[=].valueQuantity = 0.2 'mg/L' "mg/l"
* component[=].interpretation = $v3-ObservationInterpretation#L "Past"
* component[=].referenceRange.low = 0.3 'mg/L' "mg/l"
* component[=].referenceRange.high = 0.5 'mg/L' "mg/l"
* component[=].referenceRange.text = "GOST 18190-72"
* component[+].code = PublicHealthLabIndicatorCS#sanind-0001-00001 "Nitrat"
* component[=].code.coding[+] = $loinc#9480-5 "Nitrate [Mass/volume] in Water"
* component[=].code.text = "Nitrat"
* component[=].valueQuantity = 12.4 'mg/L' "mg/l"
* component[=].interpretation = $v3-ObservationInterpretation#N "Normal"
* component[=].referenceRange.high = 45 'mg/L' "mg/l"
* component[=].referenceRange.text = "GOST 33045-2014"

// ---------------- Report

Instance: example-public-health-lab-diagnosticreport
InstanceOf: PublicHealthLabDiagnosticReport
Title: "Example Public Health Laboratory DiagnosticReport - Drinking Water"
Description: "Numerical drinking water examination report confirmed by the public health doctor."
Usage: #example
* language = #uz
* identifier[reportNumber].system = $sanitary-lab-report-number
* identifier[reportNumber].value = "247-26"
* basedOn = Reference(ServiceRequest/example-public-health-lab-servicerequest)
* status = #final
* category[dhpCategory] = $diagnostic-report-service-category#LAB
* category[researchType] = $sct#11713004 "Water"
* code = $lab-report-types-cs#lab-rep-132 "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
* code.text = "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* effectiveDateTime = "2026-12-01T09:30:00+05:00"
* issued = "2026-12-02T17:30:00+05:00"
* performer = Reference(Organization/example-public-health-ses-laboratory)
* resultsInterpreter = Reference(PractitionerRole/example-public-health-doctor-role)
* specimen = Reference(Specimen/example-public-health-lab-specimen)
* result = Reference(Observation/example-public-health-lab-result-drinking-water)
* conclusion = "Qoldiq xlor me'yordan past, O'z DSt 950:2011 ga mos emas. Nitrat me'yorda."

// ---------------- Rejected sampling act

Instance: example-public-health-lab-servicerequest-revoked
InstanceOf: PublicHealthLabServiceRequest
Title: "Example Public Health Laboratory ServiceRequest - Rejected Sample"
Description: "Sampling act rejected by the laboratory because the sample arrived in a non-sterile container; the rejection reason is in note."
Usage: #example
* language = #uz
* identifier[actNumber].system = $sanitary-sampling-act-number
* identifier[actNumber].value = "251"
* status = #revoked
* intent = #order
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category[inspectionType] = PublicHealthInspectionTypeCS#sanins-0001-00001 "Suvni tekshirish"
* extension[paymentType].valueCodeableConcept = https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs#paytype-0001-0001 "Bepul"
* priority = #routine
* code.concept = $lab-report-types-cs#lab-rep-116 "Suv namunasini olish dalolatnomasi"
* code.concept.text = "Suvdan namuna olish dalolatnomasi"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* occurrenceDateTime = "2026-12-01T10:15:00+05:00"
* authoredOn = "2026-12-01T10:20:00+05:00"
* requester = Reference(PractitionerRole/example-public-health-sampler-role)
* performerType = $lab-categories-cs#lab-category-08 "Bakteriologiya"
* performer = Reference(Organization/example-public-health-ses-laboratory)
* reason.concept.text = "Ichimlik suvi sifatini rejali monitoring qilish"
* specimen = Reference(Specimen/example-public-health-lab-specimen-rejected)
* note.text = "Rad etildi: namuna steril bo'lmagan idishda yetkazildi."

Instance: example-public-health-lab-specimen-rejected
InstanceOf: PublicHealthLabSpecimen
Title: "Example Public Health Laboratory Specimen - Rejected"
Description: "Drinking water sample for bacteriological examination that the laboratory rejected."
Usage: #example
* language = #uz
* identifier[sampleNumber].system = $sanitary-sample-number
* identifier[sampleNumber].value = "251-1"
* status = #unavailable
* type = SubstanceNamesCS#sbnam-0031-00001 "Suv ta'minoti tarmog'i (iste'molchi krani)"
* type.text = "Suv ta'minoti tarmog'i (iste'molchi krani)"
* subject.display = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* request = Reference(ServiceRequest/example-public-health-lab-servicerequest-revoked)
* collection.collector = Reference(PractitionerRole/example-public-health-sampler-role)
* collection.collectedDateTime = "2026-12-01T10:15:00+05:00"
* note.text = "Steril bo'lmagan idish."
