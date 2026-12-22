> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение акта отбора проб по серверному id**

```
GET [base]/ServiceRequest/[id]
```

**Поиск**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]
GET [base]/ServiceRequest?subject=Location/[id]&status=active
GET [base]/ServiceRequest?performer=Organization/[id]&authored=ge2026-12-01
```

**Получение акта отбора проб вместе с пробами и протоколом**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]&_include=ServiceRequest:specimen&_revinclude=DiagnosticReport:based-on
```

**Создание акта отбора проб**

```
POST [base]/ServiceRequest
```

**Обновление акта отбора проб** (например, добавление лаборанта или установка `status` в `completed` или `revoked`)

```
PUT [base]/ServiceRequest/[id]
If-Match: W/"2"
```

При обновлении укажите в `If-Match` версию, полученную от сервера. Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#ServiceRequest1-59).

### Связанные разделы

- [UZ Core ServiceRequest](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-servicerequest.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) &middot; [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html)
- [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) &middot; [Номер акта отбора проб](NamingSystem-sanitary-sampling-act-number-system.html) &middot; [Санитарно-эпидемиологические формы](forms-volume-11-sanitary-epidemiology.html)
