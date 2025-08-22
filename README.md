# tinfra

this is the repo for infras deployment Iac using terraform and terragrunt.

```
.
├── live/
│   ├── dev/
│   │   ├── us-east-1/
│   │   │   ├── my-app-a/
│   │   │   │   └── terragrunt.hcl
│   │   │   └── my-app-b/
│   │   │       └── terragrunt.hcl
│   └── prod/
│       ├── us-east-1/
│       │   ├── my-app-a/
│       │   │   └── terragrunt.hcl
│       │   └── my-app-b/
│       │       └── terragrunt.hcl
├── modules/
│   ├── app-cluster/
│   │   ├── main.tf
│   │   └── variables.tf
│   └── rds-database/
│       ├── main.tf
│       └── variables.tf
├── common.hcl
└── README.md

```

this is for demo purpuese so we only need to have dev envs with single region and some infra resources that will be interact with local LocalStack aws simulation service, modules will contain:
all aws services that will be simulated by localstack

1. kubernetes cluster (EKS)
2. install argocd on each clusters
3. networks (aws networks, such as dns and vpc)
4. IAM roles and policies (service account creation and scops)
5. s3 & databases creations. 
6. Git repo group access modules (for managing access to git repositories such as input user email and such)