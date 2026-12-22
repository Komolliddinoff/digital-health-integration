> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение пробы по серверному id**

```
GET [base]/Specimen/[id]
```

**Поиск**

```
GET [base]/Specimen?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C[value]
GET [base]/Specimen?accession=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/[soliq-id]/[department-code]%7C[value]
GET [base]/Specimen?subject=Location/[id]&status=available
```

**Создание пробы**

```
POST [base]/Specimen
```

**Обновление пробы** (например, добавление регистрационного номера при приёме или установка `status` в `unavailable`)

```
PUT [base]/Specimen/[id]
If-Match: W/"2"
```

При обновлении укажите в `If-Match` версию, полученную от сервера. Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#Specimen1-61).

### Связанные разделы

<!-- CORE-RELEASE #227 -->

- [UZ Core Specimen](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) &middot; [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html)
- [Substance names](ValueSet-substance-names-vs.html) &middot; [Номер пробы](NamingSystem-sanitary-sample-number-system.html) &middot; [Регистрационный номер пробы в лаборатории](NamingSystem-sanitary-lab-accession-number-system.html)
