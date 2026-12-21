<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada IS EMIZ tizimidagi tasdiqlangan yuqumli kasallik xabarnomasi FHIR resurslari sifatida qanday ifodalanishi tasvirlangan.

### Umumiy ma'lumot {#overview}

IS EMIZ - yuqumli kasalliklarni epidemiologik monitoring qilish milliy axborot tizimi. Tibbiyot muassasalari u orqali sanitariya-epidemiologiya xizmatiga ikki xil shoshilinch xabarnoma yuboradi: 058-shakl yuqumli kasallik, o'tkir zaharlanish yoki emlashdan keyingi o'zgacha reaksiya haqida, 058-1-shakl esa quturishga gumon qilingan hayvon tishlashi, tirnashi yoki so'lagi tegishi haqida. Xabarnoma yakuniy tashxis bilan tasdiqlanganda, IS EMIZ tashxis va uning sababini DHPga alohida, atomar FHIR resurslari sifatida qo'shadi. Resurslar har bir bo'limda ko'rsatilgan IS EMIZ profillariga, qolgan hollarda [UZ Core](https://dhp.uz/fhir/core/uz/artifacts.html) profillariga mos keladi.

Standart kodlar to'g'ridan-to'g'ri ishlatiladi: yakuniy tashxis uchun XKT-10, holatlar uchun HL7 kod tizimlari. Mahalliy kodlar kerak emas. Kasallikning taxminiy sababi, hayvon turi va hodisa joyi IS EMIZda erkin matn yoki uning o'z ma'lumotnomalaridagi nomlar bilan saqlanadi, shuning uchun ular izoh sifatida yuboriladi.

Odatdagi yozuv DHPda allaqachon mavjud [bemorni](#finding-the-patient), [tasdiqlangan tashxisni](#recording-the-diagnosis) va unga olib kelgan [ta'sirni](#recording-the-exposure) bog'laydi. Epidemiolog keyinroq infeksiya manbasini aniqlasa, u [ta'sir yozuviga qo'shiladi](#adding-the-source). Qaysi xabarnomalar DHPga borishi [ma'lumot qachon yuboriladi](#when-data-is-sent) bo'limida keltirilgan.

<div>{% include is-emiz-model-uz.svg %}</div><br clear="all"/>

### Bemorni topish (Patient) {#finding-the-patient}

IS EMIZ bemorni yaratmaydi va o'zgartirmaydi. U bemorni xabarnomadagi shaxsni tasdiqlovchi hujjatlar (`patient.identifiers[]`) bo'yicha jadvaldagi tartibda qidiradi va birinchi topilganini oladi.

Profil: [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html)

Misol: [example-salim](Patient-example-salim.html)

| Hujjat | IS EMIZ `typeCode` | Identifikator tizimi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Shaxsiy identifikatsiya raqami (JShShIR) | `NNUZB` | `https://dhp.uz/fhir/core/sid/pid/uz/ni` | `identifier[nationalId]` |
| ID-karta | `CZ` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Pasport | `PPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/local` | `identifier[passportLocal]` |
| Chet elga chiqish uchun biometrik pasport | `TPPN` | `https://dhp.uz/fhir/core/sid/pid/uz/ppn/intl` | `identifier[passportInternational]` |
| Tug'ilganlik guvohnomasi | `BCT` | `https://dhp.uz/fhir/core/sid/pid/uz/bct` | `identifier[birthCertificate]` |
| Haydovchilik guvohnomasi | `DL` | `https://dhp.uz/fhir/core/sid/pid/uz/dl` | `identifier[driversLicense]` |
| Xorijiy pasport | `FPPN` | Qidirilmaydi, o'rniga vaqtinchalik identifikator yuboriladi | - |

Qidiruv so'rovi: `GET [base]/Patient?identifier=[system]%7C[number]`. ID-karta va pasport DHPda bitta identifikator tizimida saqlanadi, shuning uchun ikkalasi bir xil qidiriladi.

Xorijiy pasportli bemor DHPda qidirilmaydi. Condition va AdverseEvent da havola o'rniga [IS EMIZ vaqtinchalik identifikatori](NamingSystem-is-emiz-temporary-patient.html) yuboriladi: `subject.identifier` da tizim `https://dhp.uz/fhir/core/sid/pid/uz/is-emiz-temp`, qiymat esa `TEMP-` bilan boshlanadi. `subject` da yo havola, yo shu identifikator yuboriladi, ikkalasi birga emas. Qarang: [example-is-emiz-058-foreign-patient-condition](Condition-example-is-emiz-058-foreign-patient-condition.html).

### Tasdiqlangan tashxisni qayd etish (Condition) {#recording-the-diagnosis}

Xabarnoma tasdiqlanayotganda tanlangan yakuniy tashxis. Bitta xabarnomadan bitta Condition hosil bo'ladi. Dastlabki tashxis yuborilmaydi.

Profil: [IsEmizCondition](StructureDefinition-is-emiz-condition.html)

Misol: [example-is-emiz-058-condition](Condition-example-is-emiz-058-condition.html) (058-shakl), [example-is-emiz-058-1-condition](Condition-example-is-emiz-058-1-condition.html) (058-1-shakl)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Xabarnoma raqami (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, qiymat `058-273` yoki `058-1-3`, use `official` | `identifier[isEmiz]` |
| Klinik holat | [ClinicalStatusVS](https://dhp.uz/fhir/core/ValueSet-clinical-status-vs.html) | `condition-clinical#active` (Faol, o'zgarmas) | `clinicalStatus` |
| Xabarnoma tasdiqlangan (`status` = `APPROVED`) | [ConditionVerificationStatusVS](https://dhp.uz/fhir/core/ValueSet-condition-verification-status-vs.html) | `condition-ver-status#confirmed` (Tasdiqlangan, o'zgarmas) | `verificationStatus` |
| Yakuniy tashxis kodi (`diagnosisInfo.finalIcd10Code`) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#A08.0` (Rotaviral enteritis) | `code.coding` |
| Yakuniy tashxis nomi (`diagnosisInfo.finalIcd10Name`) | - | `Rotavirusli enterit` | `code.text` |
| Bemor | - | [Patient](#finding-the-patient) ga havola yoki vaqtinchalik identifikator | `subject` |
| 058-shakl: kasallangan sana (`dateInfo.diseaseDate`) | - | `2026-11-24` | `onsetDateTime` |
| 058-1-shakl: tishlash sanasi va vaqti (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `onsetDateTime` |
| Tasdiqlangan sana va vaqt (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |

Tashxis nomi va `onsetDateTime` dan boshqa hamma qatorlar majburiy. IS EMIZdagi tashxis nomi qaysi tilda kiritilgan bo'lsa, shu tilda `code.text` da yuboriladi. `code.coding.display` majburiy emas, yuborilsa, kodning XKT-10 dagi nomi bo'lishi kerak: u yerga o'zbekcha yoki ruscha nom yozilsa, validatsiya xatosi chiqadi.

DHP takroriy tashxislarni o'zi qidirmaydi, shuning uchun Condition yaratishdan oldin bemorning shu XKT-10 kodli faol tashxislarini qidiring:

- Topilsa, masalan DMEDdan kelgan bo'lsa, uni yangilang. Xabarnoma raqamini uning identifikatorlariga qo'shing va faqat bo'sh elementlarni to'ldiring. Boshqa tizim kiritgan qiymatlar almashtirilmaydi, ertaroq `onsetDateTime` va `recordedDate` saqlanadi.
- Topilmasa, yangi Condition yarating.

Xorijiy pasportli bemorda qidirish uchun Patient resursi yo'q, shuning uchun Condition bu qidiruvsiz yaratiladi.

IS EMIZ tishlash sanasi va vaqtini mintaqasiz saqlaydi, shuning uchun Toshkent mintaqasi `+05:00` qo'shiladi.

### Ta'sirni qayd etish (AdverseEvent) {#recording-the-exposure}

Kasallik nima bilan bog'liqligi: 058-shaklda infeksiyaning taxminiy manbai, 058-1-shaklda hayvon bilan kontakt. Tashxisga `resultingEffect` orqali havola qiladi.

Profil: [IsEmizAdverseEvent](StructureDefinition-is-emiz-adverseevent.html)

Misol: [example-is-emiz-058-adverse-event](AdverseEvent-example-is-emiz-058-adverse-event.html) (058-shakl), [example-is-emiz-058-1-adverse-event](AdverseEvent-example-is-emiz-058-1-adverse-event.html) (058-1-shakl)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Xabarnoma raqami (`id`) | [NamingSystem](NamingSystem-is-emiz-notification.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/is-emiz`, qiymat `058-273` yoki `058-1-3`, use `official` | `identifier[isEmiz]` |
| Holat | [AdverseEventStatusVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-status-vs.html) | `event-status#completed` (Yakunlangan, o'zgarmas) | `status` |
| Haqiqiy yoki ehtimoliy hodisa | [AdverseEventActualityVS](https://dhp.uz/fhir/core/ValueSet-adverse-event-actuality-vs.html) | `adverse-event-actuality#actual` (Nojo‘ya hodisa, o'zgarmas) | `actuality` |
| Bemor | - | [Patient](#finding-the-patient) ga havola yoki vaqtinchalik identifikator | `subject` |
| Tashxis | - | [Condition](#recording-the-diagnosis) ga havola | `resultingEffect` |
| Tasdiqlangan sana va vaqt (`approvalInfo.approvedAt`) | - | `2026-12-03T17:05:12+05:00` | `recordedDate` |
| 058-shakl: kasallikning taxminiy sababi (`epidemicInfo.diseaseCause`) | - | `Bog‘cha oshxonasidagi sut mahsuloti` | `note.text` |
| 058-1-shakl: tishlash sanasi va vaqti (`incidentInfo.injuryDateTime`) | - | `2026-11-20T09:40:00+05:00` | `occurrenceDateTime` |
| 058-1-shakl: hayvon turi (`animalInfo.animalType`) | - | `Hayvon turi: Kemiruvchilar` | `note.text`, `Hayvon turi: ` prefiksi bilan |
| 058-1-shakl: hodisa joyi (`incidentInfo.injuryRegionCode`, `injuryDistrictCode`, `injuryAddress`) | - | `Hodisa joyi: Toshkent shahri, Chilonzor tumani, Bunyodkor ko‘chasi` | `note.text`, `Hodisa joyi: ` prefiksi bilan |

Identifikator, `status`, `actuality`, `subject`, `resultingEffect` va `recordedDate` majburiy. Hayvon, viloyat va tuman nomi bilan yuboriladi, ularning IS EMIZ kodlari yuborilmaydi. Har bir ma'lumot alohida `note` ga yoziladi.

AdverseEvent yaratishdan oldin shu Condition ga havola qiladigan yozuv bor-yo'qligini tekshiring. Uni boshqa tizim yozgan bo'lsa, ikkinchisini yaratmang: topilgan yozuvning `id` sini xabarnoma bilan birga saqlang.

### Epidemiolog aniqlagan manbani qo'shish {#adding-the-source}

Shifokor yozgan taxminiy sababni xabarnoma yuborilgandan keyin tahrirlab bo'lmaydi. Epidemiolog aniqlagan manba 058-shakl xabarnomasiga biriktirilgan epidemiologik kartada saqlanadi va karta tasdiqlanganda AdverseEvent ga qo'shiladi.

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Kasallik manbai haqida ma'lumot (karta: `diseaseSourceInfo`) | - | `Epidemiolog: bog‘cha oshxonasiga 22.11 kuni keltirilgan sut partiyasi; namunada rotavirus aniqlandi` | yangi `note.text`, `Epidemiolog: ` prefiksi bilan |
| Karta yakunlangan sana (karta: `completedDate`) | - | `2026-12-07` | shu izohning `note.time` elementi |

AdverseEvent ni o'qing, izohni mavjudlaridan keyin qo'shing va resursni to'liq holda `PUT` va `If-Match` bilan qaytaring. Undagi boshqa hech narsa o'zgarmaydi. Bir nechta karta biriktirilgan bo'lsa, har bir tasdiqlangan karta o'z izohini qo'shadi. Karta xabarnomadan oldin tasdiqlangan bo'lsa, izoh AdverseEvent yaratilayotganda birga yuboriladi. Manba haqida ma'lumot yozilmagan karta bo'yicha hech narsa yuborilmaydi.

### Ma'lumot qachon yuboriladi {#when-data-is-sent}

Faqat IS EMIZning o'zida yaratilgan xabarnomalar (`source` = `MANUAL`) avtomatik ravishda, bir marta yuboriladi. Tasdiqlangan xabarnomani tahrirlab, bekor qilib yoki o'chirib bo'lmaydi.

| IS EMIZdagi hodisa | DHPga nima yuboriladi |
| :--- | :--- |
| Xabarnoma yangi, yuborilgan, qabul qilingan yoki unga kartalar biriktirilgan (`NEW`, `SENT`, `ACCEPTED`, `CARD_LINKED`) | Hech narsa, tashxis hali tasdiqlanmagan |
| Xabarnoma bekor qilingan (`CANCELED`) yoki o'chirilgan | Hech narsa |
| Xabarnoma tasdiqlangan (`APPROVED`) | Patient qidiruvi (xorijiy pasportdan tashqari), keyin Condition, keyin AdverseEvent |
| 058-shakl xabarnomasining epidemiologik kartasi tasdiqlangan (`APPROVED`) | AdverseEvent ga yangi izoh |
| Xabarnoma DMEDdan kelgan (`source` = `DMED`) | Hech narsa, tashxisni DMED o'zi yuboradi |
| Xabarnoma boshqa manbadan kelgan (`INTEGRATION`, `LOCAL`, `HEPATITIS`) | Hech narsa |

So'rovlarni shu tartibda yuboring, chunki har bir resurs oldingisiga havola qiladi. DHP har bir resurs uchun qaytargan `id` ni xabarnoma bilan birga saqlang: zanjir uzilsa, birinchi yuborilmagan resursdan davom eting.

### Yordamchi resurslar {#supporting-resources}

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-salim](Patient-example-salim.html) | Xabarnoma kim haqida ekanligi (Condition va AdverseEvent ning `subject` elementi) |
