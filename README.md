# terraform-multicloud-network

Reusable Terraform modules for landing-zone networking on **AWS**, **OCI**
and **GCP**, exposing the same design across the three clouds: a network
with public and private tiers, managed egress (NAT) and sane defaults.

| Module | Cloud | What it creates |
|--------|-------|-----------------|
| `modules/aws-vpc` | AWS | VPC, public/private subnets per AZ, IGW, NAT gateway, route tables |
| `modules/oci-vcn` | OCI | VCN, public/private regional subnets, internet/NAT gateways, route tables, security lists |
| `modules/gcp-vpc` | GCP | Custom-mode VPC, subnets with flow logs, Cloud Router + Cloud NAT, baseline firewall rules |

## Design decisions

- **Same mental model everywhere**: every module takes a name + CIDR and
  produces a public tier (direct internet route) and a private tier
  (egress-only via NAT), so multi-cloud architectures stay symmetric.
- **Subnet math is derived**: subnets are carved from the network CIDR with
  `cidrsubnet()` — callers pass one CIDR, not a list of subnet CIDRs.
- **Secure-by-default details**: GCP SSH ingress defaults to the IAP range
  (no public IPs needed), OCI private subnets prohibit public VNICs, GCP
  subnets ship with VPC flow logs enabled.
- **NAT is optional** (`enable_nat_gateway` / `enable_cloud_nat`) because it
  is the main cost driver in lab environments.

## Usage

Each cloud has a ready-to-run example under `examples/`:

```bash
cd examples/aws-vpc        # or oci-vcn / gcp-vpc
terraform init
terraform plan
```

Or consume a module directly:

```hcl
module "vpc" {
  source = "github.com/<your-user>/terraform-multicloud-network//modules/aws-vpc"

  name               = "prod"
  cidr_block         = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
}
```

## Authentication

Credentials are never stored in this repo:

- **AWS**: standard credential chain (`AWS_PROFILE`, SSO, instance roles)
- **OCI**: `~/.oci/config` or instance/resource principals
- **GCP**: `gcloud auth application-default login` or service-account impersonation

## Roadmap

- Cross-cloud connectivity examples (AWS Site-to-Site VPN ↔ OCI/GCP)
- Optional VPC/VCN peering submodules
- CI with `terraform fmt -check`, `validate` and tflint

## License

MIT
