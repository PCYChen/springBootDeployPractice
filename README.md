# springBootDeployPractice

Three minimal Spring Boot components packaged into one `deployment.zip`,
used to practice deployment with shell scripts over SSH/SCP.

| Component  | Port |
|------------|------|
| component1 | 8081 |
| component2 | 8082 |
| component3 | 8083 |

Each component is a minimal Spring Boot 3.5 application (Java 17) with one endpoint:

```text
GET /test  ->  success
```

The different ports let all three components run on one machine during
local practice. On separate machines they could all use the same port.

## Build the deployment package (Windows)

Prerequisite: JDK 17 or newer, with `JAVA_HOME` set to the JDK folder.

Double-click `build-package.bat` (or run it from `cmd`). It:

1. Builds the three components with the Maven Wrapper
   (`mvnw.cmd clean package -DskipTests`), saving output to `build.log`
2. Collects each `app.jar` with `scripts/start.sh` and `scripts/stop.sh`
   under `build/component1` … `build/component3`
3. Compresses them into `deployment.zip`

```text
deployment.zip
├── component1/  (app.jar, start.sh, stop.sh)
├── component2/  (app.jar, start.sh, stop.sh)
└── component3/  (app.jar, start.sh, stop.sh)
```

## Deployment

Deployment is handled by a separate shell-script project,
[deployShellPractice](https://github.com/PCYChen/deployShellPractice):
it fetches `deployment.zip` from Server 1,
sends each component to its application server over SCP, restarts it
over SSH, and verifies `GET /test` returns `success`.
