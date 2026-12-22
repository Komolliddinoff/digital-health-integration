Instance: public-health-lab-indicator-to-standard
InstanceOf: ConceptMap
Usage: #definition
Title: "Public Health Laboratory Indicator to SNOMED CT and LOINC"
Description: "Maps the LIS SES laboratory indicators to SNOMED CT substances and organisms and to LOINC tests. Only exact name matches are mapped; most indicators have no standard code. A SNOMED CT target is the substance or organism that the indicator measures (related-to). A LOINC target is a test for one sample type, such as water, air or food, so the indicator is broader than the test: use it as an extra coding on `Observation.component.code` only when the sample matches."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/public-health-lab-indicator-to-standard"
* name = "PublicHealthLabIndicatorToStandard"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* sourceScopeCanonical = "https://terminology.dhp.uz/fhir/integrations/ValueSet/public-health-lab-indicator-vs"

* group[+].source = Canonical(PublicHealthLabIndicatorCS)
* group[=].target = $sct

* group[=].element[+].code = #sanind-0001-00005
* group[=].element[=].display = "Dezoksinivalenol"
* group[=].element[=].target[+].code = #46861006
* group[=].element[=].target[=].display = "Deoxynivalenol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00008
* group[=].element[=].display = "Patulin"
* group[=].element[=].target[+].code = #70069007
* group[=].element[=].target[=].display = "Patulin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00009
* group[=].element[=].display = "Zeoralenon"
* group[=].element[=].target[+].code = #73741007
* group[=].element[=].target[=].display = "Zearalenone"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00010
* group[=].element[=].display = "Sitrinin"
* group[=].element[=].target[+].code = #67538004
* group[=].element[=].target[=].display = "Citrinin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00020
* group[=].element[=].display = "Qalay"
* group[=].element[=].target[+].code = #12597001
* group[=].element[=].target[=].display = "Tin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00033
* group[=].element[=].display = "Melamin"
* group[=].element[=].target[+].code = #432247008
* group[=].element[=].target[=].display = "Melamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00036
* group[=].element[=].display = "Akrilonitril"
* group[=].element[=].target[+].code = #62915004
* group[=].element[=].target[=].display = "Acrylonitrile"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00038
* group[=].element[=].display = "Simob"
* group[=].element[=].target[+].code = #45262002
* group[=].element[=].target[=].display = "Mercury"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00042
* group[=].element[=].display = "Acephate"
* group[=].element[=].target[+].code = #125702005
* group[=].element[=].target[=].display = "Acephate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00047
* group[=].element[=].display = "Aldicarb"
* group[=].element[=].target[+].code = #65246003
* group[=].element[=].target[=].display = "Aldicarb"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00052
* group[=].element[=].display = "Amitraz"
* group[=].element[=].target[+].code = #96324009
* group[=].element[=].target[=].display = "Amitraz"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00054
* group[=].element[=].display = "Azinphos-Methyl"
* group[=].element[=].target[+].code = #14674009
* group[=].element[=].target[=].display = "Azinphos-methyl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00063
* group[=].element[=].display = "Bifenthrin"
* group[=].element[=].target[+].code = #416245005
* group[=].element[=].target[=].display = "Bifenthrin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00068
* group[=].element[=].display = "Margimush"
* group[=].element[=].target[+].code = #47809000
* group[=].element[=].target[=].display = "Arsenic"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00069
* group[=].element[=].display = "Qoʻrgʻoshin"
* group[=].element[=].target[+].code = #88488004
* group[=].element[=].target[=].display = "Lead"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00073
* group[=].element[=].display = "Chlorothalonil"
* group[=].element[=].target[+].code = #24102007
* group[=].element[=].target[=].display = "Chlorothalonil"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00077
* group[=].element[=].display = "Carbofuran"
* group[=].element[=].target[+].code = #73386007
* group[=].element[=].target[=].display = "Carbofuran"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00078
* group[=].element[=].display = "Carbendazim"
* group[=].element[=].target[+].code = #61581006
* group[=].element[=].target[=].display = "Carbendazim"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00079
* group[=].element[=].display = "Carbaryl"
* group[=].element[=].target[+].code = #9021002
* group[=].element[=].target[=].display = "Carbaryl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00080
* group[=].element[=].display = "Captan"
* group[=].element[=].target[+].code = #53673006
* group[=].element[=].target[=].display = "Captan"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00082
* group[=].element[=].display = "Chlorpropham"
* group[=].element[=].target[+].code = #88001004
* group[=].element[=].target[=].display = "Chlorpropham"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00083
* group[=].element[=].display = "Chlorpyrifos"
* group[=].element[=].target[+].code = #31480004
* group[=].element[=].target[=].display = "Chlorpyrifos"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00087
* group[=].element[=].display = "Clothianidin"
* group[=].element[=].target[+].code = #429463008
* group[=].element[=].target[=].display = "Clothianidin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00101
* group[=].element[=].display = "Deltamethrin"
* group[=].element[=].target[+].code = #90670002
* group[=].element[=].target[=].display = "Deltamethrin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00102
* group[=].element[=].display = "Dicamba"
* group[=].element[=].target[+].code = #51148000
* group[=].element[=].target[=].display = "Dicamba"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00103
* group[=].element[=].display = "Dichlobenil"
* group[=].element[=].target[+].code = #54548008
* group[=].element[=].target[=].display = "Dichlobenil"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00104
* group[=].element[=].display = "Dichlorvos"
* group[=].element[=].target[+].code = #57868002
* group[=].element[=].target[=].display = "Dichlorvos"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00105
* group[=].element[=].display = "Dicofol"
* group[=].element[=].target[+].code = #2163000
* group[=].element[=].target[=].display = "Dicofol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00110
* group[=].element[=].display = "Dimethoate"
* group[=].element[=].target[+].code = #21500008
* group[=].element[=].target[=].display = "Dimethoate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00112
* group[=].element[=].display = "Dinocap"
* group[=].element[=].target[+].code = #77536001
* group[=].element[=].target[=].display = "Dinocap"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00113
* group[=].element[=].display = "Dinotefuran"
* group[=].element[=].target[+].code = #427995009
* group[=].element[=].target[=].display = "Dinotefuran"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00114
* group[=].element[=].display = "Diphenylamine"
* group[=].element[=].target[+].code = #12233003
* group[=].element[=].target[=].display = "Diphenylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00115
* group[=].element[=].display = "Diquat"
* group[=].element[=].target[+].code = #117156009
* group[=].element[=].target[=].display = "Diquat"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00116
* group[=].element[=].display = "Disulfoton"
* group[=].element[=].target[+].code = #18300003
* group[=].element[=].target[=].display = "Disulfoton"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00121
* group[=].element[=].display = "Endosulfan"
* group[=].element[=].target[+].code = #21540002
* group[=].element[=].target[=].display = "Endosulfan"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00122
* group[=].element[=].display = "Endrin"
* group[=].element[=].target[+].code = #32533007
* group[=].element[=].target[=].display = "Endrin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00125
* group[=].element[=].display = "Ethion"
* group[=].element[=].target[+].code = #1381726003
* group[=].element[=].target[=].display = "Ethion"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00128
* group[=].element[=].display = "Ethoxyquin"
* group[=].element[=].target[+].code = #53777001
* group[=].element[=].target[=].display = "Ethoxyquin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00144
* group[=].element[=].display = "Fenthion"
* group[=].element[=].target[+].code = #96135009
* group[=].element[=].target[=].display = "Fenthion"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00145
* group[=].element[=].display = "Fenvalerate"
* group[=].element[=].target[+].code = #111104005
* group[=].element[=].target[=].display = "Fenvalerate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00146
* group[=].element[=].display = "Fipronil"
* group[=].element[=].target[+].code = #712692005
* group[=].element[=].target[=].display = "Fipronil"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00153
* group[=].element[=].display = "Flumethin"
* group[=].element[=].target[+].code = #83688008
* group[=].element[=].target[=].display = "Flumethrin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00163
* group[=].element[=].display = "Folpet"
* group[=].element[=].target[+].code = #68674000
* group[=].element[=].target[=].display = "Folpet"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00166
* group[=].element[=].display = "Glyphosate"
* group[=].element[=].target[+].code = #311727006
* group[=].element[=].target[=].display = "Glyphosate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00169
* group[=].element[=].display = "Heptachlor"
* group[=].element[=].target[+].code = #238002
* group[=].element[=].target[=].display = "Heptachlor"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00177
* group[=].element[=].display = "Imidacloprid"
* group[=].element[=].target[+].code = #425652007
* group[=].element[=].target[=].display = "Imidacloprid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00186
* group[=].element[=].display = "Lindane"
* group[=].element[=].target[+].code = #77496001
* group[=].element[=].target[=].display = "Lindane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00187
* group[=].element[=].display = "Lufenuron"
* group[=].element[=].target[+].code = #96322008
* group[=].element[=].target[=].display = "Lufenuron"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00188
* group[=].element[=].display = "Malathion"
* group[=].element[=].target[+].code = #87205003
* group[=].element[=].target[=].display = "Malathion"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00193
* group[=].element[=].display = "Meptyldinocap"
* group[=].element[=].target[+].code = #1356797008
* group[=].element[=].target[=].display = "Meptyldinocap"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00199
* group[=].element[=].display = "Methamidophos"
* group[=].element[=].target[+].code = #1331001
* group[=].element[=].target[=].display = "Methamidophos"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00201
* group[=].element[=].display = "Methomyl"
* group[=].element[=].target[+].code = #42951000
* group[=].element[=].target[=].display = "Methomyl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00207
* group[=].element[=].display = "Natamycin"
* group[=].element[=].target[+].code = #372712006
* group[=].element[=].target[=].display = "Natamycin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00211
* group[=].element[=].display = "Oxamyl"
* group[=].element[=].target[+].code = #370451007
* group[=].element[=].target[=].display = "Oxamyl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00214
* group[=].element[=].display = "Paraquat"
* group[=].element[=].target[+].code = #22065005
* group[=].element[=].target[=].display = "Paraquat"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00215
* group[=].element[=].display = "Parathion"
* group[=].element[=].target[+].code = #40469006
* group[=].element[=].target[=].display = "Parathion"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00216
* group[=].element[=].display = "Parathion-Methyl"
* group[=].element[=].target[+].code = #442986004
* group[=].element[=].target[=].display = "Parathion-methyl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00218
* group[=].element[=].display = "Pendimethalin"
* group[=].element[=].target[+].code = #725697005
* group[=].element[=].target[=].display = "Pendimethalin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00220
* group[=].element[=].display = "Permethrin"
* group[=].element[=].target[+].code = #410457007
* group[=].element[=].target[=].display = "Permethrin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00222
* group[=].element[=].display = "Phorate"
* group[=].element[=].target[+].code = #68277000
* group[=].element[=].target[=].display = "Phorate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00223
* group[=].element[=].display = "Phosalone"
* group[=].element[=].target[+].code = #49477000
* group[=].element[=].target[=].display = "Phosalone"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00224
* group[=].element[=].display = "Phosmet"
* group[=].element[=].target[+].code = #51369005
* group[=].element[=].target[=].display = "Phosmet"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00228
* group[=].element[=].display = "Piperonyl Butoxide"
* group[=].element[=].target[+].code = #32340007
* group[=].element[=].target[=].display = "Piperonyl butoxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00229
* group[=].element[=].display = "Pirimicarb"
* group[=].element[=].target[+].code = #72887004
* group[=].element[=].target[=].display = "Pirimicarb"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00234
* group[=].element[=].display = "Propargite"
* group[=].element[=].target[+].code = #441513009
* group[=].element[=].target[=].display = "Propargite"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00236
* group[=].element[=].display = "Propylene oxide"
* group[=].element[=].target[+].code = #57915007
* group[=].element[=].target[=].display = "Propylene oxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00255
* group[=].element[=].display = "Spinosad"
* group[=].element[=].target[+].code = #725677000
* group[=].element[=].target[=].display = "Spinosad"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00261
* group[=].element[=].display = "Sulfurylfluoride"
* group[=].element[=].target[+].code = #4435007
* group[=].element[=].target[=].display = "Sulfuryl fluoride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00265
* group[=].element[=].display = "Terbufos"
* group[=].element[=].target[+].code = #34219009
* group[=].element[=].target[=].display = "Terbufos"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00267
* group[=].element[=].display = "Thiabendazole"
* group[=].element[=].target[+].code = #416624006
* group[=].element[=].target[=].display = "Thiabendazole"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00269
* group[=].element[=].display = "Tiametoksam"
* group[=].element[=].target[+].code = #428467004
* group[=].element[=].target[=].display = "Thiamethoxam"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00294
* group[=].element[=].display = "Pseudomonas aeruginosa"
* group[=].element[=].target[+].code = #52499004
* group[=].element[=].target[=].display = "Pseudomonas aeruginosa"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00295
* group[=].element[=].display = "Vibrio parahaemolyticus"
* group[=].element[=].target[+].code = #11736008
* group[=].element[=].target[=].display = "Vibrio parahaemolyticus"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00297
* group[=].element[=].display = "Enterobacteriaceae"
* group[=].element[=].target[+].code = #106544002
* group[=].element[=].target[=].display = "Enterobacteriaceae"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00298
* group[=].element[=].display = "Listeria monocytogenes"
* group[=].element[=].target[+].code = #36094007
* group[=].element[=].target[=].display = "Listeria monocytogenes"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00299
* group[=].element[=].display = "Bacillus cereus"
* group[=].element[=].target[+].code = #84408007
* group[=].element[=].target[=].display = "Bacillus cereus"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00300
* group[=].element[=].display = "Proteus"
* group[=].element[=].target[+].code = #50517009
* group[=].element[=].target[=].display = "Proteus"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00301
* group[=].element[=].display = "Clostridium perfringens"
* group[=].element[=].target[+].code = #8331005
* group[=].element[=].target[=].display = "Clostridium perfringens"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00309
* group[=].element[=].display = "Strongyloides stercoralis"
* group[=].element[=].target[+].code = #42625000
* group[=].element[=].target[=].display = "Strongyloides stercoralis"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00310
* group[=].element[=].display = "Entamoeba histolytica"
* group[=].element[=].target[+].code = #4716008
* group[=].element[=].target[=].display = "Entamoeba histolytica"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00314
* group[=].element[=].display = "E.coli"
* group[=].element[=].target[+].code = #112283007
* group[=].element[=].target[=].display = "Escherichia coli"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00334
* group[=].element[=].display = "Trixinella"
* group[=].element[=].target[+].code = #37900004
* group[=].element[=].target[=].display = "Trichinella"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00362
* group[=].element[=].display = "yod"
* group[=].element[=].target[+].code = #44588005
* group[=].element[=].target[=].display = "Iodine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00366
* group[=].element[=].display = "Rotavirus antigeni"
* group[=].element[=].target[+].code = #121000004
* group[=].element[=].target[=].display = "Rotavirus antigen"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00376
* group[=].element[=].display = "Enterokokk"
* group[=].element[=].target[+].code = #2785000
* group[=].element[=].target[=].display = "Enterococcus"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00379
* group[=].element[=].display = "Staphylococcus aureus"
* group[=].element[=].target[+].code = #3092008
* group[=].element[=].target[=].display = "Staphylococcus aureus"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00386
* group[=].element[=].display = "Nikel"
* group[=].element[=].target[+].code = #33396006
* group[=].element[=].target[=].display = "Nickel"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00390
* group[=].element[=].display = "Fenol"
* group[=].element[=].target[+].code = #116613007
* group[=].element[=].target[=].display = "Phenol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00392
* group[=].element[=].display = "Bariy"
* group[=].element[=].target[+].code = #39290007
* group[=].element[=].target[=].display = "Barium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00395
* group[=].element[=].display = "Selen"
* group[=].element[=].target[+].code = #22038003
* group[=].element[=].target[=].display = "Selenium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00396
* group[=].element[=].display = "Ftor"
* group[=].element[=].target[+].code = #35883004
* group[=].element[=].target[=].display = "Fluorine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00397
* group[=].element[=].display = "Xrom"
* group[=].element[=].target[+].code = #111070004
* group[=].element[=].target[=].display = "Chromium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00398
* group[=].element[=].display = "Stirol"
* group[=].element[=].target[+].code = #84181009
* group[=].element[=].target[=].display = "Styrene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00399
* group[=].element[=].display = "Formaldegid"
* group[=].element[=].target[+].code = #111095003
* group[=].element[=].target[=].display = "Formaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00400
* group[=].element[=].display = "Benzol"
* group[=].element[=].target[+].code = #57939002
* group[=].element[=].target[=].display = "Benzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00403
* group[=].element[=].display = "Temir (Fe)"
* group[=].element[=].target[+].code = #3829006
* group[=].element[=].target[=].display = "Iron"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00404
* group[=].element[=].display = "Marganes (Mn)"
* group[=].element[=].target[+].code = #87869004
* group[=].element[=].target[=].display = "Manganese"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00405
* group[=].element[=].display = "Mis (Cu)"
* group[=].element[=].target[+].code = #66925006
* group[=].element[=].target[=].display = "Copper"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00406
* group[=].element[=].display = "Ammiak"
* group[=].element[=].target[+].code = #43953005
* group[=].element[=].target[=].display = "Ammonia"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00407
* group[=].element[=].display = "Ruh"
* group[=].element[=].target[+].code = #86739005
* group[=].element[=].target[=].display = "Zinc"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00436
* group[=].element[=].display = "Titan"
* group[=].element[=].target[+].code = #1166006
* group[=].element[=].target[=].display = "Titanium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00437
* group[=].element[=].display = "Cobalt"
* group[=].element[=].target[+].code = #54808007
* group[=].element[=].target[=].display = "Cobalt"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00450
* group[=].element[=].display = "Azot kislotasi (HNO₃ molekulasi bo‘yicha)"
* group[=].element[=].target[+].code = #59442008
* group[=].element[=].target[=].display = "Nitric acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00457
* group[=].element[=].display = "Metanol"
* group[=].element[=].target[+].code = #259221006
* group[=].element[=].target[=].display = "Methanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00458
* group[=].element[=].display = "Metan"
* group[=].element[=].target[+].code = #11203008
* group[=].element[=].target[=].display = "Methane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00466
* group[=].element[=].display = "Xlor"
* group[=].element[=].target[+].code = #29276003
* group[=].element[=].target[=].display = "Chlorine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00470
* group[=].element[=].display = "Asetaldegid"
* group[=].element[=].target[+].code = #38705000
* group[=].element[=].target[=].display = "Acetaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00471
* group[=].element[=].display = "Etil asetat"
* group[=].element[=].target[+].code = #83298009
* group[=].element[=].target[=].display = "Ethyl acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00472
* group[=].element[=].display = "Geptan"
* group[=].element[=].target[+].code = #87403008
* group[=].element[=].target[=].display = "Heptane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00473
* group[=].element[=].display = "Atseton"
* group[=].element[=].target[+].code = #4370008
* group[=].element[=].target[=].display = "Acetone"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00474
* group[=].element[=].display = "Metil"
* group[=].element[=].target[+].code = #259221006
* group[=].element[=].target[=].display = "Methanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00476
* group[=].element[=].display = "Izopropil"
* group[=].element[=].target[+].code = #259268001
* group[=].element[=].target[=].display = "Isopropyl alcohol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00477
* group[=].element[=].display = "Butil"
* group[=].element[=].target[+].code = #13531009
* group[=].element[=].target[=].display = "Butyl alcohol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00478
* group[=].element[=].display = "Izobutil"
* group[=].element[=].target[+].code = #63441007
* group[=].element[=].target[=].display = "Isobutyl alcohol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00479
* group[=].element[=].display = "Etilbenzol"
* group[=].element[=].target[+].code = #259187001
* group[=].element[=].target[=].display = "Ethylbenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00482
* group[=].element[=].display = "Geksan"
* group[=].element[=].target[+].code = #40647006
* group[=].element[=].target[=].display = "Hexane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00486
* group[=].element[=].display = "chang"
* group[=].element[=].target[+].code = #33008008
* group[=].element[=].target[=].display = "Dust"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00490
* group[=].element[=].display = "Mishyak (As)"
* group[=].element[=].target[+].code = #47809000
* group[=].element[=].target[=].display = "Arsenic"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00499
* group[=].element[=].display = "Azot dioksidi"
* group[=].element[=].target[+].code = #91424007
* group[=].element[=].target[=].display = "Nitrogen dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00502
* group[=].element[=].display = "Azot kislotasi+"
* group[=].element[=].target[+].code = #59442008
* group[=].element[=].target[=].display = "Nitric acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00519
* group[=].element[=].display = "Natriy alginat"
* group[=].element[=].target[+].code = #75876003
* group[=].element[=].target[=].display = "Sodium alginate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00535
* group[=].element[=].display = "Salmonella"
* group[=].element[=].target[+].code = #27268008
* group[=].element[=].target[=].display = "Salmonella"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00538
* group[=].element[=].display = "Balantidium coli (Balantioides coli)"
* group[=].element[=].target[+].code = #68532001
* group[=].element[=].target[=].display = "Balantidium coli"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00539
* group[=].element[=].display = "Alyuminiy fosfat (alyuminiy fosfat)"
* group[=].element[=].target[+].code = #14461006
* group[=].element[=].target[=].display = "Aluminum phosphate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00543
* group[=].element[=].display = "Amilaza"
* group[=].element[=].target[+].code = #387031005
* group[=].element[=].target[=].display = "Amylase"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00689
* group[=].element[=].display = "Ammoniy xlorid"
* group[=].element[=].target[+].code = #51366003
* group[=].element[=].target[=].display = "Ammonium chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00697
* group[=].element[=].display = "Arsin"
* group[=].element[=].target[+].code = #56412006
* group[=].element[=].target[=].display = "Arsine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00698
* group[=].element[=].display = "Askorbin kislotasi"
* group[=].element[=].target[+].code = #43706004
* group[=].element[=].target[=].display = "Ascorbic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00699
* group[=].element[=].display = "Asparagin"
* group[=].element[=].target[+].code = #87136001
* group[=].element[=].target[=].display = "Asparagine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00701
* group[=].element[=].display = "Asetaldegid+"
* group[=].element[=].target[+].code = #38705000
* group[=].element[=].target[=].display = "Acetaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00704
* group[=].element[=].display = "Asetangidrid+"
* group[=].element[=].target[+].code = #53008002
* group[=].element[=].target[=].display = "Acetic anhydride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00705
* group[=].element[=].display = "Kaliy asetat, sirka kislotasi"
* group[=].element[=].target[+].code = #52394008
* group[=].element[=].target[=].display = "Potassium acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00706
* group[=].element[=].display = "Natriy asetat"
* group[=].element[=].target[+].code = #108951007
* group[=].element[=].target[=].display = "Sodium acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00721
* group[=].element[=].display = "Asetonitril"
* group[=].element[=].target[+].code = #17229000
* group[=].element[=].target[=].display = "Acetonitrile"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00742
* group[=].element[=].display = "Benzaldegid"
* group[=].element[=].target[+].code = #65426005
* group[=].element[=].target[=].display = "Benzaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00743
* group[=].element[=].display = "Benzamid"
* group[=].element[=].target[+].code = #438377006
* group[=].element[=].target[=].display = "Benzamide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00748
* group[=].element[=].display = "Benzil benzoat"
* group[=].element[=].target[+].code = #387263009
* group[=].element[=].target[=].display = "Benzyl benzoate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00760
* group[=].element[=].display = "Natriy benzoat"
* group[=].element[=].target[+].code = #125706008
* group[=].element[=].target[=].display = "Sodium benzoate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00766
* group[=].element[=].display = "Benzoil xlorid"
* group[=].element[=].target[+].code = #78655009
* group[=].element[=].target[=].display = "Benzoyl chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00767
* group[=].element[=].display = "Benzoy kislotasi"
* group[=].element[=].target[+].code = #387350000
* group[=].element[=].target[=].display = "Benzoic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00770
* group[=].element[=].display = "Benzol+"
* group[=].element[=].target[+].code = #57939002
* group[=].element[=].target[=].display = "Benzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00779
* group[=].element[=].display = "Benzonitril"
* group[=].element[=].target[+].code = #259126007
* group[=].element[=].target[=].display = "Benzonitrile"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00856
* group[=].element[=].display = "Borli tribromid+ (gidrobromid nazorati)"
* group[=].element[=].target[+].code = #12641005
* group[=].element[=].target[=].display = "Boron tribromide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00859
* group[=].element[=].display = "Bor triftoridi"
* group[=].element[=].target[+].code = #13827008
* group[=].element[=].target[=].display = "Boron trifluoride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00861
* group[=].element[=].display = "Borik kislota"
* group[=].element[=].target[+].code = #21611007
* group[=].element[=].target[=].display = "Boric acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00862
* group[=].element[=].display = "Brom+"
* group[=].element[=].target[+].code = #85378003
* group[=].element[=].target[=].display = "Bromine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00865
* group[=].element[=].display = "Brombenzol"
* group[=].element[=].target[+].code = #259129000
* group[=].element[=].target[=].display = "Bromobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00874
* group[=].element[=].display = "Brommetan"
* group[=].element[=].target[+].code = #259133007
* group[=].element[=].target[=].display = "Bromomethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00880
* group[=].element[=].display = "2-Brom-2-nitropropan-1,3-diol+"
* group[=].element[=].target[+].code = #255881006
* group[=].element[=].target[=].display = "2-bromo-2-nitropropane-1,3-diol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00895
* group[=].element[=].display = "Butan"
* group[=].element[=].target[+].code = #259139006
* group[=].element[=].target[=].display = "Butane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00909
* group[=].element[=].display = "Butan-1-ol"
* group[=].element[=].target[+].code = #299988003
* group[=].element[=].target[=].display = "Butan-1-ol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00910
* group[=].element[=].display = "Butan-2-ol"
* group[=].element[=].target[+].code = #259137008
* group[=].element[=].target[=].display = "Butan-2-ol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00929
* group[=].element[=].display = "Butil nitrit"
* group[=].element[=].target[+].code = #259143005
* group[=].element[=].target[=].display = "Butyl nitrite"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00942
* group[=].element[=].display = "Valin"
* group[=].element[=].target[+].code = #72840006
* group[=].element[=].target[=].display = "Valine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00952
* group[=].element[=].display = "Viomitsin+"
* group[=].element[=].target[+].code = #19967004
* group[=].element[=].target[=].display = "Viomycin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00961
* group[=].element[=].display = "Volfram"
* group[=].element[=].target[+].code = #26194003
* group[=].element[=].target[=].display = "Tungsten"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-00995
* group[=].element[=].display = "Geksametilen diizosiyanat+"
* group[=].element[=].target[+].code = #256123000
* group[=].element[=].target[=].display = "Hexamethylene diisocyanate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01006
* group[=].element[=].display = "Geksaxlorbenzol+"
* group[=].element[=].target[+].code = #50750006
* group[=].element[=].target[=].display = "Hexachlorobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01032
* group[=].element[=].display = "Germaniy"
* group[=].element[=].target[+].code = #79061004
* group[=].element[=].target[=].display = "Germanium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01034
* group[=].element[=].display = "Germaniy tetragidridi"
* group[=].element[=].target[+].code = #84933003
* group[=].element[=].target[=].display = "Germanium tetrahydride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01037
* group[=].element[=].display = "Gigromitsin B+"
* group[=].element[=].target[+].code = #96137001
* group[=].element[=].target[=].display = "Hygromycin B"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01067
* group[=].element[=].display = "4-Gidroksi-4-metilpentan-2-on"
* group[=].element[=].target[+].code = #259205001
* group[=].element[=].target[=].display = "4-hydroxy-4-methylpentan-2-one"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01073
* group[=].element[=].display = "Diboran"
* group[=].element[=].target[+].code = #20028001
* group[=].element[=].target[=].display = "Diborane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01116
* group[=].element[=].display = "Gidroselenid"
* group[=].element[=].target[+].code = #54517000
* group[=].element[=].target[=].display = "Hydrogen selenide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01122
* group[=].element[=].display = "Histidin"
* group[=].element[=].target[+].code = #60260004
* group[=].element[=].target[=].display = "Histidine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01127
* group[=].element[=].display = "Glyukoza"
* group[=].element[=].target[+].code = #67079006
* group[=].element[=].target[=].display = "Glucose"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01129
* group[=].element[=].display = "Glyukoza oksidaza"
* group[=].element[=].target[+].code = #20160006
* group[=].element[=].target[=].display = "Glucose oxidase"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01170
* group[=].element[=].display = "Dibrommetan"
* group[=].element[=].target[+].code = #259164009
* group[=].element[=].target[=].display = "Dibromomethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01249
* group[=].element[=].display = "Pankreatin"
* group[=].element[=].target[+].code = #387049005
* group[=].element[=].target[=].display = "Pancreatin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01271
* group[=].element[=].display = "Natriy dimetilidiokarbamat"
* group[=].element[=].target[+].code = #1359951004
* group[=].element[=].target[=].display = "Sodium dimethyldithiocarbamate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01325
* group[=].element[=].display = "N,N-dimetilformamid+"
* group[=].element[=].target[+].code = #782426003
* group[=].element[=].target[=].display = "N,N-dimethylformamide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01366
* group[=].element[=].display = "Dinitrobenzol+"
* group[=].element[=].target[+].code = #60303002
* group[=].element[=].target[=].display = "Dinitrobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01380
* group[=].element[=].display = "Dioksolan-1.3+"
* group[=].element[=].target[+].code = #259181000
* group[=].element[=].target[=].display = "1,3-dioxolane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01400
* group[=].element[=].display = "Difenilguanidin+"
* group[=].element[=].target[+].code = #256166007
* group[=].element[=].target[=].display = "Diphenylguanidine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01426
* group[=].element[=].display = "Dixlorbenzol+"
* group[=].element[=].target[+].code = #47431003
* group[=].element[=].target[=].display = "Dichlorobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01450
* group[=].element[=].display = "1,2-Dixlorpropan"
* group[=].element[=].target[+].code = #20643000
* group[=].element[=].target[=].display = "1,2-dichloropropane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01472
* group[=].element[=].display = "1,2-Dixloretan+"
* group[=].element[=].target[+].code = #259167002
* group[=].element[=].target[=].display = "1,2-dichloroethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01482
* group[=].element[=].display = "Dietilamin+"
* group[=].element[=].target[+].code = #259171004
* group[=].element[=].target[=].display = "Diethylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01525
* group[=].element[=].display = "Dodekandioik kislota"
* group[=].element[=].target[+].code = #115459005
* group[=].element[=].target[=].display = "Dodecanedioic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01531
* group[=].element[=].display = "Doksitsiklin gidroxlorid+"
* group[=].element[=].target[+].code = #734475000
* group[=].element[=].target[=].display = "Doxycycline hydrochloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01540
* group[=].element[=].display = "Gelatin"
* group[=].element[=].target[+].code = #373531009
* group[=].element[=].target[=].display = "Gelatin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01543
* group[=].element[=].display = "Temir pentakarbonil+"
* group[=].element[=].target[+].code = #1394007
* group[=].element[=].target[=].display = "Iron pentacarbonyl"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01549
* group[=].element[=].display = "Kul"
* group[=].element[=].target[+].code = #256251001
* group[=].element[=].target[=].display = "Ash"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01552
* group[=].element[=].display = "Izoleusin"
* group[=].element[=].target[+].code = #14971004
* group[=].element[=].target[=].display = "Isoleucine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01558
* group[=].element[=].display = "Yod+"
* group[=].element[=].target[+].code = #44588005
* group[=].element[=].target[=].display = "Iodine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01568
* group[=].element[=].display = "Kaliy bromid"
* group[=].element[=].target[+].code = #35903003
* group[=].element[=].target[=].display = "Potassium bromide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01574
* group[=].element[=].display = "Kaliy iodid"
* group[=].element[=].target[+].code = #89351005
* group[=].element[=].target[=].display = "Potassium iodide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01577
* group[=].element[=].display = "Kaliy nitrat"
* group[=].element[=].target[+].code = #77431009
* group[=].element[=].target[=].display = "Potassium nitrate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01583
* group[=].element[=].display = "Kaliy xlorid"
* group[=].element[=].target[+].code = #8631001
* group[=].element[=].target[=].display = "Potassium chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01601
* group[=].element[=].display = "Kalsiy oksidi+"
* group[=].element[=].target[+].code = #34330005
* group[=].element[=].target[=].display = "Calcium oxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01606
* group[=].element[=].display = "Karbamid"
* group[=].element[=].target[+].code = #387092000
* group[=].element[=].target[=].display = "Urea"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01616
* group[=].element[=].display = "Katalaz"
* group[=].element[=].target[+].code = #85491003
* group[=].element[=].target[=].display = "Catalase"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01620
* group[=].element[=].display = "Kerosin (C bo'yicha hisoblanganda)"
* group[=].element[=].target[+].code = #62128007
* group[=].element[=].target[=].display = "Kerosene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01667
* group[=].element[=].display = "Kraxmal"
* group[=].element[=].target[+].code = #39360003
* group[=].element[=].target[=].display = "Starch"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01676
* group[=].element[=].display = "Kremniy karbid"
* group[=].element[=].target[+].code = #14132003
* group[=].element[=].target[=].display = "Silicon carbide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01690
* group[=].element[=].display = "Leytsin"
* group[=].element[=].target[+].code = #83797003
* group[=].element[=].target[=].display = "Leucine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01692
* group[=].element[=].display = "Ligninlar"
* group[=].element[=].target[+].code = #1991005
* group[=].element[=].target[=].display = "Lignins"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01734
* group[=].element[=].display = "Magniy karbonat"
* group[=].element[=].target[+].code = #387401007
* group[=].element[=].target[=].display = "Magnesium carbonate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01736
* group[=].element[=].display = "Magniy oksidi"
* group[=].element[=].target[+].code = #66389008
* group[=].element[=].target[=].display = "Magnesium oxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01754
* group[=].element[=].display = "Mis xlorid (mis)"
* group[=].element[=].target[+].code = #311741002
* group[=].element[=].target[=].display = "Copper chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01759
* group[=].element[=].display = "2-Merkaptoetanol"
* group[=].element[=].target[+].code = #259220007
* group[=].element[=].target[=].display = "2-mercaptoethanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01761
* group[=].element[=].display = "Metanol+"
* group[=].element[=].target[+].code = #259221006
* group[=].element[=].target[=].display = "Methanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01766
* group[=].element[=].display = "Metatsiklin gidroxlorid+"
* group[=].element[=].target[+].code = #50973009
* group[=].element[=].target[=].display = "Methacycline hydrochloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01767
* group[=].element[=].display = "Metilamin+"
* group[=].element[=].target[+].code = #32863008
* group[=].element[=].target[=].display = "Methylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01773
* group[=].element[=].display = "Metil asetat"
* group[=].element[=].target[+].code = #82004000
* group[=].element[=].target[=].display = "Methyl acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01790
* group[=].element[=].display = "3-Metilbutan-1-ol"
* group[=].element[=].target[+].code = #259233001
* group[=].element[=].target[=].display = "3-methylbutan-1-ol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01803
* group[=].element[=].display = "Metil-4-gidroksibenzoat"
* group[=].element[=].target[+].code = #255868004
* group[=].element[=].target[=].display = "Methyl 4-hydroxybenzoate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01834
* group[=].element[=].display = "Metil izosiyanat+"
* group[=].element[=].target[+].code = #7243005
* group[=].element[=].target[=].display = "Methyl isocyanate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01888
* group[=].element[=].display = "2-Metilpropanal+"
* group[=].element[=].target[+].code = #259243003
* group[=].element[=].target[=].display = "2-methylpropanal"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01889
* group[=].element[=].display = "2-Metilpropan-2-ol"
* group[=].element[=].target[+].code = #259242008
* group[=].element[=].target[=].display = "2-methylpropan-2-ol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01909
* group[=].element[=].display = "Metilpropionat+"
* group[=].element[=].target[+].code = #259226001
* group[=].element[=].target[=].display = "Methyl propionate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01937
* group[=].element[=].display = "Metilseluloza"
* group[=].element[=].target[+].code = #387131008
* group[=].element[=].target[=].display = "Methylcellulose"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01939
* group[=].element[=].display = "Metiltsiklogeksan"
* group[=].element[=].target[+].code = #259237000
* group[=].element[=].target[=].display = "Methylcyclohexane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01974
* group[=].element[=].display = "Metionin"
* group[=].element[=].target[+].code = #70288006
* group[=].element[=].target[=].display = "Racemethionine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-01996
* group[=].element[=].display = "Molibden"
* group[=].element[=].target[+].code = #71128006
* group[=].element[=].target[=].display = "Molybdenum"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02003
* group[=].element[=].display = "Morfin gidroxlorid++"
* group[=].element[=].target[+].code = #395804007
* group[=].element[=].target[=].display = "Morphine hydrochloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02013
* group[=].element[=].display = "Natriy bromid"
* group[=].element[=].target[+].code = #58693000
* group[=].element[=].target[=].display = "Sodium bromide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02024
* group[=].element[=].display = "Natriy monoftorfosfat"
* group[=].element[=].target[+].code = #83873000
* group[=].element[=].target[=].display = "Sodium monofluorophosphate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02025
* group[=].element[=].display = "Natriy nitrat"
* group[=].element[=].target[+].code = #228102000
* group[=].element[=].target[=].display = "Sodium nitrate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02026
* group[=].element[=].display = "Natriy nitrit"
* group[=].element[=].target[+].code = #10377000
* group[=].element[=].target[=].display = "Sodium nitrite"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02027
* group[=].element[=].display = "Natriy perborat"
* group[=].element[=].target[+].code = #387434009
* group[=].element[=].target[=].display = "Sodium perborate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02031
* group[=].element[=].display = "Natriy tartrat"
* group[=].element[=].target[+].code = #24434007
* group[=].element[=].target[=].display = "Sodium tartrate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02034
* group[=].element[=].display = "Natriy ftorid (ftorid)"
* group[=].element[=].target[+].code = #6910009
* group[=].element[=].target[=].display = "Sodium fluoride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02035
* group[=].element[=].display = "Natriy xlorat"
* group[=].element[=].target[+].code = #425722006
* group[=].element[=].target[=].display = "Sodium chlorate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02036
* group[=].element[=].display = "Natriy xlorid"
* group[=].element[=].target[+].code = #387390002
* group[=].element[=].target[=].display = "Sodium chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02037
* group[=].element[=].display = "Natriy xlorit+"
* group[=].element[=].target[+].code = #425717006
* group[=].element[=].target[=].display = "Sodium chlorite"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02043
* group[=].element[=].display = "Naftalin"
* group[=].element[=].target[+].code = #17750005
* group[=].element[=].target[=].display = "Naphthalene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02056
* group[=].element[=].display = "Neomitsin"
* group[=].element[=].target[+].code = #373528008
* group[=].element[=].target[=].display = "Neomycin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02066
* group[=].element[=].display = "Niobiy"
* group[=].element[=].target[+].code = #767776000
* group[=].element[=].target[=].display = "Niobium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02081
* group[=].element[=].display = "Nitrobenzol+"
* group[=].element[=].target[+].code = #9349004
* group[=].element[=].target[=].display = "Nitrobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02086
* group[=].element[=].display = "Nitrometan"
* group[=].element[=].target[+].code = #44035006
* group[=].element[=].target[=].display = "Nitromethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02090
* group[=].element[=].display = "Nitropropan"
* group[=].element[=].target[+].code = #300065006
* group[=].element[=].target[=].display = "Nitropropane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02108
* group[=].element[=].display = "Nitroetan"
* group[=].element[=].target[+].code = #33082006
* group[=].element[=].target[=].display = "Nitroethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02114
* group[=].element[=].display = "Ozon"
* group[=].element[=].target[+].code = #40057008
* group[=].element[=].target[=].display = "Ozone"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02150
* group[=].element[=].display = "Oktadekanoik kislota"
* group[=].element[=].target[+].code = #259577009
* group[=].element[=].target[=].display = "Octadecanoic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02156
* group[=].element[=].display = "Oktan-2-on"
* group[=].element[=].target[+].code = #259249004
* group[=].element[=].target[=].display = "Octan-2-one"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02164
* group[=].element[=].display = "Oktaftorsiklobutan"
* group[=].element[=].target[+].code = #418140004
* group[=].element[=].target[=].display = "Octafluorocyclobutane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02184
* group[=].element[=].display = "Pentan"
* group[=].element[=].target[+].code = #81195008
* group[=].element[=].target[=].display = "Pentane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02189
* group[=].element[=].display = "Pentan-2-on"
* group[=].element[=].target[+].code = #259258006
* group[=].element[=].target[=].display = "Pentan-2-one"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02204
* group[=].element[=].display = "Pentilformiat+"
* group[=].element[=].target[+].code = #259266002
* group[=].element[=].target[=].display = "Pentyl formate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02208
* group[=].element[=].display = "Piperazin"
* group[=].element[=].target[+].code = #428714003
* group[=].element[=].target[=].display = "Piperazine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02212
* group[=].element[=].display = "Piperidin+"
* group[=].element[=].target[+].code = #123682001
* group[=].element[=].target[=].display = "Piperidine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02217
* group[=].element[=].display = "Piridin"
* group[=].element[=].target[+].code = #65025001
* group[=].element[=].target[=].display = "Pyridine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02224
* group[=].element[=].display = "Pirrolidin+"
* group[=].element[=].target[+].code = #259274001
* group[=].element[=].target[=].display = "Pyrrolidine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02244
* group[=].element[=].display = "Polikarbonat"
* group[=].element[=].target[+].code = #412154003
* group[=].element[=].target[=].display = "Polycarbonate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02270
* group[=].element[=].display = "Politetraftoretilen"
* group[=].element[=].target[+].code = #256640005
* group[=].element[=].target[=].display = "Polytetrafluoroethylene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02300
* group[=].element[=].display = "Propil asetat"
* group[=].element[=].target[+].code = #25992005
* group[=].element[=].target[=].display = "Propyl acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02302
* group[=].element[=].display = "Propil-4-gidrooksibenzoat"
* group[=].element[=].target[+].code = #255871007
* group[=].element[=].target[=].display = "Propyl 4-hydroxybenzoate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02309
* group[=].element[=].display = "Propionaldegid+"
* group[=].element[=].target[+].code = #259269009
* group[=].element[=].target[=].display = "Propionaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02311
* group[=].element[=].display = "Propionik kislota"
* group[=].element[=].target[+].code = #102711007
* group[=].element[=].target[=].display = "Propionic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02329
* group[=].element[=].display = "Riboflavin"
* group[=].element[=].target[+].code = #13235001
* group[=].element[=].target[=].display = "Riboflavin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02337
* group[=].element[=].display = "Rubidiy xlorid"
* group[=].element[=].target[+].code = #72499003
* group[=].element[=].target[=].display = "Rubidium chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02347
* group[=].element[=].display = "Sukroza"
* group[=].element[=].target[+].code = #11320009
* group[=].element[=].target[=].display = "Sucrose"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02353
* group[=].element[=].display = "Selen geksaftorid+"
* group[=].element[=].target[+].code = #58279004
* group[=].element[=].target[=].display = "Selenium hexafluoride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02354
* group[=].element[=].display = "Selen dioksidi"
* group[=].element[=].target[+].code = #734495006
* group[=].element[=].target[=].display = "Selenium dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02364
* group[=].element[=].display = "Kumush"
* group[=].element[=].target[+].code = #41967008
* group[=].element[=].target[=].display = "Silver"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02366
* group[=].element[=].display = "Kumush ftorid (ftorid)"
* group[=].element[=].target[+].code = #56314006
* group[=].element[=].target[=].display = "Silver fluoride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02425
* group[=].element[=].display = "Tamaki"
* group[=].element[=].target[+].code = #39953003
* group[=].element[=].target[=].display = "Tobacco"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02430
* group[=].element[=].display = "Tebain++"
* group[=].element[=].target[+].code = #89851001
* group[=].element[=].target[=].display = "Thebaine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02431
* group[=].element[=].display = "Telluriy"
* group[=].element[=].target[+].code = #41577000
* group[=].element[=].target[=].display = "Tellurium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02438
* group[=].element[=].display = "Testosteron izokakronat+"
* group[=].element[=].target[+].code = #426500008
* group[=].element[=].target[=].display = "Testosterone isocaproate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02439
* group[=].element[=].display = "Testosteron propionat+"
* group[=].element[=].target[+].code = #96338002
* group[=].element[=].target[=].display = "Testosterone propionate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02456
* group[=].element[=].display = "Tetragidrofuran"
* group[=].element[=].target[+].code = #41606000
* group[=].element[=].target[=].display = "Tetrahydrofuran"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02466
* group[=].element[=].display = "Tetranitrometan+"
* group[=].element[=].target[+].code = #35684008
* group[=].element[=].target[=].display = "Tetranitromethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02479
* group[=].element[=].display = "1,1,2,2-Tetraftoretan"
* group[=].element[=].target[+].code = #259280009
* group[=].element[=].target[=].display = "1,1,2,2-tetrafluoroethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02499
* group[=].element[=].display = "1,1,2,2-Tetraxloretan+"
* group[=].element[=].target[+].code = #259278003
* group[=].element[=].target[=].display = "1,1,2,2-tetrachloroethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02501
* group[=].element[=].display = "Tetraxloretilen"
* group[=].element[=].target[+].code = #75362008
* group[=].element[=].target[=].display = "Tetrachloroethylene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02510
* group[=].element[=].display = "Tiokarbamid"
* group[=].element[=].target[+].code = #47826006
* group[=].element[=].target[=].display = "Thiourea"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02515
* group[=].element[=].display = "Tirozin"
* group[=].element[=].target[+].code = #27378009
* group[=].element[=].target[=].display = "Tyrosine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02516
* group[=].element[=].display = "Titan dioksidi"
* group[=].element[=].target[+].code = #62036000
* group[=].element[=].target[=].display = "Titanium dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02519
* group[=].element[=].display = "Titan nitrid"
* group[=].element[=].target[+].code = #1354691001
* group[=].element[=].target[=].display = "Titanium nitride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02521
* group[=].element[=].display = "Titan tetraxlorid+ (gidroxlorid bo'yicha)"
* group[=].element[=].target[+].code = #725644004
* group[=].element[=].target[=].display = "Titanium tetrachloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02523
* group[=].element[=].display = "Toriy"
* group[=].element[=].target[+].code = #7269004
* group[=].element[=].target[=].display = "Thorium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02524
* group[=].element[=].display = "Treonin"
* group[=].element[=].target[+].code = #52736009
* group[=].element[=].target[=].display = "Threonine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02547
* group[=].element[=].display = "Trimetilamin+"
* group[=].element[=].target[+].code = #48181003
* group[=].element[=].target[=].display = "Trimethylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02568
* group[=].element[=].display = "Triptofan"
* group[=].element[=].target[+].code = #54821000
* group[=].element[=].target[=].display = "Tryptophan"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02576
* group[=].element[=].display = "Trifenil fosfat"
* group[=].element[=].target[+].code = #32437006
* group[=].element[=].target[=].display = "Triphenyl phosphate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02595
* group[=].element[=].display = "2,2,2-Triftoretanol"
* group[=].element[=].target[+].code = #259287007
* group[=].element[=].target[=].display = "2,2,2-trifluoroethanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02602
* group[=].element[=].display = "Trixlorbenzol"
* group[=].element[=].target[+].code = #17483004
* group[=].element[=].target[=].display = "Trichlorobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02617
* group[=].element[=].display = "Trixlornaftalin+"
* group[=].element[=].target[+].code = #17445000
* group[=].element[=].target[=].display = "Trichloronaphthalene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02619
* group[=].element[=].display = "1,2,3-Trixlorpropan"
* group[=].element[=].target[+].code = #259286003
* group[=].element[=].target[=].display = "1,2,3-trichloropropane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02628
* group[=].element[=].display = "Trixlorftormetan"
* group[=].element[=].target[+].code = #38123004
* group[=].element[=].target[=].display = "Trichlorofluoromethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02630
* group[=].element[=].display = "1,1,1-Trixloretan"
* group[=].element[=].target[+].code = #49576006
* group[=].element[=].target[=].display = "1,1,1-trichloroethane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02644
* group[=].element[=].display = "Karbonat angidrid (karbonat angidrid, karbonat angidrid)"
* group[=].element[=].target[+].code = #31811003
* group[=].element[=].target[=].display = "Carbon dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02659
* group[=].element[=].display = "Fenantren"
* group[=].element[=].target[+].code = #78772008
* group[=].element[=].target[=].display = "Phenanthrene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02663
* group[=].element[=].display = "Natriy fenil asetat"
* group[=].element[=].target[+].code = #125705007
* group[=].element[=].target[=].display = "Sodium phenylacetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02689
* group[=].element[=].display = "Xlorbenzol+"
* group[=].element[=].target[+].code = #27430008
* group[=].element[=].target[=].display = "Chlorobenzene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02706
* group[=].element[=].display = "Folik kislota"
* group[=].element[=].target[+].code = #63718003
* group[=].element[=].target[=].display = "Folic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02707
* group[=].element[=].display = "Formaldegid+"
* group[=].element[=].target[+].code = #111095003
* group[=].element[=].target[=].display = "Formaldehyde"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02708
* group[=].element[=].display = "Formamid"
* group[=].element[=].target[+].code = #29109000
* group[=].element[=].target[=].display = "Formamide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02710
* group[=].element[=].display = "Natriy formati"
* group[=].element[=].target[+].code = #115281000146102
* group[=].element[=].target[=].display = "Sodium formate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02711
* group[=].element[=].display = "Fosfin"
* group[=].element[=].target[+].code = #88236008
* group[=].element[=].target[=].display = "Phosphine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02721
* group[=].element[=].display = "Fosfor trixlorid+"
* group[=].element[=].target[+].code = #9797000
* group[=].element[=].target[=].display = "Phosphorus trichloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02731
* group[=].element[=].display = "Natriy fusidat"
* group[=].element[=].target[+].code = #395876005
* group[=].element[=].target[=].display = "Sodium fusidate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02732
* group[=].element[=].display = "Fusidik kislota"
* group[=].element[=].target[+].code = #387530003
* group[=].element[=].target[=].display = "Fusidic acid"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02744
* group[=].element[=].display = "Xinolin"
* group[=].element[=].target[+].code = #67620008
* group[=].element[=].target[=].display = "Quinoline"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02746
* group[=].element[=].display = "Xlor+"
* group[=].element[=].target[+].code = #29276003
* group[=].element[=].target[=].display = "Chlorine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02757
* group[=].element[=].display = "1-Xlorbutan+"
* group[=].element[=].target[+].code = #259151008
* group[=].element[=].target[=].display = "1-chlorobutane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02768
* group[=].element[=].display = "Xlor dioksidi+"
* group[=].element[=].target[+].code = #8785008
* group[=].element[=].target[=].display = "Chlorine dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02806
* group[=].element[=].display = "Xlorsian+"
* group[=].element[=].target[+].code = #53211005
* group[=].element[=].target[=].display = "Cyanogen chloride"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02830
* group[=].element[=].display = "Sellulaza"
* group[=].element[=].target[+].code = #64187004
* group[=].element[=].target[=].display = "Cellulase"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02831
* group[=].element[=].display = "Sellyuoza"
* group[=].element[=].target[+].code = #68992005
* group[=].element[=].target[=].display = "Cellulose"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02836
* group[=].element[=].display = "Kalsiy sianamid"
* group[=].element[=].target[+].code = #41793006
* group[=].element[=].target[=].display = "Calcium cyanamide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02848
* group[=].element[=].display = "Siklogeksan"
* group[=].element[=].target[+].code = #8507001
* group[=].element[=].target[=].display = "Cyclohexane"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02849
* group[=].element[=].display = "Siklogeksanon"
* group[=].element[=].target[+].code = #15764009
* group[=].element[=].target[=].display = "Cyclohexanone"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02851
* group[=].element[=].display = "Siklogeksen"
* group[=].element[=].target[+].code = #22726003
* group[=].element[=].target[=].display = "Cyclohexene"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02854
* group[=].element[=].display = "Siklogeksilamin"
* group[=].element[=].target[+].code = #11576000
* group[=].element[=].target[=].display = "Cyclohexylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02871
* group[=].element[=].display = "Rux asetat"
* group[=].element[=].target[+].code = #395952003
* group[=].element[=].target[=].display = "Zinc acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02876
* group[=].element[=].display = "Rux oksidi"
* group[=].element[=].target[+].code = #42841002
* group[=].element[=].target[=].display = "Zinc oxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02879
* group[=].element[=].display = "Zirkoniy"
* group[=].element[=].target[+].code = #17678002
* group[=].element[=].target[=].display = "Zirconium"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02880
* group[=].element[=].display = "Zirkoniy dioksid"
* group[=].element[=].target[+].code = #712723002
* group[=].element[=].target[=].display = "Zirconium dioxide"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02884
* group[=].element[=].display = "Sistein"
* group[=].element[=].target[+].code = #5932006
* group[=].element[=].target[=].display = "Cysteine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02885
* group[=].element[=].display = "Sistin"
* group[=].element[=].target[+].code = #37927000
* group[=].element[=].target[=].display = "Cystine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02886
* group[=].element[=].display = "Choy"
* group[=].element[=].target[+].code = #16313001
* group[=].element[=].target[=].display = "Tea"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02912
* group[=].element[=].display = "Eritromitsin+"
* group[=].element[=].target[+].code = #372694001
* group[=].element[=].target[=].display = "Erythromycin"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02921
* group[=].element[=].display = "Etanol"
* group[=].element[=].target[+].code = #419442005
* group[=].element[=].target[=].display = "Ethanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-02945
* group[=].element[=].display = "Etilamin"
* group[=].element[=].target[+].code = #11907003
* group[=].element[=].target[=].display = "Ethylamine"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03006
* group[=].element[=].display = "2-Etoksietanol"
* group[=].element[=].target[+].code = #30986005
* group[=].element[=].target[=].display = "2-ethoxyethanol"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03007
* group[=].element[=].display = "2-Etoksietil asetat"
* group[=].element[=].target[+].code = #58573002
* group[=].element[=].target[=].display = "2-ethoxyethyl acetate"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03009
* group[=].element[=].display = "Ascaris lumbricoides"
* group[=].element[=].target[+].code = #19061001
* group[=].element[=].target[=].display = "Ascaris lumbricoides"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03019
* group[=].element[=].display = "Trichuris trichiura"
* group[=].element[=].target[+].code = #5378007
* group[=].element[=].target[=].display = "Trichuris trichiura"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03020
* group[=].element[=].display = "Ancylostoma duodenale"
* group[=].element[=].target[+].code = #81559006
* group[=].element[=].target[=].display = "Ancylostoma duodenale"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03021
* group[=].element[=].display = "Toxocara canis"
* group[=].element[=].target[+].code = #88857009
* group[=].element[=].target[=].display = "Toxocara canis"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03022
* group[=].element[=].display = "Toxocara cati"
* group[=].element[=].target[+].code = #36283001
* group[=].element[=].target[=].display = "Toxocara cati"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03024
* group[=].element[=].display = "Enterobius vermicularis"
* group[=].element[=].target[+].code = #55008000
* group[=].element[=].target[=].display = "Enterobius vermicularis"
* group[=].element[=].target[=].relationship = #related-to

* group[=].element[+].code = #sanind-0001-03026
* group[=].element[=].display = "Blastocystis spp. (B. hominis)"
* group[=].element[=].target[+].code = #7104002
* group[=].element[=].target[=].display = "Blastocystis"
* group[=].element[=].target[=].relationship = #related-to

* group[+].source = Canonical(PublicHealthLabIndicatorCS)
* group[=].target = $loinc

* group[=].element[+].code = #sanind-0001-00001
* group[=].element[=].display = "Nitrat"
* group[=].element[=].target[+].code = #9480-5
* group[=].element[=].target[=].display = "Nitrate [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00036
* group[=].element[=].display = "Akrilonitril"
* group[=].element[=].target[+].code = #38588-0
* group[=].element[=].target[=].display = "Acrylonitrile [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00038
* group[=].element[=].display = "Simob"
* group[=].element[=].target[+].code = #17254-4
* group[=].element[=].target[=].display = "Mercury [Mass/volume] in Food"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #9479-7
* group[=].element[=].target[=].display = "Mercury [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00054
* group[=].element[=].display = "Azinphos-Methyl"
* group[=].element[=].target[+].code = #38570-8
* group[=].element[=].target[=].display = "Azinphos-methyl [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00068
* group[=].element[=].display = "Margimush"
* group[=].element[=].target[+].code = #38569-0
* group[=].element[=].target[=].display = "Arsenic [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #9463-1
* group[=].element[=].target[=].display = "Arsenic [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00069
* group[=].element[=].display = "Qoʻrgʻoshin"
* group[=].element[=].target[+].code = #9477-1
* group[=].element[=].target[=].display = "Lead [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00077
* group[=].element[=].display = "Carbofuran"
* group[=].element[=].target[+].code = #38321-6
* group[=].element[=].target[=].display = "Carbofuran [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00079
* group[=].element[=].display = "Carbaryl"
* group[=].element[=].target[+].code = #38738-1
* group[=].element[=].target[=].display = "Carbaryl [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00080
* group[=].element[=].display = "Captan"
* group[=].element[=].target[+].code = #38645-8
* group[=].element[=].target[=].display = "Captan [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00104
* group[=].element[=].display = "Dichlorvos"
* group[=].element[=].target[+].code = #38591-4
* group[=].element[=].target[=].display = "Dichlorvos [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00115
* group[=].element[=].display = "Diquat"
* group[=].element[=].target[+].code = #38300-0
* group[=].element[=].target[=].display = "Diquat [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00122
* group[=].element[=].display = "Endrin"
* group[=].element[=].target[+].code = #38302-6
* group[=].element[=].target[=].display = "Endrin [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00166
* group[=].element[=].display = "Glyphosate"
* group[=].element[=].target[+].code = #38305-9
* group[=].element[=].target[=].display = "Glyphosate [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00169
* group[=].element[=].display = "Heptachlor"
* group[=].element[=].target[+].code = #38597-1
* group[=].element[=].target[=].display = "Heptachlor [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38306-7
* group[=].element[=].target[=].display = "Heptachlor [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00186
* group[=].element[=].display = "Lindane"
* group[=].element[=].target[+].code = #38605-2
* group[=].element[=].target[=].display = "Lindane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38323-2
* group[=].element[=].target[=].display = "Lindane [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00204
* group[=].element[=].display = "Methyl Bromide"
* group[=].element[=].target[+].code = #38608-6
* group[=].element[=].target[=].display = "Methyl bromide [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00211
* group[=].element[=].display = "Oxamyl"
* group[=].element[=].target[+].code = #38325-7
* group[=].element[=].target[=].display = "Oxamyl [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00215
* group[=].element[=].display = "Parathion"
* group[=].element[=].target[+].code = #38613-6
* group[=].element[=].target[=].display = "Parathion [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00299
* group[=].element[=].display = "Bacillus cereus"
* group[=].element[=].target[+].code = #20692-0
* group[=].element[=].target[=].display = "Bacillus cereus [Presence] in Food by Culture FDA method"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00314
* group[=].element[=].display = "E.coli"
* group[=].element[=].target[+].code = #87317-4
* group[=].element[=].target[=].display = "Escherichia coli [#/volume] in Water by Viability count"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00362
* group[=].element[=].display = "yod"
* group[=].element[=].target[+].code = #20863-7
* group[=].element[=].target[=].display = "Iodine [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00379
* group[=].element[=].display = "Staphylococcus aureus"
* group[=].element[=].target[+].code = #86319-1
* group[=].element[=].target[=].display = "Staphylococcus aureus [Presence] in Food by Culture"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00386
* group[=].element[=].display = "Nikel"
* group[=].element[=].target[+].code = #13649-9
* group[=].element[=].target[=].display = "Nickel [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00390
* group[=].element[=].display = "Fenol"
* group[=].element[=].target[+].code = #38615-1
* group[=].element[=].target[=].display = "Phenol [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00392
* group[=].element[=].display = "Bariy"
* group[=].element[=].target[+].code = #38571-6
* group[=].element[=].target[=].display = "Barium [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #9464-9
* group[=].element[=].target[=].display = "Barium [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00395
* group[=].element[=].display = "Selen"
* group[=].element[=].target[+].code = #9483-9
* group[=].element[=].target[=].display = "Selenium [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00397
* group[=].element[=].display = "Xrom"
* group[=].element[=].target[+].code = #51903-3
* group[=].element[=].target[=].display = "Chromium [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #9469-8
* group[=].element[=].target[=].display = "Chromium [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00398
* group[=].element[=].display = "Stirol"
* group[=].element[=].target[+].code = #38618-5
* group[=].element[=].target[=].display = "Styrene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38329-9
* group[=].element[=].target[=].display = "Styrene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00399
* group[=].element[=].display = "Formaldegid"
* group[=].element[=].target[+].code = #38700-1
* group[=].element[=].target[=].display = "Formaldehyde [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00400
* group[=].element[=].display = "Benzol"
* group[=].element[=].target[+].code = #38627-6
* group[=].element[=].target[=].display = "Benzene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38339-8
* group[=].element[=].target[=].display = "Benzene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00403
* group[=].element[=].display = "Temir (Fe)"
* group[=].element[=].target[+].code = #17025-8
* group[=].element[=].target[=].display = "Iron [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #53501-3
* group[=].element[=].target[=].display = "Iron [Moles/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00404
* group[=].element[=].display = "Marganes (Mn)"
* group[=].element[=].target[+].code = #13645-7
* group[=].element[=].target[=].display = "Manganese [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00405
* group[=].element[=].display = "Mis (Cu)"
* group[=].element[=].target[+].code = #9470-6
* group[=].element[=].target[=].display = "Copper [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #99383-2
* group[=].element[=].target[=].display = "Copper [Moles/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00406
* group[=].element[=].display = "Ammiak"
* group[=].element[=].target[+].code = #38589-8
* group[=].element[=].target[=].display = "Ammonia [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #53500-5
* group[=].element[=].target[=].display = "Ammonia [Moles/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00407
* group[=].element[=].display = "Ruh"
* group[=].element[=].target[+].code = #9487-0
* group[=].element[=].target[=].display = "Zinc [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00455
* group[=].element[=].display = "Vodorod xlorid (HCl molekulasi bo‘yicha)"
* group[=].element[=].target[+].code = #38743-1
* group[=].element[=].target[=].display = "Hydrogen chloride [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00457
* group[=].element[=].display = "Metanol"
* group[=].element[=].target[+].code = #38705-0
* group[=].element[=].target[=].display = "Methanol [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00466
* group[=].element[=].display = "Xlor"
* group[=].element[=].target[+].code = #38647-4
* group[=].element[=].target[=].display = "Chlorine [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #16607-4
* group[=].element[=].target[=].display = "Chlorine [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #43158-5
* group[=].element[=].target[=].display = "Chlorine.free [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00470
* group[=].element[=].display = "Asetaldegid"
* group[=].element[=].target[+].code = #38584-9
* group[=].element[=].target[=].display = "Acetaldehyde [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00473
* group[=].element[=].display = "Atseton"
* group[=].element[=].target[+].code = #38585-6
* group[=].element[=].target[=].display = "Acetone [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00482
* group[=].element[=].display = "Geksan"
* group[=].element[=].target[+].code = #38601-1
* group[=].element[=].target[=].display = "Hexane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38317-4
* group[=].element[=].target[=].display = "Hexane [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00490
* group[=].element[=].display = "Mishyak (As)"
* group[=].element[=].target[+].code = #38569-0
* group[=].element[=].target[=].display = "Arsenic [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #9463-1
* group[=].element[=].target[=].display = "Arsenic [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00701
* group[=].element[=].display = "Asetaldegid+"
* group[=].element[=].target[+].code = #38584-9
* group[=].element[=].target[=].display = "Acetaldehyde [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00721
* group[=].element[=].display = "Asetonitril"
* group[=].element[=].target[+].code = #38586-4
* group[=].element[=].target[=].display = "Acetonitrile [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00770
* group[=].element[=].display = "Benzol+"
* group[=].element[=].target[+].code = #38627-6
* group[=].element[=].target[=].display = "Benzene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38339-8
* group[=].element[=].target[=].display = "Benzene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00859
* group[=].element[=].display = "Bor triftoridi"
* group[=].element[=].target[+].code = #38639-1
* group[=].element[=].target[=].display = "Boron trifluoride [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00862
* group[=].element[=].display = "Brom+"
* group[=].element[=].target[+].code = #38640-9
* group[=].element[=].target[=].display = "Bromine [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00895
* group[=].element[=].display = "Butan"
* group[=].element[=].target[+].code = #38576-5
* group[=].element[=].target[=].display = "Butane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-00995
* group[=].element[=].display = "Geksametilen diizosiyanat+"
* group[=].element[=].target[+].code = #38702-7
* group[=].element[=].target[=].display = "Hexamethylene diisocyanate [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01006
* group[=].element[=].display = "Geksaxlorbenzol+"
* group[=].element[=].target[+].code = #38598-9
* group[=].element[=].target[=].display = "Hexachlorobenzene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38342-2
* group[=].element[=].target[=].display = "Hexachlorobenzene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01118
* group[=].element[=].display = "Gidroftorid (ftorid bo'yicha hisoblanganda)"
* group[=].element[=].target[+].code = #38744-9
* group[=].element[=].target[=].display = "Hydrogen fluoride [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01119
* group[=].element[=].display = "Gidroxlorid"
* group[=].element[=].target[+].code = #38743-1
* group[=].element[=].target[=].display = "Hydrogen chloride [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01127
* group[=].element[=].display = "Glyukoza"
* group[=].element[=].target[+].code = #54486-6
* group[=].element[=].target[=].display = "Glucose [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01377
* group[=].element[=].display = "1,4-Dioksan+"
* group[=].element[=].target[+].code = #38593-0
* group[=].element[=].target[=].display = "1,4-Dioxane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01426
* group[=].element[=].display = "Dixlorbenzol+"
* group[=].element[=].target[+].code = #38315-8
* group[=].element[=].target[=].display = "Dichlorobenzene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01450
* group[=].element[=].display = "1,2-Dixlorpropan"
* group[=].element[=].target[+].code = #38617-7
* group[=].element[=].target[=].display = "1,2-Dichloropropane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38296-0
* group[=].element[=].target[=].display = "1,2-Dichloropropane [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01472
* group[=].element[=].display = "1,2-Dixloretan+"
* group[=].element[=].target[+].code = #38695-3
* group[=].element[=].target[=].display = "1,2-Dichloroethane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38291-1
* group[=].element[=].target[=].display = "1,2-Dichloroethane [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01558
* group[=].element[=].display = "Yod+"
* group[=].element[=].target[+].code = #20863-7
* group[=].element[=].target[=].display = "Iodine [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01761
* group[=].element[=].display = "Metanol+"
* group[=].element[=].target[+].code = #38705-0
* group[=].element[=].target[=].display = "Methanol [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-01834
* group[=].element[=].display = "Metil izosiyanat+"
* group[=].element[=].target[+].code = #38747-2
* group[=].element[=].target[=].display = "Methyl isocyanate [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02043
* group[=].element[=].display = "Naftalin"
* group[=].element[=].target[+].code = #38612-8
* group[=].element[=].target[=].display = "Naphthalene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02081
* group[=].element[=].display = "Nitrobenzol+"
* group[=].element[=].target[+].code = #38710-0
* group[=].element[=].target[=].display = "Nitrobenzene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02309
* group[=].element[=].display = "Propionaldegid+"
* group[=].element[=].target[+].code = #38721-7
* group[=].element[=].target[=].display = "Propionaldehyde [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02364
* group[=].element[=].display = "Kumush"
* group[=].element[=].target[+].code = #9484-7
* group[=].element[=].target[=].display = "Silver [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02501
* group[=].element[=].display = "Tetraxloretilen"
* group[=].element[=].target[+].code = #38620-1
* group[=].element[=].target[=].display = "Tetrachloroethylene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38312-5
* group[=].element[=].target[=].display = "Tetrachloroethylene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02521
* group[=].element[=].display = "Titan tetraxlorid+ (gidroxlorid bo'yicha)"
* group[=].element[=].target[+].code = #38726-6
* group[=].element[=].target[=].display = "Titanium tetrachloride [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02689
* group[=].element[=].display = "Xlorbenzol+"
* group[=].element[=].target[+].code = #38648-2
* group[=].element[=].target[=].display = "Chlorobenzene [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #38343-0
* group[=].element[=].target[=].display = "Chlorobenzene [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02707
* group[=].element[=].display = "Formaldegid+"
* group[=].element[=].target[+].code = #38700-1
* group[=].element[=].target[=].display = "Formaldehyde [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02711
* group[=].element[=].display = "Fosfin"
* group[=].element[=].target[+].code = #38716-7
* group[=].element[=].target[=].display = "Phosphine [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02744
* group[=].element[=].display = "Xinolin"
* group[=].element[=].target[+].code = #38724-1
* group[=].element[=].target[=].display = "Quinoline [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02746
* group[=].element[=].display = "Xlor+"
* group[=].element[=].target[+].code = #38647-4
* group[=].element[=].target[=].display = "Chlorine [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #16607-4
* group[=].element[=].target[=].display = "Chlorine [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[+].code = #43158-5
* group[=].element[=].target[=].display = "Chlorine.free [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02772
* group[=].element[=].display = "Xlormetan"
* group[=].element[=].target[+].code = #38706-8
* group[=].element[=].target[=].display = "Chloromethane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02809
* group[=].element[=].display = "Xloretan"
* group[=].element[=].target[+].code = #38694-6
* group[=].element[=].target[=].display = "Chloroethane [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02836
* group[=].element[=].display = "Kalsiy sianamid"
* group[=].element[=].target[+].code = #38643-3
* group[=].element[=].target[=].display = "Calcium cyanamide [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02849
* group[=].element[=].display = "Siklogeksanon"
* group[=].element[=].target[+].code = #38314-1
* group[=].element[=].target[=].display = "Cyclohexanone [Mass/volume] in Water"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target

* group[=].element[+].code = #sanind-0001-02969
* group[=].element[=].display = "Etilenin+"
* group[=].element[=].target[+].code = #38698-7
* group[=].element[=].target[=].display = "Ethyleneimine [Mass/volume] in Air"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
