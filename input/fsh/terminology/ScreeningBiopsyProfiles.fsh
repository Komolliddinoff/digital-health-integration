Profile: ScreeningBreastBiopsyServiceRequest
Parent: ScreeningServiceRequest
Id: screening-breast-biopsy-service-request
Title: "Screening Breast Biopsy Service Request"
Description: "Specialized screening request for a breast biopsy subtype."
* ^status = #active
* ^experimental = true

* code 1..1 MS
* code from ScreeningBreastBiopsySubtypeVS (required)

Profile: ScreeningBreastBiopsyProcedure
Parent: Procedure
Id: screening-breast-biopsy-procedure
Title: "Screening Breast Biopsy Procedure"
Description: "Performed breast biopsy with a constrained biopsy subtype."
* ^status = #active
* ^experimental = true

* identifier MS
* status MS
* code 1..1 MS
* code from ScreeningBreastBiopsySubtypeVS (required)
* subject MS
* occurrence[x] MS
* performer MS

