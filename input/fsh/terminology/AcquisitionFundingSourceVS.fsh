ValueSet: AcquisitionFundingSourceVS
Id: acquisition-funding-source-vs
Title: "Acquisition funding source"
Description: "Sources of funds used to finance the acquisition of medical supplies and products, used in the DMED warehouse and JihozMed integrations"
* insert IntegrationsValueSet(acquisition-funding-source-vs)

* include codes from system acquisition-funding-source-cs
* include codes from system $financing-source-cs

* ^experimental = true
* ^status = #draft