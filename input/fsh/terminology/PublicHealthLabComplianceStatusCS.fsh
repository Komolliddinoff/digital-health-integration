CodeSystem: PublicHealthLabComplianceStatusCS
Id: public-health-lab-compliance-status-cs
Title: "Public health laboratory compliance status"
Description: "How the LIS SES (sanitary and epidemiological laboratory information system) compares an indicator result with its norm. The backend computes the status; the codes are the values of the LIS `complianceStatus` field. UNKNOWN, NOT_APPLICABLE and an empty status are not pass or fail results."
* insert OriginalCodeSystemDraft(public-health-lab-compliance-status-cs)

* #COMPLIANT "Me'yorga mos"
  * ^definition = "The result satisfies the norm. Applies to quantitative, qualitative and vibration results."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Соответствует норме"
  * ^designation[+].language = #en
  * ^designation[=].value = "Compliant"
* #BELOW "Me'yordan past"
  * ^definition = "The value is less than the norm allows. Applies to quantitative and vibration results."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Ниже нормы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Below the norm"
* #ABOVE "Me'yordan yuqori"
  * ^definition = "The value is greater than the norm allows. Applies to quantitative and vibration results."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Выше нормы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Above the norm"
* #NON_COMPLIANT "Me'yorga mos emas"
  * ^definition = "The qualitative result differs from the expected outcome of the norm."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не соответствует норме"
  * ^designation[+].language = #en
  * ^designation[=].value = "Non-compliant"
* #UNCERTAIN "Shartli moslik"
  * ^definition = "The laboratory entered the qualitative result as uncertain; a recheck is needed."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Неопределённый результат"
  * ^designation[+].language = #en
  * ^designation[=].value = "Uncertain"
* #UNKNOWN "Noma'lum"
  * ^definition = "A comparison with the norm is expected, but the norm or the result is missing or invalid."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Неизвестно"
  * ^designation[+].language = #en
  * ^designation[=].value = "Unknown"
* #NOT_APPLICABLE "Qo'llanilmaydi"
  * ^definition = "The result is never compared with a norm, as for lighting measurements."
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не применимо"
  * ^designation[+].language = #en
  * ^designation[=].value = "Not applicable"
