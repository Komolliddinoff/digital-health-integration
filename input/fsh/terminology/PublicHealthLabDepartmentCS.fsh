CodeSystem: PublicHealthLabDepartmentCS
Id: public-health-lab-department-cs
Title: "Public health laboratory department"
Description: "Departments of the SES public health laboratories in the LIS SES that the UZ Core lab-categories-cs code system does not cover. The other departments use lab-categories-cs codes."
* insert OriginalCodeSystemDraft(public-health-lab-department-cs)

* #sanlab-0001-00001 "Sanitariya-gigiyena laboratoriyasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Санитарно-гигиеническая лаборатория"
  * ^designation[+].language = #en
  * ^designation[=].value = "Sanitary and hygiene laboratory"
* #sanlab-0001-00002 "Radiologiya laboratoriyasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Радиологическая лаборатория"
  * ^designation[+].language = #en
  * ^designation[=].value = "Radiology laboratory"
* #sanlab-0001-00003 "O'ta xavfli infeksiyalar laboratoriyasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Лаборатория особо опасных инфекций"
  * ^designation[+].language = #en
  * ^designation[=].value = "Especially dangerous infections laboratory"
