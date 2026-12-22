### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a report by server id**

```
GET [base]/DiagnosticReport/[id]
```

**Search**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]
GET [base]/DiagnosticReport?based-on=ServiceRequest/[id]
GET [base]/DiagnosticReport?subject=Location/[id]&issued=ge2026-12-01
```

**Fetch a report with its results**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]&_include=DiagnosticReport:result
```

**Create a report with its results** (a transaction Bundle)

```
POST [base]
```

Use the version received from the server in `If-Match` when updating. See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#DiagnosticReport1-18) for the full list of supported search parameters.

### Related

- [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-diagnostic-report.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) &middot; [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html)
- [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) &middot; [Public health research types](ValueSet-public-health-research-type-vs.html) &middot; [Public health laboratory report number](NamingSystem-sanitary-lab-report-number-system.html) &middot; [Sanitary-epidemiology forms](forms-volume-11-sanitary-epidemiology.html)
