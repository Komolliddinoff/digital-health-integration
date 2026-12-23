<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how DMED Sklad, the clinic warehouse system, sends stock lots, stock balances, department requisitions and transfers between warehouses to the DHP as FHIR resources.

### Overview {#overview}

DMED Sklad keeps the medicines a clinic holds in its central pharmacy warehouse and in its department warehouses. Every warehouse operation - a receipt from a supplier, a department requisition, a transfer between warehouses, a return, a use on patients or a write-off - is sent to the DHP as individual, atomic FHIR resources. Resources conform to the DMED profiles linked in each section, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

The medicine itself is identified by its uzpharminfo.uz box group ID and its GTIN and coded with ATC. Registered medicines can be looked up by name, registration number or ATC code in the public [register of medicines](https://uzpharm-control.uz/registry/drugs). Statuses, the dose form, the operation type and the operation reason use the UZ Core code systems. The package units in which DMED counts stock (ampoule, vial, blister, box and so on) are specific to DMED and use local codes: [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) takes the primary package units from [UnitOfPrimaryPackageCS](CodeSystem-unit-of-primary-package-cs.html) and the secondary ones from [UnitOfSecondaryPackageCS](CodeSystem-unit-of-secondary-package-cs.html), and [UnitOfPackageToSNOMEDCM](ConceptMap-unit-of-package-to-snomed-cm.html) maps them to SNOMED CT. The funding source of a lot uses [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html), the UZ Core financing sources plus local acquisition funding sources, shared with the [Medical Equipment](medical-equipment.html) integration.

A typical record links together: the [medicine](#registering-a-medicine), one [stock lot](#recording-a-stock-lot) per lot and warehouse, a [stock balance](#reporting-stock-balances) after every operation, the [requisition lines](#requesting-stock) a department raises, and the [transfers and returns](#transferring-stock) that move stock between warehouses. Every lot, balance and transfer names the [warehouse](#supporting-resources) it belongs to. [Use cases](#use-cases) lists, for each warehouse operation, which resources to send.

<div>{% include dmed-warehouse-model-en.svg %}</div><br clear="all"/>

### Registering a medicine (Medication) {#registering-a-medicine}

The medicinal product as registered by the Pharmaceutical Committee. Send it once and reference it from every lot and requisition line; if the product is already in the DHP, reference the existing Medication instead of sending a new one.

Profile: [UZCoreMedication](https://dhp.uz/fhir/core/StructureDefinition-uz-core-medication.html)

Example: [example-dmed-medication-diclofenac](Medication-example-dmed-medication-diclofenac.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| uzpharminfo.uz box group ID | - | `48213` (`system` fixed to `https://uzpharminfo.uz/boxGroupId`) | `identifier[uzpharmBoxGroupID]` |
| GTIN of the package | - | `04780001234562` (`system` fixed to `https://mobile-api.aslbelgisi.uz/gtin`) | `identifier[globalTradeItemID]` |
| Status | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` | `status` |
| Medicine (ATC) | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `ATC#M01AB05` (diclofenac), with the trade name `ДИКЛОФЕНАК 75 мг/3 мл` in `code.text` | `code` |
| Dose form | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#SOL123` (solution for injection) | `doseForm` |
| Active ingredient | - | `Диклофенак натрия` | `ingredient.item.concept.text` |
| Strength | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `75` `mg` per `3` `mL`, both UCUM units | `ingredient.strengthRatio.numerator`, `ingredient.strengthRatio.denominator` |
| Marketing authorization holder | - | reference to [Organization](#supporting-resources) | `marketingAuthorizationHolder` |

Send the dose form as a UZ Core code: [DMEDPrescriptionDoseFormToMedicationDoseformCM](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) gives it for each DMED dose form.

### Recording a stock lot (InventoryItem) {#recording-a-stock-lot}

One InventoryItem is one lot of one medicine held in one warehouse. When part of a lot is transferred to another warehouse, the receiving warehouse gets its own InventoryItem with the same lot number and expiry, so that every balance and every transfer can point to the stock of exactly one warehouse. The InventoryItem carries what does not change while the lot is in stock; the quantity on hand is sent as a [stock balance](#reporting-stock-balances).

Profile: [DMEDInventoryItem](StructureDefinition-dmed-inventoryitem.html)

Examples: [example-dmed-inventory-item-lot](InventoryItem-example-dmed-inventory-item-lot.html) (central pharmacy warehouse), [example-dmed-inventory-item-department-lot](InventoryItem-example-dmed-inventory-item-department-lot.html) (surgery department warehouse)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Stock lot identifier | - | `b9f84812-4011-47ac-a15e-5ce82d90eef1` (required; `system` fixed to `https://dhp.uz/fhir/core/sid/doc/uz/inventory-item`) | `identifier[inventoryItem]` |
| Status | [InventoryItemStatusVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-status-vs.html) | `active` | `status` |
| Medicine | - | reference to [Medication](#registering-a-medicine) | `productReference` |
| Warehouse holding the lot | - | reference to [Location](#supporting-resources) | `instance.location` |
| Lot number | - | `SER2026-09` | `instance.lotNumber` |
| Expiry date | - | `2028-12-31` | `instance.expiry` |
| Package unit | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `unit-of-primary-package-cs#pac-0001-00002` (Ampoule) | `baseUnit` |
| Units per package | - | `10` | `netContent.value` |
| Funding source | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Budget) | `extension[fundingSource]` |
| Responsible organization | [InventoryItemResponsibleOrganizationRoleVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-responsible-organization-role-vs.html) | `inventoryitem-responsible-organization-role-cs#other` (Other), with a reference to [Organization](#supporting-resources) | `responsibleOrganization.role`, `responsibleOrganization.organization` |

The funding source is a required binding: send a code from AcquisitionFundingSourceVS. When a lot is used up or written off completely, send a balance of `0` and set the InventoryItem `status` to `inactive`.

### Reporting stock balances (InventoryReport) {#reporting-stock-balances}

After every operation DMED Sklad sends the balance it leaves: one InventoryReport per warehouse whose stock changed, with `countType` `snapshot` and, for each affected lot, the quantity now on hand. Because each report carries the balance rather than the change, a repeated message does not change the total. `operationType` says whether stock came in or went out and `operationTypeReason` says why; [Use cases](#use-cases) gives the pair for each operation.

Profile: [DMEDInventoryReport](StructureDefinition-dmed-inventoryreport.html)

Example: [example-dmed-inventory-report-snapshot](InventoryReport-example-dmed-inventory-report-snapshot.html) (central pharmacy warehouse after a transfer out)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Warehouse transaction identifier | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` fixed to `https://dhp.uz/fhir/core/sid/doc/uz/inventory-report`, `system` and `value` both required when present) | `identifier[inventoryReport]` |
| Status | [InventoryReportStatusVS](https://dhp.uz/fhir/core/ValueSet-inventory-report-status-vs.html) | `active` | `status` |
| Count type | [InventoryCountTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-count-type-vs.html) | `snapshot` (fixed) | `countType` |
| Operation type | [InventoryOperationTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-type-vs.html) | `inventory-operation-type-cs#invop-0001-00002` (Subtraction) | `operationType` |
| Operation reason | [InventoryOperationReasonVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-reason-vs.html) | `inventory-operation-reason-cs#invrs-0001-00006` (Transfer out) | `operationTypeReason` |
| Time of the operation | - | `2026-10-28T14:35:00Z` | `reportedDateTime` |
| Warehouse manager or nurse | - | reference to [Practitioner](#supporting-resources) | `reporter` |
| Warehouse | - | reference to [Location](#supporting-resources) (required) | `inventoryListing.location` |
| Stock lot | - | reference to [DMEDInventoryItem](#recording-a-stock-lot) | `inventoryListing.item.item.reference` |
| Balance after the operation | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `120` `unit-of-primary-package-cs#pac-0001-00002` (Ampoule) | `inventoryListing.item.quantity` |

<!-- CORE-RELEASE #234 -->

The profile fixes `countType` to `snapshot`: the quantity is always the balance on hand after the operation, never the amount moved. The amount moved is in the [SupplyDelivery](#transferring-stock) of a transfer or a return. The warehouse transaction identifier is the DMED transaction that produced the balance, in the [inventory report number](NamingSystem-uzb-inventory-report-number.html) naming system.

### Requesting stock for a department (SupplyRequest) {#requesting-stock}

A department asks the central pharmacy warehouse for medicines with a requisition document. Each line of the document is one SupplyRequest, and the lines of one document share its number in `extension[groupIdentifier]`.

Profile: [DMEDSupplyRequest](StructureDefinition-dmed-supplyrequest.html)

Example: [example-dmed-supply-request-line1](SupplyRequest-example-dmed-supply-request-line1.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Requisition line identifier | - | `019a4b70-1a2b-7c3d-8e4f-5a6b7c8d9e01` (`system` fixed to `https://dhp.uz/fhir/core/sid/doc/uz/supply-request`, `system` and `value` both required when present) | `identifier[request]` |
| Requisition document number | - | `DMED-REQ-2026-00412` (`system` fixed to `https://dhp.uz/fhir/core/sid/doc/uz/supply-group`, `system` and `value` both required when present) | `extension[groupIdentifier]` |
| Status | [SupplyRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-request-status-vs.html) | `completed` | `status` |
| Requested medicine | - | reference to [Medication](#registering-a-medicine) | `item.reference` |
| Requested quantity | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `50` `unit-of-primary-package-cs#pac-0001-00002` (Ampoule) | `quantity` |
| Funding source | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Budget) | `extension[fundingSource]` |
| Requested on | - | `2026-10-28T09:15:00Z` | `authoredOn` |
| Requesting clinician | - | reference to [Practitioner](#supporting-resources) | `requester` |
| Warehouse asked to supply | - | reference to [Location](#supporting-resources) | `deliverFrom` |
| Requesting warehouse | - | reference to [Location](#supporting-resources) | `deliverTo` |

A line is `active` until the department receives the transfer that fills it, and becomes `completed` as soon as it does, even when less was delivered than requested. DMED does not deliver the rest later: if the department still needs it, it raises a new requisition. A partial delivery shows as the difference between the requested `quantity` and the `suppliedItem.quantity` of the transfer. A line the department withdraws before any transfer becomes `cancelled`.

### Transferring and returning stock (SupplyDelivery) {#transferring-stock}

A transfer moves stock from one warehouse to another; a return sends it back. Both are one SupplyDelivery with one `suppliedItem` per lot moved. `suppliedItem.itemReference` points to the lot in the warehouse the stock leaves, which keeps the lot traceable back to its receipt. A transfer that fills a requisition points to the requisition lines in `basedOn`; a return gives its reason on the supplied item.

Profile: [DMEDSupplyDelivery](StructureDefinition-dmed-supplydelivery.html)

Examples: [example-dmed-supply-delivery-transfer](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [example-dmed-supply-delivery-return](SupplyDelivery-example-dmed-supply-delivery-return.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Transfer or return identifier | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` fixed to `https://dhp.uz/fhir/core/sid/doc/uz/supply-delivery`, `system` and `value` both required when present) | `identifier[delivery]` |
| Status | [SupplyDeliveryStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-delivery-status-vs.html) | `completed` | `status` |
| Requisition line filled | - | reference to [DMEDSupplyRequest](#requesting-stock) | `basedOn` |
| Lot in the warehouse the stock leaves | - | reference to [DMEDInventoryItem](#recording-a-stock-lot) | `suppliedItem.itemReference` |
| Quantity moved | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `40` `unit-of-primary-package-cs#pac-0001-00002` (Ampoule) | `suppliedItem.quantity` |
| Return reason | [DMEDSupplyDeliveryReturnReasonVS](ValueSet-dmed-supplydelivery-return-reason-vs.html) | `dmed-supplydelivery-return-reason-cs#damaged` (Damaged) ([return example](SupplyDelivery-example-dmed-supply-delivery-return.html)) | `suppliedItem.extension[returnReason]` |
| Time of receipt | - | `2026-10-28T14:30:00Z` | `occurrenceDateTime` |
| Warehouse the stock leaves | - | reference to [Location](#supporting-resources) | `extension[deliverFrom]` |
| Receiving warehouse | - | reference to [Location](#supporting-resources) | `destination` |
| Clinic that owns the source warehouse | - | reference to [Organization](#supporting-resources) | `supplier` |
| Clinic that owns the receiving warehouse | - | reference to [Organization](#supporting-resources) | `receiver` |

`status` is `completed` once the receiving warehouse confirms receipt, and `occurrenceDateTime` is the time of that confirmation.

### Use cases {#use-cases}

Each warehouse operation is sent as the resources below. The examples follow one lot of diclofenac ampoules, SER2026-09, from its receipt in the central pharmacy warehouse to its use in the surgery department.

| Operation | Resources to send | `operationType` and `operationTypeReason` of the balance | Example |
| :--- | :--- | :--- | :--- |
| Receipt from a supplier | A new [InventoryItem](#recording-a-stock-lot) for the lot (and the [Medication](#registering-a-medicine), if the DHP does not have it), then a balance for the receiving warehouse | `invop-0001-00001` (Addition), `invrs-0001-00004` (New receipt) | [lot](InventoryItem-example-dmed-inventory-item-lot.html), [balance 160](InventoryReport-example-dmed-inventory-report-receipt.html) |
| Opening balance when a warehouse starts using DMED | An InventoryItem per lot, then one balance listing them all | `invop-0001-00001` (Addition), `invrs-0001-00003` (Opening balance) | - |
| Department requisition | One [SupplyRequest](#requesting-stock) per line, sharing the document number | no balance: stock has not moved | [line](SupplyRequest-example-dmed-supply-request-line1.html) |
| Transfer to a department | A [SupplyDelivery](#transferring-stock) `basedOn` the requisition lines, an InventoryItem for the lot in the receiving warehouse if it has none, the requisition lines again with `status` `completed`, then a balance for each warehouse | source: `invop-0001-00002` (Subtraction), `invrs-0001-00006` (Transfer out); receiver: `invop-0001-00001` (Addition), `invrs-0001-00005` (Transfer in) | [transfer of 40](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [department lot](InventoryItem-example-dmed-inventory-item-department-lot.html), [source balance 120](InventoryReport-example-dmed-inventory-report-snapshot.html), [receiver balance 40](InventoryReport-example-dmed-inventory-report-transfer-in.html) |
| Return to the central warehouse | A SupplyDelivery from the department lot back to the central warehouse, with the return reason, then a balance for each warehouse | department: `invop-0001-00002` (Subtraction), `invrs-0001-00006` (Transfer out); central: `invop-0001-00001` (Addition), `invrs-0001-00007` (Return in) | [return of 5](SupplyDelivery-example-dmed-supply-delivery-return.html) |
| Use on patients | A balance for the warehouse | `invop-0001-00002` (Subtraction), `invrs-0001-00009` (Dispensed / used) | [balance 25](InventoryReport-example-dmed-inventory-report-consumption.html) |
| Write-off | A balance for the warehouse; if nothing is left, the InventoryItem `inactive` | `invop-0001-00002` (Subtraction), `invrs-0001-00010` (Write-off: expired), `invrs-0001-00011` (Write-off: damaged) or `invrs-0001-00012` (Write-off: quality failure) | - |
| Return to the supplier | A balance for the warehouse | `invop-0001-00002` (Subtraction), `invrs-0001-00008` (Return to supplier) | - |
| Stock count | A balance with the counted quantities | `invop-0001-00003` (No change), `invop-0001-00001` (Addition) or `invop-0001-00002` (Subtraction) with `invrs-0001-00001` (Scheduled count) or `invrs-0001-00002` (Ad-hoc count) | - |
| Correcting a record sent in error | The same resource again with `status` `entered-in-error`, then the correct one | - | - |

DMED sends all resources of one operation in one transaction Bundle: the DHP saves them all or none, so that the DHP never holds a transfer without its balances or a balance without the transfer that caused it.

### Supporting resources {#supporting-resources}

These resources are referenced by the records above.

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-central-warehouse](Location-example-dmed-central-warehouse.html) | The central pharmacy warehouse (`instance.location` of its lots, `inventoryListing.location`, `deliverFrom` of the requisition, `extension[deliverFrom]` of the transfer, `destination` of the return) |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-department-warehouse](Location-example-dmed-department-warehouse.html) | The surgery department warehouse (`instance.location` of its lots, `inventoryListing.location`, `deliverTo` of the requisition, `destination` of the transfer, `extension[deliverFrom]` of the return) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | The clinic that owns both warehouses (`managingOrganization` of the warehouses, `supplier` and `receiver`, `responsibleOrganization.organization`); also the marketing authorization holder in the medicine example |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-practitioner](Practitioner-example-practitioner.html) | The warehouse manager or nurse (`reporter`, `requester`) |
