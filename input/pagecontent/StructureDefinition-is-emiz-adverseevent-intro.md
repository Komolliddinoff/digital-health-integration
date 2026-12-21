IS EMIZ AdverseEvent records what a disease reported by a Form 058 or 058-1 notification is linked to: the probable source of the infection, or the contact with an animal. It is built on [UZ Core AdverseEvent](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-adverse-event.html), so it is read and searched through the AdverseEvent endpoint. The subject is a [UZ Core Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html), and `resultingEffect` points to the confirmed diagnosis, an [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html). The [mapping page](is-emiz.html) shows which IS EMIZ or DMED field goes into each element. Before creating an event, search for one that already points to the same diagnosis, so that the exposure is not recorded twice.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each IS EMIZ AdverseEvent Must Have

Every IS EMIZ AdverseEvent must carry a notification number from IS EMIZ or DMED, at most one from each, among its identifiers, with `use` `official`, the status `completed`, the actuality `actual`, the patient in `subject`, at least one diagnosis in `resultingEffect` and the date the notification was approved in `recordedDate`. `subject` is either a reference to the Patient or a temporary IS EMIZ identifier that starts with `TEMP-`, not both.

#### Each IS EMIZ AdverseEvent Must Support

- the notification number (`identifier`);
- the patient, as a reference or a temporary identifier (`subject`);
- when the bite happened (`occurrenceDateTime`, Form 058-1);
- the diagnosis the exposure led to (`resultingEffect`);
- when the notification was approved (`recordedDate`);
- the probable cause, the kind of animal, the place of the incident and the source found by the epidemiologist (`note`);
- the other Must Support elements inherited from UZ Core AdverseEvent.

### Building the JSON, step by step

The examples below go from the smallest valid event to an animal bite. Copy one and adapt it. The complete reference instances are the [infection source](AdverseEvent-example-is-emiz-058-adverse-event.html) of Form 058, the [animal contact](AdverseEvent-example-is-emiz-058-1-adverse-event.html) of Form 058-1 the [foreign patient](AdverseEvent-example-is-emiz-058-foreign-patient-adverseevent.html) and the [DMED notification](AdverseEvent-example-dmed-058-adverseevent.html).

#### The smallest event you should send

Create the Condition first, because `resultingEffect` needs its `id`. `status` and `actuality` are fixed by the profile:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### The source of an infection (Form 058)

The first `note` is the probable cause the doctor entered. The second is added when the epidemiological card is approved: it starts with `Epidemiolog: ` and `time` is the date the card was completed:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00",
  "note": [
    {
      "text": "Bog‘cha oshxonasidagi sut mahsuloti"
    },
    {
      "time": "2026-12-07",
      "text": "Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi"
    }
  ]
}
```

#### Contact with an animal (Form 058-1)

The date and time of the bite go in `occurrenceDateTime`. The kind of animal and the place are separate notes, each with its own prefix:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-1-3",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "occurrenceDateTime": "2026-11-20T09:40:00+05:00",
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-1-condition"
    }
  ],
  "recordedDate": "2026-11-21T16:20:05+05:00",
  "note": [
    {
      "text": "Hayvon turi: Kemiruvchilar"
    },
    {
      "text": "Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi"
    }
  ]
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
