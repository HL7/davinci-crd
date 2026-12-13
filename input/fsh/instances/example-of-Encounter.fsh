Instance: Encounter-example
InstanceOf: CRDEncounter
Title: "Encounter example"
Description: "Example encounter populated based on CRD profile"
Usage: #example
* id = "example"
* identifier
  * use = #official
  * system = "http://example.org/zorgportal/identifiers/visits"
  * value = "v1451"
* status = #in-progress
* class = $v3-ActCode#AMB "ambulatory"
* type = $sct#270427003 "Patient-initiated encounter"
* priority = $sct#310361003 "Non-urgent cardiological admission"
* subject = Reference(Patient/example)
* participant.individual = Reference(Practitioner/full)
* length = 140 'min' "min"
* reasonCode = $sct#34068001 "Heart valve replacement"
* hospitalization
  * dischargeDisposition = $nubc-PatDischargeStatus#01 "Discharged to home or self-care (routine discharge)"
* serviceProvider = Reference(Organization/example) "University Medical Center"