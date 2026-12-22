> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Medical Equipment Device передаёт одну карточку медицинского оборудования из системы учёта оборудования JihozMed в компонент Supplies DHP, на основе [UZ Core Device](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-device.html). Карточка называет оборудование, классифицирует его, указывает, на балансе какой организации оно числится и какое отделение его использует, и описывает, как оно было приобретено. Она ссылается на организацию-балансодержателя ([Organization](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-organization.html)) в `owner` и на отделение ([Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)) в `location`. Как каждое поле JihozMed сопоставляется с профилем, показано на странице [Medical Equipment](medical-equipment.html).

Оборудование - справочная сущность: прежде чем создавать его, найдите его по постоянному UUID карточки JihozMed (`doc_id`) (см. [Поиск существующего Device](#finding)) и обновите найденную карточку, а не создавайте вторую. UUID не меняется при изменении инвентарного номера.

### Обязательные элементы и элементы Must Support

Элементы ниже должны присутствовать всегда (обязательные) или поддерживаться, когда данные есть ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они обязательны, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть данные, и обрабатывать его при получении. Это краткое описание для чтения человеком; точные кардинальности, типы и привязки к терминологиям приведены в [формальных представлениях](#profile) ниже.

#### Каждый Medical Equipment Device обязан содержать

Каждое оборудование имеет UUID карточки JihozMed (`doc_id`) и инвентарный номер JihozMed, каждый со своей системой, статус, ровно один код [классификации медицинского оборудования](CodeSystem-device-classification-cs.html) JihozMed в `type` и организацию, на балансе которой оно числится, в `owner`. У базового Device R5 собственных обязательных элементов нет.

#### Каждый Medical Equipment Device должен поддерживать

- инвентарный номер UzASBO;
- наименование оборудования и наименование, зарегистрированное в UzASBO;
- статус доступности (исправно / неисправно);
- производителя, дату производства, окончание срока службы, серийный номер и модель;
- отделение, в котором установлено оборудование;
- страну компании-производителя и страну производства;
- дату установки и дату окончания гарантии;
- цену в узбекских сумах и источник финансирования.

### Поиск существующего Device {#finding}

Сначала ищите по постоянному UUID карточки JihozMed (`doc_id`); он не меняется при изменении инвентарного номера:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
```

При необходимости можно также искать по текущему инвентарному номеру JihozMed или UzASBO:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
```

Чтобы получить список оборудования организации, ищите по `organization`; чтобы найти оборудование одного вида, ищите по коду классификации в `type`:

```
GET [base]/Device?organization=Organization/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
```

### Построение JSON шаг за шагом

Полный эталонный экземпляр - [пример видеоколоноскопа](Device-example-medical-equipment-device-colonoscope.html).

#### Минимальное оборудование

Профиль требует UUID карточки JihozMed, инвентарный номер JihozMed, `status`, один код классификации и `owner`, а каждый ресурс указывает свой профиль в `meta.profile`:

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

`type` содержит самый нижний уровень классификации, выбранный в JihozMed, обычно позицию (`meq-0003-*`); карточка, классифицированная только до раздела или класса, передаёт вместо него код `meq-0002-*` или `meq-0001-*`. Код классификации находится в собственном срезе `type`, поэтому рядом с ним в другом элементе `type` можно передать тип оборудования SNOMED CT.

#### Идентификаторы {#identifier-slices}

Карточка передаёт постоянный UUID и инвентарный номер JihozMed, каждый со своей системой. Инвентарный номер UzASBO необязателен. UZ Core Device разделяет `identifier` на срезы по `system`, и профиль добавляет три среза:

| Срез | Кардинальность | Система | Поле JihozMed |
| :--- | :--- | :--- | :--- |
| `jihozmed` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed` | `inventory_number` |
| `jihozmedUuid` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid` | `doc_id` |
| `uzasbo` | 0..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo` | `inventory_number_uzasbo` |

Системы описаны в NamingSystem [инвентарного номера JihozMed](NamingSystem-jihozmed-inventory-number-system.html), [UUID карточки JihozMed](NamingSystem-jihozmed-card-uuid-system.html) и [UzASBO](NamingSystem-uzasbo-inventory-number-system.html). Значения передаются как текст. Не передавайте срез `uzasbo`, если у карточки нет номера UzASBO; не отправляйте пустое значение.

#### Добавление сведений об оборудовании

Добавьте номер UzASBO, наименования, статус доступности, данные производителя, отделение и страну производителя. Страна производителя передаётся в свойстве UZ Core `manufacturerCountry`, по которому платформа умеет искать:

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

В JihozMed три состояния оборудования. "В рабочем состоянии" передаётся как `available` в `availabilityStatus` со `status` `active`. "Носоз (таъмир-талаб)" (требует ремонта) передаётся как `damaged` со `status` `active`, потому что оборудование остаётся в эксплуатации до ремонта. "Носоз ёки яроқсиз" (неисправно или непригодно), включая списанное оборудование, передаётся как `damaged` со `status` `inactive`, потому что оборудование выведено из эксплуатации. Формулировка JihozMed передаётся в `availabilityStatus.text`.

#### Добавление данных о закупке

Остальные поля JihozMed передаются в расширениях этого руководства. Источник финансирования берёт код из набора значений [источников финансирования](ValueSet-acquisition-funding-source-vs.html), который включает коды источников финансирования UZ Core. JihozMed переводит свои значения источника финансирования в эти коды перед отправкой и не передаёт расширение, если у карточки его нет:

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

Цена всегда указывается в узбекских сумах (`UZS`), нулевое значение допустимо. Полная карточка показана в [примере](Device-example-medical-equipment-device-colonoscope.html).

См. [Быстрый старт](#quick-start).
