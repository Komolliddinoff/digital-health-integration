Public Health Laboratory DiagnosticReport is the examination report (protocol) of one sample in the LIS SES: it lists the sample result, with each indicator as a component, and carries the conclusion of the public health doctor who confirmed them. It builds on [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-diagnostic-report.html). The report belongs to the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html), and links the [sampling act](StructureDefinition-public-health-lab-servicerequest.html), the [sample](StructureDefinition-public-health-lab-specimen.html) and its [indicator results](StructureDefinition-public-health-lab-result-observation.html). [Public Health Laboratory](public-health-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Public Health Laboratory DiagnosticReport Must Have

Each report has the report number (`identifier`), the sampling act (`basedOn`), a `status`, the category `LAB` and a research type category from [Public health research types](ValueSet-public-health-research-type-vs.html), the report type (`code`), the sampling object (`subject`), the time the public health doctor confirmed it (`issued`), the SES laboratory (`performer`), the public health doctor (`resultsInterpreter`), the sample (`specimen`) and the sample result (`result`).

#### Each Public Health Laboratory DiagnosticReport Must Support

- the status: `final` once the public health doctor confirms; a confirmed result is not corrected in the LIS SES;
- the report type from [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html), with the LIS SES journal template name in `code.text`;
- when the sample was taken (`effectiveDateTime`);
- the conclusion of the public health doctor (`conclusion`).

### Building the JSON, step by step

The complete reference instance is the [drinking water report](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

#### The smallest report

The report number uses the fixed [public health laboratory report number](NamingSystem-sanitary-lab-report-number-system.html) system:

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
    "code": "lab-rep-132"
  } ] },
  "subject": { "display": "[object address]" },
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ],
  "result": [ { "reference": "Observation/[id]" } ]
}
```

Water, air, soil and food reports use the UZ Core [lab report types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html); the air report is `lab-rep-152`.

#### A drinking water report with a conclusion

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-132",
      "display": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
    } ],
    "text": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/example-public-health-ses-laboratory" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/example-public-health-doctor-role" } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "result": [
    { "reference": "Observation/example-public-health-lab-result-drinking-water" }
  ],
  "conclusion": "Qoldiq xlor me'yordan past, O'z DSt 950:2011 ga mos emas. Nitrat me'yorda."
}
```

Send the report, its results and the updated sampling act together in a transaction Bundle, and set the sampling act to `completed` once the public health doctor confirms the report.

#### The identifier slice {#identifier-slices}

The identifier is selected by its `system` URI, so it must match exactly:

| Slice | Identifier | `system` | Example |
|---|---|---|---|
| `reportNumber` | Report number | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report` | `247-26` |

See [Quick Start](#quick-start).
