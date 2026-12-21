### Quick Start {#quick-start}

Common API interactions for this profile. It is built on AdverseEvent, so use the AdverseEvent endpoint. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a system from its value and must be URL-encoded as `%7C`.

**Read by server id, and earlier versions**

```
GET [base]/AdverseEvent/[id]
GET [base]/AdverseEvent/[id]/_history
```

**Search** (by notification number, by diagnosis, by patient and date)

```
GET [base]/AdverseEvent?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/AdverseEvent?subject=Patient/[id]&resultingeffect=Condition/[id]
GET [base]/AdverseEvent?patient=Patient/[id]&date=ge2026-11-01
```

**Create** - `If-None-Exist` repeats the search for an event with the same diagnosis, so a resent request does not create a duplicate

```
POST [base]/AdverseEvent
If-None-Exist: subject=Patient/[id]&resultingeffect=Condition/[id]
{
  "resourceType": "AdverseEvent",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "subject": { "reference": "Patient/[id]" },
  "resultingEffect": [ { "reference": "Condition/[id]" } ],
  ...
}
```

**Update** to add the source found by the epidemiologist - keep the existing notes and PUT the full resource back

```
PUT [base]/AdverseEvent/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#AdverseEvent1-2) for the full list of supported search parameters.

### Related

- [IS EMIZ mapping page](is-emiz.html) &middot; [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html)
- [UZ Core AdverseEvent](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-adverse-event.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
