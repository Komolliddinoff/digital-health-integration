ValueSet: PublicHealthLabDepartmentVS
Id: public-health-lab-department-vs
Title: "Public health laboratory departments"
Description: "Departments of the SES public health laboratories to which the LIS SES sends samples: the bacteriology, virology, parasitology, immunology and toxicology categories of UZ Core lab-categories-cs and the sanitary and hygiene, radiology and especially dangerous infections departments of PublicHealthLabDepartmentCS."
* insert IntegrationsValueSet(public-health-lab-department-vs)
* ^status = #draft
* ^experimental = true

* $lab-categories-cs#lab-category-08 "Bakteriologiya"
* $lab-categories-cs#lab-category-09 "Virusologiya"
* $lab-categories-cs#lab-category-10 "Parazitologiya"
* $lab-categories-cs#lab-category-05 "Immunologiya"
* $lab-categories-cs#lab-category-16 "Toksikologiya"
* include codes from system public-health-lab-department-cs
