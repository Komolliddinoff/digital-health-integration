CodeSystem: PublicHealthInspectionTypeCS
Id: public-health-inspection-type-cs
Title: "Public health inspection type"
Description: "Inspection types of the LIS SES for water, air, soil and food that the SES employee chooses in the \"Tekshiruv turi\" field of the sampling act. The inspection type decides which act templates the LIS SES offers."
* insert OriginalCodeSystemDraft(public-health-inspection-type-cs)

* #sanins-0001-00001 "Suvni tekshirish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Исследование воды"
  * ^designation[+].language = #en
  * ^designation[=].value = "Water testing"
* #sanins-0001-00002 "Havoni tekshirish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Исследование воздуха"
  * ^designation[+].language = #en
  * ^designation[=].value = "Air testing"
* #sanins-0001-00003 "Tuproq tekshiruvi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Исследование почвы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Soil testing"
* #sanins-0001-00004 "Oziq-ovqat mahsulotlar tekshirish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Исследование пищевых продуктов"
  * ^designation[+].language = #en
  * ^designation[=].value = "Food product testing"
