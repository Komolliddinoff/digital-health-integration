Profile: ScreeningSpecimen
Parent: UZCoreSpecimen
Id: screening-specimen
Title: "Screening Specimen"
Description: "Breast or cervical specimen collected during screening."
* ^status = #active
* ^experimental = true

* identifier MS
* status MS
* type 1..1 MS
* type from ScreeningPathologySpecimenTypeVS (required)
* subject 1..1 MS
* collection MS
