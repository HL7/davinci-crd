Profile: CRDDevice
Parent: $Device
Id: profile-device
Title: "CRD Device"
Description: "This profile specifies additional constraints on the Device resource to support coverage requirements discovery."
* ^experimental = false
* extension contains CRDBillingOptions named BillingOptions 0..* MS
* extension[BillingOptions] ^short = "Expected Billing Code(s)"
* udiCarrier ..1 MS
  * deviceIdentifier MS
* property MS
  * type MS
  * valueQuantity MS
  * valueCode MS