### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a sample by server id**

```
GET [base]/Specimen/[id]
```

**Search**

```
GET [base]/Specimen?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample%7C[value]
GET [base]/Specimen?accession=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession/[soliq-id]/[department-code]%7C[value]
GET [base]/Specimen?subject=Location/[id]&status=available
```

**Create a sample**

```
POST [base]/Specimen
```

**Update a sample** (e.g. add the accession number on receipt, or set `status` to `unavailable`)

```
PUT [base]/Specimen/[id]
If-Match: W/"2"
```

Use the version received from the server in `If-Match` when updating. See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#Specimen1-61) for the full list of supported search parameters.

### Related

<!-- CORE-RELEASE #227 -->

- [UZ Core Specimen](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-specimen.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)
- [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) &middot; [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) &middot; [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html)
- [Substance names](ValueSet-substance-names-vs.html) &middot; [Public health sample number](NamingSystem-sanitary-sample-number-system.html) &middot; [Public health laboratory accession number](NamingSystem-sanitary-lab-accession-number-system.html)
