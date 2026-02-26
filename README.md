
# ByteVision CRM

## About the Project
ByteVision CRM is a customer relationship management system developed by ByteVision in partnership with BeOrange. The application is designed to streamline lead management, sales pipelines, and post-sales processes.

The project is built using the Flask web framework (Python) and utilizes a PostgreSQL database to manage complex relationships between clients, areas of interest, and sales stages.

## Key Features

- Lead and Client Management: Register and track contacts and companies.
- Kanban Board: A visual CRM interface to manage leads through different sales stages, from "Waiting for Feedback" to closed deals.
- Post-Sales Pipeline: A dedicated workflow to handle customer success and follow-ups after a sale is completed.
- Area Categorization: Organize clients based on specific business areas or services.
- Activity History: Keep track of interactions and status changes for every lead.

## Team

- Arthur Paiva Muniz (CTO - Chief Technology Officer)
- Bruno Henrique (CFO - Chief Financial Officer)

## Technical Stack

- Backend: Flask (Python)
- Database: PostgreSQL
- Frontend: HTML templates with CSS

## Database Structure
The system uses several core tables to maintain its CRM logic:

- Areas: Defines different business sectors.
- Clientes (Clients): Stores contact information, company names, and assigned sales representatives.
- Clientes_Posvenda (Post-Sales): Manages the customer relationship after the initial sale.
- Funcionarios (Employees): Stores data for team members managing the leads.

## How to Run

- Install Dependencies: Ensure Python is installed and install the necessary packages (refer to the project's requirements).
- Database Setup: Execute the provided SQL schema in your PostgreSQL instance to create the necessary tables.
- Configuration: Set up your environment variables (refer to .env.example).
- Start the Application: Run the application using the entry point (e.g., `python run.py`).


## Project Images


<img width="1919" height="904" alt="image" src="https://github.com/user-attachments/assets/72900c2f-7365-4e92-b847-7059f13ac214" />
<img width="1902" height="897" alt="image" src="https://github.com/user-attachments/assets/d092d7cb-a372-4d2e-817f-41a0c89e368e" />
<img width="1903" height="884" alt="image" src="https://github.com/user-attachments/assets/a7c270a4-3290-4522-aade-c259ee02d8b7" />
<img width="1899" height="890" alt="image" src="https://github.com/user-attachments/assets/42b4532a-d73b-4e32-8302-d056c3f45027" />
