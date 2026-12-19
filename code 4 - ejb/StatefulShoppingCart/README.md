# Stateful Shopping Cart — EJB + JSP

A standalone learning project demonstrating a **Stateful Session Bean** with a
JSP/HTML/CSS shopping-cart interface. The earlier calculator example has been
removed; this project contains only the shopping-cart application.

## Technology

- Java 17
- Maven
- Jakarta EE 11
- WildFly 42.0.1.Final
- Stateful Session Bean, Servlet, JSP, HTML and CSS

## Project structure

```text
StatefulShoppingCart/
├── pom.xml
└── src/
    └── main/
        ├── java/com/example/cart/
        │   ├── ShoppingCartBean.java
        │   └── ShoppingCartServlet.java
        └── webapp/
            └── index.jsp
```

## Build

Open this folder in VS Code and run:

```powershell
mvn clean package
```

The WAR file is created at:

```text
target/stateful-shopping-cart.war
```

## Deploy to WildFly

Keep WildFly running in standalone mode, then copy the WAR into its
`standalone\deployments` folder. Update the path below if your WildFly folder
is in a different location:

```powershell
Copy-Item ".\target\stateful-shopping-cart.war" "C:\Users\Puspal\Downloads\wildfly-42.0.1.Final\wildfly-42.0.1.Final\standalone\deployments\" -Force
```

Wait until WildFly reports that `stateful-shopping-cart.war` has been deployed.

## Open the application

Visit:

```text
http://localhost:8080/stateful-shopping-cart/cart
```

Add products using the product cards. The cart remains populated across
requests in the same browser session. Open an incognito window or another
browser profile to test a separate cart.

## How state is maintained

The Servlet performs a JNDI lookup for the Stateful EJB the first time a
browser session needs a cart. It stores that EJB reference in the `HttpSession`
and reuses it for later requests from the same session. The Stateful Bean
maintains that client's list of products.

The lookup uses the module-level JNDI name:

```text
java:module/ShoppingCartBean!com.example.cart.ShoppingCartBean
```
