<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как учётные записи медицинского оборудования из системы JihozMed представляются ресурсами FHIR. JihozMed ведёт на каждую единицу оборудования одну учётную запись, карточку оборудования, и каждая карточка становится одним ресурсом Device.

### Обзор {#overview}

JihozMed - система учёта медицинского оборудования Министерства здравоохранения. Каждая карточка описывает одну единицу оборудования, числящуюся у медицинской организации: её инвентарные номера, наименование, классификацию, производителя, состояние, отделение, которое её использует, и то, как она была приобретена. JihozMed передаёт каждую карточку в компонент Supplies DHP как Device, соответствующий профилю по ссылке ниже, а в остальном - профилям [UZ Core](https://dhp.uz/fhir/core/ru/artifacts.html).

Там, где есть стандартное понятие, оно используется напрямую: HL7 [`device-status`](https://dhp.uz/fhir/core/ru/ValueSet-device-status-vs.html) и [`device-availability-status`](https://dhp.uz/fhir/core/ru/ValueSet-device-availability-status-vs.html) для состояния оборудования, ISO 3166 для стран и ISO 4217 для валюты. Понятия, специфичные для учёта оборудования в Узбекистане, используют локальные кодовые системы с узбекскими, русскими и английскими обозначениями: трёхуровневую [классификацию медицинского оборудования](CodeSystem-device-classification-cs.html) от 28.02.2025 и [источники финансирования](ValueSet-acquisition-funding-source-vs.html) вместе с кодами источников финансирования UZ Core. Рядом с классификацией можно передать тип оборудования SNOMED CT.

Карточка связывает: само [оборудование](#recording-a-device-device), [отделение](#recording-the-department-location), в котором оно установлено, и [организацию](#supporting-resources), на балансе которой оно числится.

<div>{% include medical-equipment-model-ru.svg %}</div><br clear="all"/>

### Учёт оборудования (Device) {#recording-a-device-device}

Сама карточка оборудования. Один Device представляет одну физическую единицу оборудования, пока она числится на балансе организации; JihozMed обновляет его при изменении карточки.

Профиль: [MedicalEquipmentDevice](StructureDefinition-medical-equipment-device.html)

Пример: [example-medical-equipment-device-colonoscope](Device-example-medical-equipment-device-colonoscope.html)

<!-- CORE-RELEASE #228 -->

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Инвентарный номер JihozMed (`inventory_number`) | [NamingSystem](NamingSystem-jihozmed-inventory-number-system.html) | система `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed`, значение `10001922` | `identifier[jihozmed]` |
| UUID карточки JihozMed (`doc_id`) | [NamingSystem](NamingSystem-jihozmed-card-uuid-system.html) | система `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid`, значение `550e8400-e29b-41d4-a716-446655440000` | `identifier[jihozmedUuid]` |
| Инвентарный номер UzASBO (`inventory_number_uzasbo`) | [NamingSystem](NamingSystem-uzasbo-inventory-number-system.html) | система `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo`, значение `22122230006286` | `identifier[uzasbo]` |
| Наименование оборудования (`equipment_name`) | - | `Videokolonoskop` | `displayName` |
| Наименование в UzASBO (`equipment_name_uzasbo`) | [DeviceNameTypeVS](https://dhp.uz/fhir/core/ru/ValueSet-device-name-type-vs.html) | `Videokolonoskop VC-100`, тип `user-friendly-name` | `name.value`, `name.type` |
| Статус карточки | [DeviceStatusVS](https://dhp.uz/fhir/core/ru/ValueSet-device-status-vs.html) | `active` | `status` |
| Состояние оборудования | [DeviceAvailabilityStatusVS](https://dhp.uz/fhir/core/ru/ValueSet-device-availability-status-vs.html) | `device-availability-status#available` | `availabilityStatus` |
| Классификация (`classification_id`, `section_id`, `paragraph_id`) | [DeviceClassificationVS](ValueSet-device-classification-vs.html) | `device-classification-cs#meq-0003-00006` (Колонофиброскопы) | `type[classification]` |
| Тип оборудования | [DeviceTypeVS](https://dhp.uz/fhir/core/ru/ValueSet-device-type-vs.html) | `SNOMED CT#469849008` (Flexible video colonoscope) | `type` |
| Производитель (`manufacturer`) | - | `UAB VILTECHMEDA` | `manufacturer` |
| Дата производства (`manufacture_date`) | - | `2018-01-01` | `manufactureDate` |
| Окончание срока службы (`expired_at`) | - | `2034-03-31T19:00:00Z` | `expirationDate` |
| Серийный номер (`serial_number`) | - | `AOP188527` | `serialNumber` |
| Модель (`model`) | - | `VC-100` | `modelNumber` |
| Организация-балансодержатель (`organization`) | - | ссылка на [Organization](#supporting-resources) | `owner` |
| Отделение (`responsible_person_department`) | - | ссылка на [Location](#recording-the-department-location) | `location` |
| Страна компании-производителя (`manufacturer_country`) | [ISO 3166](https://dhp.uz/fhir/core/ru/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `property[manufacturerCountry].valueCodeableConcept` |
| Страна производства (`manufacture_country`) | [ISO 3166](https://dhp.uz/fhir/core/ru/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `extension[countryOfOrigin]` |
| Дата установки (`installation_date`) | - | `2018-05-10` | `extension[installationDate]` |
| Дата окончания гарантии (`warranty_period`) | - | `2023-01-01` | `extension[warrantyDate]` |
| Цена (`equipment_price`) | - | `7431127` UZS | `extension[price]` |
| Источник финансирования (`funding_source`) | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00012` (Грант) | `extension[fundingSource]` |

UUID карточки JihozMed и её инвентарный номер, статус, классификация и организация-балансодержатель передаются всегда. Дата производства необязательна, потому что она есть не у каждой карточки в JihozMed. Номер UzASBO, наименование в UzASBO и источник финансирования не передаются, если у карточки их нет. Фото (`images`), договор, счёт-фактура и дата создания карточки (`created_at`) не передаются, потому что они не нужны ни в одном сценарии Supplies.

UUID карточки JihozMed (`doc_id`) - постоянный ключ для поиска и обновления Device при изменении инвентарного номера. Инвентарный номер JihozMed остаётся отдельным идентификатором; инвентарный номер UzASBO также передаётся при наличии, у каждого своя система. Пустой номер UzASBO не передаётся. Срезы описаны на [странице профиля](StructureDefinition-medical-equipment-device.html#identifier-slices).

`type[classification]` содержит самый нижний уровень классификации, выбранный в JihozMed, обычно позицию (`meq-0003-*`). ПЭТ/КТ учитываются под кодом `meq-0003-00082` (Позитронно-эмиссионные томографы (ПЭТ)).

В JihozMed три состояния оборудования. "В рабочем состоянии" передаётся как `available` в `availabilityStatus` со `status` `active`. "Носоз (таъмир-талаб)" (требует ремонта) передаётся как `damaged` со `status` `active`, потому что оборудование остаётся в эксплуатации до ремонта. "Носоз ёки яроқсиз" (неисправно или непригодно), включая списанное оборудование, передаётся как `damaged` со `status` `inactive`, потому что оборудование выведено из эксплуатации. Формулировка JihozMed передаётся в `availabilityStatus.text`.

JihozMed переводит свои значения источника финансирования в коды [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) перед отправкой: коды источников финансирования UZ Core, где подходящий есть, и локальные коды [источников финансирования](CodeSystem-acquisition-funding-source-cs.html) для источников, которых нет в UZ Core.

JSON шаг за шагом строится на [странице профиля](StructureDefinition-medical-equipment-device.html).

### Учёт отделения (Location) {#recording-the-department-location}

Отделение, которое использует оборудование, - это Location, на который ссылается `location` оборудования; им управляет организация-балансодержатель. JihozMed хранит отделение текстом в `responsible_person_department`, поэтому `location` передаётся, когда отделения организации уже заведены в DHP как Location.

Профиль: [UZCoreLocation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)

Пример: [example-medical-equipment-endoscopy-department](Location-example-medical-equipment-endoscopy-department.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Название отделения | - | `Endoskopiya bo'limi` | `name` |
| Статус | [LocationStatusVS](https://dhp.uz/fhir/core/ru/ValueSet-location-status-vs.html) | `active` | `status` |
| Конкретное место или вид | - | `instance` | `mode` |
| Организация, к которой относится отделение | - | ссылка на [Organization](#supporting-resources) | `managingOrganization` |

### Вспомогательные ресурсы {#supporting-resources}

На эти ресурсы ссылаются записи выше. Каждая ссылка ограничена соответствующим профилем UZ Core.

| Ресурс | Как указывается | Пример | Роль |
| :--- | :--- | :--- | :--- |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | Организация, на балансе которой числится оборудование (`owner`) и которой принадлежит отделение (`Location.managingOrganization`) |
