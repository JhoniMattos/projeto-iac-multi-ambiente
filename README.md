# Projeto IaC Multi-Ambiente (Terraform + AWS)

Este projeto implementa uma infraestrutura básica na AWS utilizando **Terraform**, organizada em **módulos reutilizáveis** e **workspaces** para gerenciar múltiplos ambientes (`dev`, `staging`, `prod`).

---

## 🚀 Arquitetura

### Recursos principais
- **VPC**  
  Rede privada isolada para cada ambiente, com subnets públicas e privadas.  
  - CIDR configurável por ambiente.  
  - DNS habilitado para resolução interna.

- **Subnets**
  - **Públicas** → usadas para balanceador de carga (ALB) e recursos que precisam de IP público.  
  - **Privadas** → usadas para instâncias EC2 de aplicação.

- **Internet Gateway (IGW)**  
  Permite tráfego de saída da VPC para a internet (ligado às subnets públicas).

- **Route Tables**  
  Associam subnets públicas ao IGW. Subnets privadas permanecem isoladas.

- **Security Groups**
  - **app-sg** → permite **HTTP (80)** de qualquer origem e **SSH (22)** apenas de IP autorizado.

- **Instâncias EC2**
  - Criadas em subnets privadas.  
  - Tipo de instância varia por ambiente:
    - `dev`: `t3.micro`
    - `staging`: `t3.small`
    - `prod`: `t3.medium`  
  - Acessadas via **key pair** configurada (`key_name`).

- **Application Load Balancer (ALB)**
  - Fica nas subnets públicas.  
  - Distribui tráfego HTTP para as instâncias EC2 em subnets privadas.  
  - Health check em `/`.

---

## 🔗 Dependências entre recursos

1. **VPC (module.network)**  
   - Base de toda a rede.  
   - Deve ser criada antes das subnets, SGs e EC2.

2. **Subnets (module.network)**  
   - Dependem da VPC.  
   - Subnets públicas se associam a Route Table com IGW.  
   - Outputs exportam `public_subnet_ids` e `private_subnet_ids`.

3. **Security Groups (module.compute)**  
   - Dependem da VPC.  
   - Usados pelas instâncias EC2 e pelo ALB.

4. **Instâncias EC2 (module.compute)**  
   - Criadas dentro das **subnets privadas**.  
   - Associadas ao SG `app-sg`.

5. **ALB (module.alb)**  
   - Criado nas **subnets públicas**.  
   - Aponta para as instâncias EC2 em **subnets privadas** (target group).  
   - Depende de `module.compute`.

> No Terraform, essas relações são resolvidas automaticamente, mas adicionamos `depends_on` quando necessário para garantir ordem correta.

---

