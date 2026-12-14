# AWS CI/CD Deployment for a PHP Application

A hands-on project demonstrating how to package and deploy a PHP application to a Linux Amazon EC2 instance using **AWS CodeCommit, AWS CodeBuild and AWS CodeDeploy**.

> **Project status: Implementation files added; AWS deployment still needs to be configured and tested.** The repository contains the application, build specification, CodeDeploy manifest and deployment scripts. A successful end-to-end AWS deployment has not yet been verified.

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
   | Validate and package revision
   v
Build artifact (typically stored in S3)
   |
   v
AWS CodeDeploy
   |
   | Lifecycle hooks
   v
Amazon EC2 (Linux)
   |
   v
Apache + PHP
   |
   v
PHP application
```

**Pipeline note:** This repository does not include a CodePipeline definition. Configure CodeBuild and CodeDeploy as separate services with an artifact hand-off, or add AWS CodePipeline to orchestrate source, build and deployment stages.

## Repository structure

```text
aws-cicd-php-pipeline/
├── index.php
├── buildspec.yml
├── appspec.yml
├── scripts/
│   ├── install_dependencies.sh
│   ├── stop_server.sh
│   ├── start_server.sh
│   └── validate_service.sh
└── README.md
```

## AWS services and tools

| Service / tool | Purpose |
|---|---|
| AWS CodeCommit | Stores application source and deployment files |
| AWS CodeBuild | Validates and packages the deployment revision |
| AWS CodeDeploy | Deploys the revision and runs lifecycle hooks |
| Amazon EC2 | Hosts the PHP application |
| Apache HTTP Server | Serves the application |
| PHP | Application runtime |
| Bash | Automates installation and service management |

## How the deployment works

1. Push the application and deployment files to the configured CodeCommit repository.
2. CodeBuild reads `buildspec.yml`, checks required files and validates shell-script syntax.
3. CodeBuild publishes `index.php`, `appspec.yml` and the scripts as an artifact.
4. CodeDeploy receives that artifact and deploys it to the EC2 instance.
5. CodeDeploy runs the configured lifecycle hooks.
6. The validation hook checks that the application responds successfully over localhost HTTP.

## Deployment scripts

| Script | CodeDeploy lifecycle event | Responsibility |
|---|---|---|
| `stop_server.sh` | ApplicationStop | Stops Apache if its service is present |
| `install_dependencies.sh` | BeforeInstall | Installs Apache, PHP and curl using apt, dnf or yum |
| `start_server.sh` | ApplicationStart | Enables and restarts Apache |
| `validate_service.sh` | ValidateService | Retries a localhost HTTP request and fails deployment if it cannot get a successful response |

The scripts support common Debian/Ubuntu and Amazon Linux package managers. Confirm the EC2 operating system and package availability before deployment.

## Configuration files

### buildspec.yml

The CodeBuild specification:
- Confirms that the PHP application, AppSpec file and scripts directory exist.
- Runs Bash syntax checks against deployment scripts.
- Marks scripts as executable.
- Packages the application, AppSpec file and scripts into the build artifact.

### appspec.yml

The CodeDeploy manifest:
- Copies `index.php` to `/var/www/html/`.
- Runs the stop, dependency-installation and start scripts.
- Runs a final service validation hook.
- Uses root for system package and service-management operations.

## Setup checklist

- [ ] Create or select an EC2 Linux instance and configure its security group for the required web and administration access.
- [ ] Install and verify the CodeDeploy agent on the instance.
- [ ] Attach an EC2 instance profile with permissions to access the deployment revision.
- [ ] Create the CodeDeploy service role.
- [ ] Create a CodeDeploy application and EC2 deployment group.
- [ ] Create a CodeBuild project with this repository as its source.
- [ ] Configure CodeBuild to publish its output artifact to S3.
- [ ] Configure CodeDeploy to deploy that artifact to the EC2 deployment group.
- [ ] Trigger a build and deployment.
- [ ] Verify the application using the EC2 public DNS name or IP address.
- [ ] Capture successful build/deployment evidence and add it to the repository.

## Security considerations

- Never commit AWS access keys, passwords or other secrets.
- Use least-privilege IAM permissions for CodeBuild, CodeDeploy and the EC2 instance profile.
- Restrict inbound security-group rules to the ports and trusted source ranges required.
- Use HTTPS for a production-facing application.
- Review CodeBuild and CodeDeploy logs when a build or lifecycle hook fails.

## Learning outcomes

- AWS CI/CD service integration and deployment artifacts.
- CodeBuild configuration with `buildspec.yml`.
- CodeDeploy lifecycle events and `appspec.yml`.
- Linux package management and systemd service administration.
- Bash scripting and deployment troubleshooting.
- Basic IAM and EC2 operations.

## Author

**Arun S Thomas**

GitHub: [arunsthomas11](https://github.com/arunsthomas11)
