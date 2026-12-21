> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

IS EMIZ Condition - окончательный диагноз из извещения по форме 058 или 058-1, который передаётся при утверждении извещения в ИС ЭМИЗ или DMED. Профиль построен на [UZ Core Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html), поэтому читается и ищется через конечную точку Condition. Субъект - [UZ Core Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html), а на диагноз указывает [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html) с описанием воздействия. На [странице сопоставления](is-emiz.html) показано, какое поле ИС ЭМИЗ или DMED попадает в каждый элемент. Перед созданием найдите активные диагнозы пациента с тем же кодом МКБ-10: если другая система уже записала такой диагноз, обновите его.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый IS EMIZ Condition должен содержать

Каждый IS EMIZ Condition должен содержать среди идентификаторов хотя бы один номер извещения ИС ЭМИЗ или DMED с `use` `official`, клинический статус `active`, статус подтверждения `confirmed`, диагноз в `code`, пациента в `subject` и дату подтверждения диагноза в `recordedDate`. В `subject` передаётся либо ссылка на Patient, либо временный идентификатор ИС ЭМИЗ, который начинается с `TEMP-`, но не оба сразу.

#### Каждый IS EMIZ Condition должен поддерживать

- номер извещения (`identifier`);
- окончательный диагноз в виде кода МКБ-10 (`code`);
- пациента в виде ссылки или временного идентификатора (`subject`);
- когда началось заболевание или произошёл укус (`onsetDateTime`);
- когда утверждено извещение (`recordedDate`);
- остальные элементы Must Support, унаследованные от UZ Core Condition.

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного диагноза до диагноза иностранного пациента. Скопируйте подходящий и измените его. Полные эталонные экземпляры: [ротавирусный энтерит](Condition-example-is-emiz-058-condition.html) по форме 058, [укус животного](Condition-example-is-emiz-058-1-condition.html) по форме 058-1, [иностранный пациент](Condition-example-is-emiz-058-foreign-patient-condition.html) и [извещение из DMED](Condition-example-dmed-058-condition.html).

#### Наименьший диагноз, который следует отправлять

Вся запись состоит из шести элементов. Оба статуса зафиксированы профилем:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### Полный диагноз

Добавьте начало заболевания в `onsetDateTime` и название диагноза из ИС ЭМИЗ в `code.text`. `display` необязателен и должен быть названием кода в МКБ-10, поэтому не записывайте туда узбекское или русское название:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0",
        "display": "Rotaviral enteritis"
      }
    ],
    "text": "Rotavirusli enterit"
  },
  "subject": {
    "reference": "Patient/example-salim"
  },
  "onsetDateTime": "2026-11-24",
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### Пациент с иностранным паспортом

ИС ЭМИЗ не ищет такого пациента в DHP. Передайте временный идентификатор в `subject.identifier` и не указывайте `subject.reference`:

```json
{
  "resourceType": "Condition",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-274",
      "use": "official"
    }
  ],
  "clinicalStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
        "code": "active"
      }
    ]
  },
  "verificationStatus": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/condition-ver-status",
        "code": "confirmed"
      }
    ]
  },
  "code": {
    "coding": [
      {
        "system": "http://hl7.org/fhir/sid/icd-10",
        "code": "A08.0"
      }
    ]
  },
  "subject": {
    "identifier": {
      "system": "https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp",
      "value": "TEMP-274"
    }
  },
  "onsetDateTime": "2026-11-25",
  "recordedDate": "2026-12-04T11:20:00+05:00"
}
```

#### Идентификаторы {#identifier-slices}

Каждый идентификатор определяется по URI в `system`, поэтому он должен совпадать точно. Вместе с номером извещения можно передавать идентификаторы других систем:

| Элемент | `system` | Значение |
|---|---|---|
| `identifier[isEmiz]` | `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz` | `058-` или `058-1-` и номер извещения ИС ЭМИЗ |
| `identifier[dmed]` | `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification` | `058-` и номер извещения DMED |
| `subject.identifier` | `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp` | `TEMP-` и номер в ИС ЭМИЗ |

Примеры вызовов API см. в разделе [Быстрый старт](#quick-start) внизу этой страницы.
