Profile: DeviceTechnicalAlert
Parent: DeviceAlert
Id: device-technical-alert
Title: "Device Technical Alert"
Description: "A DeviceAlert representing a technical alert condition, where the alert is about the state of the device rather than about the physiological condition of the patient. The subject is usually the Device; it may be the Patient, for example when the observation the alert is derived from is about the patient, as in the Personal Health Device IG."
* subject only Reference(Device or Patient)
* type 1..1
* type = http://terminology.hl7.org/CodeSystem/devicealert-type#technical
* device 1..1
* device ^comment = "A technical alert can be raised at any level of the device hierarchy. Point-of-care devices following the Point-of-Care Device IG usually reference the MDS Device, the top level of the model; a VMD or Channel Device, or a DeviceMetric for an alert about a single measurement, is also possible. Personal health devices following the Personal Health Device IG simply reference the Device."
* derivedFrom.observation ^comment = "When the Observation and the DeviceAlert originate from the same DeviceMetric or Device, Observation.device SHOULD reference the same DeviceMetric or Device as DeviceAlert.device."
* obeys dal-1
* insert DeviceAlertMustSupport
