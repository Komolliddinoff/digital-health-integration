> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Public Health Laboratory Result Observation - это результат исследования одной пробы воды, воздуха, почвы или пищевых продуктов в санитарной лаборатории ЛИС СЭС. Каждый показатель, измеренный в пробе, например остаточный хлор или нитраты в питьевой воде, - отдельный `component` этого Observation. Профиль основан на [UZ Core Observation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-observation.html). Результат относится к объекту отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), ссылается на [акт отбора проб](StructureDefinition-public-health-lab-servicerequest.html) и [пробу](StructureDefinition-public-health-lab-specimen.html) и указывается в [протоколе](StructureDefinition-public-health-lab-diagnosticreport.html) этой пробы. Страница [Public Health Laboratory](public-health-laboratory.html) показывает, как связаны четыре профиля.

### Обязательные и поддерживаемые (Must Support) элементы данных

Элементы ниже должны присутствовать всегда (обязательные) или поддерживаться, когда данные доступны ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все из них обязательны, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть данные, и обрабатывать его при получении. Это краткое описание для человека; [формальные представления](#profile) ниже дают точные кардинальности, типы и привязки терминологий.

#### Каждый Public Health Laboratory Result Observation должен содержать

Каждый результат содержит идентификатор результата в ЛИС СЭС (`identifier`), `status`, категорию `laboratory` и категорию типа исследования из [Public health research types](ValueSet-public-health-research-type-vs.html) (пищевые продукты, воздух, почва или вода), исследование (`code`), объект отбора проб (`subject`), акт отбора проб (`basedOn`), пробу (`specimen`), время подтверждения санитарным врачом (`issued`), лабораторию (`performer`) и хотя бы один показатель (`component`).

#### Каждый Public Health Laboratory Result Observation должен поддерживать

- статус: `final` после подтверждения санитарным врачом; подтверждённый результат в ЛИС СЭС не исправляется;
- название исследования в `code.text`: отдельного поля для него в ЛИС СЭС нет, ЛИС СЭС формирует его из типа исследования и наименования пробы, например «Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)»;
- время отбора пробы (`effectiveDateTime`) и лаборанта как второй `performer`;
- для каждого показателя, в `component`:
  - показатель из набора значений [Public health laboratory indicator](ValueSet-public-health-lab-indicator-vs.html) с его названием в ЛИС СЭС в `code.text`;
  - результат: Quantity или строка для органолептических результатов (`value[x]`), либо `dataAbsentReason` `not-performed`, если результат отсутствует или недействителен;
  - соответствие норме (`interpretation`);
  - норму: `referenceRange.low` и `referenceRange.high`, а также стандарт из норматива ЛИС СЭС («Standartlar») в `referenceRange.text`.

ЛИС СЭС не передаёт `value[x]` самого Observation: уровень оповещения по результату позже добавляет менеджер PHR. В FHIR R5 у component нет `method`, поэтому стандарт передаётся в `referenceRange.text`.

### Соответствие норме

Сопоставьте `complianceStatus` каждого показателя в ЛИС СЭС с `component.interpretation` по [ConceptMap статуса соответствия](ConceptMap-public-health-lab-compliance-status-to-interpretation.html):

| `complianceStatus` в ЛИС СЭС | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, только для качественного результата, который исследование не смогло классифицировать |
| `UNKNOWN`, `NOT_APPLICABLE` или пусто | интерпретация не передаётся |

### Сборка JSON, шаг за шагом

Полный эталонный экземпляр - [результат по питьевой воде](Observation-example-public-health-lab-result-drinking-water.html).

#### Наименьший результат

Идентификатор результата использует фиксированную систему [номера результата санитарной лаборатории](NamingSystem-sanitary-lab-result-number-system.html). Достаточно одного показателя:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "[адрес объекта]" },
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "specimen": { "reference": "Specimen/[id]" },
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "component": [ {
    "code": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
      "code": "sanind-0001-00001"
    } ] },
    "valueQuantity": {
      "value": 12.4, "unit": "mg/l",
      "system": "http://unitsofmeasure.org",
      "code": "mg/L"
    }
  } ]
}
```

#### Результат с двумя показателями

Добавьте лаборанта и для каждого показателя норму, стандарт и интерпретацию. Остаточный хлор 0,2 мг/л при норме 0,3-0,5 мг/л имеет `complianceStatus` `BELOW` и передаётся как `L`; нитраты 12,4 мг/л в пределах нормы, передаются как `N`. Для нитрата в воде есть тест LOINC `9480-5`, он передаётся второй кодировкой:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-result-observation"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "247-26-01" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": { "text": "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "specimen": { "reference": "Specimen/example-public-health-lab-specimen" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "component": [
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00413", "display": "Qoldiq xlor"
        } ],
        "text": "Qoldiq xlor"
      },
      "valueQuantity": {
        "value": 0.2, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "L"
      } ] } ],
      "referenceRange": [ {
        "low": {
          "value": 0.3, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "high": {
          "value": 0.5, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 18190-72"
      } ]
    },
    {
      "code": {
        "coding": [ {
          "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs",
          "code": "sanind-0001-00001", "display": "Nitrat"
        }, {
          "system": "http://loinc.org",
          "code": "9480-5", "display": "Nitrate [Mass/volume] in Water"
        } ],
        "text": "Nitrat"
      },
      "valueQuantity": {
        "value": 12.4, "unit": "mg/l",
        "system": "http://unitsofmeasure.org",
        "code": "mg/L"
      },
      "interpretation": [ { "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "N"
      } ] } ],
      "referenceRange": [ {
        "high": {
          "value": 45, "unit": "mg/l",
          "system": "http://unitsofmeasure.org",
          "code": "mg/L"
        },
        "text": "GOST 33045-2014"
      } ]
    }
  ]
}
```

Органолептический показатель, например запах или цвет, передайте текстом в `component.valueString`. Если результат показателя отсутствует или недействителен, не передавайте его `value[x]` и укажите `component.dataAbsentReason` `not-performed`.

#### Срез идентификатора {#identifier-slices}

Идентификатор выбирается по своему URI `system`, поэтому он должен совпадать в точности:

| Срез | Идентификатор | `system` | Пример |
|---|---|---|---|
| `resultNumber` | ID результата пробы | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result` | `247-26-01` |

См. [Быстрый старт](#quick-start).
