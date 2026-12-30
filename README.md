k8s!
====

This repo is the infrastructure-as-code for my Kubernetes cluster.

Terraform
---------

[Terraform](https://www.terraform.io/) is used to set up everything, from Kubernetes itself to the 
applications that run on it.

You'll need to create a [GCloud storage bucket](https://cloud.google.com/storage/docs/creating-buckets)
in the [Google Cloud Console](https://console.cloud.google.com/storage/browser) to store the
Terraform state file.

Once this bucket is created, you can initialise the repository. In the `terraform/` folder:

```sh
# Ensure you're logged into gcloud
gcloud auth application-default login
# Then initialise the repo & backend
terraform init -backend-config bucket=name-of-the-bucket-created-above
```

To run terraform, from the `terraform/` folder:

```sh
# List differences between plan and reality:
terraform plan

# Apply the changes:
terraform apply
```

This will create the cluster and install applications on it. You may need to run it twice at first,
as terraform will refuse to create the ClusterIssuer until its CRDs are set up.
