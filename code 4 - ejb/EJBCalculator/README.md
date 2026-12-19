# EJB Calculator (WildFly 42)

A minimal Jakarta EE web application containing a **Stateless Session Bean** and a
Servlet client. The Servlet injects the EJB with `@EJB`, calls `add(10, 20)`,
and displays `Result = 30`.

## Requirements

- JDK 17 or later
- Maven 3.8+
- WildFly 42.0.1.Final (or a compatible Jakarta EE 11 server)

## Build

Open this project folder in VS Code. In its terminal, run:

```powershell
mvn clean package
```

The deployable file will be:

```text
target/ejb-calculator.war
```

## Deploy to the WildFly instance

Keep WildFly running in its own terminal. Copy the WAR file into the WildFly
installation's `standalone\deployments` folder. For example, if WildFly is at
`C:\Users\Puspal\Downloads\wildfly-42.0.1.Final\wildfly-42.0.1.Final`:

```powershell
Copy-Item .\target\ejb-calculator.war `
  'C:\Users\Puspal\Downloads\wildfly-42.0.1.Final\wildfly-42.0.1.Final\standalone\deployments\'
```

Wait for WildFly to report that the deployment succeeded.

## Test

Open:

```text
http://localhost:8080/ejb-calculator/calculator
```

Expected response:

```text
Result = 30
```

## What the files do

- `CalculatorBean.java`: the `@Stateless` EJB containing the `add()` business method.
- `CalculatorServlet.java`: the web client. `@EJB` asks the container to inject the bean.
- `pom.xml`: Maven configuration; Jakarta EE APIs are marked `provided` because WildFly supplies them.

This is a small learning example. It uses a Servlet as the client so you can test
the EJB from a browser without writing a separate Java client.
