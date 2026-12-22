Public Health Laboratory Specimen is one sample of water, air, soil or food that a sanitary-epidemiological service (SES) employee took at a sampling object and a public health laboratory examines. It builds on [UZ Core Specimen](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-specimen.html). The sample belongs to the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html), not to a patient, and points to its sampling act, a [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html). [Public Health Laboratory](public-health-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Public Health Laboratory Specimen Must Have

Each sample has the sample number (`identifier`), a `status`, the sample name (`type`) from [Substance names](ValueSet-substance-names-vs.html), the sampling object (`subject`), the sampling act (`request`), and the time the sample was taken (`collection.collectedDateTime`).

#### Each Public Health Laboratory Specimen Must Support

- the registration number the laboratory gives the act on receipt (`accessionIdentifier`), with the SES in `assigner`, and the time it was received (`receivedTime`);
- the status: `available` when taken or received, `unavailable` when rejected;
- the LIS SES sample name in `type.text`;
- who took the sample (`collection.collector`) and how much (`collection.quantity`);
- delivery and storage conditions, preservation, packaging, brand and batch (`note`).

### Building the JSON, step by step

The complete reference instances are the [drinking water sample](Specimen-example-public-health-lab-specimen.html) and a [rejected sample](Specimen-example-public-health-lab-specimen-rejected.html).

#### The smallest sample

<!-- CORE-RELEASE #227 -->

The sample number uses the fixed [public health sample number](NamingSystem-sanitary-sample-number-system.html) system, the QR code on the container:

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "status": "available",
  "type": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
    "code": "sbnam-0031-00001"
  } ] },
  "subject": { "display": "[object address]" },
  "request": [ { "reference": "ServiceRequest/[id]" } ],
  "collection": { "collectedDateTime": "2026-12-01T09:30:00+05:00" }
}
```

`type` takes a SNOMED CT substance when one fits and a national [Substance name](CodeSystem-substance-names-cs.html) code otherwise. Send the LIS SES name in `type.text`.

#### A sample received by the laboratory

On receipt, the laboratory adds its registration number and the time received. Each laboratory numbers the acts in its own registration journal, so the [public health laboratory accession number](NamingSystem-sanitary-lab-accession-number-system.html) system ends with the tax ID of the SES and the laboratory department code:

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "accessionIdentifier": {
    "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001",
    "value": "26",
    "assigner": { "reference": "Organization/example-public-health-ses-laboratory" }
  },
  "status": "available",
  "type": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
      "code": "sbnam-0031-00001",
      "display": "Suv ta'minoti tarmog'i (iste'molchi krani)"
    } ],
    "text": "Suv ta'minoti tarmog'i (iste'molchi krani)"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "receivedTime": "2026-12-01T11:10:00+05:00",
  "request": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "collection": {
    "collector": { "reference": "PractitionerRole/example-public-health-sampler-role" },
    "collectedDateTime": "2026-12-01T09:30:00+05:00",
    "quantity": { "value": 1, "unit": "litre", "system": "http://unitsofmeasure.org", "code": "L" }
  },
  "note": [ { "text": "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." } ]
}
```

When the laboratory rejects the sample, set `status` to `unavailable` and revoke the sampling act.

#### The identifier slice {#identifier-slices}

The identifier is selected by its `system` URI, so it must match exactly:

| Slice | Identifier | `system` | Example |
|---|---|---|---|
| `sampleNumber` | Sample number (QR code) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | `247-1` |

`accessionIdentifier` is not a slice: its `system` is scoped by the laboratory that registers the act, `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/{soliq-id}/{department-code}`.

See [Quick Start](#quick-start).
