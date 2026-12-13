Profile: CRDMedication
Parent: USCoreMedicationProfile|7.0.0
Id: profile-medication
Title: "CRD Medication"
Description: "This profile specifies additional constraints on the US Core Medication Profile to support coverage requirements discovery."
* ^experimental = false
* ^extension[$compliesWithProfile][+].valueCanonical = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-medication|6.1.0"
* code
  * extension contains CRDBillingOptions named BillingOptions 0..* MS
  * extension[BillingOptions] ^short = "Expected Billing Code(s)"
