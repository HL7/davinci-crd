Profile: CRDTaskDispatch
Parent: Task
Id: profile-task-dispatch
Title: "CRD Dispatch Task"
Description: "This profile specifies constraints on the Task resource to capture details of dispatching a request to a particular performer."
* obeys crd-tsk-d1 and crd-tsk-d2
* ^experimental = false
* ^extension[$fmm].valueInteger = 1
* status MS
  * ^comment = "A future version of this guide will restrict the status to 'requested'."
* intent MS
* intent = #order (exactly)
* code = $task-code#fulfill
* focus 1.. MS
* focus only Reference(CRDCommunicationRequest or CRDDeviceRequest or CRDMedicationRequest or CRDNutritionOrder or CRDServiceRequest or CRDVisionPrescription)
* for 1.. MS
* for only Reference(CRDPatient)
* owner MS
* owner only Reference(CRDPractitioner or HRexPractitionerRole or USCoreOrganizationProfile)
  * ^type[0].targetProfile[0].extension[$typeMS].valueBoolean = true
  * ^type[0].targetProfile[1].extension[$typeMS].valueBoolean = true
  * ^type[0].targetProfile[2].extension[$typeMS].valueBoolean = true
* location MS
* location only Reference(CRDLocation)
* restriction MS
  * repetitions MS
  * period MS

Invariant: crd-tsk-d1
Description: "Must have at least one of owner and location"
Severity: #error
Expression: "owner.exists() or location.exists()"

Invariant: crd-tsk-d2
Description: "Status must be 'draft' or 'requested'"
Severity: #error
Expression: "status = 'draft' or status = 'requested'"
