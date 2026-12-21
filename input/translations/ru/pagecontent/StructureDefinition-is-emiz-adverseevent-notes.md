> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типовые операции API для этого профиля. Он построен на AdverseEvent, поэтому используйте конечную точку AdverseEvent. Запросы требуют токен доступа JWT - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет систему от значения и должен кодироваться в URL как `%7C`.

**Чтение по серверному id и предыдущие версии**

```
GET [base]/AdverseEvent/[id]
GET [base]/AdverseEvent/[id]/_history
```

**Поиск** (по номеру извещения, по диагнозу, по пациенту и дате)

```
GET [base]/AdverseEvent?identifier=https://dhp.uz/fhir/core/sid/doc/uz/is-emiz%7C058-273
GET [base]/AdverseEvent?subject=Patient/[id]&resultingeffect=Condition/[id]
GET [base]/AdverseEvent?patient=Patient/[id]&date=ge2026-11-01
```

**Создание** - `If-None-Exist` повторяет поиск события с тем же диагнозом, поэтому повторный запрос не создаст дубликат

```
POST [base]/AdverseEvent
If-None-Exist: subject=Patient/[id]&resultingeffect=Condition/[id]
{
  "resourceType": "AdverseEvent",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/is-emiz-adverseevent" ] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/is-emiz", "value": "058-273", "use": "official" } ],
  "subject": { "reference": "Patient/[id]" },
  "resultingEffect": [ { "reference": "Condition/[id]" } ],
  ...
}
```

**Обновление** для добавления источника, найденного эпидемиологом: сохраните имеющиеся примечания и отправьте ресурс целиком через PUT

```
PUT [base]/AdverseEvent/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#AdverseEvent1-2).

### Связанные разделы

- [Страница сопоставления ИС ЭМИЗ](is-emiz.html) &middot; [IS EMIZ Condition](StructureDefinition-is-emiz-condition.html)
- [UZ Core AdverseEvent](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-adverse-event.html) &middot; [UZ Core Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
