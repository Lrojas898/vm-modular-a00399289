# terraform-vm-project

This project provisions a publicly accessible virtual machine in Azure using Terraform, following DevOps best practices. 

## Project Structure

- **main.tf**: The main configuration file that defines the resources to be created and specifies the VM module.
- **variables.tf**: Declares input variables for the Terraform configuration.
- **outputs.tf**: Defines output values returned after applying the configuration.
- **providers.tf**: Specifies the required providers and their configurations.
- **terraform.tfvars**: Contains values for the variables declared in `variables.tf`.
- **modules/vm/**: Contains the VM module with its own configuration, variables, and outputs.
- **environments/**: Contains environment-specific variable files for development and production.

## Getting Started

1. **Install Terraform**: Ensure you have Terraform installed on your machine. You can download it from the [official Terraform website](https://www.terraform.io/downloads.html).

2. **Clone the Repository**: Clone this repository to your local machine.

   ```bash
   git clone <repository-url>
   cd terraform-vm-project
   ```

3. **Configure Variables**: Update the `terraform.tfvars` file with your specific values. Examples for `dev` and `prod` are under `environments/`.

4. **Login to Azure**: Authenticate with Azure CLI so the provider can use your credentials.

   ```bash
   az login
   az account show
   ```

5. **Initialize Terraform**: Run the following command to initialize the Terraform configuration.

   ```bash
   terraform init
   ```

6. **Plan the Deployment**: Execute the plan command to see what resources will be created.

   ```bash
   terraform plan
   ```

7. **Apply the Configuration**: Apply the configuration to provision the resources.

   ```bash
   terraform apply
   ```

8. **Access the VM**: After the deployment is complete, fetch outputs:

   ```bash
   terraform output
   ```

   You can SSH using the helper output:

   ```bash
   $(terraform output -raw ssh_command)
   ```

   Default credentials (for educational purposes only):

   - Username: `devuser`
   - Password: `DevOps!1234` (change this in production!)

## Best Practices

- Use separate variable files for different environments (e.g., `dev`, `prod`).
- Keep sensitive information out of version control.
- Regularly update your Terraform version and providers.
 - Restrict SSH access by CIDR where possible (avoid `0.0.0.0/0` for prod).
 - Prefer SSH keys over passwords in real environments.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.