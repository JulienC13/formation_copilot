EcoTrack Java module (backend/ecotrack-carbon)

This repository contains a Java module for carbon calculation used by EcoTrack.

Location of the Maven module in this workspace:
- ecotrack-carbon/  (Maven project with pom.xml, src/main/java, src/test/java)

Notes:
- To build and run tests:
  - mvn -f ecotrack-carbon/pom.xml clean package
  - mvn -f ecotrack-carbon/pom.xml test

- The module provides simple object-oriented carbon calculation for Device, Server and Laptop, and an aggregation service.
- For integration into a backend service, expose the aggregation and calculation services via REST endpoints (left as future work).

If you want the ecotrack-carbon module moved under a backend/ folder, create the backend/ directory and I can move files in a follow-up step.