Profile: MedicalEquipmentDevice
Parent: UZCoreDevice
Id: medical-equipment-device
Title: "Medical Equipment Device"
Description: "Integration profile for medical equipment cards transferred from the JihozMed system to the DHP Supplies component."
* ^status = #draft
* ^experimental = true

// identifier is sliced by system in UZ Core Device; JihozMed adds its card UUID and both inventory numbers.
* identifier 1..* MS
* identifier contains
    jihozmed 1..1 MS and
    jihozmedUuid 1..1 MS and
    uzasbo 0..1 MS
* identifier[jihozmed]
  * ^short = "JihozMed inventory number (inventory_number), which may change"
  * system 1..1 MS
  * system = $jihozmed-inventory-number
  * value 1..1 MS
* identifier[jihozmedUuid]
  * ^short = "JihozMed card UUID (doc_id), the permanent key for finding and updating the Device"
  * system 1..1 MS
  * system = $jihozmed-card-uuid
  * value 1..1 MS
* identifier[uzasbo]
  * ^short = "UzASBO inventory number (inventory_number_uzasbo); not sent when empty"
  * system 1..1 MS
  * system = $uzasbo-inventory-number
  * value 1..1 MS

* displayName ^short = "Equipment name (equipment_name)"

* status 1..1
* status ^short = "active | inactive | entered-in-error: inactive when JihozMed marks the device unusable or written off"
* availabilityStatus ^short = "available | damaged: damaged for both JihozMed faulty states (needs repair, unusable)"

* manufacturer ^short = "Manufacturer company (manufacturer)"
* manufactureDate 0..1
* manufactureDate ^short = "Manufacture date (manufacture_date)"
* expirationDate ^short = "End of service life (expired_at), in UTC"
* serialNumber ^short = "Serial number (serial_number)"
* modelNumber ^short = "Model (model)"

* name 0..1
* name ^short = "Equipment name registered in UzASBO (equipment_name_uzasbo)"
* name.type = #user-friendly-name

* type contains classification 1..1 MS
* type[classification] from DeviceClassificationVS (required)
* type[classification]
  * ^short = "Lowest selected classification level, usually the item (classification_id / section_id / paragraph_id)"
  * coding 1..1 MS
  * coding.system 1..1 MS
  * coding.system = $device-classification-cs
  * coding.code 1..1 MS

* owner 1..1
* owner ^short = "Organization that holds the device on its balance (organization)"
* location ^short = "Department where the device is installed (responsible_person_department), once JihozMed departments exist as Locations"

* property[manufacturerCountry] ^short = "Country of the manufacturer company (manufacturer_country)"

// CORE-RELEASE #228
* extension contains
    DeviceCountryOfOrigin named countryOfOrigin 0..1 MS and
    DeviceInstallationDate named installationDate 0..1 MS and
    DeviceWarrantyDate named warrantyDate 0..1 MS and
    DevicePrice named price 0..1 MS and
    FundingSourceExtension named fundingSource 0..1 MS
* extension[countryOfOrigin] ^short = "Country of manufacture (manufacture_country)"
* extension[installationDate] ^short = "Installation date (installation_date)"
* extension[warrantyDate] ^short = "Warranty end date (warranty_period)"
* extension[price] ^short = "Equipment price in UZS (equipment_price)"
* extension[fundingSource] ^short = "Funding source (funding_source); not sent when empty"


Instance: example-medical-equipment-device-colonoscope
InstanceOf: MedicalEquipmentDevice
Title: "Example Medical Equipment Device - Video Colonoscope"
Description: "Example device card from JihozMed: a video colonoscope bought in 2018 and in operating condition, with its inventory numbers, classification, price and funding source."
Usage: #example
* language = #uz

* identifier[jihozmed].system = $jihozmed-inventory-number
* identifier[jihozmed].value = "10001922"
* identifier[jihozmedUuid].system = $jihozmed-card-uuid
* identifier[jihozmedUuid].value = "550e8400-e29b-41d4-a716-446655440000"
* identifier[uzasbo].system = $uzasbo-inventory-number
* identifier[uzasbo].value = "22122230006286"

* displayName = "Videokolonoskop"
* status = #active
* availabilityStatus = $device-availability-status#available

* manufacturer = "UAB VILTECHMEDA"
* manufactureDate = "2018-01-01"
* expirationDate = "2034-03-31T19:00:00Z"
* serialNumber = "AOP188527"
* modelNumber = "VC-100"

* name.value = "Videokolonoskop VC-100"
* name.type = #user-friendly-name

* type[classification] = $device-classification-cs#meq-0003-00006 "Kolonofibroskoplar"
* type[classification].text = "Endoskopiya asboblari - Kolonofibroskoplar"
* type[+] = $sct#469849008 "Flexible video colonoscope"

* owner = Reference(Organization/example-organization)
* location = Reference(Location/example-medical-equipment-endoscopy-department)
* property[manufacturerCountry].valueCodeableConcept = $iso-3166#LT

// CORE-RELEASE #228
* extension[countryOfOrigin].valueCodeableConcept = $iso-3166#LT
* extension[installationDate].valueDateTime = "2018-05-10"
* extension[warrantyDate].valueDateTime = "2023-01-01"
* extension[price].valueMoney.value = 7431127
* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00012 "Grant"


Instance: example-medical-equipment-endoscopy-department
InstanceOf: UZCoreLocation
Title: "Example Location - Endoscopy Department"
Description: "Endoscopy department of the organization that holds the example JihozMed device; JihozMed names it in responsible_person_department."
Usage: #example
* language = #uz
* status = #active
* mode = #instance
* name = "Endoskopiya bo'limi"
* managingOrganization = Reference(Organization/example-organization)
