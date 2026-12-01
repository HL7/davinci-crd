Profile: CRDLocation
Parent: USCoreLocationProfile|7.0.0
Id: profile-location
Title: "CRD Location"
Description: "This profile specifies constraints on the US Core Location profile to support coverage requirements discovery."
* obeys crd-loc1 and crd-loc2
* ^experimental = false
* ^extension[$compliesWithProfile][+].valueCanonical = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-location|6.1.0"
* ^extension[$compliesWithProfile][+].valueCanonical = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-location|3.1.1"
* address
  * type MS
* managingOrganization 1..
* managingOrganization only Reference(CRDOrganization)
* partOf only Reference(CRDLocation)
  * ^condition[+] = crd-loc1

Invariant: crd-loc1
Description: "Must either have a type or must have a parent (meaning there must be a type somewhere in the hierarchy)"
Severity: #error
Expression: "type.exists() or partOf.exists()"

Invariant: crd-loc2
Description: "Addresses for locations SHOULD be physical addresses, not postal addresses"
Severity: #warning
Expression: "address.type.empty() or address.type != 'postal'"
