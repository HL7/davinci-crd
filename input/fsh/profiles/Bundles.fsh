Profile: CRDBaseBundle
Parent: Bundle
Id: profile-bundle-base
Title: "CRD Base Bundle"
Description: "This profile defines the common requirements for all CRD Bundles used as input to CDS Hooks calls."
* ^experimental = false
* ^abstract = true
* type = #collection
* total 0..0
* entry 1..* MS
  * obeys crd-bun1
  * fullUrl 1..1
  * resource 1..1
  * search 0..0
  * request 0..0
  * response 0..0

Profile: CRDAppointmentBundle
Parent: CRDBaseBundle
Id: profile-bundle-appointment
Title: "CRD Bundle of Appointments"
Description: "This profile defines the Bundle used for the appointment-book hook, expressing mustSupport for the CRD Appointment profile."
* ^experimental = false
* entry.resource only CRDAppointmentWithOrder or CRDAppointmentNoOrder

Profile: CRDRequestBundle
Parent: CRDBaseBundle
Id: profile-bundle-request
Title: "CRD Bundle of Request Resources"
Description: "This profile defines the Bundle used to convey the relevant orders for the order-select and order-sign hooks."
* ^experimental = false
* entry.resource only CRDCommunicationRequest or CRDDeviceRequest or CRDMedicationRequest or CRDNutritionOrder or CRDServiceRequest or CRDVisionPrescription

Invariant: crd-bun1
Description: "Resources passed as context must have an id"
Severity: #error
Expression: "resource.id.exists()"
