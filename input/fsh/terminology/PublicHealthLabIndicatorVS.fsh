ValueSet: PublicHealthLabIndicatorVS
Id: public-health-lab-indicator-vs
Title: "Public health laboratory indicators"
Description: "Indicators that the LIS SES laboratories measure in water, air, soil and food samples."
* insert IntegrationsValueSet(public-health-lab-indicator-vs)
* ^status = #draft
* ^experimental = true

* include codes from system https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-lab-indicator-cs
