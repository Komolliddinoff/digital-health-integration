> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типовые операции API для этого профиля. Он построен на Condition, поэтому используйте конечную точку Condition. Запросы требуют токен доступа JWT - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет систему от значения и должен кодироваться в URL как `%7C`.

**Чтение по серверному id и предыдущие версии**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Поиск** (по номеру извещения, по пациенту и диагнозу, по пациенту и дате)

```
GET [base]/Condition?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
GET [base]/Condition?patient=Patient/[id]&recorded-date=ge2026-12-01
```

**Создание** - `If-None-Exist` повторяет поиск того же активного диагноза, поэтому повторный запрос не создаст дубликат

```
POST [base]/Condition
If-None-Exist: patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10%7CA08.0&clinical-status=active
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-condition" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "A08.0" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Обновление** диагноза, записанного другой системой: добавьте номер извещения, сохраните имеющиеся значения и отправьте ресурс целиком через PUT

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15).

### Связанные разделы

- [Страница сопоставления ИС ЭМИЗ](is-emiz.html) &middot; [IS EMIZ AdverseEvent](StructureDefinition-is-emiz-adverseevent.html)
- [UZ Core Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
