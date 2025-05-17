# Infra3 Project

## Overview
The Infra3 Project is a Spring Boot application that demonstrates the use of Spring MVC, JPA, and Spring Security. It provides a simple web interface for managing products and users, with features for creating, editing, viewing, and listing these entities. The application uses PostgreSQL for production and is deployed using a comprehensive GitLab CI/CD pipeline to an Azure infrastructure.

## Table of Contents
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Local Development](#local-development)
- [CI/CD Pipeline](#cicd-pipeline)
  - [Pipeline Stages](#pipeline-stages)
  - [Required Variables](#required-variables)
  - [OpenTofu Infrastructure](#opentofu-infrastructure)
  - [Docker Containerization](#docker-containerization)
  - [Ansible Deployment](#ansible-deployment)
  - [Azure OIDC Authentication](#azure-oidc-authentication)
- [Infrastructure Components](#infrastructure-components)
- [Deployment Workflow](#deployment-workflow)
- [Troubleshooting](#troubleshooting)
- [License](#license)

## Architecture
The application follows a three-tier architecture:
- **Frontend**: Thymeleaf templates for server-side rendering
- **Backend**: Spring Boot REST API with Spring Security
- **Database**: PostgreSQL for data persistence

The deployment architecture consists of:
- Azure Virtual Machine running AlmaLinux 9
- Docker for containerization
- Traefik as reverse proxy and TLS termination
- DuckDNS for domain name resolution
- PostgreSQL database container

## Technology Stack
- **Backend**: Java 17, Spring Boot 2.7.5
- **Database**: PostgreSQL 17.2 (production)
- **Frontend**: Thymeleaf, HTML, CSS, JavaScript
- **Build Tool**: Gradle 7.6
- **Infrastructure as Code**: OpenTofu (TF) 1.9.1
- **CI/CD**: GitLab CI/CD
- **Containerization**: Docker and Docker Compose
- **Configuration Management**: Ansible
- **Cloud Provider**: Microsoft Azure

## Local Development

### Prerequisites
- Java 17 or later
- Gradle 7.6+
- Docker and Docker Compose
- Git

### Setup
1. Clone the repository:
   ```
   git clone https://gitlab.com/your-username/infra3-project.git
   cd infra3-project
   ```

2. Build the application:
   ```
   ./gradlew build
   ```

3. Run locally:
   ```
   ./gradlew bootRun
   ```

4. Access the application at http://localhost:8080

### Running with Docker Compose
Make a .env file in the root directory. Example: `infrastructure/ansible/templates/.env.j2`
```bash
# Build the image
docker build -t infra3-project/backend:local .

# Run with Docker Compose
docker-compose up -d
```

## CI/CD Pipeline

The project uses GitLab CI/CD for continuous integration and continuous deployment. The pipeline is defined in `.gitlab-ci.yml` and consists of several stages.

### Pipeline Stages

1. **Validate**: Validates the OpenTofu infrastructure code
   - Linting and format checking
   - Resource validation

2. **Package**: Builds and publishes the Docker image
   - Multi-stage Docker build with caching
   - Publish to GitLab Container Registry

3. **Deploy**: Provisions infrastructure and deploys the application
   - OpenTofu infrastructure provisioning on Azure 
   - Ansible configuration management
   - Docker Compose deployment

4. **Cleanup**: (Manual) Destroys the infrastructure when needed
   - OpenTofu destroy command

### Required Variables

The pipeline requires the following GitLab CI/CD variables:

#### Azure Authentication
| Variable | Description | Type |
|----------|-------------|------|
| `ARM_CLIENT_ID` | Azure Service Principal Client ID | Variable |
| `ARM_TENANT_ID` | Azure Tenant ID | Variable |
| `ARM_SUBSCRIPTION_ID` | Azure Subscription ID | Variable |
| `TOFU_PASSPHRASE` | Passphrase for OpenTofu state encryption | Variable (Masked) |

#### Domain Configuration
| Variable | Description | Type |
|----------|-------------|------|
| `DOMAIN_NAME` | Your DuckDNS domain name (e.g., example.duckdns.org) | Variable |
| `DOMAIN_NAME_PREFIX` | Azure DNS label prefix | Variable |
| `DUCKDNS_TOKEN` | DuckDNS authentication token | Variable (Masked) |

#### SSH Authentication
| Variable | Description | Type |
|----------|-------------|------|
| `SSH_PRIVATE_KEY` | SSH private key for VM access | Variable (Masked) |
| `SSH_PUBLIC_KEY` | SSH public key for VM access | Variable |

#### Application Configuration
| Variable | Description | Type |
|----------|-------------|------|
| `DB_USERNAME` | PostgreSQL database username | Variable |
| `DB_PASSWORD` | PostgreSQL database password | Variable (Masked) |
| `ADMIN_USERNAME` | Application admin username | Variable |
| `ADMIN_PASSWORD` | Application admin password | Variable (Masked) |

### OpenTofu Infrastructure

The infrastructure is defined as code using OpenTofu (based on Terraform) in the `infrastructure/opentofu` directory. It provisions:

- Azure Resource Group
- Virtual Network and Subnet
- Network Security Group
- Public IP Address
- Linux Virtual Machine (AlmaLinux 9)

### Docker Containerization

The application is containerized using Docker with a multi-stage build:

1. **Build Stage**: Uses Gradle to build the Java application
2. **Runtime Stage**: Uses Distroless Java image for minimal attack surface

The CI/CD pipeline leverages build caching to significantly reduce build times.

### Ansible Deployment

After infrastructure provisioning, Ansible:

1. Installs and configures Docker on the VM
2. Sets up DuckDNS for domain management
3. Configures Traefik as a reverse proxy with automatic TLS
4. Deploys the application stack using Docker Compose

### Azure OIDC Authentication
The pipeline uses OpenID Connect (OIDC) federation for secure, passwordless authentication to Azure.
The setup uses GitLab's ID tokens feature via the OpenTofu CI/CD component, with Azure OIDC configuration in setup-id-tokens.sh.

## Infrastructure Components

### Application Server (Spring Boot)
- Runs in a Docker container
- Serves the web application on port 8080
- Connected to PostgreSQL database

### PostgreSQL Database
- Runs in a Docker container
- Data persists in a Docker volume
- Default credentials configurable via CI/CD variables

### Traefik Reverse Proxy
- Handles routing and TLS termination
- Automatic HTTPS certificate issuance via Let's Encrypt
- DuckDNS plugin for DNS challenge

## Deployment Workflow

1. Push code to the repository
2. GitLab CI/CD pipeline triggers automatically
3. OpenTofu provisions or updates the Azure infrastructure
4. Docker image is built and pushed to GitLab Container Registry
5. Ansible configures the VM and deploys the application
6. Application is accessible via the configured domain name

## Troubleshooting

### Common Issues

#### SSH Connection Issues
Check that your SSH key pair is correctly configured as CI/CD variables.

#### Deployment Failures
Check the CI/CD pipeline logs for detailed error messages. Common issues include:
- Azure authentication problems
- Docker Registry authentication failures
- Incorrect variable configuration

#### Application Not Accessible
- Verify DNS propagation for your domain
- Check the SSL certificate issuance in Traefik logs
- Ensure all containers are running with `docker ps`

## License
This project is licensed under the MIT License.