Profile: DeviceAdvisoryAlert
Parent: DeviceAlert
Id: device-advisory-alert
Title: "Device Advisory Alert"
Description: "A DeviceAlert representing an advisory: an alert about a nominal change in state or condition that is not an alarm. An advisory may be about a patient, a device, a location or a group, so the subject is not restricted beyond the base resource."
* type 1..1
* type = http://terminology.hl7.org/CodeSystem/devicealert-type#advisory
* derivedFrom ^short = "The observation causing the advisory"
* derivedFrom ^definition = "The observation causing the advisory, for example a nurse call button being pressed, a location change reported by a real-time locating system (RTLS), or a room exit reported by a room detector."
* derivedFrom.observation ^comment = "When the Observation and the DeviceAlert originate from the same DeviceMetric or Device, Observation.device SHOULD reference the same DeviceMetric or Device as DeviceAlert.device."
* location ^comment = "For personal health devices, the referenced Location may carry a GNSS (GPS) position in Location.position."
* obeys dal-1
* insert DeviceAlertMustSupport
