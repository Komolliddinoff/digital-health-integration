<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifa JihozMed tizimidagi tibbiy uskunalar hisobi yozuvlari FHIR resurslari sifatida qanday ifodalanishini tavsiflaydi. JihozMed har bir jismoniy uskuna uchun bitta hisob yozuvini, ya'ni uskuna kartasini yuritadi va har bir karta bitta Device resursiga aylanadi.

### Umumiy ma'lumot {#overview}

JihozMed - Sog'liqni saqlash vazirligining tibbiy uskunalar hisobi tizimi. Har bir karta tibbiyot tashkiloti balansidagi bitta uskunani tavsiflaydi: uning inventar raqamlari, nomi, tasnifi, ishlab chiqaruvchisi, holati, undan foydalanadigan bo'lim va u qanday sotib olingani. JihozMed har bir kartani DHP ning Supplies komponentiga quyida havola qilingan profilga, qolgan qismida esa [UZ Core](https://dhp.uz/fhir/core/uz/artifacts.html) profillariga mos Device sifatida yuboradi.

Standart tushuncha mavjud bo'lsa, u to'g'ridan-to'g'ri ishlatiladi: uskuna holati uchun HL7 [`device-status`](https://dhp.uz/fhir/core/uz/ValueSet-device-status-vs.html) va [`device-availability-status`](https://dhp.uz/fhir/core/uz/ValueSet-device-availability-status-vs.html), mamlakatlar uchun ISO 3166 va valyuta uchun ISO 4217. O'zbekistondagi uskunalar hisobiga xos tushunchalar o'zbek, rus va ingliz tillaridagi nomlari bilan lokal kod tizimlaridan foydalanadi: 28.02.2025 dagi uch darajali [tibbiy uskunalar tasnifi](CodeSystem-device-classification-cs.html) va UZ Core moliyalashtirish manbalari kodlari bilan birga [moliyalashtirish manbalari](ValueSet-acquisition-funding-source-vs.html). Tasnif yonida SNOMED CT uskuna turini yuborish mumkin.

Karta quyidagilarni bog'laydi: [uskuna](#recording-a-device-device)ning o'zi, u o'rnatilgan [bo'lim](#recording-the-department-location) va uni balansida saqlovchi [tashkilot](#supporting-resources).

<div>{% include medical-equipment-model-uz.svg %}</div><br clear="all"/>

### Uskunani qayd etish (Device) {#recording-a-device-device}

Uskuna kartasining o'zi. Bitta Device tashkilot balansida turgan vaqt davomida bitta jismoniy uskunani ifodalaydi; karta o'zgarganda JihozMed uni yangilaydi.

Profil: [MedicalEquipmentDevice](StructureDefinition-medical-equipment-device.html)

Misol: [example-medical-equipment-device-colonoscope](Device-example-medical-equipment-device-colonoscope.html)

<!-- CORE-RELEASE #228 -->

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| JihozMed inventar raqami (`inventory_number`) | [NamingSystem](NamingSystem-jihozmed-inventory-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed`, qiymat `10001922` | `identifier[jihozmed]` |
| JihozMed karta UUIDsi (`doc_id`) | [NamingSystem](NamingSystem-jihozmed-card-uuid-system.html) | tizim `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed-uuid`, qiymat `550e8400-e29b-41d4-a716-446655440000` | `identifier[jihozmedUuid]` |
| UzASBO inventar raqami (`inventory_number_uzasbo`) | [NamingSystem](NamingSystem-uzasbo-inventory-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo`, qiymat `22122230006286` | `identifier[uzasbo]` |
| Uskuna nomi (`equipment_name`) | - | `Videokolonoskop` | `displayName` |
| UzASBO da ro'yxatga olingan nom (`equipment_name_uzasbo`) | [DeviceNameTypeVS](https://dhp.uz/fhir/core/uz/ValueSet-device-name-type-vs.html) | `Videokolonoskop VC-100`, tur `user-friendly-name` | `name.value`, `name.type` |
| Karta holati | [DeviceStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-device-status-vs.html) | `active` | `status` |
| Uskuna holati | [DeviceAvailabilityStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-device-availability-status-vs.html) | `device-availability-status#available` | `availabilityStatus` |
| Tasnif (`classification_id`, `section_id`, `paragraph_id`) | [DeviceClassificationVS](ValueSet-device-classification-vs.html) | `device-classification-cs#meq-0003-00006` (Kolonofibroskoplar) | `type[classification]` |
| Uskuna turi | [DeviceTypeVS](https://dhp.uz/fhir/core/uz/ValueSet-device-type-vs.html) | `SNOMED CT#469849008` (Flexible video colonoscope) | `type` |
| Ishlab chiqaruvchi (`manufacturer`) | - | `UAB VILTECHMEDA` | `manufacturer` |
| Ishlab chiqarilgan sana (`manufacture_date`) | - | `2018-01-01` | `manufactureDate` |
| Xizmat muddati tugashi (`expired_at`) | - | `2034-03-31T19:00:00Z` | `expirationDate` |
| Seriya raqami (`serial_number`) | - | `AOP188527` | `serialNumber` |
| Model (`model`) | - | `VC-100` | `modelNumber` |
| Uskunani balansida saqlovchi tashkilot (`organization`) | - | [Organization](#supporting-resources) ga havola | `owner` |
| Bo'lim (`responsible_person_department`) | - | [Location](#recording-the-department-location) ga havola | `location` |
| Ishlab chiqaruvchi kompaniya mamlakati (`manufacturer_country`) | [ISO 3166](https://dhp.uz/fhir/core/uz/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `property[manufacturerCountry].valueCodeableConcept` |
| Ishlab chiqarilgan mamlakat (`manufacture_country`) | [ISO 3166](https://dhp.uz/fhir/core/uz/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `extension[countryOfOrigin]` |
| O'rnatilgan sana (`installation_date`) | - | `2018-05-10` | `extension[installationDate]` |
| Kafolat tugash sanasi (`warranty_period`) | - | `2023-01-01` | `extension[warrantyDate]` |
| Narx (`equipment_price`) | - | `7431127` UZS | `extension[price]` |
| Moliyalashtirish manbasi (`funding_source`) | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00012` (Grant) | `extension[fundingSource]` |

JihozMed karta UUIDsi va inventar raqami, holat, tasnif hamda balansda saqlovchi tashkilot har doim yuboriladi. Ishlab chiqarilgan sana ixtiyoriy, chunki u JihozMed dagi har bir kartada mavjud emas. Kartada UzASBO raqami, UzASBO dagi nom va moliyalashtirish manbasi bo'lmasa, ular yuborilmaydi. Fotosurat (`images`), shartnoma, hisob-faktura va karta yaratilgan sana (`created_at`) yuborilmaydi, chunki ular Supplies ning hech bir ssenariysida kerak emas.

JihozMed karta UUIDsi (`doc_id`) inventar raqami o'zgarganda Device ni topish va yangilash uchun doimiy kalitdir. JihozMed inventar raqami alohida identifikator bo'lib qoladi; UzASBO inventar raqami mavjud bo'lsa, u ham o'z tizimi bilan yuboriladi. Bo'sh UzASBO raqami yuborilmaydi. Kesimlar [profil sahifasida](StructureDefinition-medical-equipment-device.html#identifier-slices) tushuntirilgan.

`type[classification]` JihozMed da tanlangan eng quyi tasnif darajasini, odatda bandni (`meq-0003-*`) o'z ichiga oladi. PET/KT apparatlari `meq-0003-00082` (Pozitron-emission tomograflar (PET)) kodi ostida hisobga olinadi.

JihozMed da uskunaning uchta holati bor. "Ishchi holatda" `availabilityStatus` da `available` va `status` `active` sifatida yuboriladi. "Nosoz (ta'mir-talab)" `damaged` va `status` `active` sifatida yuboriladi, chunki uskuna ta'mirlangunga qadar foydalanishda qoladi. "Nosoz yoki yaroqsiz", shu jumladan hisobdan chiqarilgan uskuna, `damaged` va `status` `inactive` sifatida yuboriladi, chunki uskuna foydalanishdan chiqarilgan. JihozMed dagi matn `availabilityStatus.text` da uzatiladi.

JihozMed o'zining moliyalashtirish manbasi qiymatlarini yuborishdan oldin [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) kodlariga o'tkazadi: mos kod bo'lsa UZ Core moliyalashtirish manbalari kodlariga, UZ Core da yo'q manbalar uchun esa lokal [moliyalashtirish manbalari](CodeSystem-acquisition-funding-source-cs.html) kodlariga.

JSON [profil sahifasida](StructureDefinition-medical-equipment-device.html) bosqichma-bosqich quriladi.

### Bo'limni qayd etish (Location) {#recording-the-department-location}

Uskunadan foydalanadigan bo'lim uskunaning `location` i havola qiladigan Location bo'lib, uni balansda saqlovchi tashkilot boshqaradi. JihozMed bo'limni `responsible_person_department` da matn sifatida saqlaydi, shuning uchun `location` tashkilot bo'limlari DHP da Location sifatida mavjud bo'lgandan keyin yuboriladi.

Profil: [UZCoreLocation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)

Misol: [example-medical-equipment-endoscopy-department](Location-example-medical-equipment-endoscopy-department.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Bo'lim nomi | - | `Endoskopiya bo'limi` | `name` |
| Holat | [LocationStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-location-status-vs.html) | `active` | `status` |
| Aniq joy yoki tur | - | `instance` | `mode` |
| Bo'lim tegishli tashkilot | - | [Organization](#supporting-resources) ga havola | `managingOrganization` |

### Yordamchi resurslar {#supporting-resources}

Yuqoridagi yozuvlar ushbu resurslarga havola qiladi. Har bir havola tegishli UZ Core profili bilan cheklangan.

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | Uskunani balansida saqlovchi (`owner`) va bo'limni boshqaruvchi (`Location.managingOrganization`) tashkilot |
