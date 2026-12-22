> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типовые обращения к API для этого профиля. Он построен на Device, поэтому используйте эндпоинт Device. Запросы требуют токен доступа JWT - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет систему от значения и должен кодироваться в URL как `%7C`.

**Чтение по серверному id**

```
GET [base]/Device/[id]
```

**Поиск оборудования** (по UUID карточки JihozMed (`doc_id`), инвентарному номеру JihozMed или UzASBO, организации-балансодержателю, отделению, классификации, серийному номеру)

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
GET [base]/Device?organization=Organization/[id]&status=active
GET [base]/Device?location=Location/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
GET [base]/Device?serial-number=AOP188527
```

**Создание**

```
POST [base]/Device
{
  "resourceType": "Device",
  "meta": {
    "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device" ]
  },
  "identifier": [
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
      "value": "10001922"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
      "value": "550e8400-e29b-41d4-a716-446655440000"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
      "value": "22122230006286"
    }
  ],
  "status": "active",
  ...
}
```

Сначала ищите по постоянному UUID карточки JihozMed и создавайте оборудование, только если ничего не найдено. UUID не меняется при изменении инвентарного номера. Сервер DHP пока не объявляет `create` для Device в своём CapabilityStatement, поэтому перед запуском уточните это у команды DHP.

**Обновление** (например, когда карточка меняется в JihozMed или оборудование отмечено как `damaged`) - отправьте ресурс целиком через PUT:

```
PUT [base]/Device/[id]
If-Match: W/"3"   # the ETag from your last read; 412 if it changed since
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#Device1-17).

### Связанные материалы

- [Medical Equipment](medical-equipment.html)
- [UZ Core Device](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-device.html)
- [Классификация медицинского оборудования](ValueSet-device-classification-vs.html) &middot; [Источники финансирования](ValueSet-acquisition-funding-source-vs.html)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
