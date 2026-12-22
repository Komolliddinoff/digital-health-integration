This page describes how the laboratory information system of the sanitary-epidemiological service (LIS SES) sends public health laboratory testing to DHP: the samples of water, air, soil and food that SES staff take at a sampling object, the indicators measured in each sample, and the report that the public health doctor confirms.

### Overview {#overview}

Public health laboratory testing is about a place, not a person. Every resource names the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html) such as a consumer tap of the water supply network, as its `subject`; there is no Patient. The organization responsible for the object is the Location's `managingOrganization`. The LIS SES sends only the object address, in `subject.display`; the PHR manager then finds or creates the Location and its organization and adds the reference to the result and the sample. This guide adds four profiles, one for each step. The paper forms behind these steps are described in [11.0 Sanitary-Epidemiology](forms-volume-11-sanitary-epidemiology.html).

| Step | Resource | Profile |
| :--- | :--- | :--- |
| [Draw up the sampling act](#sampling-act) | ServiceRequest | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) |
| [Take and receive the samples](#samples) | Specimen | [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |
| [Record the sample result](#results) | Observation | [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) |
| [Confirm the report](#report) | DiagnosticReport | [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) |
| [Reject a sample](#rejection) | ServiceRequest, Specimen | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |

The people involved are [UZ Core PractitionerRoles](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html): the public health doctor assistant who takes the samples, the laboratory technician who measures the indicators, and the public health doctor who confirms the results. The SES laboratory is a [UZ Core Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>sampling act"]
    SP["Specimen<br/>sample"]
    OBS["Observation<br/>sample result,<br/>indicators in component"]
    DR["DiagnosticReport<br/>report"]
    LOC["Location<br/>sampling object"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Drawing up the sampling act {#sampling-act}

The SES employee who takes the samples draws up a sampling act, a [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) addressed to the SES laboratory. It is `active` while the samples are in the laboratory and becomes `completed` once the public health doctor confirms the report.

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Act number | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, value `247` | `identifier` |
| Laboratory procedure | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Inspection type | [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) | `public-health-inspection-type-cs#sanins-0001-00001` (water testing) | `category[inspectionType]` |
| Act template | [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) | `lab-report-types-cs#lab-rep-116` (water sampling act) | `code` |
| Laboratory department | [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) | `public-health-lab-department-cs#sanlab-0001-00001` (sanitary and hygiene laboratory) | `performerType` |
| Payment type | UZ Core payment type | `payment-type-cs#paytype-0001-0001` (free) | `extension[paymentType]` |
| Sampling object | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| When the samples were taken | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Who took them | - | public health doctor assistant | `requester` |
| Laboratory and technician | - | SES laboratory, then the technician assigned on receipt | `performer` |
| Reason and basis | text | "Ichimlik suvi sifatini rejali monitoring qilish" | `reason`, `supportingInfo` |

Example: [drinking water sampling act](ServiceRequest-example-public-health-lab-servicerequest.html).

### Taking and receiving the samples {#samples}

Each sample is a [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) listed in the act's `specimen` and pointing back to it in `request`. When the laboratory receives the sample, it adds its registration number and the time of receipt.

<!-- CORE-RELEASE #227 -->

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Sample number (QR code) | [NamingSystem](NamingSystem-sanitary-sample-number-system.html) | `247-1` | `identifier` |
| Status | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `available` | `status` |
| Sample name | [Substance names](ValueSet-substance-names-vs.html) | `substance-names-cs#sbnam-0031-00001` (Water supply network (consumer tap)) | `type`, with the LIS SES name in `type.text` |
| Sampling object | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Sampling act | - | reference to the [sampling act](#sampling-act) | `request` |
| Who took the sample | - | public health doctor assistant | `collection.collector` |
| When it was taken | - | `2026-12-01T09:30:00+05:00` | `collection.collectedDateTime` |
| Quantity | - | `1 L` | `collection.quantity` |
| Laboratory registration number | [NamingSystem](NamingSystem-sanitary-lab-accession-number-system.html), one system per laboratory | system `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001`, value `26` | `accessionIdentifier`, with the laboratory in `accessionIdentifier.assigner` |
| When the laboratory received it | - | `2026-12-01T11:10:00+05:00` | `receivedTime` |
| Delivery and storage conditions | text | "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." | `note` |

The sample name is a SNOMED CT substance where one fits, otherwise a national [Substance name](CodeSystem-substance-names-cs.html) code.

Example: [drinking water sample](Specimen-example-public-health-lab-specimen.html).

### Recording the sample result {#results}

The result of one sample is a [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), and each indicator measured in the sample is one of its `component`s.

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Result ID | [NamingSystem](NamingSystem-sanitary-lab-result-number-system.html) | `247-26-01` | `identifier` |
| Status | [ObservationStatusVS](https://dhp.uz/fhir/core/ValueSet-observation-status-vs.html) | `final` | `status` |
| Laboratory category | [ObservationCategoryVS](https://dhp.uz/fhir/core/ValueSet-observation-category-vs.html) | `observation-category#laboratory` (fixed) | `category[dhpCategory]` |
| Research type | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Examination | - | "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" | `code.text` |
| Sampling object | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Sampling act and sample | - | references to the [sampling act](#sampling-act) and the [sample](#samples) | `basedOn`, `specimen` |
| When the sample was taken | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| When the result was confirmed | - | `2026-12-02T16:00:00+05:00` | `issued` |
| Laboratory and technician | - | SES laboratory and laboratory technician | `performer` |
| Indicator | [Public health laboratory indicators](ValueSet-public-health-lab-indicator-vs.html) | `public-health-lab-indicator-cs#sanind-0001-00413` (Residual chlorine) | `component.code`, with the LIS SES name in `component.code.text` |
| Indicator result | - | `0.2 mg/L` | `component.valueQuantity`, or `component.valueString` for organoleptic results such as smell or colour |
| Compliance with the norm | [ObservationInterpretationVS](https://dhp.uz/fhir/core/ValueSet-observation-interpretation-vs.html) | `L` (Low) | `component.interpretation` |
| Missing or invalid result | [DataAbsentReasonVS](https://dhp.uz/fhir/core/ValueSet-data-absent-reason-vs.html) | `not-performed` | `component.dataAbsentReason` |
| Norm | - | `0.3` to `0.5 mg/L` | `component.referenceRange.low`, `component.referenceRange.high` |
| Standard | text | "GOST 18190-72" | `component.referenceRange.text` |

The [Public health laboratory indicator](CodeSystem-public-health-lab-indicator-cs.html) code system holds the 3,005 LIS SES indicators in Uzbek, Russian and English. The [indicator ConceptMap](ConceptMap-public-health-lab-indicator-to-standard.html) gives the SNOMED CT substance or organism for 326 indicators and the LOINC test for 76; where LOINC has the test for the sample type, send it as a second coding next to the local code, such as nitrate in water `9480-5`. The LIS SES compliance status is converted to `component.interpretation` with the [compliance status ConceptMap](ConceptMap-public-health-lab-compliance-status-to-interpretation.html). The standard from the LIS SES norm ("Standartlar") goes in `component.referenceRange.text`, since a component has no `method` in FHIR R5.

Example: [drinking water result](Observation-example-public-health-lab-result-drinking-water.html) with residual chlorine below the norm and nitrates within it.

### Confirming the report {#report}

The report of one sample is a [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) that lists the sample result and carries the public health doctor's conclusion.

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Report number | [NamingSystem](NamingSystem-sanitary-lab-report-number-system.html) | `247-26` | `identifier` |
| Status | [DiagnosticReportStatusVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-status-vs.html) | `final` | `status` |
| Laboratory category | [DiagnosticReportServiceCategoryVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-service-category-vs.html) | `LAB` (fixed) | `category[dhpCategory]` |
| Research type | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Report type | [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) | `lab-report-types-cs#lab-rep-132` (Numerical Protocol for Drinking Water Testing) | `code`, with the journal template name in `code.text` |
| Sampling object | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Sampling act, sample and result | - | references to the [sampling act](#sampling-act), the [sample](#samples) and the [result](#results) | `basedOn`, `specimen`, `result` |
| When the sample was taken | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| When the doctor confirmed the report | - | `2026-12-02T17:30:00+05:00` | `issued` |
| Laboratory | - | SES laboratory | `performer` |
| Public health doctor | - | public health doctor for communal hygiene | `resultsInterpreter` |
| Conclusion | text | "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida." | `conclusion` |

Report types for water, air, soil and food come from UZ Core. Send the report, its results and the sampling act set to `completed` together in a transaction Bundle. A report the public health doctor has confirmed is not corrected in the LIS SES.

Example: [drinking water report](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

### Rejecting a sample {#rejection}

When the laboratory rejects the samples on receipt, the sampling act and each sample change status, and no results or report are sent.

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Act status | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `revoked` | `ServiceRequest.status` |
| Rejection reason | text | "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." | `ServiceRequest.note` |
| Sample status | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `unavailable` | `Specimen.status` |
| Sample note | text | "Steril bo'lmagan idish." | `Specimen.note` |

When the head of department or the public health doctor rejects a result, it goes back to the laboratory technician inside the LIS SES and nothing changes in DHP.

Examples: [rejected sampling act](ServiceRequest-example-public-health-lab-servicerequest-revoked.html), [rejected sample](Specimen-example-public-health-lab-specimen-rejected.html).

### Identifiers {#identifiers}

<!-- CORE-RELEASE #227 -->

| Number | NamingSystem | Stored in |
| :--- | :--- | :--- |
| Sampling act number | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Sample number (QR code) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Laboratory registration number | [public-health-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| Result ID | [public-health-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Report number | [public-health-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
