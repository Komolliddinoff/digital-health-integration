ValueSet: PublicHealthInspectionTypeVS
Id: public-health-inspection-type-vs
Title: "Public health inspection types"
Description: "Inspection types of the LIS SES sampling act, from PublicHealthInspectionTypeCS."
* insert IntegrationsValueSet(public-health-inspection-type-vs)
* ^status = #draft
* ^experimental = true

* include codes from system public-health-inspection-type-cs
