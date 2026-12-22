> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как лабораторная информационная система санитарно-эпидемиологической службы (ЛИС СЭС) передаёт в DHP санитарно-лабораторные исследования: пробы воды, воздуха, почвы и пищевых продуктов, которые сотрудники СЭС отбирают на объекте, показатели, измеренные в каждой пробе, и протокол, который подтверждает санитарный врач.

### Обзор {#overview}

Санитарно-лабораторное исследование относится к месту, а не к человеку. Каждый ресурс указывает в `subject` объект отбора проб - [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), например потребительский кран водопроводной сети; пациента нет. Организация, ответственная за объект, указывается в `managingOrganization` ресурса Location. ЛИС СЭС передаёт только адрес объекта в `subject.display`; менеджер PHR затем находит или создаёт Location и его организацию и добавляет ссылку в результат и пробу. Руководство добавляет четыре профиля, по одному на каждый шаг. Исходные бумажные формы описаны на странице [11.0 Санитарно-эпидемиологическая служба](forms-volume-11-sanitary-epidemiology.html).

| Шаг | Ресурс | Профиль |
| :--- | :--- | :--- |
| [Составить акт отбора проб](#sampling-act) | ServiceRequest | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) |
| [Отобрать и принять пробы](#samples) | Specimen | [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |
| [Записать результат пробы](#results) | Observation | [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) |
| [Подтвердить протокол](#report) | DiagnosticReport | [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) |
| [Отклонить пробу](#rejection) | ServiceRequest, Specimen | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |

Участники - это [UZ Core PractitionerRole](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-practitioner-role.html): помощник санитарного врача, отбирающий пробы, лаборант, измеряющий показатели, и санитарный врач, подтверждающий результаты. Лаборатория СЭС - это [UZ Core Organization](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>акт отбора проб"]
    SP["Specimen<br/>проба"]
    OBS["Observation<br/>результат пробы,<br/>показатели в component"]
    DR["DiagnosticReport<br/>протокол"]
    LOC["Location<br/>объект отбора проб"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Составление акта отбора проб {#sampling-act}

Сотрудник СЭС, отбирающий пробы, составляет акт отбора проб - [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), адресованный лаборатории СЭС. Акт находится в статусе `active`, пока пробы в лаборатории, и переходит в `completed` после подтверждения протокола санитарным врачом.

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| Номер акта | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | система `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, значение `247` | `identifier` |
| Лабораторная процедура | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Вид проверки | [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) | `public-health-inspection-type-cs#sanins-0001-00001` (исследование воды) | `category[inspectionType]` |
| Шаблон акта | [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) | `lab-report-types-cs#lab-rep-116` (акт отбора проб воды) | `code` |
| Отдел лаборатории | [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) | `public-health-lab-department-cs#sanlab-0001-00001` (санитарно-гигиеническая лаборатория) | `performerType` |
| Вид оплаты | вид оплаты UZ Core | `payment-type-cs#paytype-0001-0001` (бесплатно) | `extension[paymentType]` |
| Объект отбора проб | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Время отбора проб | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Кто отобрал | - | помощник санитарного врача | `requester` |
| Лаборатория и лаборант | - | лаборатория СЭС, затем лаборант, назначенный при приёме | `performer` |
| Причина и основание | текст | «Ichimlik suvi sifatini rejali monitoring qilish» | `reason`, `supportingInfo` |

Пример: [акт отбора проб питьевой воды](ServiceRequest-example-public-health-lab-servicerequest.html).

### Отбор и приём проб {#samples}

Каждая проба - это [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html), указанный в `specimen` акта и ссылающийся на него в `request`. При приёме пробы лаборатория добавляет свой регистрационный номер и время приёма.

<!-- CORE-RELEASE #227 -->

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| Номер пробы (QR-код) | [NamingSystem](NamingSystem-sanitary-sample-number-system.html) | `247-1` | `identifier` |
| Статус | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `available` | `status` |
| Наименование пробы | [Substance names](ValueSet-substance-names-vs.html) | `substance-names-cs#sbnam-0031-00001` (Водопроводная сеть (кран потребителя)) | `type`, наименование в ЛИС СЭС - в `type.text` |
| Объект отбора проб | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Акт отбора проб | - | ссылка на [акт отбора проб](#sampling-act) | `request` |
| Кто отобрал пробу | - | помощник санитарного врача | `collection.collector` |
| Когда отобрана | - | `2026-12-01T09:30:00+05:00` | `collection.collectedDateTime` |
| Количество | - | `1 L` | `collection.quantity` |
| Регистрационный номер в лаборатории | [NamingSystem](NamingSystem-sanitary-lab-accession-number-system.html), своя система у каждой лаборатории | система `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/200935935/sanlab-0001-00001`, значение `26` | `accessionIdentifier`, лаборатория - в `accessionIdentifier.assigner` |
| Когда лаборатория приняла пробу | - | `2026-12-01T11:10:00+05:00` | `receivedTime` |
| Условия доставки и хранения | текст | "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi." | `note` |

Наименование пробы - это вещество SNOMED CT, если оно подходит, иначе национальный код [Substance name](CodeSystem-substance-names-cs.html).

Пример: [проба питьевой воды](Specimen-example-public-health-lab-specimen.html).

### Запись результата пробы {#results}

Результат одной пробы - это [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), а каждый показатель, измеренный в пробе, - один из его `component`.

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| ID результата | [NamingSystem](NamingSystem-sanitary-lab-result-number-system.html) | `247-26-01` | `identifier` |
| Статус | [ObservationStatusVS](https://dhp.uz/fhir/core/ValueSet-observation-status-vs.html) | `final` | `status` |
| Лабораторная категория | [ObservationCategoryVS](https://dhp.uz/fhir/core/ValueSet-observation-category-vs.html) | `observation-category#laboratory` (фиксировано) | `category[dhpCategory]` |
| Вид исследования | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Исследование | - | "Suvni tekshirish: Suv ta'minoti tarmog'i (iste'molchi krani)" | `code.text` |
| Объект отбора проб | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Акт отбора проб и проба | - | ссылки на [акт отбора проб](#sampling-act) и [пробу](#samples) | `basedOn`, `specimen` |
| Когда отобрана проба | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| Когда результат подтверждён | - | `2026-12-02T16:00:00+05:00` | `issued` |
| Лаборатория и лаборант | - | лаборатория СЭС и лаборант | `performer` |
| Показатель | [Public health laboratory indicators](ValueSet-public-health-lab-indicator-vs.html) | `public-health-lab-indicator-cs#sanind-0001-00413` (Остаточный хлор) | `component.code`, наименование в ЛИС СЭС - в `component.code.text` |
| Результат показателя | - | `0.2 mg/L` | `component.valueQuantity` или `component.valueString` для органолептических результатов, например запаха или цвета |
| Соответствие норме | [ObservationInterpretationVS](https://dhp.uz/fhir/core/ValueSet-observation-interpretation-vs.html) | `L` (Низкий) | `component.interpretation` |
| Результат отсутствует или недействителен | [DataAbsentReasonVS](https://dhp.uz/fhir/core/ValueSet-data-absent-reason-vs.html) | `not-performed` | `component.dataAbsentReason` |
| Норма | - | от `0.3` до `0.5 mg/L` | `component.referenceRange.low`, `component.referenceRange.high` |
| Стандарт | текст | "GOST 18190-72" | `component.referenceRange.text` |

Кодовая система [Public health laboratory indicator](CodeSystem-public-health-lab-indicator-cs.html) содержит 3 005 показателей ЛИС СЭС на узбекском, русском и английском языках. [ConceptMap показателей](ConceptMap-public-health-lab-indicator-to-standard.html) даёт вещество или организм SNOMED CT для 326 показателей и тест LOINC для 76; если в LOINC есть тест для вида пробы, его передают второй кодировкой рядом с локальным кодом, например нитрат в воде `9480-5`. Статус соответствия из ЛИС СЭС преобразуется в `component.interpretation` по [ConceptMap статуса соответствия](ConceptMap-public-health-lab-compliance-status-to-interpretation.html). Стандарт из норматива ЛИС СЭС ("Standartlar") передаётся в `component.referenceRange.text`, так как в FHIR R5 у component нет `method`.

Пример: [результат по питьевой воде](Observation-example-public-health-lab-result-drinking-water.html) с остаточным хлором ниже нормы и нитратами в пределах нормы.

### Подтверждение протокола {#report}

Протокол исследования одной пробы - это [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html), который ссылается на результат пробы и содержит заключение санитарного врача.

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| Номер протокола | [NamingSystem](NamingSystem-sanitary-lab-report-number-system.html) | `247-26` | `identifier` |
| Статус | [DiagnosticReportStatusVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-status-vs.html) | `final` | `status` |
| Лабораторная категория | [DiagnosticReportServiceCategoryVS](https://dhp.uz/fhir/core/ValueSet-diagnostic-report-service-category-vs.html) | `LAB` (фиксировано) | `category[dhpCategory]` |
| Вид исследования | [Public health research types](ValueSet-public-health-research-type-vs.html) | `SNOMED CT#11713004` (Water) | `category[researchType]` |
| Тип протокола | [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) | `lab-report-types-cs#lab-rep-132` (Числовой протокол проверки питьевой воды) | `code`, название шаблона журнала - в `code.text` |
| Объект отбора проб | - | "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy" | `subject.display` |
| Акт отбора проб, проба и результат | - | ссылки на [акт отбора проб](#sampling-act), [пробу](#samples) и [результат](#results) | `basedOn`, `specimen`, `result` |
| Когда отобрана проба | - | `2026-12-01T09:30:00+05:00` | `effectiveDateTime` |
| Когда врач подтвердил протокол | - | `2026-12-02T17:30:00+05:00` | `issued` |
| Лаборатория | - | лаборатория СЭС | `performer` |
| Санитарный врач | - | санитарный врач по коммунальной гигиене | `resultsInterpreter` |
| Заключение | текст | "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida." | `conclusion` |

Типы протоколов для воды, воздуха, почвы и пищевых продуктов берутся из UZ Core. Передавайте протокол, его результаты и акт отбора проб со статусом `completed` вместе в транзакционном Bundle. Протокол, подтверждённый санитарным врачом, в ЛИС СЭС не исправляется.

Пример: [протокол исследования питьевой воды](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

### Отклонение пробы {#rejection}

Если лаборатория отклоняет пробы при приёме, меняется статус акта отбора проб и каждой пробы, а результаты и протокол не передаются.

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| Статус акта | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `revoked` | `ServiceRequest.status` |
| Причина отклонения | текст | "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." | `ServiceRequest.note` |
| Статус пробы | [SpecimenStatusVS](https://dhp.uz/fhir/core/ValueSet-specimen-status-vs.html) | `unavailable` | `Specimen.status` |
| Примечание к пробе | текст | "Steril bo'lmagan idish." | `Specimen.note` |

Если заведующий отделом или санитарный врач отклоняет результат, он возвращается лаборанту внутри ЛИС СЭС, и в DHP ничего не меняется.

Примеры: [отклонённый акт отбора проб](ServiceRequest-example-public-health-lab-servicerequest-revoked.html), [отклонённая проба](Specimen-example-public-health-lab-specimen-rejected.html).

### Идентификаторы {#identifiers}

<!-- CORE-RELEASE #227 -->

| Номер | NamingSystem | Элемент |
| :--- | :--- | :--- |
| Номер акта отбора проб | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Номер пробы (QR-код) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Регистрационный номер в лаборатории | [public-health-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| ID результата | [public-health-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Номер протокола | [public-health-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
