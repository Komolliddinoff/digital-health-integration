Medical Equipment Device carries one medical equipment card from the JihozMed equipment accounting system to the DHP Supplies component, based on [UZ Core Device](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-device.html). The card names the device, classifies it, says which organization holds it on its balance and which department uses it, and records how it was bought. It references the holding [Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) in `owner` and the department [Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html) in `location`. See [Medical Equipment](medical-equipment.html) for how each JihozMed field maps onto it.

A device is a reference entity: before creating one, search for it by its permanent JihozMed card UUID (`doc_id`) (see [Finding an existing Device](#finding)) and update the card you find instead of creating a second one. The UUID does not change when the inventory number changes.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Medical Equipment Device Must Have

Each device has its JihozMed card UUID (`doc_id`) and JihozMed inventory number, each with its own system, a status, exactly one code from the JihozMed [medical equipment classification](CodeSystem-device-classification-cs.html) in `type`, and the organization that holds it on its balance in `owner`. The base R5 Device has no required elements of its own.

#### Each Medical Equipment Device Must Support

- the UzASBO inventory number;
- the equipment name, and the name registered in UzASBO;
- the availability status (available / damaged);
- the manufacturer, manufacture date, end of service life, serial number and model;
- the department where the device is installed;
- the country of the manufacturer company and the country of manufacture;
- the installation date and warranty end date;
- the price in Uzbek soum and the funding source.

### Finding an existing Device {#finding}

Search by the permanent JihozMed card UUID (`doc_id`) first; it does not change when the inventory number changes:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
```

You can also search by the current JihozMed or UzASBO inventory number:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
```

To list the devices an organization holds, search by `organization`; to find the devices of one kind, search by the classification code in `type`:

```
GET [base]/Device?organization=Organization/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
```

### Building the JSON, step by step

The complete reference instance is the [video colonoscope example](Device-example-medical-equipment-device-colonoscope.html).

#### The smallest device

The profile requires the JihozMed card UUID, JihozMed inventory number, `status`, one classification code and `owner`, and every resource names its profile in `meta.profile`:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

`type` carries the lowest classification level selected in JihozMed, usually the item (`meq-0003-*`); a card classified only to a section or a classification sends that `meq-0002-*` or `meq-0001-*` code instead. The classification code sits in its own `type` slice, so a SNOMED CT device type can be sent next to it in another `type` entry.

#### Identifiers {#identifier-slices}

The card sends a permanent UUID and a JihozMed inventory number, each with its own system. The UzASBO inventory number is optional. UZ Core Device slices `identifier` by `system`, and the profile adds these three slices:

| Slice | Cardinality | System | JihozMed field |
| :--- | :--- | :--- | :--- |
| `jihozmed` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed` | `inventory_number` |
| `jihozmedUuid` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid` | `doc_id` |
| `uzasbo` | 0..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo` | `inventory_number_uzasbo` |

The [JihozMed inventory number](NamingSystem-jihozmed-inventory-number-system.html), [JihozMed card UUID](NamingSystem-jihozmed-card-uuid-system.html) and [UzASBO](NamingSystem-uzasbo-inventory-number-system.html) NamingSystems describe these systems. Values are sent as text. Leave out the `uzasbo` slice when the card has no UzASBO number; do not send an empty value.

#### Adding the device details

Add the UzASBO number, the names, the availability status, the manufacturer data, the department and the manufacturer's country. The manufacturer's country uses the UZ Core `manufacturerCountry` property, which the platform can search on:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
    "value": "22122230006286"
  } ],
  "displayName": "Videokolonoskop",
  "status": "active",
  "availabilityStatus": { "coding": [ {
    "system": "http://hl7.org/fhir/device-availability-status",
    "code": "available"
  } ] },
  "manufacturer": "UAB VILTECHMEDA",
  "manufactureDate": "2018-01-01",
  "expirationDate": "2034-03-31T19:00:00Z",
  "serialNumber": "AOP188527",
  "modelNumber": "VC-100",
  "name": [ { "value": "Videokolonoskop VC-100", "type": "user-friendly-name" } ],
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" },
  "location": { "reference": "Location/[id]" },
  "property": [ {
    "type": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/device-property-type-cs",
      "code": "manufacturer-country"
    } ] },
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  } ]
}
```

JihozMed has three device states. "In working condition" is sent as `available` in `availabilityStatus` with `status` `active`. "Needs repair" (Носоз (таъмир-талаб)) is sent as `damaged` with `status` `active`, because the device stays in service until it is repaired. "Faulty or unusable" (Носоз ёки яроқсиз), which includes written-off equipment, is sent as `damaged` with `status` `inactive`, because the device is out of service. The JihozMed wording goes in `availabilityStatus.text`.

#### Adding the purchase data

The remaining JihozMed fields go in this guide's extensions. The funding source takes a code from the [funding source](ValueSet-acquisition-funding-source-vs.html) value set, which includes the UZ Core financing source codes. JihozMed converts its own funding source values to these codes before sending, and leaves the extension out when the card has none:

<!-- CORE-RELEASE #228 -->

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-country-of-origin",
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-installation-date",
    "valueDateTime": "2018-05-10"
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-warranty-date",
    "valueDateTime": "2023-01-01"
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-price",
    "valueMoney": { "value": 7431127, "currency": "UZS" }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/funding-source",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/financing-source-cs",
      "code": "fnncl-0001-00012"
    } ] }
  } ],
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

The price is always in Uzbek soum (`UZS`), and zero is allowed. The [example](Device-example-medical-equipment-device-colonoscope.html) shows a complete card.

See [Quick Start](#quick-start).
