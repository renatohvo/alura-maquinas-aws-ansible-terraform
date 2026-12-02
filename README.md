# Infraestrutura como código: preparando máquinas na AWS com Ansible e Terraform

<https://www.alura.com.br/curso-online-infraestrutura-codigo-maquinas-aws-ansible-terraform>

Projeto de **Infrastructure as Code (IaC)** utilizando [Terraform](https://developer.hashicorp.com/terraform) para provisionamento e gerenciamento de recursos na Amazon Web Services (AWS), com [Ansible](https://www.ansible.com/) para automação e configuração das instâncias.

## Tecnologias

- [Terraform](https://developer.hashicorp.com/terraform)
- [Amazon Web Services (AWS)](https://aws.amazon.com/)
- [AWS CLI](https://aws.amazon.com/cli/)
- [Ansible](https://www.ansible.com/)
- SSH

## Pré-requisitos

Antes de executar o projeto, instale e configure as seguintes ferramentas:

### 1. Terraform

Documentação oficial de instalação:

<https://developer.hashicorp.com/terraform/install>

**Instalação no Linux (Ubuntu/Debian):**

Adicione a chave GPG da HashiCorp:

```bash
wget -O - https://apt.releases.hashicorp.com/gpg | \
sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
```

Adicione o repositório oficial:

```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list
```

Atualize os pacotes e instale o Terraform:

```bash
sudo apt update
sudo apt install terraform -y
```

Verifique a instalação:

```bash
terraform version
```

### 2. AWS CLI

O AWS CLI permite configurar e gerenciar as credenciais de acesso à AWS.

Documentação oficial:

<https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html>

Verifique a instalação:

```bash
aws --version
```

### 3. Configuração das credenciais AWS

Configure suas credenciais utilizando:

```bash
aws configure
```

Informe os seguintes dados:

```text
AWS Access Key ID:     SUA_ACCESS_KEY
AWS Secret Access Key: SUA_SECRET_KEY
Default region name:   us-east-1
Default output format: json
```

Verifique se a autenticação está funcionando:

```bash
aws sts get-caller-identity
```

**Importante:** utilize credenciais IAM com as permissões necessárias para os recursos que serão provisionados. Sempre que possível, prefira IAM Roles.

### 4. Ansible

O Ansible será utilizado para automação, configuração e gerenciamento das instâncias provisionadas na AWS.

Documentação oficial:

<https://docs.ansible.com/ansible/latest/installation_guide/installation_distros.html>

**Instalação no Ubuntu:**

Instale o Ansible:

```bash
sudo apt update
sudo apt install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install -y ansible
```

Verifique a instalação:

```bash
ansible --version
```

### 5. SSH

O SSH permite estabelecer conexões remotas com as instâncias EC2 provisionadas na AWS.

Para acessar a máquina, será necessário possuir o arquivo de chave privada `.pem` correspondente ao Key Pair configurado na instância.

**Ajuste as permissões da chave:**

```bash
chmod 400 your_key.pem
```

**Conecte-se à instância EC2:**

```bash
ssh -i your_key.pem USUARIO@IP_PUBLICO
```

Exemplos de usuários SSH conforme o sistema operacional:

| Sistema operacional | Usuário |
| --- | --- |
| Amazon Linux | `ec2-user` |
| Ubuntu | `ubuntu` |
| Debian | `admin` ou usuário configurado na imagem |
| CentOS | `centos` |

Exemplo:

```bash
ssh -i your_key.pem ubuntu@12.123.123.123
```

**Importante:** utilize credenciais IAM com as permissões necessárias para os recursos que serão provisionados. Sempre que possível, prefira IAM Roles.

## Comandos Terraform

Principais comandos utilizados para gerenciar a infraestrutura AWS:

| Comando | Descrição |
| --- | --- |
| `terraform init` | Inicializar o projeto necessários. |
| `terraform plan` | Visualizar o planejamento. |
| `terraform show` | Exibir informações da infraestrutura. |
| `terraform apply` | Aplicar as alterações. |
| `terraform destroy` | Destruir a infraestrutura (quando necessário). |
| `terraform apply -replace="aws_instance.app_server"` | Forçar a substituição diretamente no apply. |

## Comandos Ansible

```bash
ansible-playbook playbook.yml -u ubuntu --private-key your_key.pem -i hosts.yml
```
