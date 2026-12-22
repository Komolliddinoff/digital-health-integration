> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Public Health Laboratory DiagnosticReport - это протокол исследования одной пробы в ЛИС СЭС: он ссылается на результат пробы, где каждый показатель - отдельный component, и содержит заключение санитарного врача, подтвердившего их. Профиль основан на [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-diagnostic-report.html). Протокол относится к объекту отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), и связывает [акт отбора проб](StructureDefinition-public-health-lab-servicerequest.html), [пробу](StructureDefinition-public-health-lab-specimen.html) и её [результаты по показателям](StructureDefinition-public-health-lab-result-observation.html). Как четыре профиля связаны между собой, показано на странице [Public Health Laboratory](public-health-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Public Health Laboratory DiagnosticReport должен содержать

Каждый протокол содержит номер протокола (`identifier`), акт отбора проб (`basedOn`), `status`, категорию `LAB` и категорию вида исследования из [Public health research types](ValueSet-public-health-research-type-vs.html), тип протокола (`code`), объект отбора проб (`subject`), время подтверждения санитарным врачом (`issued`), лабораторию СЭС (`performer`), санитарного врача (`resultsInterpreter`), пробу (`specimen`) и результат пробы (`result`).

#### Каждый Public Health Laboratory DiagnosticReport должен поддерживать

- статус: `final` после подтверждения санитарным врачом; подтверждённый результат в ЛИС СЭС не исправляется;
- тип протокола из [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) с названием шаблона журнала ЛИС СЭС в `code.text`;
- время отбора пробы (`effectiveDateTime`);
- заключение санитарного врача (`conclusion`).

### Сборка JSON, шаг за шагом

Полный эталонный экземпляр - [протокол исследования питьевой воды](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

#### Наименьший протокол

Номер протокола передаётся в фиксированной системе [номера протокола санитарной лаборатории](NamingSystem-sanitary-lab-report-number-system.html):

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
    "code": "lab-rep-132"
  } ] },
  "subject": { "display": "[адрес объекта]" },
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ],
  "result": [ { "reference": "Observation/[id]" } ]
}
```

Протоколы исследования воды, воздуха, почвы и пищевых продуктов используют [виды лабораторных отчётов](https://dhp.uz/fhir/core/ru/CodeSystem-lab-report-types-cs.html) UZ Core; протокол исследования воздуха - `lab-rep-152`.

#### Протокол исследования питьевой воды с заключением

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-diagnosticreport"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "247-26" } ],
  "basedOn": [ { "reference": "ServiceRequest/example-public-health-lab-servicerequest" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-132",
      "display": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
    } ],
    "text": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
  },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/example-public-health-ses-laboratory" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/example-public-health-doctor-role" } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "result": [
    { "reference": "Observation/example-public-health-lab-result-drinking-water" }
  ],
  "conclusion": "Qoldiq xlor me'yordan past, O'z DSt 950:2011 ga mos emas. Nitrat me'yorda."
}
```

Передавайте протокол, его результаты и обновлённый акт отбора проб вместе в транзакционном Bundle и установите акт отбора проб в `completed` после подтверждения протокола санитарным врачом.

#### Срез идентификатора {#identifier-slices}

Идентификатор выбирается по своему URI `system`, поэтому он должен совпадать в точности:

| Срез | Идентификатор | `system` | Пример |
|---|---|---|---|
| `reportNumber` | Номер протокола | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report` | `247-26` |

См. [Быстрый старт](#quick-start).
