Public Health Laboratory Result Observation is the result of the examination of one sample of water, air, soil or food in a public health laboratory of the LIS SES. Each indicator measured in the sample, such as residual chlorine or nitrates in drinking water, is a `component` of this Observation. It builds on [UZ Core Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html). The result belongs to the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html), points to the [sampling act](StructureDefinition-public-health-lab-servicerequest.html) and the [sample](StructureDefinition-public-health-lab-specimen.html), and is listed in the [report](StructureDefinition-public-health-lab-diagnosticreport.html) of that sample. [Public Health Laboratory](public-health-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Public Health Laboratory Result Observation Must Have

Each result has the LIS SES result ID (`identifier`), a `status`, the category `laboratory` and a research type category from [Public health research types](ValueSet-public-health-research-type-vs.html) (food, air, soil or water), the examination (`code`), the sampling object (`subject`), the sampling act (`basedOn`), the sample (`specimen`), the time the public health doctor confirmed it (`issued`), the laboratory (`performer`) and at least one indicator (`component`).

#### Each Public Health Laboratory Result Observation Must Support

- the status: `final` once the public health doctor confirms; a confirmed result is not corrected in the LIS SES;
- the name of the examination in `code.text`: the LIS SES has no separate field for it and builds it from the inspection type and the sample name, such as "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)";
- when the sample was taken (`effectiveDateTime`) and the laboratory technician, as a second `performer`;
- for each indicator, in `component`:
  - the indicator from the [Public health laboratory indicator](ValueSet-public-health-lab-indicator-vs.html) value set, with its LIS SES name in `code.text`;
  - the result: a Quantity, or a string for organoleptic results (`value[x]`), or `dataAbsentReason` `not-performed` when the result is missing or invalid;
  - compliance with the norm (`interpretation`);
  - the norm: `referenceRange.low` and `referenceRange.high`, and the standard from the LIS SES norm ("Standartlar") in `referenceRange.text`.

The LIS SES does not send `value[x]` of the Observation itself: the PHR manager adds the alert level of the result later. An Observation component has no `method` in FHIR R5, so the standard goes in `referenceRange.text`.

### Compliance with the norm

Map the LIS SES `complianceStatus` of each indicator to `component.interpretation` with the [compliance status ConceptMap](ConceptMap-public-health-lab-compliance-status-to-interpretation.html):

| LIS SES `complianceStatus` | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, only for a qualitative outcome the test could not classify |
| `UNKNOWN`, `NOT_APPLICABLE` or empty | no interpretation |

### Building the JSON, step by step

The complete reference instance is the [drinking water result](Observation-example-public-health-lab-result-drinking-water.html).

#### The smallest result

The result ID uses the fixed [public health laboratory result number](NamingSystem-sanitary-lab-result-number-system.html) system. One indicator is enough:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "[object address]" },
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "specimen": { "reference": "Specimen/[id]" },
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "component": [ {
    "code": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
      "code": "sanind-0001-00001"
    } ] },
    "valueQuantity": {
      "value": 12.4, "unit": "mg/l",
      "system": "http://unitsofmeasure.org",
      "code": "mg/L"
    }
  } ]
}
```

#### A result with two indicators

Add the technician and, for each indicator, the norm, the standard and the interpretation. Residual chlorine of 0.2 mg/l against a norm of 0.3-0.5 mg/l has `complianceStatus` `BELOW`, sent as `L`; nitrates of 12.4 mg/l are within the norm, sent as `N`. Nitrate in water also has the LOINC test `9480-5`, sent as a second coding:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "specimen": { "reference": "Specimen/example-public-health-lab-specimen" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "component": [
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00413", "display": "Qoldiq xlor"
        } ],
        "text": "Qoldiq xlor"
      },
      "valueQuantity": {
        "value": 0.2, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "L"
      } ] } ],
      "referenceRange": [ {
        "low": {
          "value": 0.3, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "high": {
          "value": 0.5, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 18190-72"
      } ]
    },
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00001", "display": "Nitrat"
        }, {
          "system": "http://loinc.org",
          "code": "9480-5", "display": "Nitrate [Mass/volume] in Water"
        } ],
        "text": "Nitrat"
      },
      "valueQuantity": {
        "value": 12.4, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "N"
      } ] } ],
      "referenceRange": [ {
        "high": {
          "value": 45, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 33045-2014"
      } ]
    }
  ]
}
```

For an organoleptic indicator such as smell or colour, send the text in `component.valueString`. When an indicator result is missing or invalid, leave out its `value[x]` and send `component.dataAbsentReason` `not-performed`.

#### The identifier slice {#identifier-slices}

The identifier is selected by its `system` URI, so it must match exactly:

| Slice | Identifier | `system` | Example |
|---|---|---|---|
| `resultNumber` | Result ID of the sample | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result` | `247-26-01` |

See [Quick Start](#quick-start).
