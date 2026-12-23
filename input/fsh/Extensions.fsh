// ===================== Device (JihozMed integration) =====================

// CORE-RELEASE #228
Extension: DeviceCountryOfOrigin
Id: device-country-of-origin
Title: "Device Country of Origin"
Description: "Country where the device was manufactured. The country of the manufacturer company goes in the UZ Core Device property manufacturerCountry and can differ from it."
Context: Device
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept from $iso-3166-2-vs (required)

Extension: DeviceInstallationDate
Id: device-installation-date
Title: "Device Installation Date"
Description: "Date the device was installed and put into operation at the facility."
Context: Device
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only dateTime

Extension: DeviceWarrantyDate
Id: device-warranty-date
Title: "Device Warranty Date"
Description: "Date the device warranty ends."
Context: Device
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only dateTime

Extension: DevicePrice
Id: device-price
Title: "Device Price"
Description: "Purchase price of the device in Uzbek soum. Zero is allowed."
Context: Device
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only Money
* valueMoney.value 1..1
* valueMoney.currency 1..1
* valueMoney.currency = #UZS

// Shared by the DMED warehouse (InventoryItem, SupplyRequest) and JihozMed (Device) integrations.
Extension: FundingSourceExtension
Id: funding-source
Title: "Funding Source Extension"
Description: "Financial source category for inventory stocks, supply requisitions and devices."
Context: InventoryItem, SupplyRequest, Device
* ^status = #draft
* ^experimental = true
* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from AcquisitionFundingSourceVS (required)

// ===================== DMED warehouse =====================

Extension: SupplyDeliveryReturnReason
Id: return-reason
Title: "Supply Delivery Return Reason"
Description: "Reason a supplied item is returned, coded from the DMED return reasons. For the reason `other`, a short explanation, when DMED has one, goes in `text`."
Context: SupplyDelivery.suppliedItem
* ^status = #draft
* ^experimental = true
* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from DMEDSupplyDeliveryReturnReasonVS (required)

Extension: AdmissionOrigin
Id: admission-origin
Title: "Admission Origin"
Description: "Extension to represent the origin from which the patient came before admission."
Context: Encounter.admission.origin
* ^experimental = true
* value[x] only CodeableConcept
* valueCodeableConcept from EncounterAdmissionOriginVS (required)


// screening
Extension: BreastQuadrantExtension
Id: breast-quadrant
Title: "Breast Quadrant Extension"
Description: "Breast quadrant used to localize findings."
* ^status = #active
* ^experimental = true
* ^url = "https://dhp.uz/fhir/integrations/StructureDefinition/breast-quadrant"
* ^context.type = #element
* ^context.expression = "Observation.bodySite"
* value[x] only CodeableConcept
* valueCodeableConcept from ScreeningBreastQuadrantVS (required)

// sick leave
Extension: WorkflowStatus
Id: care-for-workflow-status
Title: "Sick Leave Workflow Status"
Description: "Extended lifecycle status of Sick Leave"

* ^status = #draft

* ^experimental = true

* ^context.type = #element

* ^context.expression = "CarePlan"

* value[x] 1..1 MS

* value[x] only code

* valueCode from CarePlanStatusVS (required)

Extension: StatusHistory
Id: care-for-status-history
Title: "Sick Leave Status History"
Description: "History of workflow statuses with active period"

* ^status = #draft

* ^experimental = true

* ^context.type = #element

* ^context.expression = "CarePlan"

* extension contains
  status 1..1 MS and
  period 1..1 MS

* extension[status].value[x] only code

* extension[status].valueCode from CarePlanStatusVS (required)

* extension[period].value[x] only Period

Extension: DiagnosisUse
Id: care-for-diagnosis-use
Title: "Diagnosis Use Type"
Description: "Type of diagnosis usage for sick leave"

* ^status = #draft

* ^experimental = true

* ^context.type = #element

* ^context.expression = "CarePlan"

* value[x] 0..1

* value[x] only CodeableConcept

* valueCodeableConcept from https://terminology.dhp.uz/fhir/core/ValueSet/diagnosis-type-vs (required)

Extension: RelatedPersonLink
Id: care-for-related-person
Title: "Related Person for Sick Leave"
Description: "Reference to related person when sick leave reason is family care"

* ^status = #draft

* ^experimental = true

* ^context.type = #element

* ^context.expression = "CarePlan"

* value[x] 0..1

* value[x] only Reference(RelatedPerson)

Extension: RelatedPersonBirthdate
Id: relatedperson-birthdate
Title: "Birthdate of Related Person"
Description: "Date of birth of the related person"

* ^status = #draft

* ^experimental = true

* ^context.type = #element

* ^context.expression = "RelatedPerson"

* value[x] 1..1 MS

* value[x] only date


Extension: CancerICCC3Group
Id: cancer-iccc-3-group
Title: "Cancer ICCC-3 Group"
Description: "ICCC-3 group for the primary cancer"

* ^status = #draft
* ^experimental = true
* ^context.type = #element
* ^context.expression = "Condition"

* value[x] 0..1
* value[x] only CodeableConcept
* valueCodeableConcept from $iccc-3-vs (required)


Extension: CancerDetectionCondition
Id: cancer-detection-condition
Title: "Cancer Detection Condition"
Description: "Circumstances under which the primary cancer was detected."

* ^status = #draft
* ^experimental = true
* ^context.type = #element
* ^context.expression = "Condition"

* value[x] 0..1
* value[x] only CodeableConcept
* valueCodeableConcept from CancerDetectionConditionVS (required)

Extension: CancerLateralityQualifier
Id: cancer-laterality-qualifier
Title: "Cancer Laterality Qualifier"
Description: "Laterality of the anatomical site affected by the primary cancer."

* ^status = #draft
* ^experimental = true
* ^context.type = #element
* ^context.expression = "Condition.bodySite"

* value[x] 0..1
* value[x] only CodeableConcept
* valueCodeableConcept from CancerLateralityQualifierVS (required)

Extension: OrdersFundingResolution
Id: orders-funding-resolution
Title: "Orders funding resolution"
Description: "Legal resolution under which an Orders service is funded, additional to the UZ Core payment type."
Context: ServiceRequest
* ^status = #draft
* ^experimental = true
* extension 0..0
* value[x] only CodeableConcept
* value[x] 1..1
* valueCodeableConcept from OrdersFundingResolutionVS (required)

// dispensary registration (Д-учёт)
Extension: DispensaryDiseaseEpisodicity
Id: dispensary-disease-episodicity
Title: "Dispensary Disease Episodicity"
Description: "Whether the disease for which a patient is placed under dispensary observation was detected for the first time in the patient's life or for the first time in the current year."
Context: Condition
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept from DispensaryDiseaseEpisodicityVS (required)

// eligibility: revision of the source data parts a resource is built from
Extension: EligibilityPartRevision
Id: eligibility-part-revision
Title: "Eligibility Part Revision"
Description: "Internal synchronization mark written by the DHP preferential hospitalization (eligibility) service. Other systems should not set it and can ignore it. The service builds DHP resources from source data that arrives in separate parts, and marks each resource with the revision of every part it was built from, one repetition per part, as `{part}:{hash}`. `{part}` is `order` (the state-funded referral), `form066` (the discharge card), `surgeries` or `treatment-courses`, and `{hash}` is the hash of that part as received. Before the Form 066 document is assembled, these marks are compared with the latest part revisions, so the document is built only from up-to-date resources."
Context: DomainResource
* ^status = #draft
* ^experimental = true
* value[x] 1..1
* value[x] only string
* value[x] ^short = "{part}:{hash}, where part is order, form066, surgeries or treatment-courses"
