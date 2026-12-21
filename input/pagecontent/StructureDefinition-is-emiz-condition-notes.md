### Quick Start {#quick-start}

Common API interactions for this profile. It is built on Condition, so use the Condition endpoint. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a system from its value and must be URL-encoded as `%7C`.

**Read by server id, and earlier versions**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Search** (by notification number, by patient and diagnosis, by patient and date)

```
GET [base]/Condition?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
GET [base]/Condition?patient=Patient/[id]&recorded-date=ge2026-12-01
```

**Create** - `If-None-Exist` repeats the search for the same active diagnosis, so a resent request does not create a duplicate

```
POST [base]/Condition
If-None-Exist: patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "A08.0" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Update** a diagnosis another system has recorded - add the notification number, keep the existing values and PUT the full resource back

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15) for the full list of supported search parameters.

### Related

- [IS EMIZ mapping page](is-emiz.html) &middot; [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html)
- [UZ Core Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
