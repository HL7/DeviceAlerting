Profile: DevicePhysiologicalAlert
Parent: DeviceAlert
Id: device-physiological-alert
Title: "Device Physiological Alert"
Description: "A DeviceAlert representing a physiological alert condition, where the alert is about the subject being monitored rather than about the device itself."
* subject only Reference(Patient)
* type 1..1
* type = http://terminology.hl7.org/CodeSystem/devicealert-type#physiological
* device 1..1
* device ^comment = "Point-of-care devices following the Point-of-Care Device IG typically reference the DeviceMetric that detected the condition. Personal health devices following the Personal Health Device IG, which do not use DeviceMetric, reference the Device."
* derivedFrom 1..*
* derivedFrom.observation ^comment = "When the Observation and the DeviceAlert originate from the same DeviceMetric or Device, Observation.device SHOULD reference the same DeviceMetric or Device as DeviceAlert.device."
* obeys dal-1
* insert DeviceAlertMustSupport
