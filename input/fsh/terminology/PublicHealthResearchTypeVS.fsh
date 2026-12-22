ValueSet: PublicHealthResearchTypeVS
Id: public-health-research-type-vs
Title: "Public health research types"
Description: "What a public health laboratory examines in the LIS SES: food, air, soil or water, as SNOMED CT substances, with Uzbek and Russian translations in the substance-names-snomed-cs supplement."
* insert IntegrationsValueSet(public-health-research-type-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/substance-names-snomed-cs"

* $sct#255620007 "Food"
* $sct#15158005 "Air"
* $sct#415555003 "Soil"
* $sct#11713004 "Water"
