> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Public Health Laboratory ServiceRequest - это акт отбора проб ЛИС СЭС: направление в санитарную лабораторию на исследование проб воды, воздуха, почвы или пищевых продуктов, которые сотрудник санитарно-эпидемиологической службы (СЭС) отобрал на одном объекте. Профиль основан на [UZ Core ServiceRequest](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-servicerequest.html). Пациента нет: `subject` - это объект отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html). Пробы передаются как [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html), результат по каждому показателю - как [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), а утверждённый протокол - как [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html). Исходные формы описаны на странице [Санитарно-эпидемиологические формы](forms-volume-11-sanitary-epidemiology.html). Как четыре профиля связаны между собой, показано на странице [Public Health Laboratory](public-health-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Public Health Laboratory ServiceRequest должен содержать

Каждый акт отбора проб содержит номер акта (`identifier`), `status`, намерение `order`, категорию «Laboratory procedure» (SNOMED CT `108252007`), вид проверки (`category[inspectionType]`) из набора [Public health inspection types](ValueSet-public-health-inspection-type-vs.html), шаблон акта (`code`), объект отбора проб (`subject`), дату составления акта (`authoredOn`), сотрудника СЭС, отобравшего пробы (`requester`), лабораторию СЭС (`performer`) и хотя бы одну пробу (`specimen`).

#### Каждый Public Health Laboratory ServiceRequest должен поддерживать

- статус: `active`, пока пробы находятся в лаборатории, `completed` после подтверждения результатов санитарным врачом, `revoked`, если лаборатория отклонила пробы при приёме;
- расширение вида оплаты и срочность (`priority`);
- шаблон акта, закодированный из набора [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html), с названием в `code.concept.text`;
- время отбора проб (`occurrenceDateTime`);
- отдел лаборатории (`performerType`) из набора [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) и лаборанта, назначенного при приёме пробы, вторым элементом `performer`;
- причину отбора проб (`reason`) и документ-основание (`supportingInfo`), оба текстом;
- особые условия отбора и, для отклонённого акта, причину отклонения (`note`).

### Сборка JSON, шаг за шагом

Полные эталонные экземпляры - [акт отбора проб питьевой воды](ServiceRequest-example-public-health-lab-servicerequest.html) и [акт, отклонённый лабораторией](ServiceRequest-example-public-health-lab-servicerequest-revoked.html).

#### Наименьший акт отбора проб

Номер акта передаётся в фиксированной системе [номера акта отбора проб](NamingSystem-sanitary-sampling-act-number-system.html), и каждый ресурс указывает свой профиль в `meta.profile`:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "[адрес объекта]" },
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/[id]" },
  "performer": [ { "reference": "Organization/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ]
}
```

ЛИС СЭС предлагает только шаблоны актов выбранного вида проверки. Акты - это [виды лабораторных отчётов](https://dhp.uz/fhir/core/ru/CodeSystem-lab-report-types-cs.html) UZ Core: `lab-rep-116` и `lab-rep-117` для воды и пищевых продуктов, `lab-rep-153`, `lab-rep-154` и `lab-rep-155` для воздуха, микроклимата и почвы.

#### Акт отбора проб питьевой воды

Добавьте вид оплаты, время отбора, отдел лаборатории, лаборанта, причину и основание:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/public-health-lab-servicerequest"] },
  "language": "uz",
  "extension": [ {
    "url": "https://dhp.uz/fhir/core/StructureDefinition/payment-type",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs",
      "code": "paytype-0001-0001", "display": "Bepul"
    } ] }
  } ],
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-inspection-type-cs",
      "code": "sanins-0001-00001", "display": "Suvni tekshirish"
    } ] }
  ],
  "priority": "routine",
  "code": { "concept": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-116", "display": "Suv namunasini olish dalolatnomasi"
    } ],
    "text": "Suvdan namuna olish dalolatnomasi"
  } },
  "subject": { "display": "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" },
  "occurrenceDateTime": "2026-12-01T09:30:00+05:00",
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/example-public-health-sampler-role" },
  "performerType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-department-cs",
    "code": "sanlab-0001-00001", "display": "Sanitariya-gigiyena laboratoriyasi"
  } ] },
  "performer": [
    { "reference": "Organization/example-public-health-ses-laboratory" },
    { "reference": "PractitionerRole/example-public-health-lab-technician-role" }
  ],
  "reason": [ { "concept": { "text": "Ichimlik suvi sifatini rejali monitoring qilish" } } ],
  "supportingInfo": [ { "concept": { "text": "2026-yil uchun laboratoriya nazorati ish rejasi" } } ],
  "specimen": [ { "reference": "Specimen/example-public-health-lab-specimen" } ],
  "note": [ { "text": "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi." } ]
}
```

Отдел лаборатории берётся из национальных разделов лабораторий или, для санитарно-гигиенической, радиологической лаборатории и лаборатории особо опасных инфекций, из кодовой системы [Public health laboratory department](CodeSystem-public-health-lab-department-cs.html). Первым в `performer` передайте лабораторию СЭС, а лаборанта добавьте после приёма пробы лабораторией.

#### Отклонённый акт отбора проб

Если лаборатория отклоняет пробы при приёме, установите `status` в `revoked`, укажите причину в `note` и установите `status` каждой пробы в `unavailable`:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

#### Срез идентификатора {#identifier-slices}

Идентификатор выбирается по своему URI `system`, поэтому он должен совпадать в точности:

| Срез | Идентификатор | `system` | Пример |
|---|---|---|---|
| `actNumber` | ID акта | `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act` | `247` |

См. [Быстрый старт](#quick-start).
