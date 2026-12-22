<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how medical equipment records from the JihozMed system are represented as FHIR resources. JihozMed keeps one accounting record, called a card (карточка оборудования), for each physical piece of equipment, and each card becomes one Device.

### Overview {#overview}

JihozMed is the medical equipment accounting system of the Ministry of Health. Each card describes one device held by a healthcare organization: its inventory numbers, name, classification, manufacturer, condition, the department that uses it and how it was bought. JihozMed sends each card to the DHP Supplies component as a Device that conforms to the profile linked below, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

Where a standard concept exists it is used directly: HL7 [`device-status`](https://dhp.uz/fhir/core/en/ValueSet-device-status-vs.html) and [`device-availability-status`](https://dhp.uz/fhir/core/en/ValueSet-device-availability-status-vs.html) for the state of the device, ISO 3166 for countries and ISO 4217 for the currency. The concepts that are specific to Uzbek equipment accounting use local code systems with Uzbek, Russian and English designations: the three-level [medical equipment classification](CodeSystem-device-classification-cs.html) of 28.02.2025 and the [funding sources](ValueSet-acquisition-funding-source-vs.html) together with the UZ Core financing source codes. A SNOMED CT device type can be sent next to the classification.

A card links together: the [device](#recording-a-device-device) itself, the [department](#recording-the-department-location) where it is installed, and the [organization](#supporting-resources) that holds it on its balance.

<div>{% include medical-equipment-model-en.svg %}</div><br clear="all"/>

### Recording a device (Device) {#recording-a-device-device}

The equipment card itself. One Device represents one physical device for as long as it is on an organization's balance; JihozMed updates it when the card changes.

Profile: [MedicalEquipmentDevice](StructureDefinition-medical-equipment-device.html)

Example: [example-medical-equipment-device-colonoscope](Device-example-medical-equipment-device-colonoscope.html)

<!-- CORE-RELEASE #228 -->

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| JihozMed inventory number (`inventory_number`) | [NamingSystem](NamingSystem-jihozmed-inventory-number-system.html) | system `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed`, value `10001922` | `identifier[jihozmed]` |
| JihozMed card UUID (`doc_id`) | [NamingSystem](NamingSystem-jihozmed-card-uuid-system.html) | system `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid`, value `550e8400-e29b-41d4-a716-446655440000` | `identifier[jihozmedUuid]` |
| UzASBO inventory number (`inventory_number_uzasbo`) | [NamingSystem](NamingSystem-uzasbo-inventory-number-system.html) | system `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo`, value `22122230006286` | `identifier[uzasbo]` |
| Equipment name (`equipment_name`) | - | `Videokolonoskop` | `displayName` |
| Name registered in UzASBO (`equipment_name_uzasbo`) | [DeviceNameTypeVS](https://dhp.uz/fhir/core/en/ValueSet-device-name-type-vs.html) | `Videokolonoskop VC-100`, type `user-friendly-name` | `name.value`, `name.type` |
| Status of the card | [DeviceStatusVS](https://dhp.uz/fhir/core/en/ValueSet-device-status-vs.html) | `active` | `status` |
| Condition of the device | [DeviceAvailabilityStatusVS](https://dhp.uz/fhir/core/en/ValueSet-device-availability-status-vs.html) | `device-availability-status#available` | `availabilityStatus` |
| Classification (`classification_id`, `section_id`, `paragraph_id`) | [DeviceClassificationVS](ValueSet-device-classification-vs.html) | `device-classification-cs#meq-0003-00006` (Kolonofibroskoplar) | `type[classification]` |
| Device type | [DeviceTypeVS](https://dhp.uz/fhir/core/en/ValueSet-device-type-vs.html) | `SNOMED CT#469849008` (Flexible video colonoscope) | `type` |
| Manufacturer (`manufacturer`) | - | `UAB VILTECHMEDA` | `manufacturer` |
| Manufacture date (`manufacture_date`) | - | `2018-01-01` | `manufactureDate` |
| End of service life (`expired_at`) | - | `2034-03-31T19:00:00Z` | `expirationDate` |
| Serial number (`serial_number`) | - | `AOP188527` | `serialNumber` |
| Model (`model`) | - | `VC-100` | `modelNumber` |
| Organization holding the device (`organization`) | - | reference to [Organization](#supporting-resources) | `owner` |
| Department (`responsible_person_department`) | - | reference to [Location](#recording-the-department-location) | `location` |
| Country of the manufacturer company (`manufacturer_country`) | [ISO 3166](https://dhp.uz/fhir/core/en/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `property[manufacturerCountry].valueCodeableConcept` |
| Country of manufacture (`manufacture_country`) | [ISO 3166](https://dhp.uz/fhir/core/en/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `extension[countryOfOrigin]` |
| Installation date (`installation_date`) | - | `2018-05-10` | `extension[installationDate]` |
| Warranty end date (`warranty_period`) | - | `2023-01-01` | `extension[warrantyDate]` |
| Price (`equipment_price`) | - | `7431127` UZS | `extension[price]` |
| Funding source (`funding_source`) | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00012` (Grant) | `extension[fundingSource]` |

The JihozMed card UUID and inventory number, status, classification and holding organization are always sent. The manufacture date is optional, because not every card in JihozMed has one. The UzASBO number, the name registered in UzASBO and the funding source are left out when the card has none. The photo (`images`), contract, invoice and card creation date (`created_at`) are not sent, because no Supplies use case needs them.

The JihozMed card UUID (`doc_id`) is the permanent key for finding and updating a Device when the inventory number changes. The JihozMed inventory number remains a separate identifier, and the UzASBO inventory number is included when available; each uses its own system. Leave out the UzASBO number when it is empty. The [profile page](StructureDefinition-medical-equipment-device.html#identifier-slices) explains the slices.

`type[classification]` carries the lowest classification level selected in JihozMed, usually the item (`meq-0003-*`). PET/CT scanners are recorded under `meq-0003-00082` (Positron emission tomography scanners).

JihozMed has three device states. "In working condition" is sent as `available` in `availabilityStatus` with `status` `active`. "Needs repair" (Носоз (таъмир-талаб)) is sent as `damaged` with `status` `active`, because the device stays in service until it is repaired. "Faulty or unusable" (Носоз ёки яроқсиз), which includes written-off equipment, is sent as `damaged` with `status` `inactive`, because the device is out of service. The JihozMed wording goes in `availabilityStatus.text`.

JihozMed converts its own funding source values to codes from [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) before sending: the UZ Core financing source codes where one fits, and the local [funding source](CodeSystem-acquisition-funding-source-cs.html) codes for the sources UZ Core does not have.

The [profile page](StructureDefinition-medical-equipment-device.html) builds the JSON step by step.

### Recording the department (Location) {#recording-the-department-location}

The department that uses the device is a Location referenced from the device's `location`, managed by the organization that holds the device. JihozMed stores the department as text in `responsible_person_department`, so `location` is sent once the organization's departments exist as Locations in the DHP.

Profile: [UZCoreLocation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)

Example: [example-medical-equipment-endoscopy-department](Location-example-medical-equipment-endoscopy-department.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Name of the department | - | `Endoskopiya bo'limi` | `name` |
| Status | [LocationStatusVS](https://dhp.uz/fhir/core/en/ValueSet-location-status-vs.html) | `active` | `status` |
| Instance or kind | - | `instance` | `mode` |
| Organization the department belongs to | - | reference to [Organization](#supporting-resources) | `managingOrganization` |

### Supporting resources {#supporting-resources}

These resources are referenced by the records above. Each reference is constrained to the matching UZ Core profile.

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | The organization that holds the device on its balance (`owner`) and runs the department (`Location.managingOrganization`) |
