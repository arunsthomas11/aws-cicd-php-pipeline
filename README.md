# AWS CI/CD Pipeline for PHP Application

An automated Continuous Integration and Continuous Deployment (CI/CD) project that demonstrates how to build, package and deploy a PHP application on AWS using **AWS CodeCommit, AWS CodeBuild, AWS CodeDeploy and Amazon EC2**.

## Project Overview

This project automates the deployment of a PHP application to an EC2 instance running Apache.

Instead of manually copying application files to a server, the pipeline uses AWS developer tools to package the application and deploy updates through predefined deployment lifecycle hooks.

## Architecture

```text
Developer
    |
    v
AWS CodeCommit
    |
    v
AWS CodeBuild
    |
    | Build and package application
    v
Deployment Artifact
    |
    v
AWS CodeDeploy
    |
    | Deployment lifecycle hooks
    v
Amazon EC2
    |
    v
Apache Web Server
    |
    v
PHP Application
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS CodeCommit | Source code management |
| AWS CodeBuild | Build and package application |
| AWS CodeDeploy | Automated application deployment |
| Amazon EC2 | Application hosting |
| Apache | Web server |
| PHP | Application development |
| Linux | Server administration |
| YAML | Build and deployment configuration |
| Bash | Deployment automation |

## Repository Structure

```text
aws-cicd-php-pipeline/
│
├── index.php
├── buildspec.yml
├── appspec.yml
│
├── scripts/
│   ├── install_dependencies.sh
│   ├── stop_server.sh
│   ├── start_server.sh
│   └── validate_service.sh
│
├── docs/
│   ├── architecture.png
│   └── screenshots/
│
└── README.md
```

*Note: The scripts and documentation folders above are the intended structure and must be added to the repository.*

## CI/CD Workflow

### 1. Source Code Management

- Store the PHP application in AWS CodeCommit.
- Commit and push application changes to the repository.
- Use the repository as the source for the build process.

### 2. Continuous Integration – AWS CodeBuild

AWS CodeBuild uses `buildspec.yml` to prepare the application.

Build activities include:

- Prepare deployment scripts.
- Set executable permissions.
- Package application files and deployment configuration.
- Generate deployment artifacts.

### 3. Continuous Deployment – AWS CodeDeploy

AWS CodeDeploy uses `appspec.yml` to manage deployment lifecycle events.

| Lifecycle event | Activity |
|---|---|
| ApplicationStop | Stop the existing web service |
| BeforeInstall | Install required dependencies |
| AfterInstall | Configure the application |
| ApplicationStart | Start Apache |
| ValidateService | Verify application availability |

### 4. Application Hosting – Amazon EC2

The deployment target is an EC2 Linux instance configured with Apache and PHP.

The application is served through the Apache web server.

## Key Learning Outcomes

- Understanding AWS CI/CD architecture.
- Configuring CodeBuild using buildspec.yml.
