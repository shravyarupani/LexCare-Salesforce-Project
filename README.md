# LexCare – Salesforce-Based Law Firm Management System

## Overview

LexCare is a Salesforce-based Law Firm Management System developed using the Salesforce Platform. It is designed to help law firms manage client information, legal matters, lawyer assignments, court hearings, legal documents, invoices, and payments through a centralized platform.

The project demonstrates how Salesforce declarative automation, Apex programming, Lightning Web Components (LWC), security features, and reporting capabilities can be combined to streamline law firm operations.

## Key Features

- **Client Management:** Maintain client information using Salesforce Accounts and Contacts.
- **Legal Matter Management:** Create, track, and manage legal matters throughout their lifecycle.
- **Lawyer Management:** Maintain lawyer profiles, specializations, and availability.
- **Matter Assignment:** Manage the assignment of lawyers to legal matters.
- **Court Hearing Management:** Schedule and track court hearings.
- **Document Tracking:** Manage legal documents using Salesforce Files.
- **Invoice Management:** Maintain invoices, payments, outstanding balances, and payment statuses.
- **Approval Automation:** Support invoice approval workflows based on defined approval criteria.
- **Automated Notifications:** Send scheduled hearing reminders and manage invoice status updates.
- **Reporting and Dashboards:** Provide operational insights through Salesforce reports and dashboards.
- **Custom User Interface:** Provide custom Lightning Web Components for an improved user experience.

## Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application development platform |
| Apex | Server-side business logic |
| Apex Triggers | Record-based automation |
| SOQL | Salesforce data retrieval |
| Lightning Web Components (LWC) | Custom user interface |
| Salesforce Flows | Declarative automation |
| Approval Processes | Invoice approval management |
| Salesforce Reports & Dashboards | Reporting and analytics |
| Salesforce Files | Legal document management |
| XML Metadata | Salesforce configuration and deployment |

## Data Model

The application uses standard and custom Salesforce objects.

**Standard Objects**
- Account
- Contact

**Custom Objects**
- Legal Matter
- Lawyer Profile
- Matter Assignment
- Court Hearing
- Legal Document
- Invoice
- Payment

Matter Assignment acts as a junction object to support the relationship between legal matters and lawyer profiles.

## Project Structure

```text
LexCare_SF_LWC/
│
├── force-app/
│   └── main/
│       └── default/
│           ├── applications/
│           ├── classes/
│           ├── flexipages/
│           ├── flows/
│           ├── layouts/
│           ├── lwc/
│           ├── objects/
│           ├── permissionsets/
│           ├── triggers/
│           └── ...
│
├── manifest/
│   └── package.xml
│
├── .forceignore
├── .gitignore
├── sfdx-project.json
└── README.md
```

## Setup and Usage

### Prerequisites

- Salesforce Developer Edition or another suitable Salesforce org.
- Salesforce CLI.
- Visual Studio Code.
- Salesforce Extension Pack for VS Code.
- Git.

### Steps

1. Clone this repository:

   ```bash
   git clone https://github.com/shravyarupani/LexCare-Salesforce-Project.git
   ```

2. Open the project folder in Visual Studio Code.

3. Authorize your Salesforce org:

   ```bash
   sf org login web
   ```

4. Set the authorized org as your default org if required:

   ```bash
   sf config set target-org <YOUR_ORG_USERNAME>
   ```

5. Review the metadata manifest:

   ```text
   manifest/package.xml
   ```

6. To deploy the listed metadata to your authorized org, review the dependencies and run:

   ```bash
   sf project deploy start --manifest manifest/package.xml
   ```

   Deployment may require additional configuration or dependencies in the target org.

## Project Objective

The objective of LexCare is to demonstrate the practical application of Salesforce development concepts by building a centralized operational management solution for law firms.

The project focuses on improving data organization, automating routine processes, managing access to records, and providing meaningful operational reports.

## Disclaimer

LexCare is a training and portfolio project that demonstrates law firm operational management workflows. It is not intended to provide legal advice, legal predictions, or automated legal decision-making.

## Author

Developed as a Salesforce Platform project to demonstrate Salesforce development skills and practical implementation knowledge.
