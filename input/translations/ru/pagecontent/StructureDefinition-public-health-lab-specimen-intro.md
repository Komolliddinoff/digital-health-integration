> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Public Health Laboratory Specimen - это одна проба воды, воздуха, почвы или пищевых продуктов, которую сотрудник санитарно-эпидемиологической службы (СЭС) отобрал на объекте и которую исследует санитарная лаборатория. Профиль основан на [UZ Core Specimen](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-specimen.html). Проба относится к объекту отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), а не к пациенту, и ссылается на свой акт отбора проб, [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html). Как четыре профиля связаны между собой, показано на странице [Public Health Laboratory](public-health-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Public Health Laboratory Specimen должен содержать

Каждая проба содержит номер пробы (`identifier`), `status`, наименование пробы (`type`) из [Substance names](ValueSet-substance-names-vs.html), объект отбора проб (`subject`), акт отбора проб (`request`) и время отбора пробы (`collection.collectedDateTime`).

#### Каждый Public Health Laboratory Specimen должен поддерживать

- регистрационный номер, который лаборатория присваивает акту при приёме (`accessionIdentifier`), с СЭС в `assigner`,, и время приёма (`receivedTime`);
- статус: `available` при отборе или приёме, `unavailable` при отклонении;
- наименование пробы в ЛИС СЭС в `type.text`;
- кто отобрал пробу (`collection.collector`) и в каком объёме (`collection.quantity`);
- условия доставки и хранения, консервацию, упаковку, марку и партию (`note`).

### Сборка JSON, шаг за шагом

Полные эталонные экземпляры - [проба питьевой воды](Specimen-example-public-health-lab-specimen.html) и [отклонённая проба](Specimen-example-public-health-lab-specimen-rejected.html).

#### Наименьшая проба

<!-- CORE-RELEASE #227 -->

Номер пробы, QR-код на ёмкости, передаётся в фиксированной системе [номера пробы](NamingSystem-sanitary-sample-number-system.html):

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "status": "available",
  "type": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
    "code": "sbnam-0031-00001"
  } ] },
  "subject": { "display": "[адрес объекта]" },
  "request": [ { "reference": "ServiceRequest/[id]" } ],
  "collection": { "collectedDateTime": "2026-12-01T09:30:00+05:00" }
}
```

`type` содержит вещество SNOMED CT, если оно подходит, иначе национальный код [Substance name](CodeSystem-substance-names-cs.html). Наименование в ЛИС СЭС передайте в `type.text`.

#### Проба, принятая лабораторией

При приёме лаборатория добавляет свой регистрационный номер и время приёма. Каждая лаборатория нумерует акты в своём журнале регистрации, поэтому система [регистрационного номера в лаборатории](NamingSystem-sanitary-lab-accession-number-system.html) заканчивается ИНН СЭС и кодом отдела лаборатории:

```json
{
  "resourceType": "Specimen",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-specimen"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample", "value": "247-1" } ],
  "accessionIdentifier": {
    "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001",
    "value": "26",
    "assigner": { "reference": "Organization/example-public-health-ses-laboratory" }
  },
  "status": "available",
  "type": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-cs",
      "code": "sbnam-0031-00001",
      "display": "Suv ta'minoti tarmog'i (iste'molchi krani)"
    } ],
    "text": "Suv ta'minoti tarmog'i (iste'molchi krani)"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "receivedTime": "2026-12-01T11:10:00+05:00",
  "request": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "collection": {
    "collector": { "reference": "PractitionerRole/example-public-health-sampler-role" },
    "collectedDateTime": "2026-12-01T09:30:00+05:00",
    "quantity": { "value": 1, "unit": "litre", "system": "http://unitsofmeasure.org", "code": "L" }
  },
  "note": [ { "text": "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." } ]
}
```

Если лаборатория отклоняет пробу, установите `status` в `unavailable` и отзовите акт отбора проб.

#### Срез идентификатора {#identifier-slices}

Идентификатор выбирается по своему URI `system`, поэтому он должен совпадать в точности:

| Срез | Идентификатор | `system` | Пример |
|---|---|---|---|
| `sampleNumber` | Номер пробы (QR-код) | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample` | `247-1` |

`accessionIdentifier` - не срез: его `system` ограничена лабораторией, которая регистрирует акт, `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/{soliq-id}/{department-code}`.

См. [Быстрый старт](#quick-start).
