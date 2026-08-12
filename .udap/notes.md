# springboot-aws-ec2 — Build Notes

## Decisions
- Spring Boot 3.3.5 / Java 17 (not scaffold's 4.1.0/Java 21 — kept at stable LTS)
- pom.xml: corrected invalid artifact IDs (spring-boot-starter-webmvc → spring-boot-starter-web; removed non-existent *-test variants)
- EC2 t3.small (Ubuntu 22.04) in us-east-1, default VPC reused
- Nginx as reverse proxy (80 → 8080) — app stays on port 8080, world-facing on 80
- Ansible deploys JAR from CI runner (mvn package runs in configure stage, finds target/*.jar)
- Systemd service runs as dedicated 'springboot' system user for least privilege
- Elastic IP used so the IP stays stable across instance stops/starts

## Status
- [x] Architecture written
- [x] Pipeline written
- [x] Design approved
- [x] Plan approved
- [x] Scaffold generated
- [x] pom.xml fixed (Spring Boot 3.3.5, Java 17, correct deps)
- [x] application.properties configured (port 8080, actuator exposed)
- [x] HomeController added (/ → index.html)
- [x] Terraform IaC written (infra/)
- [x] Ansible playbook written (ansible/site.yml)
- [x] README.md written
- [ ] validate_project
- [ ] test_project
- [ ] create_repo_and_push
- [ ] deploy

## Known issues / Gotchas
- Each CI job is a fresh runner — configure stage rebuilds the JAR (can't share artifacts cross-job without download-artifact step; rebuild is simpler and reliable)
- ansible.builtin modules only — no community.general used (avoided npm/ufw/docker_* module issues)
- wait_for_connection in pre_tasks handles cold boot race with cloud-init
