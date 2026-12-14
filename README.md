# AWS CI/CD Deployment for a PHP Application

A hands-on AWS project for learning how to package and deploy a PHP application to an Amazon EC2 Linux instance using AWS CodeCommit, AWS CodeBuild and AWS CodeDeploy.

> **Project status: In progress.** The repository currently contains the PHP application and the initial CodeBuild and CodeDeploy configuration files. The deployment scripts referenced by the CodeDeploy configuration are not present yet, so a successful deployment is not currently verified.

## Project goal

The intended workflow is to:

1. Store the PHP application and deployment configuration in source control.
2. Use AWS CodeBuild to prepare a deployment revision.
3. Deliver that revision to AWS CodeDeploy.
4. Use CodeDeploy lifecycle hooks to install prerequisites and manage the Apache service on an EC2 instance.
5. Verify that the PHP application is available through the web server.

## Intended architecture

```text
Developer
   |
   v
AWS CodeCommit
   |
   v
AWS CodeBuild
   |
   | Build/package revision
   v
Deployment artifact (for example, Amazon S3)
   |
   v
AWS CodeDeploy
   |
   | Deployment lifecycle hooks
   v
Amazon EC2 (Linux)
   |
   v
Apache + PHP
   |
   v
PHP application
```

**Important:** This repository does not currently contain an AWS CodePipeline definition. CodeCommit, CodeBuild and CodeDeploy therefore need to be configured and connected separately, or an orchestration mechanism such as CodePipeline must be added. The artifact hand-off from CodeBuild to CodeDeploy also needs to be configured.

## Current repository contents

```text
aws-cicd-php-pipeline/
├── index.php
├── buildspec.yml
├── appspec.yml
└── README.md
```

### File responsibilities

| File | Purpose |
|---|---|
| `index.php` | Simple PHP page used to verify the deployment |
| `buildspec.yml` | CodeBuild build and artifact instructions |
| `appspec.yml` | CodeDeploy file mapping and lifecycle hook configuration |
| `README.md` | Project documentation |

## AWS services and tools

| Service / tool | Intended use |
|---|---|
| AWS CodeCommit | Source-code repository |
| AWS CodeBuild | Build and package the deployment revision |
| AWS CodeDeploy | Deploy the revision to EC2 |
| Amazon EC2 | Linux deployment target |
| Apache HTTP Server | Serve the PHP application |
| PHP | Application runtime |
| Bash | Automate server setup and deployment tasks |

## Current configuration

### CodeBuild

The current `buildspec.yml`:

- Runs commands during the build phase.
- Attempts to normalize line endings and make shell scripts executable.
- Declares `index.php`, `appspec.yml` and files under `scripts/` as build artifacts.

**Known issue:** the build commands reference `scripts/*.sh`, but the repository currently has no `scripts/` directory. The build will fail when the shell cannot find files matching that path. Add the referenced scripts or revise the buildspec before running the build.

### CodeDeploy

The current `appspec.yml`:

- Copies `index.php` to `/var/www/html/`.
- Defines these lifecycle hooks:
  - `ApplicationStop` → `scripts/stop_server.sh`
  - `BeforeInstall` → `scripts/install_dependencies.sh`
  - `ApplicationStart` → `scripts/start_server.sh`

**Known issue:** all three hook scripts are currently missing. CodeDeploy will not be able to run the configured hooks until those files are added to the deployment revision.

## Work remaining

- [ ] Add and test the three shell scripts referenced by `appspec.yml`.
- [ ] Update `buildspec.yml` so it succeeds with the actual repository contents and packages every required deployment file.
- [ ] Configure CodeBuild's source and output artifact location.
- [ ] Configure CodeDeploy's application, deployment group, service role and EC2 target.
- [ ] Install and verify the CodeDeploy agent on the EC2 instance.
- [ ] Attach an EC2 instance profile with the permissions needed to access the deployment revision.
- [ ] Connect the CodeBuild output to CodeDeploy, manually or through AWS CodePipeline.
- [ ] Deploy the application and verify it over HTTP.
- [ ] Add deployment screenshots, logs and troubleshooting notes after a successful run.

## Security and operational considerations

- Follow least-privilege IAM permissions for build, deployment and EC2 roles.
- Do not commit AWS access keys, passwords or other secrets to the repository.
- Restrict inbound EC2 security-group access to the required web and administration ports.
- Keep the operating system and Apache/PHP packages updated.
- Review deployment logs when a lifecycle hook or deployment fails.

## Learning objectives

- Understand the roles of CodeCommit, CodeBuild and CodeDeploy.
- Write and troubleshoot a CodeBuild `buildspec.yml`.
- Configure CodeDeploy with an `appspec.yml` and lifecycle hooks.
- Automate Linux service management with Bash.
- Deploy and troubleshoot a PHP application on EC2.
- Understand IAM roles, deployment artifacts and basic AWS operations.

## Author

**Arun S Thomas**

GitHub: [arunsthomas11](https://github.com/arunsthomas11)
