# AWS core services — 16-service quick reference

**Status:** Learning reference; exercises proposed, not implemented. Added 2026-12-14.

Source: user-supplied infographic “AWS in Plain English,” credited to Jean Lee. The table paraphrases the infographic and adds security-oriented learning objectives. Original artwork is not redistributed.

| Service | Purpose | Security / homelab learning objective |
|---|---|---|
| EC2 | Virtual compute instances | Instance roles, security groups, patching |
| S3 | Object storage | Bucket policies, public access blocking, encryption |
| RDS | Managed relational databases | Private connectivity, backups, database credentials |
| DynamoDB | Managed key-value and document database | Resource permissions and data protection |
| VPC | Logically isolated cloud networking | Subnets, routing, security groups, network ACLs |
| IAM | Identity and permissions management | Roles, policies, least privilege and temporary credentials |
| Lambda | Event-driven serverless compute | Execution roles, secrets and logging |
| API Gateway | Managed API entry point | Authentication, authorization and throttling |
| CloudFront | Content delivery network | TLS, origin protection and access restrictions |
| SQS | Managed message queues | Queue policies, encryption and dead-letter queues |
| SNS | Publish/subscribe notifications | Topic permissions and security alert delivery |
| CloudWatch | Metrics, logs and alarms | Operational monitoring and alerting |
| CloudTrail | AWS API and account activity auditing | Investigate identity activity and configuration changes; verify event coverage |
| CloudFormation | Declarative infrastructure as code | Review templates, permissions and configuration drift |
| EKS | Managed Kubernetes control plane | Cluster access, workload identities and RBAC |
| Step Functions | Managed workflow orchestration | Execution roles, error handling and auditability |

## Proposed learning sequence

1. IAM: users, roles, policies, credential reports and least privilege.
2. CloudTrail and CloudWatch: distinguish audit events from operational telemetry; investigate approved test activity.
3. VPC, EC2 and S3: network boundaries, instance roles and storage access controls.
4. Lambda, API Gateway, SNS and SQS: secure event-driven applications and notifications.
5. RDS and DynamoDB: database access and protection.
6. CloudFormation: reproduce reviewed configurations; CloudFront, Step Functions and EKS as later extensions.

Use [Cybr IAM labs](https://cybr.com/hands-on-labs/iam/) and [AWS documentation](https://docs.aws.amazon.com/) as learning resources. Prefer hosted training sandboxes; verify current pricing and cleanup requirements before provisioning personal AWS resources. Budgets are alerts, not hard spending caps. Use fictional data, MFA, least privilege and no employer infrastructure.

## Technical clarifications

S3 is object storage, not literally unlimited per object. EC2 memory monitoring generally requires additional telemetry. IAM authorization depends on applicable policy types and explicit denies; an allow alone does not guarantee access. CloudTrail coverage and retention depend on event types and configuration. These clarifications are supplemental to the supplied infographic.

Related: [Master roadmap](../../ROADMAP.md), [IAM engineering plan](../iam/engineering-learning-plan.md), [SOC shift simulation](soc-l1-analyst-shift.md).
