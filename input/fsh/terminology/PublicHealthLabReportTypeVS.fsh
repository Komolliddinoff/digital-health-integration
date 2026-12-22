ValueSet: PublicHealthLabReportTypeVS
Id: public-health-lab-report-type-vs
Title: "Public health laboratory report types"
Description: "Report types of the LIS SES public health laboratory examinations of water, air, soil and food, from the UZ Core lab-report-types-cs."
* insert IntegrationsValueSet(public-health-lab-report-type-vs)
* ^status = #draft
* ^experimental = true

* $lab-report-types-cs#lab-rep-132 "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
* $lab-report-types-cs#lab-rep-134 "Tuproq namunalarini tekshirish bo'yicha - sonli bayonnoma"
* $lab-report-types-cs#lab-rep-138 "Oziq-ovqat mahsulotlaridan olingan namunalarni tekshirish bo'yicha sonli bayonnoma"
// CORE-RELEASE #226: lab-rep-152 is not in uz.dhp.core 0.15.0
* $lab-report-types-cs#lab-rep-152 "Havo namunalarini tekshirish bo'yicha sonli bayonnoma"
