// Advisory derived from an observation: a nurse call button was pressed in a
// patient room. The nurse call system is not a medical device; the advisory
// carries the patient as subject and the room as location.
Instance: AdvisoryNurseCallExample
InstanceOf: DeviceAdvisoryAlert
Usage: #example
Title: "Advisory Alert Example - Nurse Call"
Description: "A patient pressed the nurse call button in their room. The nurse call system raises an advisory about the patient, derived from the button observation."
* status = #in-progress
* type = http://terminology.hl7.org/CodeSystem/devicealert-type#advisory
* code = urn:iso:std:iso:11073:10101#203412 "MDC_EVT_ADVIS_NURSE_CALL"
* subject = Reference(ExamplePatient)
* device = Reference(ExampleNurseCallSystem)
* location = Reference(ExampleRoom)
* occurrence.start = "2026-09-01T11:30:00+02:00"
* derivedFrom[0].observation = Reference(ExampleNurseCallObservation)
