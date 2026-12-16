// The work group decided that a technical alert has the Device as subject.
// Exception for personal health devices (wearables, PHD IG): the Patient may be
// the subject if the alert is derived from an Observation about that Patient.
Invariant: dal-1
Description: "A technical alert may have a Patient as subject only if it is derived from an Observation about the same Patient."
Expression: "subject.resolve() is Patient implies derivedFrom.observation.resolve().ofType(Observation).where(subject.reference = %resource.subject.reference).exists()"
Severity: #error
