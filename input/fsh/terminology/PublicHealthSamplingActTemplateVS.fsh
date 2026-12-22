ValueSet: PublicHealthSamplingActTemplateVS
Id: public-health-sampling-act-template-vs
Title: "Public health sampling act templates"
Description: "Act templates of the LIS SES sampling act: the UZ Core lab-report-types-cs water, food, air, microclimate and soil sampling acts."
* insert IntegrationsValueSet(public-health-sampling-act-template-vs)
* ^status = #draft
* ^experimental = true

* $lab-report-types-cs#lab-rep-116 "Suv namunasini olish dalolatnomasi"
* $lab-report-types-cs#lab-rep-117 "Oziq-ovkat mahsulotlaridan namunalar olish bo'yicha dalolatnoma"
// CORE-RELEASE #226: lab-rep-153, lab-rep-154 and lab-rep-155 are not in uz.dhp.core 0.15.0
* $lab-report-types-cs#lab-rep-153 "Havo namuna olish dalolatnomasi"
* $lab-report-types-cs#lab-rep-154 "AKT mikroiqlim"
* $lab-report-types-cs#lab-rep-155 "Tuproq namunasi olish dalolatnomasi"
