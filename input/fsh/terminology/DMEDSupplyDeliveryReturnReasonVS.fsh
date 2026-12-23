ValueSet: DMEDSupplyDeliveryReturnReasonVS
Id: dmed-supplydelivery-return-reason-vs
Title: "DMED SupplyDelivery return reason"
Description: "Reasons DMED Sklad can send for returning a supplied item."
* insert IntegrationsValueSet(dmed-supplydelivery-return-reason-vs)
* ^status = #draft
* ^experimental = true

* include codes from system dmed-supplydelivery-return-reason-cs
