Instance: doc-form-number
InstanceOf: NamingSystem
Description: "Official form numbers for standardized clinical documents in Uzbekistan"
Usage: #definition
* name = "UzbekistanDocumentFormNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Form numbers for standardized clinical documents (e.g., 053, 086, 094, 095, 138)"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier or CarePlan.identifier when a document corresponds to a standardized form"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/form-number"
* uniqueId[=].preferred = true

Instance: doc-template-number
InstanceOf: NamingSystem
Description: "Template numbers for clinical document templates in Uzbekistan"
Usage: #definition
* name = "UzbekistanDocumentTemplateNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Template numbers for clinical document templates (distinct from form numbers)"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier or CarePlan.identifier to identify the template used"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/template-number"
* uniqueId[=].preferred = true




//mine
Instance: organization-code
InstanceOf: NamingSystem
Description: "Retired. Identify an organization by its Soliq tax ID in the UZ Core Organization taxId slice instead."
Usage: #definition
* name = "OrganizationCode"
* status = #retired
* kind = #identifier
* date = "2026-10-28"
* responsible = "UZINFOCOM"
* description = "Retired local identifier system for organization codes. Identify an organization by its Soliq tax ID instead, in the [UZ Core Organization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) `taxId` slice (`https://dhp.uz/fhir/core/sid/org/uz/soliq`)."
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/uz/organization-code"
* uniqueId[0].preferred = true



Instance: department-code-ns
InstanceOf: NamingSystem
Usage: #definition

* name = "DepartmentCodeNamingSystem"
* status = #active
* kind = #identifier
* date = "2026-05-07"
* responsible = "UZINFOCOM"
* description = "NamingSystem for Uzbekistan department codes"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/uz/department-code"
* uniqueId[0].preferred = true


Instance: medical-record-number-system
InstanceOf: NamingSystem
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-record-number-system"
* name = "UzbekistanMedicalRecordNumberSystem"
* status = #active
* kind = #identifier
* date = "2026-12-08"
* responsible = "Uzinfocom"
* description = "This system identifies an inpatient stay. The DMED mapping uses the value of hospitalization.id. Each value must identify a single stay across the DHP, including across sending systems and organizations. Inpatient Forms 003, 027, 066, 066-1, 096 and 097 send it in Encounter.identifier, and Form 027 also in the hospitalization ServiceRequest.identifier, so documents about one stay carry the same value. The printed card number can be shared by different stays and is excluded from this system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number"
* uniqueId[=].preferred = true

Instance: medical-case-number-system
InstanceOf: NamingSystem
Description: "Identifier system for medical case (outpatient episode) numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-case-number-system"
* name = "UzbekistanMedicalCaseNumberSystem"
* status = #active
* kind = #identifier
* responsible = "Uzinfocom"
* date = "2026-11-23"
* description = "Number of a medical case: the episode of outpatient visits a medical information system (DMED `medical_case_id`) opens for a patient. Medical case numbers and hospitalization identifiers come from different number sequences, so a medical case is never identified in the medical record number system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Encounter.identifier of the outpatient visit a Form 027 extract is written from"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-case-number"
* uniqueId[=].preferred = true

Instance: screening-identifier-system
InstanceOf: NamingSystem
Description: "Identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-identifier-system"
* name = "ScreeningIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-03"
* responsible = "Uzinfocom"
* usage = "Business-identifier system for clinical and administrative records within the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System (e.g. Observation, DiagnosticReport, ServiceRequest, Condition, QuestionnaireResponse, PractitionerRole). Person identities use the pid/pro systems instead."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/doc/uz/screening"
* uniqueId[0].preferred = true

Instance: screening-patient-identifier-system
InstanceOf: NamingSystem
Description: "Patient identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-patient-identifier-system"
* name = "ScreeningPatientIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-24"
* responsible = "Uzinfocom"
* usage = "Identifier assigned to patients by the screening information system. Follows the dhp.uz patient identifier namespace (sid/pid)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/pid/uz/screening"
* uniqueId[0].preferred = true

Instance: screening-practitioner-identifier-system
InstanceOf: NamingSystem
Description: "Practitioner identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-practitioner-identifier-system"
* name = "ScreeningPractitionerIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-24"
* responsible = "Uzinfocom"
* usage = "Identifier assigned to healthcare professionals by the screening information system. Follows the dhp.uz practitioner identifier namespace (sid/pro)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/pro/uz/screening"
* uniqueId[0].preferred = true

Instance: antenatal-card-number-system
InstanceOf: NamingSystem
Description: "Identifier system for antenatal (pregnant woman individual) card numbers (Form 111) in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/antenatal-card-number-system"
* name = "UzbekistanAntenatalCardNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-18"
* description = "Registration number of the individual card of a pregnant and postpartum woman (Form 111), assigned by the women's consultation (ayollar maslahatxonasi)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier for the antenatal episode of care corresponding to Form 111"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/antenatal-card-number"
* uniqueId[=].preferred = true

Instance: medical-certificate-number-system
InstanceOf: NamingSystem
Description: "Identifier system for medical certificate (tibbiy ma'lumotnoma) numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-certificate-number-system"
* name = "UzbekistanMedicalCertificateNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-10-29"
* description = "Number printed on a medical certificate (tibbiy ma'lumotnoma, MA'LUMOTNOMA №), assigned by the issuing organization. The value starts with the form number (e.g., 044-2026-001), so certificates of different forms share this system without colliding."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier[certificateNumber] for medical certificates such as Form 044"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-certificate-number"
* uniqueId[=].preferred = true

Instance: sick-leave-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sick leave certificate numbers (листок нетрудоспособности, ЛН) in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sick-leave-number-system"
* name = "UzbekistanSickLeaveNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-07-20"
* description = "Certificate series and number of a sick leave document (Номер ЛН), assigned when the листок нетрудоспособности is issued."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in CarePlan.identifier[series] for the sick leave certificate number (e.g., 01ТШ 005591125)"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sickleave"
* uniqueId[=].preferred = true

Instance: dmed-notification
InstanceOf: NamingSystem
Description: "DMED notification identifiers for public health Form 058"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-notification"
* name = "DmedNotificationSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "DMED"
* date = "2026-12-21"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Condition.identifier and AdverseEvent.identifier to identify the DMED notification the resource comes from"
* description = "Identifiers of Form 058 public health notifications assigned by DMED. The value is 058-{id}, where {id} is the notification number in DMED. Notifications numbered by IS EMIZ use the is-emiz system instead."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification"
* uniqueId[=].preferred = true

Instance: is-emiz-notification
InstanceOf: NamingSystem
Description: "IS EMIZ notification identifiers for public health Forms 058 and 058-1"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/is-emiz-notification"
* name = "IsEmizNotificationSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "IS EMIZ"
* date = "2026-12-21"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Condition.identifier and AdverseEvent.identifier to identify the notification the resource comes from"
* description = "Identifiers of Form 058 and 058-1 public health notifications assigned by IS EMIZ. The value is 058-{id} or 058-1-{id}, where {id} is the notification number in IS EMIZ."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz"
* uniqueId[=].preferred = true

Instance: is-emiz-temporary-patient
InstanceOf: NamingSystem
Description: "IS EMIZ temporary identifiers for foreign patients"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/is-emiz-temporary-patient"
* name = "IsEmizTemporaryPatientSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "IS EMIZ"
* date = "2026-12-21"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Condition.subject.identifier and AdverseEvent.subject.identifier when the subject is not a reference to a Patient resource"
* description = "Temporary identifiers assigned by IS EMIZ to patients identified by a foreign passport, who are not looked up in the DHP. The value is TEMP-{id}, where {id} is the number in IS EMIZ."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp"
* uniqueId[=].preferred = true

Instance: narko-identifier
InstanceOf: NamingSystem
Description: "Identifier system for NARKO registration numbers in Uzbekistan"
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/narko-identifier"
* name = "UzbekistanNARKOIdentifier"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Identifier namespace used for NARKO registration identifiers in Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier when referencing NARKO registration identifiers"

* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/narco"
* uniqueId[=].preferred = true

Instance: psychiatry-identifier
InstanceOf: NamingSystem
Description: "Identifier system for Psychiatry registration numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/psychiatry-identifier"
* name = "UzbekistanPsychiatryIdentifier"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Identifier namespace used for Psychiatry registration identifiers in Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier when referencing Psychiatry registration identifiers"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/psychiatry"
* uniqueId[=].preferred = true

Instance: cancer-identifier-system
InstanceOf: NamingSystem
Description: "Identifier system for cancer registry identifiers in Uzbekistan"
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/cancer-identifier-system"
* name = "UzbekistanCancerIdentifier"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-14"
* description = "Identifier system for identifying cancer-related records and patients within the Uzbekistan cancer registry."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifiers related to cancer registry records in the Uzbekistan healthcare information system."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/cancer"
* uniqueId[=].preferred = true

Instance: hepatitis-identifier
InstanceOf: NamingSystem
Description: "Official identifier system for hepatitis-related records in Uzbekistan"
Usage: #definition

* name = "UzbekistanHepatitisIdentifier"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-27"
* description = "Identifier system used for hepatitis-related records in the Digital Health Platform of Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to identify hepatitis-related records and questionnaires in Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/hepatitis"
Instance: dmed-prescription-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Prescription Identifier System"
Description: "Business identifier assigned to an electronic prescription by DMED."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-prescription-identifier-system"
* name = "DMEDPrescriptionIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in PrescriptionMedicationRequest.identifier for the number field shown by DMED. Prescription type is exchanged separately and consumers must not infer it from an undocumented number format."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-prescription-id
* uniqueId[=].preferred = true

Instance: dmed-prescription-uuid-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Prescription UUID System"
Description: "Technical UUID assigned to a prescription by the DMED Prescription API."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-prescription-uuid-system"
* name = "DMEDPrescriptionUUIDSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used as an additional MedicationRequest.identifier for the uuid field returned by the DMED Prescription API."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-prescription-uuid
* uniqueId[=].preferred = true

Instance: dmed-medication-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Dictionary Identifier System"
Description: "Identifier assigned to a medication dictionary entry used by DMED Prescription."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-medication-identifier-system"
* name = "DMEDMedicationIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in PrescriptionMedication.identifier in addition to national pharmaceutical identifiers carried by UZCoreMedication."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-medication-id
* uniqueId[=].preferred = true

Instance: dmed-dispense-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Dispense Identifier System"
Description: "Identifier assigned to a medication dispense event received from DMED or a connected pharmacy system."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-dispense-identifier-system"
* name = "DMEDDispenseIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-dispense-id
* uniqueId[=].preferred = true

Instance: dmed-administration-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Administration Identifier System"
Description: "Identifier assigned to a medication administration event performed by healthcare personnel."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-administration-identifier-system"
* name = "DMEDAdministrationIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-administration-id
* uniqueId[=].preferred = true

Instance: dmed-treatment-item-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Stock Item Identifier System"
Description: "Identifier of a DMED ward stock item administered in a treatment course. One stock item is one batch of a medicine."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-item-identifier-system"
* name = "DMEDTreatmentItemIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* responsible = "DMED"
* description = "DMED ward stock item identifier. The value is the DMED ID of the stock item, which represents one batch of a medicine."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-item-id
* uniqueId[=].preferred = true

Instance: blood-registration-number-system
InstanceOf: NamingSystem
Description: "Identifier system for blood service registration numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/blood-registration-number-system"
* name = "UzbekistanBloodRegistrationNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-12"
* description = "Number assigned by a blood service when it registers a person as a blood donor or a recipient."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Observation.identifier[registrationNumber] of the Blood Service Registration Observation"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/blood-registration"
* uniqueId[=].preferred = true

Instance: blood-service-request-number-system
InstanceOf: NamingSystem
Description: "Identifier system for blood service request numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/blood-service-request-number-system"
* name = "UzbekistanBloodServiceRequestNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-16"
* description = "Number assigned by a blood service to an individual laboratory or blood component processing request."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in ServiceRequest.identifier[orderNumber]. The value must be unique within the issuing organization, identified in Identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/blood-service-request"
* uniqueId[=].preferred = true

Instance: ambulance-call-card-number-system
InstanceOf: NamingSystem
Description: "Identifier system for ambulance call card numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/ambulance-call-card-number-system"
* name = "UzbekistanAmbulanceCallCardNumber"
* status = #active
* kind = #identifier
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-25"
* description = "Call card number assigned to an emergency medical service (ambulance) call in the ambulance MIS. The number has three parts, as in `01.CM5742/26`: the region code before the dot, which is the region's vehicle registration code (for example `01` Tashkent, `30` Samarkand, `95` Republic of Karakalpakstan); a sequential number after the dot, which starts from `AA0000` and restarts every year; and the last two digits of the year after the slash (`26` for 2026). Because the region code and the year are part of the number, it is unique across Uzbekistan: send the whole number as `value`, exactly as the ambulance MIS issues it."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Encounter.identifier of the Ambulance Encounter"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/ambulance-call-card"
* uniqueId[=].preferred = true

Instance: sanitary-sampling-act-number-system
InstanceOf: NamingSystem
Description: "Identifier system for public health laboratory sampling act numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-sampling-act-number-system"
* name = "UzbekistanSanitarySamplingActNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Naming system for the IDs that the laboratory information system (LIS) of the sanitary-epidemiological service gives to sampling acts, such as 247. The value is the act ID as the LIS shows it, with no prefix. All SES laboratories in the country work in one LIS, which numbers sampling acts in a single sequence, so an act ID is unique nationwide. It is not the sequence number (Dalolatnoma tartib raqami) that a laboratory gives the act when it receives it."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in ServiceRequest.identifier of the Public Health Laboratory ServiceRequest. When the SES sends the same act to another laboratory (Boshqa laboratoriyaga qo'shish), the LIS keeps the act ID, so each laboratory's ServiceRequest carries the same value and they differ in performerType: a conditional create searches by identifier and performer-type."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act"
* uniqueId[=].preferred = true

// CORE-RELEASE #227: remove once UZ Core releases uzb-sanitary-sample-number
Instance: sanitary-sample-number-system
InstanceOf: NamingSystem
Description: "Identifier system for public health laboratory sample numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-sample-number-system"
* name = "UzbekistanSanitarySampleNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Naming system for the sample numbers that the LIS SES gives to the samples listed in a sampling act. The number is the value of the sample's QR code: the act ID, a hyphen and the sample's sequence number within the act, so 247-1 is the first sample of act 247. Because act IDs are unique nationwide, so are sample numbers. UZ Core defines the same system as uzb-sanitary-sample-number for Substance.identifier; this NamingSystem is removed once this guide depends on a UZ Core release that has it."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Specimen.identifier of the Public Health Laboratory Specimen"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample"
* uniqueId[=].preferred = true

Instance: sanitary-lab-accession-number-system
InstanceOf: NamingSystem
Description: "Identifier system for public health laboratory accession numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-accession-number-system"
* name = "UzbekistanSanitaryLabAccessionNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Naming system for the registration numbers (Dalolatnoma tartib raqami) that a laboratory of an SES gives to a sampling act when its registrar receives it, such as 26. Each laboratory numbers the acts in its own registration journal (Ro'yxatga olish jurnali), so a number is unique only within that laboratory. The system is therefore scoped by the laboratory: the base URI, the tax ID (soliq) of the SES and the laboratory department code from the Public health laboratory departments value set, as https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Specimen.accessionIdentifier of the Public Health Laboratory Specimen, with the SES in accessionIdentifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession"
* uniqueId[=].preferred = true
* uniqueId[=].comment = "This is the base URI. In practice, append the tax ID of the SES and the laboratory department code: https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/{soliq-id}/{department-code}"

Instance: sanitary-lab-result-number-system
InstanceOf: NamingSystem
Description: "Identifier system for public health laboratory result numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-result-number-system"
* name = "UzbekistanSanitaryLabResultNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Naming system for the result IDs that the LIS SES gives to the result of one sample, which covers all indicators measured in that sample. The value is the act ID, the laboratory registration number of the act and the sample's sequence number, joined by hyphens, so 247-26-01 is the result of the first sample of act 247 that the laboratory registered as 26. The act ID is unique nationwide."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Observation.identifier of the Public Health Laboratory Result Observation: one Observation per sample, with each indicator as a component."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result"
* uniqueId[=].preferred = true

Instance: sanitary-lab-report-number-system
InstanceOf: NamingSystem
Description: "Identifier system for public health laboratory report numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-report-number-system"
* name = "UzbekistanSanitaryLabReportNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Naming system for the report (bayonnoma) numbers that the LIS SES gives when the public health doctor confirms the examination of a sampling act in one laboratory. The value is the act ID and the laboratory registration number of the act, joined by a hyphen, as 247-26. The act ID is unique nationwide."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in DiagnosticReport.identifier of the Public Health Laboratory DiagnosticReport: one report per sampling act and laboratory."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report"
* uniqueId[=].preferred = true

Instance: dmed-treatment-course-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Identifier System"
Description: "Identifier of a DMED treatment course. A medication administration carries it whether or not DHP has the course CarePlan."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-course-identifier-system"
* name = "DMEDTreatmentCourseIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-course-id
* uniqueId[=].preferred = true

Instance: dmed-treatment-course-order-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Order Identifier System"
Description: "Identifier of a medication order within a DMED treatment course. Each administration of that order carries it."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-course-order-identifier-system"
* name = "DMEDTreatmentCourseOrderIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-course-order-id
* uniqueId[=].preferred = true

Instance: jihozmed-inventory-number-system
InstanceOf: NamingSystem
Description: "Identifier system for device inventory numbers assigned by the JihozMed system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/jihozmed-inventory-number-system"
* name = "UzbekistanJihozMedInventoryNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-20"
* description = "Inventory number that the JihozMed medical equipment accounting system assigns to each device card."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Device.identifier[jihozmed] of the Medical Equipment Device profile"
* uniqueId[0].type = #uri
* uniqueId[=].value = $jihozmed-inventory-number
* uniqueId[=].preferred = true

Instance: jihozmed-card-uuid-system
InstanceOf: NamingSystem
Description: "Identifier system for device card UUIDs assigned by the JihozMed system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/jihozmed-card-uuid-system"
* name = "UzbekistanJihozMedCardUUID"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-18"
* description = "UUID that the JihozMed medical equipment accounting system assigns to each device card. It does not change when the inventory number changes."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Device.identifier[jihozmedUuid] of the Medical Equipment Device profile"
* uniqueId[0].type = #uri
* uniqueId[=].value = $jihozmed-card-uuid
* uniqueId[=].preferred = true

Instance: uzasbo-inventory-number-system
InstanceOf: NamingSystem
Description: "Identifier system for device inventory numbers registered in the UzASBO accounting system"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/uzasbo-inventory-number-system"
* name = "UzbekistanUzASBOInventoryNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-20"
* description = "Inventory number under which a device is registered in the UzASBO accounting system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Device.identifier[uzasbo] of the Medical Equipment Device profile"
* uniqueId[0].type = #uri
* uniqueId[=].value = $uzasbo-inventory-number
* uniqueId[=].preferred = true
