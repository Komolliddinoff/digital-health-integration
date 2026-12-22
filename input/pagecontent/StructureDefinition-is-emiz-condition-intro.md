IS EMIZ Condition is the final diagnosis of a Form 058 or 058-1 notification, sent when the notification is approved in IS EMIZ or DMED. It is built on [UZ Core Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html), so it is read and searched through the Condition endpoint. The subject is a [UZ Core Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html), and the [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html) that describes the exposure points to it. The [mapping page](is-emiz.html) shows which IS EMIZ or DMED field goes into each element. Before creating a condition, search the patient's active diagnoses with the same ICD-10 code: if another system has already recorded one, update it instead.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each IS EMIZ Condition Must Have

Every IS EMIZ Condition must carry at least one notification number from IS EMIZ or DMED among its identifiers, with `use` `official`, the clinical status `active`, the verification status `confirmed`, the diagnosis in `code`, the patient in `subject` and the date the diagnosis was confirmed in `recordedDate`. `subject` is either a reference to the Patient or a temporary IS EMIZ identifier that starts with `TEMP-`, not both.

#### Each IS EMIZ Condition Must Support

- the notification number (`identifier`);
- the final diagnosis as an ICD-10 code (`code`);
- the patient, as a reference or a temporary identifier (`subject`);
- when the disease started or the bite happened (`onsetDateTime`);
- when the notification was approved (`recordedDate`);
- the other Must Support elements inherited from UZ Core Condition.

### Building the JSON, step by step

The examples below go from the smallest valid condition to one for a foreign patient. Copy one and adapt it. The complete reference instances are the [rotavirus enteritis](Condition-example-is-emiz-058-condition.html) of Form 058, the [animal bite](Condition-example-is-emiz-058-1-condition.html) of Form 058-1, the [foreign patient](Condition-example-is-emiz-058-foreign-patient-condition.html) and the [DMED notification](Condition-example-dmed-058-condition.html).

#### The smallest condition you should send

Six elements carry the whole record. Both statuses are fixed by the profile:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### A complete diagnosis

Add the start of the disease in `onsetDateTime` and the name of the diagnosis from IS EMIZ in `code.text`. `display` is optional and must be the ICD-10 name of the code, so do not put the Uzbek or Russian name there:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0",
        "display": "Rotaviral enteritis"
      }
    ],
    "text": "Rotavirusli enterit"
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "onsetDateTime": "2026-11-24",
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### A patient with a foreign passport

IS EMIZ does not look this patient up in the DHP. Send the temporary identifier in `subject.identifier` and leave out `subject.reference`:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-274",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "identifier": {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp",
      "value": "TEMP-274"
    }
  },
  "onsetDateTime": "2026-11-25",
  "recordedDate": "2026-12-04T11:20:00+05:00"
}
```

#### The identifiers {#identifier-slices}

Each identifier is selected by its `system` URI, so it must match exactly. Identifiers from other systems may be sent alongside the notification number:

| Element | `system` | Value |
|---|---|---|
| `identifier[isEmiz]` | `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz` | `058-` or `058-1-` and the IS EMIZ notification number |
| `identifier[dmed]` | `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification` | `058-` and the DMED notification number |
| `subject.identifier` | `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp` | `TEMP-` and the IS EMIZ number |

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
