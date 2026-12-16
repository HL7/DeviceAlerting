// Proposed rule (Erik Moll, PHD), to be discussed in the DEVAL call of 14 Jan 2027.
// Severity warning until the work group decides; switch to #error for SHALL.
Invariant: dal-1
Description: "If derivedFrom.observation is present, subject should reference the same resource as the subject of each referenced Observation."
Expression: "derivedFrom.observation.resolve().ofType(Observation).all(subject.reference = %resource.subject.reference)"
Severity: #warning
