# AWS Site-to-Site VPN Setup with Terraform and IPsec

This project provisions an "on-premises" VPC in AWS and configures a site-to-site VPN using Terraform and IPsec (strongSwan/Libreswan). It is intended for hybrid cloud or lab environments where you want to simulate a secure connection between AWS and your local network.

## Prerequisites

- [Terraform](https://www.terraform.io/) (v1.0+ recommended)
- [AWS CLI](https://aws.amazon.com/cli/) (configured with credentials)
- An AWS account with permissions to create VPCs, subnets, gateways, and security groups
- [strongSwan](https://www.strongswan.org/) or [Libreswan](https://libreswan.org/) installed on your local machine (for IPsec VPN)

## Setup Instructions

### 1. Clone the Repository

```
git clone <repo-url>
cd <project-directory>
```

### 2. Configure AWS Credentials

Ensure your AWS CLI is configured:

```
aws configure
```

Or set environment variables:

```
export AWS_ACCESS_KEY_ID=your-access-key
export AWS_SECRET_ACCESS_KEY=your-secret-key
export AWS_DEFAULT_REGION=us-east-1
```

### 3. Initialize and Apply Terraform

```
terraform init
terraform apply
```

Review the plan and type `yes` to confirm. This will create the VPC, subnet, internet gateway, route table, and security group.

### 4. Configure IPsec on Your Local Machine

Edit the `ipsecconf` file as needed. It contains two tunnel configurations matching the AWS VPN endpoints. Copy it to your strongSwan/Libreswan config directory (e.g., `/etc/ipsec.conf`).

Also, ensure you have the correct shared secret in `/etc/ipsec.secrets`.

Restart the IPsec service:

```
sudo systemctl restart strongswan
# or
sudo systemctl restart ipsec
```

### 5. Verify the VPN Connection

Check the status:

```
sudo ipsec statusall
```

You should see both tunnels established.

## Troubleshooting

- Ensure security group rules allow UDP 500 and 4500.
- Check your local firewall for blocked ports.
- Review logs with `sudo journalctl -u strongswan` or `sudo journalctl -u ipsec`.
- Confirm AWS VPN endpoint IPs and shared secrets match your configuration.

## References
- [AWS Site-to-Site VPN Documentation](https://docs.aws.amazon.com/vpn/latest/s2svpn/)
- [strongSwan Documentation](https://wiki.strongswan.org/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

---

Feel free to customize the configuration files for your environment.

