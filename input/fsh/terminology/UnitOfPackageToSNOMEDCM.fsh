Instance: unit-of-package-to-snomed-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED package units to SNOMED CT"
Description: "Maps the DMED primary and secondary package units to SNOMED CT units of presentation and units of product usage, the concepts UZ Core uses for inventory units. SNOMED CT names only the kind of package, so a unit that adds a material, closure or brand maps to the wider concept as `source-is-narrower-than-target`. A flakon (Флакон) maps to Vial, as in UZ Core, and to Bottle when it is made of plastic, metal or porcelain, has a dropper, spray or pump, or holds a blood substitute. Wrappers, films, trays and other units that SNOMED CT has no unit for stay unmapped."
* name = "UnitOfPackageToSNOMEDCM"
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/unit-of-package-to-snomed-cm"
* status = #draft
* experimental = false
* sourceScopeCanonical = Canonical(UnitOfPackageVS)
* targetScopeCanonical = $sct-vs

* group[+].source = Canonical(UnitOfPrimaryPackageCS)
* group[=].target = $sct
* group[=].element[+].code = #pac-0001-00001
* group[=].element[=].display = "Avtoinjektor"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #related-to
* group[=].element[+].code = #pac-0001-00002
* group[=].element[=].display = "Ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00003
* group[=].element[=].display = "Kesma va nuqta bilan ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00004
* group[=].element[=].display = "Nuqta va tirqishli ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00005
* group[=].element[=].display = "Sinish nuqtasi bo'lgan ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00006
* group[=].element[=].display = "Tishli ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00007
* group[=].element[=].display = "Sinish halqali ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00008
* group[=].element[=].display = "Ochilish nuqtasi bo'lgan ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00009
* group[=].element[=].display = "O'ralgan ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00011
* group[=].element[=].display = "Rangli nuqta va tirqishli ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00012
* group[=].element[=].display = "Aplikator"
* group[=].element[=].target[+].code = #732980001
* group[=].element[=].target[=].display = "Applicator"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00013
* group[=].element[=].display = "Ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00014
* group[=].element[=].display = "Aerozollik ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00015
* group[=].element[=].display = "Dozalash pompasi bilan ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00016
* group[=].element[=].display = "Dozalovchi klapanli ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00017
* group[=].element[=].display = "Sprey qurilma ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00018
* group[=].element[=].display = "Banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00019
* group[=].element[=].display = "Vintli bo'yinli banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00020
* group[=].element[=].display = "Shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00021
* group[=].element[=].display = "Qon va qon o'rnini bosuvchi uchun shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00022
* group[=].element[=].display = "Chaqaloq suti shishasi"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00023
* group[=].element[=].display = "Tomizgichli shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00024
* group[=].element[=].display = "Tomizgich-shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00025
* group[=].element[=].display = "Butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00026
* group[=].element[=].display = "Ishqalab moslangan tiqinli butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00027
* group[=].element[=].display = "Ingalyator"
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00028
* group[=].element[=].display = "Dozalovchi ingalyator"
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00029
* group[=].element[=].display = "Dozalovchi ingalyator \"multihaler\""
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00030
* group[=].element[=].display = "Dozalovchi ingalyator \"twisthaler\""
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00031
* group[=].element[=].display = "Dozalovchi ingalyator \"turbuhaler\""
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00032
* group[=].element[=].display = "Dozalovchi ingalyator \"cyclohaler\""
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00033
* group[=].element[=].display = "Kartrij"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00034
* group[=].element[=].display = "Optiklik tizimidagi kartridj"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00035
* group[=].element[=].display = "Silindrdagi kartridj"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00036
* group[=].element[=].display = "Shprits qalamidagi kartrij"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00037
* group[=].element[=].display = "Shprits qalam optiset kartriji"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00038
* group[=].element[=].display = "Shprits qalam solostardagi kartrij"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00039
* group[=].element[=].display = "Shprits qalamidagi flekspendagi kartrij"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00040
* group[=].element[=].display = "Shprits qalamidagi flekstach kartrij"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00041
* group[=].element[=].display = "Shprits-qalam uchun erituvchili ikki seksiyali kartrij"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00042
* group[=].element[=].display = "\"Reko-pen\" shprits-qalami uchun erituvchili ikki seksiyali kartrij"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00043
* group[=].element[=].display = "Shprits qalamli kartrij"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00044
* group[=].element[=].display = "Shprits qalamli kartrij \"biomatispen2\""
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00045
* group[=].element[=].display = "Shprits qalamli kartrij \"kwikpen™\""
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00046
* group[=].element[=].display = "Shprits qalamli kartrij rinastra/rinastra II"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00047
* group[=].element[=].display = "Konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00048
* group[=].element[=].display = "Polivinilxlorid va alyuminiy folgadli konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00049
* group[=].element[=].display = "Plyonkali konteyner \"plastiplen\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00050
* group[=].element[=].display = "Plyonkali konteyner \"poliform\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00051
* group[=].element[=].display = "Polimer plyonka va laminatlangan qog'ozdan tayyorlangan konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00052
* group[=].element[=].display = "Polivinilxlorid va polietilen plyonkadan suppozitoriy konteyneri"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00053
* group[=].element[=].display = "Uch kamerali konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00054
* group[=].element[=].display = "Uch kamerali konteyner \"biofin\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00055
* group[=].element[=].display = "Paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00056
* group[=].element[=].display = "Paket \"cryovac\""
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00057
* group[=].element[=].display = "Bankadagi paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00058
* group[=].element[=].display = "Alyuminiy folga asosida birlashtirilgan materialdan tayyorlangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00059
* group[=].element[=].display = "Infuzion paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00060
* group[=].element[=].display = "Infuzion paket bir martalik"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00061
* group[=].element[=].display = "Ko'p qatlamli paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00062
* group[=].element[=].display = "Issiqlik bilan yopishtiriladigan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00063
* group[=].element[=].display = "Paket fleksboy"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00064
* group[=].element[=].display = "Paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00065
* group[=].element[=].display = "Ko'p qatlamli paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00066
* group[=].element[=].display = "Laminatlangan ko'p qatlamli paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00067
* group[=].element[=].display = "Issiqlikda payvandlanadigan ko'p qatlamli paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00068
* group[=].element[=].display = "Bir martalik paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00069
* group[=].element[=].display = "Uch qavatli paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00070
* group[=].element[=].display = "Paket-sashe"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00071
* group[=].element[=].display = "Penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00072
* group[=].element[=].display = "Probirka"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00073
* group[=].element[=].display = "Tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00074
* group[=].element[=].display = "Laminatli tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00075
* group[=].element[=].display = "Tyubik"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00076
* group[=].element[=].display = "Tyubik-tomizgich"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00077
* group[=].element[=].display = "Klapanli tyubik-tomizgich"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00078
* group[=].element[=].display = "Qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00079
* group[=].element[=].display = "Uyachasiz konturli qadoq"
* group[=].element[=].target[+].code = #733018009
* group[=].element[=].target[=].display = "Strip"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00080
* group[=].element[=].display = "Konturli qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00081
* group[=].element[=].display = "Uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00082
* group[=].element[=].display = "Perforatsiyalangan uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00083
* group[=].element[=].display = "Juftlangan uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00084
* group[=].element[=].display = "Filtr paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00085
* group[=].element[=].display = "Flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00086
* group[=].element[=].display = "Flakon \"insulin\""
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00087
* group[=].element[=].display = "Flakon \"penisillin\""
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00088
* group[=].element[=].display = "Vintli bo'yinli flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00089
* group[=].element[=].display = "Qon o'rnini bosuvchilar uchun flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00090
* group[=].element[=].display = "Nasos dispanserli flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00091
* group[=].element[=].display = "Purkagichli flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00092
* group[=].element[=].display = "Flakon tomizg'ich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00093
* group[=].element[=].display = "Flakon tomizgich \"droptainer\""
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00094
* group[=].element[=].display = "Dozator va purkagichli flakon tomizgich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00095
* group[=].element[=].display = "Shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00096
* group[=].element[=].display = "Tayoqsiz shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00097
* group[=].element[=].display = "Shprits-qalamdagi shprits"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00098
* group[=].element[=].display = "Ikki kamerali shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00099
* group[=].element[=].display = "Igli ikki kamerali shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00100
* group[=].element[=].display = "Qo'lda in'eksiya qilish uchun shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00101
* group[=].element[=].display = "Bir dozali shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00102
* group[=].element[=].display = "Avtomatik tortiladigan igna bilan shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00103
* group[=].element[=].display = "Igna bilan shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00104
* group[=].element[=].display = "Bir martalik shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00105
* group[=].element[=].display = "Himoya qopqog'li bir martalik shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00106
* group[=].element[=].display = "Bir martalik ignali shrits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00107
* group[=].element[=].display = "Shprits-qalam"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00108
* group[=].element[=].display = "Bir martalik \"SoloStar\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00109
* group[=].element[=].display = "Ikki kamerali shprits-qalam"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00110
* group[=].element[=].display = "\"SoloStar\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00111
* group[=].element[=].display = "Shprits-tyubik"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #related-to
* group[=].element[+].code = #pac-0001-00112
* group[=].element[=].display = "Alyuminiy ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00113
* group[=].element[=].display = "Alyuminiy aerozolli ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00114
* group[=].element[=].display = "Dozalash moslamasili alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00115
* group[=].element[=].display = "Dozalovchi moslamali va dozalar soni ko'rsatkichli alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00116
* group[=].element[=].display = "Dozalash klapanli alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00117
* group[=].element[=].display = "Nasos turidagi dozalash klapan alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00118
* group[=].element[=].display = "Uzluksiz klapanli alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00119
* group[=].element[=].display = "Purkagichli alyuminiy aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00120
* group[=].element[=].display = "Alyuminiy banka"
* group[=].element[=].target[+].code = #1382268001
* group[=].element[=].target[=].display = "Can"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00121
* group[=].element[=].display = "Alyuminiy konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00122
* group[=].element[=].display = "Alyuminiy penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00123
* group[=].element[=].display = "Alyuminiy tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00124
* group[=].element[=].display = "Laminatlangan alyuminiy tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00125
* group[=].element[=].display = "Alyuminiy flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00126
* group[=].element[=].display = "Alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00127
* group[=].element[=].display = "Suv o'tkazmaydigan alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00128
* group[=].element[=].display = "Laminatlangan alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00129
* group[=].element[=].display = "Ko'p qatlamli alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00130
* group[=].element[=].display = "Alyuminiy folga paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00131
* group[=].element[=].display = "Laminatlangan alyuminiy folga paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00132
* group[=].element[=].display = "Qog'oz"
* group[=].element[=].noMap = true
* group[=].element[+].code = #pac-0001-00133
* group[=].element[=].display = "Qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00134
* group[=].element[=].display = "Ikki qatlamli qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00135
* group[=].element[=].display = "Ko'p qatlamli qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00136
* group[=].element[=].display = "Qog'oz paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00137
* group[=].element[=].display = "Qog'oz qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00138
* group[=].element[=].display = "Laminatlangan plyonka va qog'ozdan konteyner \"plastiplen\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00139
* group[=].element[=].display = "Laminatlangan plyonka va qog'ozdan konteyner \"poliform\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00140
* group[=].element[=].display = "Laminatlangan qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00141
* group[=].element[=].display = "Juftlangan laminatlangan qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00142
* group[=].element[=].display = "Laminatlangan qog'oz paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00143
* group[=].element[=].display = "Mumlangan qog'oz"
* group[=].element[=].noMap = true
* group[=].element[+].code = #pac-0001-00144
* group[=].element[=].display = "Qalay banka"
* group[=].element[=].target[+].code = #1382268001
* group[=].element[=].target[=].display = "Can"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00145
* group[=].element[=].display = "Birlashtirilgan materialdan tayyorlangan konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00146
* group[=].element[=].display = "Birlashtirilgan materialdan tayyorlangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00147
* group[=].element[=].display = "Ko'p qatlamli birlashtirilgan materialdan tayyorlangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00148
* group[=].element[=].display = "Issiqlikda payvandlanadigan birlashtirilgan materialdan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00149
* group[=].element[=].display = "Birlashtirilgan materialdan tayyorlangan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00150
* group[=].element[=].display = "Birlashtirilgan materialdan juftlangan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00151
* group[=].element[=].display = "Ko'p qatlamli birlashtirilgan materialdan tayyorlangan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00152
* group[=].element[=].display = "Birlashtirilgan materialdan tayyorlangan tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00153
* group[=].element[=].display = "Birlashtirilgan qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00154
* group[=].element[=].display = "\"Buflen\" materialidan issiqlikda payvandlanadigan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00155
* group[=].element[=].display = "\"Buflen\" birlashtirilgan materialidan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00156
* group[=].element[=].display = "\"Multifol\" materialidan ko'p qatlamli paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00157
* group[=].element[=].display = "\"Multifol\" birlashtirilgan materialidan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00158
* group[=].element[=].display = "Dozalash klapanli aerozolli metall ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00159
* group[=].element[=].display = "Dozalash klapan va mundshtukli aerozolli metall ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00160
* group[=].element[=].display = "Metall ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00161
* group[=].element[=].display = "Metall banka"
* group[=].element[=].target[+].code = #1382268001
* group[=].element[=].target[=].display = "Can"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #pac-0001-00162
* group[=].element[=].display = "Metall konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00163
* group[=].element[=].display = "Metall probirka"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00164
* group[=].element[=].display = "Penoplast konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00165
* group[=].element[=].display = "Plastik ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00166
* group[=].element[=].display = "Dozalash klapanli plastik ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00167
* group[=].element[=].display = "Purkagichli plastik ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00168
* group[=].element[=].display = "Plastik banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00169
* group[=].element[=].display = "Plastik shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00170
* group[=].element[=].display = "Plastik butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00171
* group[=].element[=].display = "Uch kamerali plastik konteyner \"biofin\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00172
* group[=].element[=].display = "Plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00173
* group[=].element[=].display = "Uch qismli plastik konteyner \"Teruflex\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00174
* group[=].element[=].display = "To'rt qismli plastik konteyner \"Teruflex\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00175
* group[=].element[=].display = "Plastik konteyner \"friflex\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00176
* group[=].element[=].display = "Uch kamerali plastik konteyner \"excel\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00177
* group[=].element[=].display = "Ko'p qatlamli plastik konteyner \"viaflo\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00178
* group[=].element[=].display = "Dozatorli plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00179
* group[=].element[=].display = "Juftlangan plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00180
* group[=].element[=].display = "Uch qismli plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00181
* group[=].element[=].display = "Plazmaferez uchun uch qismli plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00182
* group[=].element[=].display = "To'rt qismli plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00183
* group[=].element[=].display = "Plazmaferez uchun to'rt qismli plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00184
* group[=].element[=].display = "Plastik paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00185
* group[=].element[=].display = "Plastik paket \"biofine\""
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00186
* group[=].element[=].display = "Plastik penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00187
* group[=].element[=].display = "Plastik tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00188
* group[=].element[=].display = "Plastik flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00189
* group[=].element[=].display = "Dozatorli plastik flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00190
* group[=].element[=].display = "Purkagichli plastik flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00191
* group[=].element[=].display = "To'q plastik flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00192
* group[=].element[=].display = "Plastik flakon tomizgich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00193
* group[=].element[=].display = "Plastik shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00194
* group[=].element[=].display = "Bir martalik plastik shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00196
* group[=].element[=].display = "Polivinilxloridli plastik konteyner \"viafleks\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00197
* group[=].element[=].display = "Polivinilxlorid konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00198
* group[=].element[=].display = "Polivinilxlorid paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00199
* group[=].element[=].display = "Polivinilxloridli payvandlanadigan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00200
* group[=].element[=].display = "Polivinilxlorid flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00201
* group[=].element[=].display = "Polivinilxlorid plyonkadan konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00202
* group[=].element[=].display = "Polimer ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00203
* group[=].element[=].display = "Polimer banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00204
* group[=].element[=].display = "Birinchi ochilish nazoratili polimer banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00205
* group[=].element[=].display = "Polimer shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00206
* group[=].element[=].display = "Tomizgichli polimer shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00207
* group[=].element[=].display = "Polimer butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00208
* group[=].element[=].display = "Polimer konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00209
* group[=].element[=].display = "Polimer paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00210
* group[=].element[=].display = "Ikki qatlamli polimer paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00211
* group[=].element[=].display = "Ko'p qatlamli polimer paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00212
* group[=].element[=].display = "Polimer paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00213
* group[=].element[=].display = "Polimer penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00214
* group[=].element[=].display = "Granula xisoblagichli polimer penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00215
* group[=].element[=].display = "Polimer probirka"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00216
* group[=].element[=].display = "Polimer tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00217
* group[=].element[=].display = "Polimer tyubik-tomizgich"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00218
* group[=].element[=].display = "Polimer flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00219
* group[=].element[=].display = "Dozalash nozulli purkagichli polimer flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00220
* group[=].element[=].display = "Dozalash nasosli polimer flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00221
* group[=].element[=].display = "Purkagichli polimer flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00222
* group[=].element[=].display = "To'q polimer flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00223
* group[=].element[=].display = "Polimer flakon tomizgich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00224
* group[=].element[=].display = "Polimer plyonkali konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00225
* group[=].element[=].display = "Poliolefin konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00226
* group[=].element[=].display = "Poliolefin paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00227
* group[=].element[=].display = "Muhrlangan poliolefin paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00228
* group[=].element[=].display = "Polipropilen ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00229
* group[=].element[=].display = "Polipropilen banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00230
* group[=].element[=].display = "Polipropilen butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00231
* group[=].element[=].display = "Polipropilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00232
* group[=].element[=].display = "Polipropilen penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00233
* group[=].element[=].display = "Polipropilen tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00234
* group[=].element[=].display = "Polipropilen tyubik-tomizgich"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00235
* group[=].element[=].display = "Polipropilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00236
* group[=].element[=].display = "Dozalash pompasi bilan polipropilen shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00237
* group[=].element[=].display = "To'q polipropilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00238
* group[=].element[=].display = "Polipropilen flakon tomizgichli"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00239
* group[=].element[=].display = "Polipropilen shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00240
* group[=].element[=].display = "Bir martalik polipropilen shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00241
* group[=].element[=].display = "Bir martalik ximoya vositasili polipropilenli shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00242
* group[=].element[=].display = "Polistirolli banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00243
* group[=].element[=].display = "Polistirolli konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00244
* group[=].element[=].display = "Polistirol penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00245
* group[=].element[=].display = "Polistirolli flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00246
* group[=].element[=].display = "Polietilen ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00247
* group[=].element[=].display = "Payvandlangan polietilen ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00248
* group[=].element[=].display = "Polietilen ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00249
* group[=].element[=].display = "Polietilen banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00250
* group[=].element[=].display = "Tomizgich qopqoqli polietilen banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00251
* group[=].element[=].display = "Polietilen shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00252
* group[=].element[=].display = "Polietilen purkagichli shisha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00253
* group[=].element[=].display = "Polietilen butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00254
* group[=].element[=].display = "Tomizgichli polietilen butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00255
* group[=].element[=].display = "Polietilen konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00256
* group[=].element[=].display = "Polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00257
* group[=].element[=].display = "Ikki qatlamli polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00258
* group[=].element[=].display = "Polietilen ko'p qatlamli paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00259
* group[=].element[=].display = "Termopayvandlanadigan polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00260
* group[=].element[=].display = "Ikki qatlamli polietilen paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00261
* group[=].element[=].display = "Polietilen penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00262
* group[=].element[=].display = "Polietilen tuba"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00263
* group[=].element[=].display = "Polietilen tyubik-tomizgich"
* group[=].element[=].target[+].code = #733024003
* group[=].element[=].target[=].display = "Tube"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00264
* group[=].element[=].display = "Polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00265
* group[=].element[=].display = "Dozatorli polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00266
* group[=].element[=].display = "Dozator va purkagichli polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00267
* group[=].element[=].display = "Purkagichli polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00268
* group[=].element[=].display = "Purkagichli nur o'tkazmaydigan polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00269
* group[=].element[=].display = "Polietilen flakon tomizgich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00270
* group[=].element[=].display = "Bir martalik polietilen shprits"
* group[=].element[=].target[+].code = #733020007
* group[=].element[=].target[=].display = "Syringe"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00271
* group[=].element[=].display = "Polietilentereftalat banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00272
* group[=].element[=].display = "Polietilentereftalat shishacha"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00273
* group[=].element[=].display = "Polietilentereftalat butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00274
* group[=].element[=].display = "Polietilentereftalat paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00275
* group[=].element[=].display = "Polietilen paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00276
* group[=].element[=].display = "Polietilentereftalat flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00278
* group[=].element[=].display = "Purkagichli polietilentereftalat flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00279
* group[=].element[=].display = "Nurdan himoyalangan polietilentereftalat flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00280
* group[=].element[=].display = "To'q polietilentereftalat flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00281
* group[=].element[=].display = "Ikki qatlamli silikon paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00282
* group[=].element[=].display = "Po'lat konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00283
* group[=].element[=].display = "Shisha aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00284
* group[=].element[=].display = "Uzluksiz ishlovchi klapanli shisha aerozol ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00285
* group[=].element[=].display = "Dozalovchi nasosli shisha ballon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00286
* group[=].element[=].display = "Shisha butilka"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00287
* group[=].element[=].display = "Shisha butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00288
* group[=].element[=].display = "Shisha flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00289
* group[=].element[=].display = "To'q shishali ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00290
* group[=].element[=].display = "To'q shishali o'plyotkali ampula"
* group[=].element[=].target[+].code = #732978007
* group[=].element[=].target[=].display = "Ampule"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00291
* group[=].element[=].display = "To'q shishali banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00292
* group[=].element[=].display = "Vintli bo'yinli to'q shishali banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00293
* group[=].element[=].display = "To'q rangli shisha butilka"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00294
* group[=].element[=].display = "To'q rangli shisha tomizgich-butilka"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00295
* group[=].element[=].display = "To'q rangli shisha butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00296
* group[=].element[=].display = "Ishqalab moslangan tiqinli to'q rangli shisha butil"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00297
* group[=].element[=].display = "To'q shishali konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00298
* group[=].element[=].display = "To'q shishali probirka"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00299
* group[=].element[=].display = "To'q shishali flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00300
* group[=].element[=].display = "Vint bo'yinli to'q shishali flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00301
* group[=].element[=].display = "Dozator purkagichli to'q shishali flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00302
* group[=].element[=].display = "Dozatorli to'q shishali flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00303
* group[=].element[=].display = "Nozul purkagichli to'q shishali flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00304
* group[=].element[=].display = "To'q shishali flakon tomizgich"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00305
* group[=].element[=].display = "Steklomass flakon"
* group[=].element[=].target[+].code = #733026001
* group[=].element[=].target[=].display = "Vial"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00306
* group[=].element[=].display = "Farfor flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00307
* group[=].element[=].display = "Selofan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00308
* group[=].element[=].display = "Seflen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00309
* group[=].element[=].display = "Seflen paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #pac-0001-00310
* group[=].element[=].display = "\"Tatrafan\" plyonkadan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

* group[+].source = Canonical(UnitOfSecondaryPackageCS)
* group[=].target = $sct
* group[=].element[+].code = #spac-0001-00001
* group[=].element[=].display = "avtoinjektor"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #related-to
* group[=].element[+].code = #spac-0001-00002
* group[=].element[=].display = "polietilen bak"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00003
* group[=].element[=].display = "banderol"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00004
* group[=].element[=].display = "banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00005
* group[=].element[=].display = "tunuka banka"
* group[=].element[=].target[+].code = #1382268001
* group[=].element[=].target[=].display = "Can"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00006
* group[=].element[=].display = "karton banka"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00007
* group[=].element[=].display = "metall banka"
* group[=].element[=].target[+].code = #1382268001
* group[=].element[=].target[=].display = "Can"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00008
* group[=].element[=].display = "plastik banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00009
* group[=].element[=].display = "polimer banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00010
* group[=].element[=].display = "polipropilen banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00011
* group[=].element[=].display = "polietilen banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00012
* group[=].element[=].display = "polietilentereftalat banka"
* group[=].element[=].target[+].code = #732999005
* group[=].element[=].target[=].display = "Jar"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00013
* group[=].element[=].display = "baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00014
* group[=].element[=].display = "karton baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00015
* group[=].element[=].display = "karton o'ralgan baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00016
* group[=].element[=].display = "metall baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00017
* group[=].element[=].display = "plastik baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00018
* group[=].element[=].display = "polipropilen baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00019
* group[=].element[=].display = "polietilen baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00020
* group[=].element[=].display = "fanera baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00021
* group[=].element[=].display = "tolali baraban"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00022
* group[=].element[=].display = "tunuka bidon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00023
* group[=].element[=].display = "metall bidon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00024
* group[=].element[=].display = "polietilen bidon"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00025
* group[=].element[=].display = "blister"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00026
* group[=].element[=].display = "polivinilxloriddan blister"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00027
* group[=].element[=].display = "polietilen blister"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00028
* group[=].element[=].display = "polivinilxlorid va polietilendan tayyorlangan blister"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00029
* group[=].element[=].display = "blok"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00030
* group[=].element[=].display = "bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00031
* group[=].element[=].display = "temir bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00032
* group[=].element[=].display = "karton bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00033
* group[=].element[=].display = "metall bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00034
* group[=].element[=].display = "plastik bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00035
* group[=].element[=].display = "polietilen bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00036
* group[=].element[=].display = "po'lat bochka"
* group[=].element[=].target[+].code = #732983004
* group[=].element[=].target[=].display = "Barrel"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00037
* group[=].element[=].display = "o'rash qog'ozi"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00038
* group[=].element[=].display = "shaffof bo'lmagan qog'oz"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00039
* group[=].element[=].display = "polimer chelak"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00040
* group[=].element[=].display = "polietilen chelak"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00041
* group[=].element[=].display = "mahkamlovchi qistirma"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00042
* group[=].element[=].display = "karton ushlagich"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00043
* group[=].element[=].display = "dozalovchi moslama - himoya g'ilofli ingalyator"
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00044
* group[=].element[=].display = "polimer idish"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00045
* group[=].element[=].display = "ingalyator"
* group[=].element[=].target[+].code = #732997007
* group[=].element[=].target[=].display = "Inhaler"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00046
* group[=].element[=].display = "\"OptiClick\" kartrij tizimi"
* group[=].element[=].target[+].code = #732988008
* group[=].element[=].target[=].display = "Cartridge"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00047
* group[=].element[=].display = "kasseta"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00048
* group[=].element[=].display = "plastik kasseta"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00049
* group[=].element[=].display = "kartondan yig'iladigan kitob"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00050
* group[=].element[=].display = "radioaktiv moddalar uchun qadoqlash transporti to'plami"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00051
* group[=].element[=].display = "laminatlangan alyuminiy konvert"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00052
* group[=].element[=].display = "qog'oz konvert"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00053
* group[=].element[=].display = "karton konvert"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00054
* group[=].element[=].display = "konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00055
* group[=].element[=].display = "ko'p qatlamli alyuminiy folga konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00056
* group[=].element[=].display = "karton konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00057
* group[=].element[=].display = "metall konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00058
* group[=].element[=].display = "penoplast konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00059
* group[=].element[=].display = "plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00060
* group[=].element[=].display = "plastik konteyner \"Onco-Safe\""
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00061
* group[=].element[=].display = "polietilen, poliamid, polipropilendan tayyorlangan plastik idish (Clear-Flex)"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00062
* group[=].element[=].display = "juftlangan plastik konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00063
* group[=].element[=].display = "polivinilxlorid konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00064
* group[=].element[=].display = "polimer konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00065
* group[=].element[=].display = "polipropilen konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00066
* group[=].element[=].display = "polistirol konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00067
* group[=].element[=].display = "polietilen konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00068
* group[=].element[=].display = "qo'rg'oshin konteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00069
* group[=].element[=].display = "polivinilxlorid va laminatlangan qog'ozdan tayyorlangan muhrlangan idish"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00070
* group[=].element[=].display = "quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00071
* group[=].element[=].display = "qog'oz quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00072
* group[=].element[=].display = "karton quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00073
* group[=].element[=].display = "uch qatlamli karton quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00074
* group[=].element[=].display = "laminatlangan karton quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00075
* group[=].element[=].display = "metall quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00076
* group[=].element[=].display = "penoplast quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00077
* group[=].element[=].display = "penopolistirol quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00078
* group[=].element[=].display = "plastik quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00079
* group[=].element[=].display = "polivinilxlorid quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00080
* group[=].element[=].display = "polipropilen quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00081
* group[=].element[=].display = "polistirol quti"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00082
* group[=].element[=].display = "himoya plastik korpus"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00083
* group[=].element[=].display = "qadoqlash lentasi"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00084
* group[=].element[=].display = "patnis"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00085
* group[=].element[=].display = "karton patnis"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00086
* group[=].element[=].display = "polivinilxlorid patnis"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00087
* group[=].element[=].display = "qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00088
* group[=].element[=].display = "alyuminiy qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00089
* group[=].element[=].display = "laminatlangan alyuminiy qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00090
* group[=].element[=].display = "qog'oz qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00091
* group[=].element[=].display = "uch qatlamli qog'oz qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00092
* group[=].element[=].display = "ko'p qatlamli qog'oz qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00093
* group[=].element[=].display = "kombinatsiyalangan materialdan qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00094
* group[=].element[=].display = "plastik qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00095
* group[=].element[=].display = "polimer qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00096
* group[=].element[=].display = "polipropilen qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00097
* group[=].element[=].display = "polietilen qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00098
* group[=].element[=].display = "kichik polipropilen qop"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00099
* group[=].element[=].display = "monoblok"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00100
* group[=].element[=].display = "multipak"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00101
* group[=].element[=].display = "alyuminiy folga o'rami"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00102
* group[=].element[=].display = "plyonka o'rami"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00103
* group[=].element[=].display = "sellyuloza o'rami"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00104
* group[=].element[=].display = "muqova"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00105
* group[=].element[=].display = "himoya qobig'i"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00106
* group[=].element[=].display = "qog'oz muqova"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00107
* group[=].element[=].display = "karton muqova"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00108
* group[=].element[=].display = "plastik muqova"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00109
* group[=].element[=].display = "paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00110
* group[=].element[=].display = "yorug'lik o'tkazmaydigan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00111
* group[=].element[=].display = "laminatlangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00112
* group[=].element[=].display = "ko'p qatlamli paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00113
* group[=].element[=].display = "metallangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00114
* group[=].element[=].display = "alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00115
* group[=].element[=].display = "laminatlangan alyuminiy folga paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00116
* group[=].element[=].display = "qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00117
* group[=].element[=].display = "ko'p qatlamli qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00118
* group[=].element[=].display = "laminatlangan qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00119
* group[=].element[=].display = "uch qatlamli laminatlangan qog'oz paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00120
* group[=].element[=].display = "karton paket"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00121
* group[=].element[=].display = "kombinatsiyalangan materialdan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00122
* group[=].element[=].display = "kombinatsiyalangan materialdan juftlangan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00123
* group[=].element[=].display = "ko'p qatlamli kombinatsiyalangan materialdan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00124
* group[=].element[=].display = "plastik paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00125
* group[=].element[=].display = "plyonkali paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00126
* group[=].element[=].display = "havo pufakchali plyonkadan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00127
* group[=].element[=].display = "polivinilxlorid paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00128
* group[=].element[=].display = "polimer paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00129
* group[=].element[=].display = "ikki qatlamli polimer paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00130
* group[=].element[=].display = "polipropilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00131
* group[=].element[=].display = "ikki qatlamli polipropilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00132
* group[=].element[=].display = "polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00133
* group[=].element[=].display = "ikki qatlamli polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00134
* group[=].element[=].display = "issiqlikda payvandlanadigan polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00135
* group[=].element[=].display = "yorug'lik o'tkazmaydigan polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00136
* group[=].element[=].display = "ikki qatlamli yorug'lik o'tkazmaydigan polietilen paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00137
* group[=].element[=].display = "polietilentereftalat paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00138
* group[=].element[=].display = "selofan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00139
* group[=].element[=].display = "alyuminiy folga asosidagi kombinatsiyalangan materialdan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00140
* group[=].element[=].display = "polietilen-selofan paket"
* group[=].element[=].target[+].code = #732982009
* group[=].element[=].target[=].display = "Bag"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00141
* group[=].element[=].display = "ko'p qatlamli laminatlangan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00142
* group[=].element[=].display = "alyuminiy paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00143
* group[=].element[=].display = "alyuminiy folga paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00144
* group[=].element[=].display = "laminatlangan alyuminiy folga paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00145
* group[=].element[=].display = "laminatlangan qog'oz paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00146
* group[=].element[=].display = "kombinatsiyalangan materialdan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00147
* group[=].element[=].display = "\"Buflen\" kombinatsiyalangan materialdan paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00148
* group[=].element[=].display = "polietilen paketcha"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00149
* group[=].element[=].display = "pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00150
* group[=].element[=].display = "qog'oz pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00151
* group[=].element[=].display = "karton pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00152
* group[=].element[=].display = "kombinatsiyalangan karton pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00153
* group[=].element[=].display = "banderol bilan yopishtirilgan karton pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00154
* group[=].element[=].display = "uyachali karton pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00155
* group[=].element[=].display = "to'siqli karton pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00156
* group[=].element[=].display = "polimer pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00157
* group[=].element[=].display = "konvert-pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00158
* group[=].element[=].display = "osib qo'yish moslamali konvert-pachka"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00159
* group[=].element[=].display = "penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00160
* group[=].element[=].display = "plastik penal"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00161
* group[=].element[=].display = "planshet"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00162
* group[=].element[=].display = "plyonka"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00163
* group[=].element[=].display = "termokirishuvchan plyonka"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00164
* group[=].element[=].display = "polimer plyonka"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00165
* group[=].element[=].display = "polietilen plyonka"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00166
* group[=].element[=].display = "poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00167
* group[=].element[=].display = "karton poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00168
* group[=].element[=].display = "polietilen bilan qoplangan karton poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00169
* group[=].element[=].display = "plastik poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00170
* group[=].element[=].display = "polietilen bilan qoplangan plastik poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00171
* group[=].element[=].display = "yopiq plastik poddon"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00172
* group[=].element[=].display = "polietilen yeng"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00173
* group[=].element[=].display = "sashe"
* group[=].element[=].target[+].code = #733013000
* group[=].element[=].target[=].display = "Sachet"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00174
* group[=].element[=].display = "stop"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00175
* group[=].element[=].display = "strip"
* group[=].element[=].target[+].code = #733018009
* group[=].element[=].target[=].display = "Strip"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00176
* group[=].element[=].display = "polimer tara"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00177
* group[=].element[=].display = "termokonteyner"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00178
* group[=].element[=].display = "transport qadog'i"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00179
* group[=].element[=].display = "qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00180
* group[=].element[=].display = "uyachasiz konturli qadoq"
* group[=].element[=].target[+].code = #733018009
* group[=].element[=].target[=].display = "Strip"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00181
* group[=].element[=].display = "folgadan himoya qadog'i"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00182
* group[=].element[=].display = "kassetali konturli qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00183
* group[=].element[=].display = "konturli qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00184
* group[=].element[=].display = "uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00185
* group[=].element[=].display = "uyachali konturli kassetali qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00186
* group[=].element[=].display = "uyachali konturli kompozit qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00187
* group[=].element[=].display = "juftlangan uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00188
* group[=].element[=].display = "alyuminiy folgadan uyachasiz konturli qadoq"
* group[=].element[=].target[+].code = #733018009
* group[=].element[=].target[=].display = "Strip"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00189
* group[=].element[=].display = "qog'oz qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00190
* group[=].element[=].display = "karton qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00191
* group[=].element[=].display = "konturli karton qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00192
* group[=].element[=].display = "qadoqlash kartoni"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00193
* group[=].element[=].display = "plastik qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00194
* group[=].element[=].display = "konturli plastik qadoq (poddon)"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00195
* group[=].element[=].display = "plyonkali qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00196
* group[=].element[=].display = "germetik plyonkali qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00197
* group[=].element[=].display = "polivinilxloriddan konturli qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00198
* group[=].element[=].display = "polimer qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00199
* group[=].element[=].display = "himoya polimer qadog'i"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00200
* group[=].element[=].display = "polipropilen qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00201
* group[=].element[=].display = "polietilen qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00202
* group[=].element[=].display = "termokirishuvchan plyonkadan polietilen qadoq"
* group[=].element[=].target[+].code = #1681000175101
* group[=].element[=].target[=].display = "Package - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00203
* group[=].element[=].display = "polivinilxlorid va alyuminiydan uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00204
* group[=].element[=].display = "polimer qoplamali qog'oz va polivinilxlorid qoplamali uyachali konturli qadoq"
* group[=].element[=].target[+].code = #732984005
* group[=].element[=].target[=].display = "Blister"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00205
* group[=].element[=].display = "plastik flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00206
* group[=].element[=].display = "polistirolli flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00207
* group[=].element[=].display = "polietilen flakon"
* group[=].element[=].target[+].code = #732986007
* group[=].element[=].target[=].display = "Bottle"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00208
* group[=].element[=].display = "laminatlangan folga"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00209
* group[=].element[=].display = "alyuminiy folga"
* group[=].element[=].noMap = true
* group[=].element[+].code = #spac-0001-00210
* group[=].element[=].display = "futlyar"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00211
* group[=].element[=].display = "plastik futlyar"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00212
* group[=].element[=].display = "polipropilen futlyar"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00213
* group[=].element[=].display = "silindr"
* group[=].element[=].target[+].code = #732990009
* group[=].element[=].target[=].display = "Container"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00214
* group[=].element[=].display = "shprits-qalam"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #spac-0001-00215
* group[=].element[=].display = "\"BiomaticPen®2\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00216
* group[=].element[=].display = "\"OptiSet\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00217
* group[=].element[=].display = "\"ProClick\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00218
* group[=].element[=].display = "\"SoloStar®\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00219
* group[=].element[=].display = "\"FlexPen\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00220
* group[=].element[=].display = "bir martalik \"SoloStar\" shprits-qalami"
* group[=].element[=].target[+].code = #733006000
* group[=].element[=].target[=].display = "Pen"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00221
* group[=].element[=].display = "yashik"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #spac-0001-00222
* group[=].element[=].display = "karton yashik"
* group[=].element[=].target[+].code = #418445004
* group[=].element[=].target[=].display = "Box - unit of product usage"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
