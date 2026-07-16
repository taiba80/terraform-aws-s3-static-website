# 🚀 Terraform AWS S3 Static Website Hosting

Deploy a static website on **Amazon S3** using **Terraform**. This project provisions the required AWS resources, uploads your website files, and enables S3 Static Website Hosting—all through Infrastructure as Code (IaC).

---

## 📌 Features

- Create an Amazon S3 bucket
- Configure bucket ownership controls
- Configure public access settings
- Apply bucket ACL
- Upload `index.html` and `error.html`
- Enable S3 Static Website Hosting
- Output the website endpoint after deployment
- Destroy all resources with a single command

---

## 🛠️ Prerequisites

Before you begin, ensure you have:

- An AWS account
- Terraform (v1.5 or later recommended)
- AWS CLI installed
- Git installed
- AWS credentials configured

Verify the installations:

```bash
terraform -version
aws --version
git --version
```

---

## 🔑 Configure AWS Credentials

Configure your AWS credentials before running Terraform.

```bash
aws configure
```

Enter:

```text
AWS Access Key ID:
AWS Secret Access Key:
Default region name: us-east-1
Default output format: json
```

Verify that AWS CLI is working:

```bash
aws sts get-caller-identity
```

---

## 📥 Clone the Repository

```bash
git clone https://github.com/taiba80/terraform-aws-s3-static-website.git
```

Move into the project directory:

```bash
cd terraform-aws-s3-static-website
```

---

## 📂 Project Structure

```text
terraform-aws-s3-static-website/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── index.html
├── error.html
└── README.md
```

---

## ⚙️ Configure the Bucket Name

Open:

```text
terraform.tfvars
```

Update the bucket name with a **globally unique** value.

Example:

```hcl
bucketname = "your-unique-s3-bucket-name"
```

> **Note:** S3 bucket names must be unique across all AWS accounts.

---

## 🚀 Deploy the Infrastructure

### Step 1: Initialize Terraform

```bash
terraform init
```

---

### Step 2: Validate the Configuration

```bash
terraform validate
```

---

### Step 3: Review the Execution Plan

```bash
terraform plan
```

Terraform will display the resources it plans to create.

---

### Step 4: Apply the Configuration

```bash
terraform apply
```

When prompted:

```text
Do you want to perform these actions?
```

Type:

```text
yes
```

Terraform will create:

- Amazon S3 Bucket
- Ownership Controls
- Public Access Configuration
- Bucket ACL
- Website Configuration
- Upload `index.html`
- Upload `error.html`

---

## 🌐 Access Your Website

After deployment, display the outputs:

```bash
terraform output
```

Example:

```text
bucket_name = "your-unique-s3-bucket-name"

website_endpoint = "your-unique-s3-bucket-name.s3-website-us-east-1.amazonaws.com"
```

Open your website in a browser:

```text
http://your-unique-s3-bucket-name.s3-website-us-east-1.amazonaws.com
```

> **Note:** Use **HTTP**, not HTTPS, for the S3 website endpoint.

---

## ✅ Verify the Uploaded Files

List the objects in your bucket:

```bash
aws s3 ls s3://your-unique-s3-bucket-name
```

Expected output:

```text
index.html
error.html
```

---

## 📸 Example Output

```bash
terraform output
```

```text
bucket_name = "my-demo-bucket"

website_endpoint = "my-demo-bucket.s3-website-us-east-1.amazonaws.com"
```

---

## 🧹 Destroy the Infrastructure

When you're finished, remove all AWS resources:

```bash
terraform destroy
```

Type:

```text
yes
```

This will delete every resource created by Terraform.

---

## 📚 Resources Created

| Terraform Resource | Description |
|--------------------|-------------|
| `aws_s3_bucket` | Creates the S3 bucket |
| `aws_s3_bucket_acl` | Applies the bucket ACL |
| `aws_s3_bucket_public_access_block` | Configures public access settings |
| `aws_s3_bucket_ownership_controls` | Sets bucket ownership |
| `aws_s3_bucket_website_configuration` | Enables static website hosting |
| `aws_s3_object` | Uploads website files |

---

## 📖 Learning Objectives

This project demonstrates how to:

- Use Terraform as Infrastructure as Code (IaC)
- Provision AWS resources
- Configure Amazon S3 Static Website Hosting
- Upload website files with Terraform
- Manage Terraform state
- Use Terraform outputs
- Verify resources using the AWS CLI

---


## 🤝 Contributing

Contributions are welcome!

If you'd like to improve this project:

1. Fork the repository
2. Create a new branch
3. Commit your changes
4. Push your branch
5. Open a Pull Request

---

## 👩‍💻 Author

**Taiba Kamal**

Aspiring DevOps Engineer

GitHub: https://github.com/taiba80

---

## ⭐ Support

If you found this project useful, please consider giving it a **Star** on GitHub.
