# PushPal-App

A Java web application for fitness tracking.

## About This Project

PushPal-App is a Java-based web application designed for tracking fitness activities. The project is structured as a standard Java web project, and the repository contains the necessary configuration files for an Eclipse IDE environment.

## Tech Stack

* **Language:** Java
* **IDE:** This project is set up as an **Eclipse IDE project**, which you can tell from the `.project`, `.classpath`, and `.settings` files.
* **Dependencies:** Project libraries are managed in the `.classpath` file.

## Getting Started

To run this project, you will need to import it into Eclipse (or a compatible IDE) and set up a web server.

### Prerequisites

* Java Development Kit (JDK)
* Eclipse IDE for Enterprise Java and Web Developers
* A Java web server (like Apache Tomcat)

### Installation & Setup

1.  **Clone the repository:**
    ```
    git clone [https://github.com/your-username/your-repository-name.git](https://github.com/your-username/your-repository-name.git)
    ```

2.  **Import into Eclipse:**
    * Open Eclipse.
    * Go to `File` > `Import...`.
    * Select `General` > `Existing Projects into Workspace`.
    * Click `Next`.
    * For the "select root directory," browse to the folder where you cloned the repository.
    * The project `PushPal-App` should appear in the list. Make sure its checkbox is ticked.
    * Click `Finish`.

3.  **Resolve Dependencies:**
    * This project does not use a build tool like Maven or Gradle, so you may need to add required JAR files to the build path manually.
    * Right-click the project > `Build Path` > `Configure Build Path...`.
    * Go to the `Libraries` tab and use `Add JARs...` or `Add External JARs...` to include any missing dependencies.

4.  **Run the application:**
    * Set up a server runtime environment in Eclipse (e.g., Apache Tomcat).
    * Right-click the project.
    * Select `Run As` > `Run on Server`.
    * Choose your configured server and click `Finish` to deploy the application.

## Usage

Once the application is running on your local server, you can access it in your web browser. The default URL will typically be something like `http://localhost:8080/PushPal-App/`.