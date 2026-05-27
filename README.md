# Agri Trade

Agri Trade is a digital agricultural marketplace built with Java, Servlets, and JSP following the MVC (Model-View-Controller) architecture. It connects farmers directly with buyers, allowing farmers to list their crops and buyers to browse, order, and purchase fresh produce.

## Key Features
*   **Role-Based Access:** Distinct workflows for Farmers (Sellers), Buyers (Purchasers), and Admins (Moderators).
*   **Farmer Dashboard:** Allows farmers to list new crops, add images, and manage incoming orders.
*   **Buyer Marketplace:** Enables buyers to browse available crops, place orders, simulate payments, and track order history.
*   **Admin Oversight:** Provides global statistics and user management capabilities.

## Tech Stack
*   **Backend:** Java 11, Servlets, JSP, JSTL
*   **Architecture:** MVC (Model-View-Controller)
*   **Database:** SQLite
*   **Build Tool:** Maven
*   **Server:** Embedded Tomcat

## How to Run Locally
1. Clone the repository: `git clone https://github.com/sarthakhomkar754-del/agri-trade.git`
2. Navigate to the project directory: `cd agri-trade`
3. Run the application using Maven: `mvn clean tomcat7:run`
4. Access the application in your browser at `http://localhost:8080/`
