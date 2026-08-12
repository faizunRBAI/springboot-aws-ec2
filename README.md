# springboot-aws-ec2

A **Spring Boot 3.3** application (Java 17, Maven) deployed on **AWS EC2** (t3.small, Ubuntu 22.04) via the UDAP platform.

---

## Stack

| Layer      | Technology                       |
|------------|----------------------------------|
| Runtime    | Java 17 (OpenJDK)                |
| Framework  | Spring Boot 3.3.5                |
| Build tool | Apache Maven                     |
| Server     | Nginx (reverse proxy → :8080)    |
| IaC        | Terraform 1.6+ (AWS provider 5)  |
| Config     | Ansible (ansible-core)           |
| CI/CD      | GitHub Actions (UDAP pipeline)   |
| Cloud      | AWS EC2 t3.small — us-east-1     |

---

## Local development

```bash
# Prerequisites: Java 17, Maven 3.9+

# Run tests
./mvnw test

# Build fat JAR
./mvnw package -DskipTests

# Run locally
./mvnw spring-boot:run
# → http://localhost:8080
# → http://localhost:8080/actuator/health
```

---

## Deployment

Deployments are managed by the UDAP platform:

1. Push to `main` → GitHub Actions pipeline triggers automatically.
2. **build** — compiles & packages the JAR.
3. **test** — runs the unit test suite.
4. **provision** — Terraform creates EC2, EIP, SG (idempotent).
5. **configure** — Ansible installs Java 17 + Nginx, deploys the JAR as a `systemd` service.
6. **verify** — health-check polls `http://<EIP>/actuator/health` with retries.

### Pipeline secrets (set by the platform)

| Secret             | Purpose                                  |
|--------------------|------------------------------------------|
| `PROJECT_NAME`     | Resource name prefix                     |
| `TF_STATE_BUCKET`  | S3 bucket for Terraform state            |
| `SSH_USER`         | OS SSH user (`ubuntu`)                   |
| `SSH_PRIVATE_KEY`  | Deploy SSH private key                   |
| `SSH_PUBLIC_KEY`   | Deploy SSH public key (EC2 key pair)     |
| `AWS_ACCESS_KEY_ID`| AWS credentials                          |
| `AWS_SECRET_ACCESS_KEY` | AWS credentials                    |

---

## Endpoints

| Path               | Description                      |
|--------------------|----------------------------------|
| `/`                | Landing page                     |
| `/actuator/health` | Spring Boot health indicator     |
| `/actuator/info`   | Application info                 |

---

## Infrastructure

- **VPC**: default VPC (us-east-1)
- **EC2**: t3.small, Ubuntu 22.04 LTS, 20 GB gp3
- **EIP**: static public IP attached to the instance
- **SG**: ingress 22/tcp (SSH), 80/tcp (HTTP); egress all
- **Terraform state**: S3 (platform-managed bucket)

---

## License

MIT
