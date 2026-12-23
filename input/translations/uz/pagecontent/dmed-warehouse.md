<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada klinika ombor tizimi DMED Sklad partiyalar, qoldiqlar, bo'lim talabnomalari va omborlar o'rtasidagi ko'chirishlarni DHP'ga FHIR resurslari sifatida qanday uzatishi tavsiflangan.

### Umumiy ma'lumot {#overview}

DMED Sklad klinikaning markaziy dorixona omboridagi va bo'lim omborlaridagi dori vositalarini hisobga oladi. Har bir ombor operatsiyasi - yetkazib beruvchidan kirim, bo'lim talabnomasi, omborlar o'rtasida ko'chirish, qaytarish, bemorlarda ishlatish yoki hisobdan chiqarish - DHP'ga alohida, atomar FHIR resurslari sifatida uzatiladi. Resurslar har bir bo'limda ko'rsatilgan DMED profillariga, qolgan hollarda esa [UZ Core](https://dhp.uz/fhir/core/uz/artifacts.html) profillariga mos keladi.

Dori vositasining o'zi uzpharminfo.uz qadoqlar guruhi identifikatori va GTIN bo'yicha aniqlanadi hamda ATC bo'yicha kodlanadi. Ro'yxatdan o'tgan dori vositalarini nomi, ro'yxat raqami yoki ATC kodi bo'yicha ochiq [dori vositalari reyestridan](https://uzpharm-control.uz/registry/drugs) topish mumkin. Statuslar, dori shakli, operatsiya turi va operatsiya sababi UZ Core kod tizimlaridan foydalanadi. DMED qoldiqni hisoblaydigan qadoq birliklari (ampula, flakon, blister, quti va hokazo) DMED'ga xos bo'lib, mahalliy kodlardan foydalanadi: [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) birlamchi qadoq birliklarini [UnitOfPrimaryPackageCS](CodeSystem-unit-of-primary-package-cs.html)dan, ikkilamchilarini esa [UnitOfSecondaryPackageCS](CodeSystem-unit-of-secondary-package-cs.html)dan oladi, [UnitOfPackageToSNOMEDCM](ConceptMap-unit-of-package-to-snomed-cm.html) esa ularni SNOMED CT bilan moslashtiradi. Partiyaning moliyalashtirish manbasi [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html)dan foydalanadi: UZ Core moliyalashtirish manbalari va [Medical Equipment](medical-equipment.html) integratsiyasi bilan umumiy bo'lgan mahalliy xarid moliyalashtirish manbalari.

Odatiy yozuv quyidagilarni bog'laydi: [dori vositasi](#registering-a-medicine), har bir partiya va ombor uchun bitta [partiya yozuvi](#recording-a-stock-lot), har bir operatsiyadan keyingi [qoldiq](#reporting-stock-balances), bo'lim tuzgan [talabnoma qatorlari](#requesting-stock) va zaxirani omborlar o'rtasida ko'chiradigan [ko'chirish va qaytarishlar](#transferring-stock). Har bir partiya, qoldiq va ko'chirish o'zi tegishli bo'lgan [omborni](#supporting-resources) ko'rsatadi. [Foydalanish holatlari](#use-cases) bo'limida har bir ombor operatsiyasi uchun qaysi resurslarni yuborish kerakligi keltirilgan.

<div>{% include dmed-warehouse-model-uz.svg %}</div><br clear="all"/>

### Dori vositasini ro'yxatga olish (Medication) {#registering-a-medicine}

Farmatsevtika qo'mitasi tomonidan ro'yxatga olingan dori preparati. Uni bir marta yuboring va har bir partiya hamda talabnoma qatoridan unga havola qiling; agar preparat DHP'da allaqachon mavjud bo'lsa, yangisini yubormasdan mavjud Medication'ga havola qiling.

Profil: [UZCoreMedication](https://dhp.uz/fhir/core/StructureDefinition-uz-core-medication.html)

Misol: [example-dmed-medication-diclofenac](Medication-example-dmed-medication-diclofenac.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| uzpharminfo.uz qadoqlar guruhi identifikatori | - | `48213` (`system` `https://uzpharminfo.uz/boxGroupId` sifatida belgilangan) | `identifier[uzpharmBoxGroupID]` |
| Qadoq GTIN'i | - | `04780001234562` (`system` `https://mobile-api.aslbelgisi.uz/gtin` sifatida belgilangan) | `identifier[globalTradeItemID]` |
| Status | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` | `status` |
| Dori vositasi (ATC) | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `ATC#M01AB05` (diclofenac), savdo nomi `ДИКЛОФЕНАК 75 мг/3 мл` `code.text`da | `code` |
| Dori shakli | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#SOL123` (inyeksiya uchun eritma) | `doseForm` |
| Faol modda | - | `Диклофенак натрия` | `ingredient.item.concept.text` |
| Dozasi | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `3` `mL` ga `75` `mg`, ikkalasi ham UCUM birligi | `ingredient.strengthRatio.numerator`, `ingredient.strengthRatio.denominator` |
| Ro'yxatdan o'tkazish guvohnomasi egasi | - | [Organization](#supporting-resources)ga havola | `marketingAuthorizationHolder` |

Dori shaklini UZ Core kodi bilan yuboring: [DMEDPrescriptionDoseFormToMedicationDoseformCM](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) uni har bir DMED dori shakli uchun ko'rsatadi.

### Partiyani hisobga olish (InventoryItem) {#recording-a-stock-lot}

Bitta InventoryItem - bitta omborda saqlanayotgan bitta dori vositasining bitta partiyasi. Partiyaning bir qismi boshqa omborga ko'chirilganda, qabul qiluvchi ombor xuddi shu seriya raqami va yaroqlilik muddatiga ega o'z InventoryItem'ini oladi, shunda har bir qoldiq va har bir ko'chirish aynan bitta omborning zaxirasiga ishora qiladi. InventoryItem partiya omborda turgan paytda o'zgarmaydigan ma'lumotlarni saqlaydi; mavjud miqdor [qoldiq](#reporting-stock-balances) sifatida yuboriladi.

Profil: [DMEDInventoryItem](StructureDefinition-dmed-inventoryitem.html)

Misollar: [example-dmed-inventory-item-lot](InventoryItem-example-dmed-inventory-item-lot.html) (markaziy dorixona ombori), [example-dmed-inventory-item-department-lot](InventoryItem-example-dmed-inventory-item-department-lot.html) (jarrohlik bo'limi ombori)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Partiya identifikatori | - | `b9f84812-4011-47ac-a15e-5ce82d90eef1` (majburiy; `system` `https://dhp.uz/fhir/core/sid/doc/uz/inventory-item` sifatida belgilangan) | `identifier[inventoryItem]` |
| Status | [InventoryItemStatusVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-status-vs.html) | `active` | `status` |
| Dori vositasi | - | [Medication](#registering-a-medicine)ga havola | `productReference` |
| Partiya saqlanayotgan ombor | - | [Location](#supporting-resources)ga havola | `instance.location` |
| Seriya raqami | - | `SER2026-09` | `instance.lotNumber` |
| Yaroqlilik muddati | - | `2028-12-31` | `instance.expiry` |
| Qadoq birligi | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `unit-of-primary-package-cs#pac-0001-00002` (Ampula) | `baseUnit` |
| Qadoqdagi birliklar soni | - | `10` | `netContent.value` |
| Moliyalashtirish manbasi | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Byudjet) | `extension[fundingSource]` |
| Mas'ul tashkilot | [InventoryItemResponsibleOrganizationRoleVS](https://dhp.uz/fhir/core/ValueSet-inventoryitem-responsible-organization-role-vs.html) | `inventoryitem-responsible-organization-role-cs#other` (Boshqa), [Organization](#supporting-resources)ga havola bilan | `responsibleOrganization.role`, `responsibleOrganization.organization` |

Moliyalashtirish manbasi required kuchi bilan bog'langan: AcquisitionFundingSourceVS'dan kod yuboring. Partiya to'liq ishlatilganda yoki hisobdan chiqarilganda `0` qoldiq yuboring va InventoryItem `status`ini `inactive` qiling.

### Qoldiqlarni yuborish (InventoryReport) {#reporting-stock-balances}

Har bir operatsiyadan keyin DMED Sklad u qoldirgan qoldiqni yuboradi: zaxirasi o'zgargan har bir ombor uchun bitta InventoryReport, `countType` `snapshot` bilan va har bir tegishli partiya uchun hozirgi mavjud miqdor bilan. Har bir hisobot o'zgarishni emas, qoldiqni saqlagani uchun takroriy xabar jami miqdorni o'zgartirmaydi. `operationType` zaxira kirganini yoki chiqqanini, `operationTypeReason` esa sababini ko'rsatadi; [Foydalanish holatlari](#use-cases) bo'limida har bir operatsiya uchun qiymatlar juftligi keltirilgan.

Profil: [DMEDInventoryReport](StructureDefinition-dmed-inventoryreport.html)

Misol: [example-dmed-inventory-report-snapshot](InventoryReport-example-dmed-inventory-report-snapshot.html) (ko'chirib jo'natishdan keyingi markaziy dorixona ombori)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Ombor tranzaksiyasi identifikatori | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` `https://dhp.uz/fhir/core/sid/doc/uz/inventory-report` sifatida belgilangan, element yuborilganda `system` va `value` majburiy) | `identifier[inventoryReport]` |
| Status | [InventoryReportStatusVS](https://dhp.uz/fhir/core/ValueSet-inventory-report-status-vs.html) | `active` | `status` |
| Hisob turi | [InventoryCountTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-count-type-vs.html) | `snapshot` (belgilangan) | `countType` |
| Operatsiya turi | [InventoryOperationTypeVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-type-vs.html) | `inventory-operation-type-cs#invop-0001-00002` (Chiqim) | `operationType` |
| Operatsiya sababi | [InventoryOperationReasonVS](https://dhp.uz/fhir/core/ValueSet-inventory-operation-reason-vs.html) | `inventory-operation-reason-cs#invrs-0001-00006` (Ko'chirib jo'natish) | `operationTypeReason` |
| Operatsiya vaqti | - | `2026-10-28T14:35:00Z` | `reportedDateTime` |
| Ombor mudiri yoki hamshira | - | [Practitioner](#supporting-resources)ga havola | `reporter` |
| Ombor | - | [Location](#supporting-resources)ga havola (majburiy) | `inventoryListing.location` |
| Partiya | - | [DMEDInventoryItem](#recording-a-stock-lot)ga havola | `inventoryListing.item.item.reference` |
| Operatsiyadan keyingi qoldiq | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `120` `unit-of-primary-package-cs#pac-0001-00002` (Ampula) | `inventoryListing.item.quantity` |

<!-- CORE-RELEASE #234 -->

Profil `countType`ni `snapshot` qilib belgilaydi: miqdor har doim ko'chirilgan miqdor emas, operatsiyadan keyingi qoldiq bo'ladi. Ko'chirilgan miqdor ko'chirish yoki qaytarishning [SupplyDelivery](#transferring-stock) resursida ko'rsatiladi. Ombor tranzaksiyasi identifikatori - qoldiqni hosil qilgan DMED tranzaksiyasi, [qoldiq hisoboti raqamlari](NamingSystem-uzb-inventory-report-number.html) nomlar tizimida.

### Bo'lim talabnomasi (SupplyRequest) {#requesting-stock}

Bo'lim markaziy dorixona omboridan dori vositalarini talabnoma hujjati bilan so'raydi. Hujjatning har bir qatori bitta SupplyRequest bo'lib, bitta hujjat qatorlari `extension[groupIdentifier]`da umumiy raqamga ega.

Profil: [DMEDSupplyRequest](StructureDefinition-dmed-supplyrequest.html)

Misol: [example-dmed-supply-request-line1](SupplyRequest-example-dmed-supply-request-line1.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Talabnoma qatori identifikatori | - | `019a4b70-1a2b-7c3d-8e4f-5a6b7c8d9e01` (`system` `https://dhp.uz/fhir/core/sid/doc/uz/supply-request` sifatida belgilangan, element yuborilganda `system` va `value` majburiy) | `identifier[request]` |
| Talabnoma hujjati raqami | - | `DMED-REQ-2026-00412` (`system` `https://dhp.uz/fhir/core/sid/doc/uz/supply-group` sifatida belgilangan, element yuborilganda `system` va `value` majburiy) | `extension[groupIdentifier]` |
| Status | [SupplyRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-request-status-vs.html) | `completed` | `status` |
| So'ralgan dori vositasi | - | [Medication](#registering-a-medicine)ga havola | `item.reference` |
| So'ralgan miqdor | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `50` `unit-of-primary-package-cs#pac-0001-00002` (Ampula) | `quantity` |
| Moliyalashtirish manbasi | [AcquisitionFundingSourceVS](ValueSet-acquisition-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00004` (Byudjet) | `extension[fundingSource]` |
| So'ralgan sana | - | `2026-10-28T09:15:00Z` | `authoredOn` |
| So'rovchi xodim | - | [Practitioner](#supporting-resources)ga havola | `requester` |
| Talabnoma yo'llangan ombor | - | [Location](#supporting-resources)ga havola | `deliverFrom` |
| So'rovchi ombor | - | [Location](#supporting-resources)ga havola | `deliverTo` |

Qator bo'lim uni bajaradigan ko'chirishni qabul qilguncha `active` bo'ladi va qabul qilinishi bilan, so'ralganidan kamroq berilgan bo'lsa ham, `completed` holatiga o'tadi. DMED qolgan miqdorni keyin yetkazmaydi: bo'limga u hali kerak bo'lsa, yangi talabnoma ochadi. Qisman berilgani so'ralgan `quantity` va ko'chirishdagi `suppliedItem.quantity` farqidan bilinadi. Bo'lim hech qanday ko'chirishdan oldin qaytarib olgan qator `cancelled` holatiga o'tadi.

### Ko'chirish va qaytarish (SupplyDelivery) {#transferring-stock}

Ko'chirish zaxirani bir ombordan boshqasiga o'tkazadi; qaytarish uni ortga yuboradi. Ikkalasi ham ko'chirilayotgan har bir partiya uchun bitta `suppliedItem`ga ega bitta SupplyDelivery. `suppliedItem.itemReference` zaxira chiqayotgan ombordagi partiyaga ishora qiladi, bu partiyani uning kirimigacha kuzatish imkonini beradi. Talabnomani bajaradigan ko'chirish `basedOn`da talabnoma qatorlarini ko'rsatadi; qaytarish esa sababini yetkazilgan pozitsiyada ko'rsatadi.

Profil: [DMEDSupplyDelivery](StructureDefinition-dmed-supplydelivery.html)

Misollar: [example-dmed-supply-delivery-transfer](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [example-dmed-supply-delivery-return](SupplyDelivery-example-dmed-supply-delivery-return.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Ko'chirish yoki qaytarish identifikatori | - | `019a4b75-6e10-7bd0-96da-b49b87531024` (`system` `https://dhp.uz/fhir/core/sid/doc/uz/supply-delivery` sifatida belgilangan, element yuborilganda `system` va `value` majburiy) | `identifier[delivery]` |
| Status | [SupplyDeliveryStatusVS](https://dhp.uz/fhir/core/ValueSet-supply-delivery-status-vs.html) | `completed` | `status` |
| Bajarilayotgan talabnoma qatori | - | [DMEDSupplyRequest](#requesting-stock)ga havola | `basedOn` |
| Zaxira chiqayotgan ombordagi partiya | - | [DMEDInventoryItem](#recording-a-stock-lot)ga havola | `suppliedItem.itemReference` |
| Ko'chirilgan miqdor | [UnitOfPackageVS](ValueSet-unit-of-package-vs.html) | `40` `unit-of-primary-package-cs#pac-0001-00002` (Ampula) | `suppliedItem.quantity` |
| Qaytarish sababi | [DMEDSupplyDeliveryReturnReasonVS](ValueSet-dmed-supplydelivery-return-reason-vs.html) | `dmed-supplydelivery-return-reason-cs#damaged` (Shikastlangan) ([qaytarish misoli](SupplyDelivery-example-dmed-supply-delivery-return.html)) | `suppliedItem.extension[returnReason]` |
| Qabul qilish vaqti | - | `2026-10-28T14:30:00Z` | `occurrenceDateTime` |
| Zaxira chiqayotgan ombor | - | [Location](#supporting-resources)ga havola | `extension[deliverFrom]` |
| Qabul qiluvchi ombor | - | [Location](#supporting-resources)ga havola | `destination` |
| Jo'natuvchi ombor egasi bo'lgan klinika | - | [Organization](#supporting-resources)ga havola | `supplier` |
| Qabul qiluvchi ombor egasi bo'lgan klinika | - | [Organization](#supporting-resources)ga havola | `receiver` |

Qabul qiluvchi ombor qabul qilishni tasdiqlaganda `status` `completed` bo'ladi, `occurrenceDateTime` esa shu tasdiqlash vaqti.

### Foydalanish holatlari {#use-cases}

Har bir ombor operatsiyasi quyidagi resurslar bilan yuboriladi. Misollar diklofenak ampulalarining bitta partiyasini, SER2026-09, markaziy dorixona omboriga kirimidan jarrohlik bo'limida ishlatilishigacha kuzatadi.

| Operatsiya | Yuboriladigan resurslar | Qoldiqning `operationType` va `operationTypeReason`i | Misol |
| :--- | :--- | :--- | :--- |
| Yetkazib beruvchidan kirim | Partiya uchun yangi [InventoryItem](#recording-a-stock-lot) (va DHP'da bo'lmasa, [Medication](#registering-a-medicine)), so'ngra qabul qiluvchi omborning qoldig'i | `invop-0001-00001` (Kirim), `invrs-0001-00004` (Yangi kirim) | [partiya](InventoryItem-example-dmed-inventory-item-lot.html), [qoldiq 160](InventoryReport-example-dmed-inventory-report-receipt.html) |
| Ombor DMED'ga o'tganda boshlang'ich qoldiq | Har bir partiya uchun InventoryItem, so'ngra barchasini sanab o'tuvchi bitta qoldiq | `invop-0001-00001` (Kirim), `invrs-0001-00003` (Boshlang'ich qoldiq) | - |
| Bo'lim talabnomasi | Har bir qator uchun bitta [SupplyRequest](#requesting-stock), umumiy hujjat raqami bilan | qoldiq yuborilmaydi: zaxira harakatlanmagan | [qator](SupplyRequest-example-dmed-supply-request-line1.html) |
| Bo'limga ko'chirish | Talabnoma qatorlariga `basedOn` bilan [SupplyDelivery](#transferring-stock), qabul qiluvchi omborda partiya bo'lmasa, u uchun InventoryItem, talabnoma qatorlari `status` `completed` bilan qayta, so'ngra har bir omborning qoldig'i | jo'natuvchi: `invop-0001-00002` (Chiqim), `invrs-0001-00006` (Ko'chirib jo'natish); qabul qiluvchi: `invop-0001-00001` (Kirim), `invrs-0001-00005` (Ko'chirib keltirish) | [40 ko'chirish](SupplyDelivery-example-dmed-supply-delivery-transfer.html), [bo'lim partiyasi](InventoryItem-example-dmed-inventory-item-department-lot.html), [jo'natuvchi qoldig'i 120](InventoryReport-example-dmed-inventory-report-snapshot.html), [qabul qiluvchi qoldig'i 40](InventoryReport-example-dmed-inventory-report-transfer-in.html) |
| Markaziy omborga qaytarish | Bo'lim partiyasidan markaziy omborga qaytarish sababi bilan SupplyDelivery, so'ngra har bir omborning qoldig'i | bo'lim: `invop-0001-00002` (Chiqim), `invrs-0001-00006` (Ko'chirib jo'natish); markaziy ombor: `invop-0001-00001` (Kirim), `invrs-0001-00007` (Omborga qaytarish) | [5 qaytarish](SupplyDelivery-example-dmed-supply-delivery-return.html) |
| Bemorlarda ishlatish | Omborning qoldig'i | `invop-0001-00002` (Chiqim), `invrs-0001-00009` (Berildi / ishlatildi) | [qoldiq 25](InventoryReport-example-dmed-inventory-report-consumption.html) |
| Hisobdan chiqarish | Omborning qoldig'i; hech narsa qolmasa, InventoryItem `inactive` | `invop-0001-00002` (Chiqim), `invrs-0001-00010` (Hisobdan chiqarish: muddati o'tgan), `invrs-0001-00011` (Hisobdan chiqarish: shikastlangan) yoki `invrs-0001-00012` (Hisobdan chiqarish: sifatsiz) | - |
| Yetkazib beruvchiga qaytarish | Omborning qoldig'i | `invop-0001-00002` (Chiqim), `invrs-0001-00008` (Yetkazib beruvchiga qaytarish) | - |
| Inventarizatsiya | Sanalgan miqdorlar bilan qoldiq | `invop-0001-00003` (O'zgarishsiz), `invop-0001-00001` (Kirim) yoki `invop-0001-00002` (Chiqim), `invrs-0001-00001` (Rejali inventarizatsiya) yoki `invrs-0001-00002` (Rejadan tashqari inventarizatsiya) bilan | - |
| Xato yuborilgan yozuvni tuzatish | Xuddi shu resurs `status` `entered-in-error` bilan qayta, so'ngra to'g'risi | - | - |

DMED bitta operatsiyaning barcha resurslarini bitta tranzaksiya Bundle'ida yuboradi: DHP ularni yo hammasini saqlaydi, yo birortasini ham saqlamaydi, shunda DHP'da qoldiqlarsiz ko'chirish yoki uni keltirib chiqargan ko'chirishsiz qoldiq bo'lmaydi.

### Yordamchi resurslar {#supporting-resources}

Bu resurslarga yuqoridagi yozuvlarda havola qilinadi.

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-central-warehouse](Location-example-dmed-central-warehouse.html) | Markaziy dorixona ombori (uning partiyalarining `instance.location`i, `inventoryListing.location`, talabnomaning `deliverFrom`i, ko'chirishning `extension[deliverFrom]`i, qaytarishning `destination`i) |
| Location | [UZCoreLocation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-location.html) | [example-dmed-department-warehouse](Location-example-dmed-department-warehouse.html) | Jarrohlik bo'limi ombori (uning partiyalarining `instance.location`i, `inventoryListing.location`, talabnomaning `deliverTo`si, ko'chirishning `destination`i, qaytarishning `extension[deliverFrom]`i) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | Ikkala omborning egasi bo'lgan klinika (omborlarning `managingOrganization`i, `supplier` va `receiver`, `responsibleOrganization.organization`); dori vositasi misolida ro'yxatdan o'tkazish guvohnomasi egasi ham |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-practitioner](Practitioner-example-practitioner.html) | Ombor mudiri yoki hamshira (`reporter`, `requester`) |
