<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как подтверждённое извещение об инфекционном заболевании из ИС ЭМИЗ или DMED представляется в виде ресурсов FHIR.

### Обзор {#overview}

ИС ЭМИЗ - национальная информационная система эпидемиологического мониторинга инфекционных заболеваний. Через неё медицинские учреждения отправляют в санитарно-эпидемиологическую службу два экстренных извещения: форму 058 об инфекционном заболевании, остром отравлении или необычной реакции на прививку и форму 058-1 об укусе, оцарапывании или ослюнении животным с подозрением на бешенство. Когда извещение утверждено с окончательным диагнозом, ИС ЭМИЗ добавляет в DHP диагноз и его причину в виде отдельных, атомарных ресурсов FHIR. Ресурсы соответствуют профилям ИС ЭМИЗ, указанным в каждом разделе, а в остальных случаях - профилям [UZ Core](https://dhp.uz/fhir/core/ru/artifacts.html).

Стандартные коды используются напрямую: МКБ-10 для окончательного диагноза и системы кодов HL7 для статусов. Локальные коды не нужны. Предполагаемая причина заболевания, вид животного и место происшествия в ИС ЭМИЗ записаны свободным текстом или названиями из её собственных справочников, поэтому они передаются как примечания.

Типичная запись связывает [пациента](#finding-the-patient), который уже есть в DHP, [подтверждённый диагноз](#recording-the-diagnosis) и [воздействие](#recording-the-exposure), которое к нему привело. Если эпидемиолог позже находит источник инфекции, он [добавляется к воздействию](#adding-the-source). В разделе [когда передаются данные](#when-data-is-sent) перечислено, какие извещения попадают в DHP. Извещения по форме 058, созданные в DMED, передаёт сам DMED: см. [Извещения из DMED](#notifications-from-dmed).

<div>{% include is-emiz-model-ru.svg %}</div><br clear="all"/>

### Поиск пациента (Patient) {#finding-the-patient}

ИС ЭМИЗ не создаёт и не изменяет пациентов. Она ищет пациента по документам, удостоверяющим личность, из извещения (`patient.identifiers[]`) в порядке таблицы и берёт первого найденного.

Профиль: [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html)

Пример: [example-salim](Patient-example-salim.html)

| Документ | `typeCode` в ИС ЭМИЗ | Система идентификаторов | Где хранится |
| :--- | :--- | :--- | :--- |
| Персональный идентификационный номер (ПИНФЛ) | `NNUZB` | `https://dhp.uz/fhir/core/sid/pid/uz/ni` | `identifier[nationalId]` |
| ID-карта | `CZ` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Паспорт | `PPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Биометрический паспорт для выезда за границу | `TPPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/intl` | `identifier[passportInternational]` |
| Свидетельство о рождении | `BCT` | `https://dhp.uz/fhir/core/sid/pid/uz/bct` | `identifier[birthCertificate]` |
| Водительское удостоверение | `DL` | `https://dhp.uz/fhir/core/sid/pid/uz/dl` | `identifier[driversLicense]` |
| Иностранный паспорт | `FPPN` | Поиск не выполняется, вместо него передаётся временный идентификатор | - |

Поиск выполняется запросом `GET [base]/Patient?identifier=[system]%7C[number]`. ID-карта и паспорт хранятся в DHP в одной системе идентификаторов, поэтому ищутся одинаково.

Пациент с иностранным паспортом в DHP не ищется. Вместо ссылки в Condition и AdverseEvent передаётся [временный идентификатор ИС ЭМИЗ](NamingSystem-is-emiz-temporary-patient.html): `subject.identifier` с системой `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp` и значением, которое начинается с `TEMP-`. В `subject` передаётся либо ссылка, либо этот идентификатор, но не оба сразу. См. [example-is-emiz-058-foreign-patient-condition](Condition-example-is-emiz-058-foreign-patient-condition.html).

### Запись подтверждённого диагноза (Condition) {#recording-the-diagnosis}

Окончательный диагноз, выбранный при утверждении извещения. Одно извещение даёт один Condition. Предварительный диагноз не передаётся.

Профиль: [IsEmizCondition](StructureDefinition-is-emiz-condition.html)

Пример: [example-is-emiz-058-condition](Condition-example-is-emiz-058-condition.html) (форма 058), [example-is-emiz-058-1-condition](Condition-example-is-emiz-058-1-condition.html) (форма 058-1)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Номер извещения (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, значение `058-273` или `058-1-3`, use `official` | `identifier[isEmiz]` |
| Клинический статус | [ClinicalStatusVS](https://dhp.uz/fhir/core/ValueSet-clinical-status-vs.html) | `condition-clinical#active` (Активный, фиксировано) | `clinicalStatus` |
| Извещение утверждено (`status` = `APPROVED`) | [ConditionVerificationStatusVS](https://dhp.uz/fhir/core/ValueSet-condition-verification-status-vs.html) | `condition-ver-status#confirmed` (Подтвержденный, фиксировано) | `verificationStatus` |
| Код окончательного диагноза (`diagnosisInfo.finalIcd10Code`) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#A08.0` (Ротавирусный энтерит) | `code.coding` |
| Название окончательного диагноза (`diagnosisInfo.finalIcd10Name`) | - | `Rotavirusli enterit` | `code.text` |
| Пациент | - | ссылка на [Patient](#finding-the-patient) или временный идентификатор | `subject` |
| Форма 058: дата заболевания (`dateInfo.diseaseDate`) | - | `2026-11-24` | `onsetDateTime` |
| Форма 058-1: дата и время укуса (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `onsetDateTime` |
| Дата и время утверждения (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |

Все строки, кроме названия диагноза и `onsetDateTime`, обязательны. Название диагноза из ИС ЭМИЗ передаётся в `code.text` на том языке, на котором оно введено. `code.coding.display` необязателен, а если передаётся, то должен быть названием кода в МКБ-10: название на узбекском или русском языке в этом поле даёт ошибку валидации.

DHP не ищет повторяющиеся диагнозы, поэтому перед созданием Condition найдите активные диагнозы пациента с тем же кодом МКБ-10:

- Если диагноз найден, например из DMED, обновите его. Добавьте номер извещения к его идентификаторам и заполните только пустые элементы. Значения, введённые другой системой, не заменяются, а более ранние `onsetDateTime` и `recordedDate` остаются.
- Если не найден, создайте новый Condition.

Для пациента с иностранным паспортом нет ресурса Patient, по которому можно искать, поэтому Condition создаётся без этого поиска.

ИС ЭМИЗ хранит дату и время укуса без часового пояса, поэтому добавляется смещение Ташкента `+05:00`.

### Запись воздействия (AdverseEvent) {#recording-the-exposure}

С чем связано заболевание: предполагаемый источник инфекции для формы 058 или контакт с животным для формы 058-1. На диагноз указывает `resultingEffect`.

Профиль: [IsEmizAdverseEvent](StructureDefinition-is-emiz-adverseevent.html)

Пример: [example-is-emiz-058-adverseevent](AdverseEvent-example-is-emiz-058-adverseevent.html) (форма 058), [example-is-emiz-058-1-adverseevent](AdverseEvent-example-is-emiz-058-1-adverseevent.html) (форма 058-1)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Номер извещения (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, значение `058-273` или `058-1-3`, use `official` | `identifier[isEmiz]` |
| Статус | [AdverseEventStatusVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-status-vs.html) | `event-status#completed` (Завершено, фиксировано) | `status` |
| Фактическое или потенциальное событие | [AdverseEventActualityVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-actuality-vs.html) | `adverse-event-actuality#actual` (Нежелательное событие, фиксировано) | `actuality` |
| Пациент | - | ссылка на [Patient](#finding-the-patient) или временный идентификатор | `subject` |
| Диагноз | - | ссылка на [Condition](#recording-the-diagnosis) | `resultingEffect` |
| Дата и время утверждения (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |
| Форма 058: предполагаемая причина заболевания (`epidemicInfo.diseaseCause`) | - | `Bog‘cha oshxonasidagi sut mahsuloti` | `note.text` |
| Форма 058-1: дата и время укуса (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `occurrenceDateTime` |
| Форма 058-1: вид животного (`animalInfo.animalType`) | - | `Hayvon turi: Kemiruvchilar` | `note.text` с префиксом `Hayvon turi: ` |
| Форма 058-1: место происшествия (`incidentInfo.injuryRegionCode`, `injuryDistrictCode`, `injuryAddress`) | - | `Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi` | `note.text` с префиксом `Hodisa joyi: ` |

Идентификатор, `status`, `actuality`, `subject`, `resultingEffect` и `recordedDate` обязательны. Животное, область и район передаются названиями, их коды ИС ЭМИЗ не передаются. Каждое сведение записывается в отдельный `note`.

Перед созданием AdverseEvent проверьте, нет ли уже события, которое указывает на тот же Condition. Если его записала другая система, не создавайте второе: сохраните его `id` вместе с извещением.

### Добавление источника, найденного эпидемиологом {#adding-the-source}

Предполагаемую причину, указанную врачом, нельзя изменить после отправки извещения. Источник, который находит эпидемиолог, записывается в эпидемиологической карте, прикреплённой к извещению по форме 058, и добавляется в AdverseEvent при утверждении карты.

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Сведения об источнике заболевания (карта: `diseaseSourceInfo`) | - | `Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi` | новый `note.text` с префиксом `Epidemiolog: ` |
| Дата завершения карты (карта: `completedDate`) | - | `2026-12-07` | `note.time` того же примечания |

Прочитайте AdverseEvent, добавьте примечание после существующих и отправьте ресурс целиком через `PUT` с `If-Match`. Остальное в нём не меняется. Если прикреплено несколько карт, каждая утверждённая карта добавляет своё примечание. Если карта утверждена раньше извещения, примечание включается сразу при создании AdverseEvent. По карте без сведений об источнике ничего не передаётся.

### Когда передаются данные {#when-data-is-sent}

Передаются только извещения, созданные в самой ИС ЭМИЗ (`source` = `MANUAL`), автоматически и один раз. Утверждённое извещение уже нельзя изменить, отменить или удалить.

| Событие в ИС ЭМИЗ | Что передаётся в DHP |
| :--- | :--- |
| Извещение новое, отправлено, принято или к нему прикреплены карты (`NEW`, `SENT`, `ACCEPTED`, `CARD_LINKED`) | Ничего, диагноз ещё не подтверждён |
| Извещение отменено (`CANCELED`) или удалено | Ничего |
| Извещение утверждено (`APPROVED`) | Поиск Patient (кроме иностранного паспорта), затем Condition, затем AdverseEvent |
| Утверждена эпидемиологическая карта извещения по форме 058 (`APPROVED`) | Новое примечание в AdverseEvent |
| Извещение пришло из DMED (`source` = `DMED`) | Ничего, диагноз передаёт сам DMED, со [своим номером извещения](#notifications-from-dmed) |
| Извещение пришло из другого источника (`INTEGRATION`, `LOCAL`, `HEPATITIS`) | Ничего |

Отправляйте запросы в этом порядке, потому что каждый ресурс ссылается на предыдущий. Сохраняйте `id`, который DHP возвращает для каждого ресурса, вместе с извещением: если цепочка прервётся, продолжите с первого неотправленного ресурса.

### Извещения из DMED {#notifications-from-dmed}

DMED передаёт окончательный диагноз и причину из созданных в нём извещений по форме 058 в тех же двух профилях. Данные передаются один раз, когда врач внёс окончательный диагноз и подтвердил форму (`data.current_status.status` = `approved`): подтверждённую форму изменить уже нельзя. В статусах `created`, `waiting_approve` и `canceled` ничего не передаётся. `data.patient_document.status` - статус печатного документа, здесь он не важен.

Каждая система нумерует свои извещения сама, поэтому у номеров DMED своя система идентификаторов. Не передавайте номер DMED в системе ИС ЭМИЗ: обе системы могут присвоить `058-273` разным извещениям. В каждом ресурсе нужен номер ИС ЭМИЗ или DMED, а если один и тот же диагноз записали обе системы, указываются оба.

Пример: [example-dmed-058-condition](Condition-example-dmed-058-condition.html), [example-dmed-058-adverseevent](AdverseEvent-example-dmed-058-adverseevent.html)

#### Поиск пациента {#dmed-patient}

DMED не создаёт и не изменяет пациентов. Он ищет пациента по ПИНФЛ, а по MED-ID - только если ПИНФЛ пуст:

| Информация | Поле DMED | Система идентификаторов | Где хранится |
| :--- | :--- | :--- | :--- |
| ПИНФЛ | `data.patient.pinfl` | `https://dhp.uz/fhir/core/sid/pid/uz/ni` | `identifier[nationalId]` |
| MED-ID | `data.patient.number_med_card` | `https://dhp.uz/fhir/core/sid/pid/uz/hc` | `identifier[healthCardId]` |

[Временный идентификатор](NamingSystem-is-emiz-temporary-patient.html) присваивает только ИС ЭМИЗ. DMED всегда передаёт в `subject` ссылку на найденного пациента.

#### Окончательный диагноз (Condition) {#dmed-diagnosis}

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Номер извещения (`data.id`) | [NamingSystem](NamingSystem-dmed-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification`, значение `058-4`, use `official` | `identifier[dmed]` |
| Клинический статус | [ClinicalStatusVS](https://dhp.uz/fhir/core/ValueSet-clinical-status-vs.html) | `condition-clinical#active` (Активный, фиксировано) | `clinicalStatus` |
| Форма подтверждена | [ConditionVerificationStatusVS](https://dhp.uz/fhir/core/ValueSet-condition-verification-status-vs.html) | `condition-ver-status#confirmed` (Подтвержденный, фиксировано) | `verificationStatus` |
| Код окончательного диагноза (`data.final_diagnosis.code`) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#A02.0` (Сальмонеллезный энтерит) | `code.coding` |
| Название окончательного диагноза (`data.final_diagnosis.title`) | - | `Salmonellali enterit` | `code.text`, без префикса `A02.0: `, который DMED ставит перед названием |
| Пациент | - | ссылка на [Patient](#dmed-patient) | `subject` |
| Дата заболевания (`data.disease_date`) | - | `2026-12-07` | `onsetDateTime` |
| Дата окончательного диагноза (`data.final_diagnosis_date`) | - | `2026-12-12` | `recordedDate` |

Обязательны все строки, кроме названия диагноза и `onsetDateTime`. `recordedDate` - дата, когда врач поставил диагноз, а не время подтверждения формы. `data.final_diagnosis_confirmed` показывает, подтвердила ли диагноз лаборатория. Это поле не передаётся и не влияет на `verificationStatus`.

Поиск существующего диагноза и правила его обновления [такие же, как для ИС ЭМИЗ](#recording-the-diagnosis), с одним дополнением: если найденный диагноз ещё не `confirmed`, например `provisional`, установите `verificationStatus` в `confirmed`.

#### Причина и место (AdverseEvent) {#dmed-exposure}

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Номер извещения (`data.id`) | [NamingSystem](NamingSystem-dmed-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/dmed-notification`, значение `058-4`, use `official` | `identifier[dmed]` |
| Статус | [AdverseEventStatusVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-status-vs.html) | `event-status#completed` (Завершено, фиксировано) | `status` |
| Фактическое или потенциальное событие | [AdverseEventActualityVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-actuality-vs.html) | `adverse-event-actuality#actual` (Нежелательное событие, фиксировано) | `actuality` |
| Пациент | - | ссылка на [Patient](#dmed-patient) | `subject` |
| Диагноз | - | ссылка на [Condition](#dmed-diagnosis) | `resultingEffect` |
| Дата окончательного диагноза (`data.final_diagnosis_date`) | - | `2026-12-12` | `recordedDate` |
| Причина отравления или заражения (`data.poisoning_reason`) | - | `Sababi: Yaxshi pishirilmagan tuxum` | `note.text` с префиксом `Sababi: ` |
| Место отравления или заражения (`data.poisoning_place`) | - | `Joyi: Uyda` | `note.text` с префиксом `Joyi: ` |

Обязательны все строки, кроме причины и места. Для пустого поля примечание не передаётся. Место передаётся названием, а не кодом DMED:

| Код DMED | `note.text` |
| :--- | :--- |
| `home` | `Joyi: Uyda` |
| `in_kindergarten` | `Joyi: Maktabgacha ta’lim muassasasida` |
| `in_school` | `Joyi: Maktabda` |
| `in_medical_institution` | `Joyi: Davolash-profilaktika muassasasida` |
| `chkg` | `Joyi: Chetga chiqib kelganda` |
| `in_another_place` | `Joyi: Boshqa joyda` |

Если на этот Condition уже указывает AdverseEvent, DMED не создаёт второй и сохраняет `id` существующего вместе с формой.

### Вспомогательные ресурсы {#supporting-resources}

| Ресурс | Как указывается | Пример | Роль |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-salim](Patient-example-salim.html) | Человек, о котором извещение (`subject` в Condition и AdverseEvent) |
