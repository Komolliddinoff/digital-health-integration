CodeSystem: DMEDSupplyDeliveryReturnReasonCS
Id: dmed-supplydelivery-return-reason-cs
Title: "DMED SupplyDelivery return reason"
Description: "Reasons for returning a supplied item, exactly as DMED Sklad sends them. A user picks one of the manual reasons when returning goods; DMED sets the service reason itself when it returns stock automatically."
* insert OriginalCodeSystemDraft(dmed-supplydelivery-return-reason-cs)

* #damaged "Shikastlangan"
  * ^definition = "The item was damaged."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Повреждено"
  * ^designation[+].language = #en
  * ^designation[=].value = "Damaged"
* #expired "Yaroqlilik muddati o'tgan"
  * ^definition = "The shelf life of the item has expired."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Истёк срок годности"
  * ^designation[+].language = #en
  * ^designation[=].value = "Expired"
* #wrong_order "Noto'g'ri buyurtma"
  * ^definition = "The item was ordered or delivered by mistake."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ошибочный заказ"
  * ^designation[+].language = #en
  * ^designation[=].value = "Wrong order"
* #other "Boshqa sabab"
  * ^definition = "Another reason picked by the user. A short explanation, when there is one, goes in CodeableConcept.text."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другая причина"
  * ^designation[+].language = #en
  * ^designation[=].value = "Other reason"
* #subcentral_deactivation "Subsentral ombor faolsizlantirilgani sababli avtomatik qaytarish"
  * ^definition = "Automatic return that DMED creates when a sub-central warehouse is deactivated."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Автоматический возврат при деактивации субцентрального склада"
  * ^designation[+].language = #en
  * ^designation[=].value = "Automatic return on sub-central warehouse deactivation"
