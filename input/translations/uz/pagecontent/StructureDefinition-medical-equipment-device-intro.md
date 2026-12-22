> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Medical Equipment Device [UZ Core Device](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-device.html) asosida bitta tibbiy uskuna kartasini JihozMed uskunalar hisobi tizimidan DHP ning Supplies komponentiga uzatadi. Karta uskunani nomlaydi, tasniflaydi, u qaysi tashkilot balansida turishi va qaysi bo'lim undan foydalanishini ko'rsatadi hamda u qanday sotib olinganini qayd etadi. U `owner` da balansda saqlovchi [Organization](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-organization.html) ga va `location` da bo'lim [Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html) iga havola qiladi. JihozMed ning har bir maydoni unga qanday moslanishi [Medical Equipment](medical-equipment.html) sahifasida ko'rsatilgan.

Uskuna ma'lumotnoma obyektidir: uni yaratishdan oldin JihozMed karta UUIDsi (`doc_id`) bo'yicha qidiring ([Mavjud Device ni topish](#finding) ga qarang) va ikkinchisini yaratish o'rniga topilgan kartani yangilang. UUID inventar raqami o'zgarganda ham o'zgarmaydi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi ham talab qilinmaydi, lekin sizning tizimingiz ma'lumotga ega bo'lganda har bir Must Support elementini to'ldirishi va qabul qilishda uni qayta ishlashi kerak. Bu inson o'qiy oladigan qisqacha bayon; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Medical Equipment Device quyidagilarga ega bo'lishi shart

Har bir uskunada JihozMed karta UUIDsi (`doc_id`) va JihozMed inventar raqami, har biri o'z tizimi bilan, holat, `type` da JihozMed [tibbiy uskunalar tasnifi](CodeSystem-device-classification-cs.html) dan aynan bitta kod va `owner` da uni balansida saqlovchi tashkilot bo'ladi. Bazaviy R5 Device ning o'zida majburiy elementlar yo'q.

#### Har bir Medical Equipment Device quyidagilarni qo'llab-quvvatlashi shart

- UzASBO inventar raqami;
- uskuna nomi va UzASBO da ro'yxatga olingan nomi;
- foydalanishga yaroqlilik holati (soz / nosoz);
- ishlab chiqaruvchi, ishlab chiqarilgan sana, xizmat muddati tugashi, seriya raqami va model;
- uskuna o'rnatilgan bo'lim;
- ishlab chiqaruvchi kompaniya mamlakati va ishlab chiqarilgan mamlakat;
- o'rnatilgan sana va kafolat tugash sanasi;
- o'zbek so'midagi narx va moliyalashtirish manbasi.

### Mavjud Device ni topish {#finding}

Avval doimiy JihozMed karta UUIDsi (`doc_id`) bo'yicha qidiring; inventar raqami o'zgarganda ham UUID o'zgarmaydi:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid%7C550e8400-e29b-41d4-a716-446655440000
```

Zarur bo'lsa, joriy JihozMed yoki UzASBO inventar raqami bo'yicha ham qidirish mumkin:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo%7C22122230006286
```

Tashkilot balansidagi uskunalar ro'yxatini olish uchun `organization` bo'yicha, bir turdagi uskunalarni topish uchun `type` dagi tasnif kodi bo'yicha qidiring:

```
GET [base]/Device?organization=Organization/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
```

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxa - [videokolonoskop namunasi](Device-example-medical-equipment-device-colonoscope.html).

#### Eng kichik uskuna

Profil JihozMed karta UUIDsi, JihozMed inventar raqami, `status`, bitta tasnif kodi va `owner` ni talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

`type` JihozMed da tanlangan eng quyi tasnif darajasini, odatda bandni (`meq-0003-*`) o'z ichiga oladi; faqat bo'lim yoki sinfgacha tasniflangan karta uning o'rniga `meq-0002-*` yoki `meq-0001-*` kodini yuboradi. Tasnif kodi `type` ning alohida kesimida turadi, shuning uchun uning yonida boshqa `type` elementida SNOMED CT uskuna turini yuborish mumkin.

#### Identifikatorlar {#identifier-slices}

Karta doimiy UUID va JihozMed inventar raqamini, har birini o'z tizimi bilan yuboradi. UzASBO inventar raqami ixtiyoriy. UZ Core Device `identifier` ni `system` bo'yicha kesimlarga ajratadi va profil unga uchta kesim qo'shadi:

| Kesim | Kardinallik | Tizim | JihozMed maydoni |
| :--- | :--- | :--- | :--- |
| `jihozmed` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed` | `inventory_number` |
| `jihozmedUuid` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid` | `doc_id` |
| `uzasbo` | 0..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo` | `inventory_number_uzasbo` |

Tizimlar [JihozMed inventar raqami](NamingSystem-jihozmed-inventory-number-system.html), [JihozMed karta UUIDsi](NamingSystem-jihozmed-card-uuid-system.html) va [UzASBO](NamingSystem-uzasbo-inventory-number-system.html) NamingSystem larida tavsiflangan. Qiymatlar matn sifatida yuboriladi. Kartada UzASBO raqami bo'lmasa, `uzasbo` kesimini yubormang; bo'sh qiymat yubormang.

#### Uskuna ma'lumotlarini qo'shish

UzASBO raqami, nomlar, yaroqlilik holati, ishlab chiqaruvchi ma'lumotlari, bo'lim va ishlab chiqaruvchi mamlakatini qo'shing. Ishlab chiqaruvchi mamlakati platforma qidira oladigan UZ Core `manufacturerCountry` xususiyatida uzatiladi:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
    "value": "22122230006286"
  } ],
  "displayName": "Videokolonoskop",
  "status": "active",
  "availabilityStatus": { "coding": [ {
    "system": "http://hl7.org/fhir/device-availability-status",
    "code": "available"
  } ] },
  "manufacturer": "UAB VILTECHMEDA",
  "manufactureDate": "2018-01-01",
  "expirationDate": "2034-03-31T19:00:00Z",
  "serialNumber": "AOP188527",
  "modelNumber": "VC-100",
  "name": [ { "value": "Videokolonoskop VC-100", "type": "user-friendly-name" } ],
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" },
  "location": { "reference": "Location/[id]" },
  "property": [ {
    "type": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/device-property-type-cs",
      "code": "manufacturer-country"
    } ] },
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  } ]
}
```

JihozMed da uskunaning uchta holati bor. "Ishchi holatda" `availabilityStatus` da `available` va `status` `active` sifatida yuboriladi. "Nosoz (ta'mir-talab)" `damaged` va `status` `active` sifatida yuboriladi, chunki uskuna ta'mirlangunga qadar foydalanishda qoladi. "Nosoz yoki yaroqsiz", shu jumladan hisobdan chiqarilgan uskuna, `damaged` va `status` `inactive` sifatida yuboriladi, chunki uskuna foydalanishdan chiqarilgan. JihozMed dagi matn `availabilityStatus.text` da uzatiladi.

#### Xarid ma'lumotlarini qo'shish

Qolgan JihozMed maydonlari ushbu qo'llanmaning kengaytmalarida uzatiladi. Moliyalashtirish manbasi UZ Core moliyalashtirish manbalari kodlarini o'z ichiga olgan [moliyalashtirish manbalari](ValueSet-acquisition-funding-source-vs.html) qiymatlar to'plamidan kod oladi. JihozMed o'zining moliyalashtirish manbasi qiymatlarini yuborishdan oldin shu kodlarga o'tkazadi va kartada manba bo'lmasa, kengaytmani yubormaydi:

<!-- CORE-RELEASE #228 -->

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/medical-equipment-device"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-country-of-origin",
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-installation-date",
    "valueDateTime": "2018-05-10"
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-warranty-date",
    "valueDateTime": "2023-01-01"
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-price",
    "valueMoney": { "value": 7431127, "currency": "UZS" }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/funding-source",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/financing-source-cs",
      "code": "fnncl-0001-00012"
    } ] }
  } ],
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid",
    "value": "550e8400-e29b-41d4-a716-446655440000"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

Narx har doim o'zbek so'mida (`UZS`) ko'rsatiladi, nol qiymatga ruxsat beriladi. To'liq karta [namunada](Device-example-medical-equipment-device-colonoscope.html) ko'rsatilgan.

[Tezkor boshlash](#quick-start) ga qarang.
