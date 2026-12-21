> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

IS EMIZ AdverseEvent фиксирует, с чем связано заболевание из извещения по форме 058 или 058-1: предполагаемый источник инфекции или контакт с животным. Профиль построен на [UZ Core AdverseEvent](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-adverse-event.html), поэтому читается и ищется через конечную точку AdverseEvent. Субъект - [UZ Core Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html), а `resultingEffect` указывает на подтверждённый диагноз, [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html). На [странице сопоставления](is-emiz.html) показано, какое поле ИС ЭМИЗ или DMED попадает в каждый элемент. Перед созданием проверьте, нет ли уже события, указывающего на тот же диагноз, чтобы не записать воздействие дважды.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый IS EMIZ AdverseEvent должен содержать

Каждый IS EMIZ AdverseEvent должен содержать среди идентификаторов номер извещения ИС ЭМИЗ или DMED (не более одного от каждой системы) с `use` `official`, статус `completed`, `actuality` `actual`, пациента в `subject`, хотя бы один диагноз в `resultingEffect` и дату утверждения извещения в `recordedDate`. В `subject` передаётся либо ссылка на Patient, либо временный идентификатор ИС ЭМИЗ, который начинается с `TEMP-`, но не оба сразу.

#### Каждый IS EMIZ AdverseEvent должен поддерживать

- номер извещения (`identifier`);
- пациента в виде ссылки или временного идентификатора (`subject`);
- когда произошёл укус (`occurrenceDateTime`, форма 058-1);
- диагноз, к которому привело воздействие (`resultingEffect`);
- когда утверждено извещение (`recordedDate`);
- предполагаемую причину, вид животного, место происшествия и источник, найденный эпидемиологом (`note`);
- остальные элементы Must Support, унаследованные от UZ Core AdverseEvent.

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного события до укуса животного. Скопируйте подходящий и измените его. Полные эталонные экземпляры: [источник инфекции](AdverseEvent-example-is-emiz-058-adverse-event.html) по форме 058, [контакт с животным](AdverseEvent-example-is-emiz-058-1-adverse-event.html) по форме 058-1, [иностранный пациент](AdverseEvent-example-is-emiz-058-foreign-patient-adverseevent.html) и [извещение из DMED](AdverseEvent-example-dmed-058-adverseevent.html).

#### Наименьшее событие, которое следует отправлять

Сначала создайте Condition, потому что для `resultingEffect` нужен его `id`. `status` и `actuality` зафиксированы профилем:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00"
}
```

#### Источник инфекции (форма 058)

Первый `note` - предполагаемая причина, указанная врачом. Второй добавляется при утверждении эпидемиологической карты: он начинается с `Epidemiolog: `, а `time` - дата завершения карты:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-273",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-condition"
    }
  ],
  "recordedDate": "2026-12-03T17:05:12+05:00",
  "note": [
    {
      "text": "Bog‘cha oshxonasidagi sut mahsuloti"
    },
    {
      "time": "2026-12-07",
      "text": "Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi"
    }
  ]
}
```

#### Контакт с животным (форма 058-1)

Дата и время укуса передаются в `occurrenceDateTime`. Вид животного и место - отдельные примечания, каждое со своим префиксом:

```json
{
  "resourceType": "AdverseEvent",
  "language": "uz",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent"
    ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz",
      "value": "058-1-3",
      "use": "official"
    }
  ],
  "status": "completed",
  "actuality": "actual",
  "subject": {
    "reference": "Patient/example-salim"
  },
  "occurrenceDateTime": "2026-11-20T09:40:00+05:00",
  "resultingEffect": [
    {
      "reference": "Condition/example-is-emiz-058-1-condition"
    }
  ],
  "recordedDate": "2026-11-21T16:20:05+05:00",
  "note": [
    {
      "text": "Hayvon turi: Kemiruvchilar"
    },
    {
      "text": "Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi"
    }
  ]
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
