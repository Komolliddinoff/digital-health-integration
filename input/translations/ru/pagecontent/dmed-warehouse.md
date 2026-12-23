<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как складская система клиники DMED Sklad передаёт в DHP партии, остатки, требования отделений и перемещения между складами в виде ресурсов FHIR.

### Обзор {#overview}

DMED Sklad ведёт учёт лекарственных средств клиники на центральном аптечном складе и на складах отделений. Каждая складская операция - поступление от поставщика, требование отделения, перемещение между складами, возврат, использование на пациентах или списание - передаётся в DHP в виде отдельных атомарных ресурсов FHIR. Ресурсы соответствуют профилям DMED, указанным в каждом разделе, а в остальных случаях - профилям [UZ Core](https://dhp.uz/fhir/core/ru/artifacts.html).

Само лекарственное средство идентифицируется по идентификатору группы упаковок uzpharminfo.uz и GTIN и кодируется по ATC. Зарегистрированные лекарственные средства можно найти по названию, номеру регистрации или коду ATC в открытом [реестре лекарственных средств](https://uzpharm-control.uz/registry/drugs). Статусы, лекарственная форма, тип операции и причина операции используют системы кодов UZ Core. Единицы упаковки, в которых DMED считает остатки (ампула, флакон, блистер, коробка и т. д.), специфичны для DMED и используют локальные коды: [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) берёт единицы первичной упаковки из [UnitOfPrimaryPackageCS](CodeSystem-unit-of-primary-package-cs.html), а вторичной - из [UnitOfSecondaryPackageCS](CodeSystem-unit-of-secondary-package-cs.html), а [UnitOfPackageToSNOMEDCM](ConceptMap-unit-of-package-to-snomed-cm.html) сопоставляет их с SNOMED CT. Источник финансирования партии использует [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) - источники финансирования UZ Core и локальные источники финансирования закупок, общие с интеграцией [Medical Equipment](medical-equipment.html).

Типичная запись связывает воедино: [лекарственное средство](#registering-a-medicine), по одной [партии](#recording-a-stock-lot) на каждую партию и склад, [остаток](#reporting-stock-balances) после каждой операции, [строки требования](#requesting-stock) отделения и [перемещения и возвраты](#transferring-stock) между складами. Каждая партия, остаток и перемещение указывают свой [склад](#supporting-resources). В разделе [Сценарии](#use-cases) для каждой складской операции перечислены ресурсы, которые нужно передать.

<div>{% include dmed-warehouse-model-ru.svg %}</div><br clear="all"/>

### Регистрация лекарственного средства (Medication) {#registering-a-medicine}

Лекарственный препарат в том виде, в каком он зарегистрирован Фармацевтическим комитетом. Передайте его один раз и ссылайтесь на него из каждой партии и строки требования; если препарат уже есть в DHP, ссылайтесь на существующий Medication, а не передавайте новый.

Профиль: [UZCoreMedication](https://dhp.uz/fhir/core/StructureDefinition-uz-core-medication.html)

Пример: [example-dmed-medication-diclofenac](Medication-example-dmed-medication-diclofenac.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор группы упаковок uzpharminfo.uz | - | `48213` (`system` зафиксирован как `https://uzpharminfo.uz/boxGroupId`) | `identifier[uzpharmBoxGroupID]` |
| GTIN упаковки | - | `04780001234562` (`system` зафиксирован как `https://mobile-api.aslbelgisi.uz/gtin`) | `identifier[globalTradeItemID]` |
| Статус | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` | `status` |
| Лекарственное средство (ATC) | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `ATC#M01AB05` (diclofenac), торговое название `ДИКЛОФЕНАК 75 мг/3 мл` в `code.text` | `code` |
| Лекарственная форма | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#SOL123` (раствор для инъекций) | `doseForm` |
| Действующее вещество | - | `Диклофенак натрия` | `ingredient.item.concept.text` |
| Дозировка | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `75` `mg` на `3` `mL`, обе единицы UCUM | `ingredient.strengthRatio.numerator`, `ingredient.strengthRatio.denominator` |
| Держатель регистрационного удостоверения | - | ссылка на [Organization](#supporting-resources) | `marketingAuthorizationHolder` |

Передавайте лекарственную форму кодом UZ Core: [DMEDPrescriptionDoseFormToMedicationDoseformCM](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) указывает его для каждой лекарственной формы DMED.

### Учёт партии (InventoryItem) {#recording-a-stock-lot}

Один InventoryItem - это одна партия одного лекарственного средства на одном складе. Когда часть партии перемещается на другой склад, принимающий склад получает собственный InventoryItem с тем же номером серии и сроком годности, чтобы каждый остаток и каждое перемещение указывали на запас ровно одного склада. InventoryItem содержит то, что не меняется, пока партия на складе; количество в наличии передаётся как [остаток](#reporting-stock-balances).

Профиль: [DMEDInventoryItem](StructureDefinition-dmed-inventoryitem.html)

Примеры: [example-dmed-inventory-item-lot](InventoryItem-example-dmed-inventory-item-lot.html) (центральный аптечный склад), [example-dmed-inventory-item-department-lot](InventoryItem-example-dmed-inventory-item-department-lot.html) (склад хирургического отделения)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор партии | - | `b9f84812-4011-47ac-a15e-5ce82d90eef1` (обязателен; `system` зафиксирован как `https://dhp.uz/fhir/core/sid/doc/uz/inventory-item`) | `identifier[inventoryItem]` |
| Статус | [InventoryItemStatusVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-status-vs.html) | `active` | `status` |
| Лекарственное средство | - | ссылка на [Medication](#registering-a-medicine) | `productReference` |
| Склад, на котором хранится партия | - | ссылка на [Location](#supporting-resources) | `instance.location` |
| Номер серии | - | `SER2026-09` | `instance.lotNumber` |
| Срок годности | - | `2028-12-31` | `instance.expiry` |
| Единица упаковки | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `unit-of-primary-package-cs#pac-0001-00002` (Ампула) | `baseUnit` |
| Количество единиц в упаковке | - | `10` | `netContent.value` |
| Источник финансирования | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Бюджет) | `extension[fundingSource]` |
| Ответственная организация | [InventoryItemResponsibleOrganizationRoleVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-responsible-organization-role-vs.html) | `inventoryitem-responsible-organization-role-cs#other` (Другое), со ссылкой на [Organization](#supporting-resources) | `responsibleOrganization.role`, `responsibleOrganization.organization` |

Источник финансирования привязан с силой required: передавайте код из AcquisitionFundingSourceVS. Когда партия полностью израсходована или списана, передайте остаток `0` и установите `status` InventoryItem в `inactive`.

### Передача остатков (InventoryReport) {#reporting-stock-balances}

После каждой операции DMED Sklad передаёт остаток, который она оставляет: по одному InventoryReport на каждый склад, запас которого изменился, с `countType` `snapshot` и количеством в наличии для каждой затронутой партии. Поскольку каждый отчёт содержит остаток, а не изменение, повторное сообщение не меняет итог. `operationType` указывает, поступил запас или убыл, а `operationTypeReason` - почему; в разделе [Сценарии](#use-cases) приведена пара значений для каждой операции.

Профиль: [DMEDInventoryReport](StructureDefinition-dmed-inventoryreport.html)

Пример: [example-dmed-inventory-report-snapshot](InventoryReport-example-dmed-inventory-report-snapshot.html) (центральный аптечный склад после перемещения)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор складской транзакции | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` зафиксирован как `https://dhp.uz/fhir/core/sid/doc/uz/inventory-report`, `system` и `value` обязательны, если элемент передаётся) | `identifier[inventoryReport]` |
| Статус | [InventoryReportStatusVS](https://dhp.uz/fhir/core/ValueSet-inventory-report-status-vs.html) | `active` | `status` |
| Тип подсчёта | [InventoryCountTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-count-type-vs.html) | `snapshot` (фиксировано) | `countType` |
| Тип операции | [InventoryOperationTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-type-vs.html) | `inventory-operation-type-cs#invop-0001-00002` (Расход) | `operationType` |
| Причина операции | [InventoryOperationReasonVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-reason-vs.html) | `inventory-operation-reason-cs#invrs-0001-00006` (Перемещение (расход)) | `operationTypeReason` |
| Время операции | - | `2026-10-28T14:35:00Z` | `reportedDateTime` |
| Заведующий складом или медсестра | - | ссылка на [Practitioner](#supporting-resources) | `reporter` |
| Склад | - | ссылка на [Location](#supporting-resources) (обязательно) | `inventoryListing.location` |
| Партия | - | ссылка на [DMEDInventoryItem](#recording-a-stock-lot) | `inventoryListing.item.item.reference` |
| Остаток после операции | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `120` `unit-of-primary-package-cs#pac-0001-00002` (Ампула) | `inventoryListing.item.quantity` |

<!-- CORE-RELEASE #234 -->

Профиль фиксирует `countType` как `snapshot`: количество - это всегда остаток после операции, а не перемещённое количество. Перемещённое количество указывается в [SupplyDelivery](#transferring-stock) перемещения или возврата. Идентификатор складской транзакции - это транзакция DMED, которая привела к остатку, в системе имён [номеров отчётов об остатках](NamingSystem-uzb-inventory-report-number.html).

### Требование отделения (SupplyRequest) {#requesting-stock}

Отделение запрашивает лекарственные средства с центрального аптечного склада документом-требованием. Каждая строка документа - это один SupplyRequest, и строки одного документа имеют общий номер в `extension[groupIdentifier]`.

Профиль: [DMEDSupplyRequest](StructureDefinition-dmed-supplyrequest.html)

Пример: [example-dmed-supply-request-line1](SupplyRequest-example-dmed-supply-request-line1.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор строки требования | - | `019a4b70-1a2b-7c3d-8e4f-5a6b7c8d9e01` (`system` зафиксирован как `https://dhp.uz/fhir/core/sid/doc/uz/supply-request`, `system` и `value` обязательны, если элемент передаётся) | `identifier[request]` |
| Номер документа-требования | - | `DMED-REQ-2026-00412` (`system` зафиксирован как `https://dhp.uz/fhir/core/sid/doc/uz/supply-group`, `system` и `value` обязательны, если элемент передаётся) | `extension[groupIdentifier]` |
| Статус | [SupplyRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-request-status-vs.html) | `completed` | `status` |
| Запрашиваемое лекарственное средство | - | ссылка на [Medication](#registering-a-medicine) | `item.reference` |
| Запрашиваемое количество | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `50` `unit-of-primary-package-cs#pac-0001-00002` (Ампула) | `quantity` |
| Источник финансирования | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Бюджет) | `extension[fundingSource]` |
| Дата требования | - | `2026-10-28T09:15:00Z` | `authoredOn` |
| Запрашивающий сотрудник | - | ссылка на [Practitioner](#supporting-resources) | `requester` |
| Склад, к которому обращено требование | - | ссылка на [Location](#supporting-resources) | `deliverFrom` |
| Запрашивающий склад | - | ссылка на [Location](#supporting-resources) | `deliverTo` |

Строка остаётся `active`, пока отделение не примет исполняющее её перемещение, и сразу после приёмки переводится в `completed`, даже если поставлено меньше, чем запрошено. DMED не допоставляет остаток позже: если отделению он ещё нужен, оно оформляет новое требование. Частичная поставка видна по разнице между запрошенным `quantity` и `suppliedItem.quantity` перемещения. Строка, которую отделение отзывает до какого-либо перемещения, переводится в `cancelled`.

### Перемещение и возврат (SupplyDelivery) {#transferring-stock}

Перемещение передаёт запас с одного склада на другой; возврат отправляет его обратно. И то и другое - один SupplyDelivery с одним `suppliedItem` на каждую перемещаемую партию. `suppliedItem.itemReference` указывает на партию на складе, с которого уходит запас, что позволяет проследить партию до её поступления. Перемещение, исполняющее требование, указывает строки требования в `basedOn`; возврат указывает причину у перемещаемой позиции.

Профиль: [DMEDSupplyDelivery](StructureDefinition-dmed-supplydelivery.html)

Примеры: [example-dmed-supply-delivery-transfer](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [example-dmed-supply-delivery-return](SupplyDelivery-example-dmed-supply-delivery-return.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор перемещения или возврата | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` зафиксирован как `https://dhp.uz/fhir/core/sid/doc/uz/supply-delivery`, `system` и `value` обязательны, если элемент передаётся) | `identifier[delivery]` |
| Статус | [SupplyDeliveryStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-delivery-status-vs.html) | `completed` | `status` |
| Исполняемая строка требования | - | ссылка на [DMEDSupplyRequest](#requesting-stock) | `basedOn` |
| Партия на складе, с которого уходит запас | - | ссылка на [DMEDInventoryItem](#recording-a-stock-lot) | `suppliedItem.itemReference` |
| Перемещаемое количество | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `40` `unit-of-primary-package-cs#pac-0001-00002` (Ампула) | `suppliedItem.quantity` |
| Причина возврата | [DMEDSupplyDeliveryReturnReasonVS](ValueSet-dmed-supplydelivery-return-reason-vs.html) | `dmed-supplydelivery-return-reason-cs#damaged` (Повреждено) ([пример возврата](SupplyDelivery-example-dmed-supply-delivery-return.html)) | `suppliedItem.extension[returnReason]` |
| Время приёмки | - | `2026-10-28T14:30:00Z` | `occurrenceDateTime` |
| Склад, с которого уходит запас | - | ссылка на [Location](#supporting-resources) | `extension[deliverFrom]` |
| Принимающий склад | - | ссылка на [Location](#supporting-resources) | `destination` |
| Клиника - владелец склада-отправителя | - | ссылка на [Organization](#supporting-resources) | `supplier` |
| Клиника - владелец принимающего склада | - | ссылка на [Organization](#supporting-resources) | `receiver` |

`status` принимает значение `completed`, когда принимающий склад подтверждает приёмку, а `occurrenceDateTime` - время этого подтверждения.

### Сценарии {#use-cases}

Каждая складская операция передаётся ресурсами, указанными ниже. Примеры прослеживают одну партию ампул диклофенака SER2026-09 от поступления на центральный аптечный склад до использования в хирургическом отделении.

| Операция | Передаваемые ресурсы | `operationType` и `operationTypeReason` остатка | Пример |
| :--- | :--- | :--- | :--- |
| Поступление от поставщика | Новый [InventoryItem](#recording-a-stock-lot) для партии (и [Medication](#registering-a-medicine), если его нет в DHP), затем остаток принимающего склада | `invop-0001-00001` (Приход), `invrs-0001-00004` (Поступление) | [партия](InventoryItem-example-dmed-inventory-item-lot.html), [остаток 160](InventoryReport-example-dmed-inventory-report-receipt.html) |
| Начальные остатки при переходе склада на DMED | По InventoryItem на каждую партию, затем один остаток со всеми партиями | `invop-0001-00001` (Приход), `invrs-0001-00003` (Ввод начальных остатков) | - |
| Требование отделения | По одному [SupplyRequest](#requesting-stock) на строку с общим номером документа | остаток не передаётся: запас не перемещался | [строка](SupplyRequest-example-dmed-supply-request-line1.html) |
| Перемещение в отделение | [SupplyDelivery](#transferring-stock) с `basedOn` на строки требования, InventoryItem для партии на принимающем складе, если её там нет, строки требования повторно со `status` `completed`, затем остаток каждого склада | отправитель: `invop-0001-00002` (Расход), `invrs-0001-00006` (Перемещение (расход)); получатель: `invop-0001-00001` (Приход), `invrs-0001-00005` (Перемещение (приход)) | [перемещение 40](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [партия отделения](InventoryItem-example-dmed-inventory-item-department-lot.html), [остаток отправителя 120](InventoryReport-example-dmed-inventory-report-snapshot.html), [остаток получателя 40](InventoryReport-example-dmed-inventory-report-transfer-in.html) |
| Возврат на центральный склад | SupplyDelivery из партии отделения обратно на центральный склад с причиной возврата, затем остаток каждого склада | отделение: `invop-0001-00002` (Расход), `invrs-0001-00006` (Перемещение (расход)); центральный склад: `invop-0001-00001` (Приход), `invrs-0001-00007` (Возврат на склад) | [возврат 5](SupplyDelivery-example-dmed-supply-delivery-return.html) |
| Использование на пациентах | Остаток склада | `invop-0001-00002` (Расход), `invrs-0001-00009` (Отпуск / использование) | [остаток 25](InventoryReport-example-dmed-inventory-report-consumption.html) |
| Списание | Остаток склада; если ничего не осталось, InventoryItem `inactive` | `invop-0001-00002` (Расход), `invrs-0001-00010` (Списание: истёк срок годности), `invrs-0001-00011` (Списание: повреждение) или `invrs-0001-00012` (Списание: несоответствие качеству) | - |
| Возврат поставщику | Остаток склада | `invop-0001-00002` (Расход), `invrs-0001-00008` (Возврат поставщику) | - |
| Инвентаризация | Остаток с подсчитанными количествами | `invop-0001-00003` (Без изменений), `invop-0001-00001` (Приход) или `invop-0001-00002` (Расход) с `invrs-0001-00001` (Плановая инвентаризация) или `invrs-0001-00002` (Внеплановая инвентаризация) | - |
| Исправление ошибочно переданной записи | Тот же ресурс повторно со `status` `entered-in-error`, затем правильный | - | - |

DMED передаёт все ресурсы одной операции в одном транзакционном Bundle: DHP сохраняет либо все, либо ни одного, поэтому в DHP не может оказаться перемещения без остатков или остатка без перемещения, которое к нему привело.

### Вспомогательные ресурсы {#supporting-resources}

Эти ресурсы указываются в записях выше.

| Ресурс | Как указывается | Пример | Роль |
| :--- | :--- | :--- | :--- |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-central-warehouse](Location-example-dmed-central-warehouse.html) | Центральный аптечный склад (`instance.location` его партий, `inventoryListing.location`, `deliverFrom` требования, `extension[deliverFrom]` перемещения, `destination` возврата) |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-department-warehouse](Location-example-dmed-department-warehouse.html) | Склад хирургического отделения (`instance.location` его партий, `inventoryListing.location`, `deliverTo` требования, `destination` перемещения, `extension[deliverFrom]` возврата) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | Клиника - владелец обоих складов (`managingOrganization` складов, `supplier` и `receiver`, `responsibleOrganization.organization`); в примере лекарственного средства также держатель регистрационного удостоверения |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-practitioner](Practitioner-example-practitioner.html) | Заведующий складом или медсестра (`reporter`, `requester`) |
