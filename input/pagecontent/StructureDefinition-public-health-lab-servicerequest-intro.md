Public Health Laboratory ServiceRequest is the sampling act of the LIS SES: an order to a public health laboratory to examine the samples of water, air, soil or food that a sanitary-epidemiological service (SES) employee took at one sampling object. It builds on [UZ Core ServiceRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-servicerequest.html). There is no patient: `subject` is the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html). The samples are [Public Health Laboratory Specimens](StructureDefinition-public-health-lab-specimen.html), each indicator result is a [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), and the confirmed protocol is a [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html). [Sanitary-epidemiology forms](forms-volume-11-sanitary-epidemiology.html) describes the source forms. [Public Health Laboratory](public-health-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Public Health Laboratory ServiceRequest Must Have

Each sampling act has the act number (`identifier`), a `status`, the intent `order`, the category "Laboratory procedure" (SNOMED CT `108252007`), the inspection type (`category[inspectionType]`) from the [Public health inspection types](ValueSet-public-health-inspection-type-vs.html), the act template (`code`), the sampling object (`subject`), the date the act was drawn up (`authoredOn`), the SES employee who took the samples (`requester`), the SES laboratory (`performer`) and at least one sample (`specimen`).

#### Each Public Health Laboratory ServiceRequest Must Support

- the status: `active` while the samples are in the laboratory, `completed` once the public health doctor confirms the results, `revoked` when the laboratory rejects the samples on receipt;
- the payment type extension and the urgency (`priority`);
- the act template coded from the [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html), with its name in `code.concept.text`;
- when the samples were taken (`occurrenceDateTime`);
- the laboratory department (`performerType`) from the [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html), and the laboratory technician assigned when the sample is received, as a second `performer`;
- the reason for taking the samples (`reason`) and the document that is the basis for it (`supportingInfo`), both as text;
- special sampling conditions and, for a rejected act, the rejection reason (`note`).

### Building the JSON, step by step

The complete reference instances are the [drinking water sampling act](ServiceRequest-example-public-health-lab-servicerequest.html) and a [sampling act the laboratory rejected](ServiceRequest-example-public-health-lab-servicerequest-revoked.html).

#### The smallest sampling act

The act number uses the fixed [public health sampling act number](NamingSystem-sanitary-sampling-act-number-system.html) system, and every resource names its profile in `meta.profile`:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "[object address]" },
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/[id]" },
  "performer": [ { "reference": "Organization/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ]
}
```

The LIS SES offers only the act templates of the chosen inspection type. The acts are UZ Core [lab report types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html): `lab-rep-116` and `lab-rep-117` for water and food, and `lab-rep-153`, `lab-rep-154` and `lab-rep-155` for air, microclimate and soil.

#### A drinking water sampling act

Add the payment type, sampling time, laboratory department, technician, reason and basis:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "language": "uz",
  "extension": [ {
    "url": "https://dhp.uz/fhir/core/StructureDefinition/payment-type",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs",
      "code": "paytype-0001-0001", "display": "Bepul"
    } ] }
  } ],
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "priority": "routine",
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "occurrenceDateTime": "2026-12-01T09:30:00+05:00",
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/example-public-health-sampler-role" },
  "performerType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-department-cs",
    "code": "sanlab-0001-00001", "display": "Sanitariya-gigiyena laboratoriyasi"
  } ] },
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "reason": [ { "concept": { "text": "Ichimlik suvi sifatini rejali monitoring qilish" } } ],
  "supportingInfo": [ { "concept": { "text": "2026-yil uchun laboratoriya nazorati ish rejasi" } } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "note": [ { "text": "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi." } ]
}
```

The laboratory department comes from the national laboratory sections or, for the sanitary and hygiene, radiology and especially dangerous infections laboratories, from the [Public health laboratory department](CodeSystem-public-health-lab-department-cs.html) code system. Send the SES laboratory first in `performer` and add the technician once the laboratory receives the sample.

#### A rejected sampling act

When the laboratory rejects the samples on receipt, set `status` to `revoked`, put the reason in `note`, and set each sample's `status` to `unavailable`:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

#### The identifier slice {#identifier-slices}

The identifier is selected by its `system` URI, so it must match exactly:

| Slice | Identifier | `system` | Example |
|---|---|---|---|
| `actNumber` | Act ID | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act` | `247` |

See [Quick Start](#quick-start).
