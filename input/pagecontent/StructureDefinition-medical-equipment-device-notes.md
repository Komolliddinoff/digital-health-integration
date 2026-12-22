### Quick Start {#quick-start}

Common API interactions for this profile. It is built on Device, so use the Device endpoint. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a system from its value and must be URL-encoded as `%7C`.

**Read by server id**

```
GET [base]/Device/[id]
```

**Find devices** (by JihozMed card UUID (`doc_id`), JihozMed or UzASBO inventory number, holding organization, department, classification, serial number)

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
GET [base]/Device?organization=Organization/[id]&status=active
GET [base]/Device?location=Location/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
GET [base]/Device?serial-number=AOP188527
```

**Create**

```
POST [base]/Device
{
  "resourceType": "Device",
  "meta": {
    "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device" ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
      "value": "10001922"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
      "value": "22122230006286"
    }
  ],
  "status": "active",
  ...
}
```

Search by the permanent JihozMed card UUID first, and create the device only if none is found. The UUID stays the same when the inventory number changes. The DHP server does not yet declare `create` for Device in its CapabilityStatement, so check with the DHP team before going live.

**Update** (for example, when the card changes in JihozMed or the device is marked `damaged`) - PUT the full resource back:

```
PUT [base]/Device/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
```

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#Device1-17) for the full list of supported search parameters.

### Related

- [Medical Equipment](medical-equipment.html)
- [UZ Core Device](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-device.html)
- [Medical equipment classification](ValueSet-device-classification-vs.html) &middot; [Funding source](ValueSet-acquisition-funding-source-vs.html)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
