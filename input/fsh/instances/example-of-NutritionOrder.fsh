Instance: example-of-NutritionOrder
InstanceOf: CRDNutritionOrder
Title: "NutritionOrder example"
Description: "Example nutrition order populated based on CRD profile"
Usage: #example
* id = "example"
* identifier
  * system = "http://example.org/nutrition-requests"
  * value = "123"
* status = #draft
* intent = #order
* patient = Reference(Patient/example)
* encounter = Reference(Encounter/example)
* dateTime = "2014-09-17"
* orderer = Reference(Practitioner/full)
* allergyIntolerance = Reference(http://example.org/fhir/AllergyIntolerance/example) "Cashew Nuts"
* foodPreferenceModifier = $sct#226740002 "Pasta"
* excludeFoodModifier = $sct#227493005 "Cashew Nut"
* oralDiet
  * type[0] = $sct#1156444001 "Decreased plant fiber diet"
    * text = "Fiber restricted diet"
  * type[+] = $sct#1055207008 "Decreased fat and oil diet"
    * text = "Low fat diet"
  * schedule.repeat
    * boundsPeriod.start = "2015-02-10"
    * frequency = 3
    * period = 1
    * periodUnit = #d
  * nutrient
    * modifier = $sct#226887002 "Fat and oil"
    * amount = 50 'g' "grams"