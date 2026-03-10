# Лабораторна робота №3 — Infrastructure as Code з Terraform на AWS

Автоматизоване розгортання хмарної інфраструктури AWS за допомогою Terraform (IaC).
Варіант 17 — savchenko-andrii-17

## Опис проєкту

Проєкт розгортає ізольоване мережеве середовище в AWS та веб-сервер Apache з кастомною конфігурацією:
- VPC з двома публічними підмережами в різних зонах доступності (eu-central-1a, eu-central-1b)
- Internet Gateway та таблиця маршрутизації
- Security Group з обмеженим SSH доступом та відкритим веб-портом 8081
- EC2 інстанс (Ubuntu 24.04 LTS) з автоматичним налаштуванням Apache2 через user_data
- Віддалений стан (Remote Backend) у S3 з нативним блокуванням

## Prerequisites

- AWS CLI v2 встановлений та налаштований (`aws configure`)
- Terraform >= 1.10.0
- Git
- S3 бакет `tf-state-lab3-savchenko-andrii-17` створений заздалегідь

## Використання

### Ініціалізація проєкту
Завантажує провайдер AWS та підключається до віддаленого стану S3:
```bash
terraform init
```

### Планування змін
Показує які ресурси будуть створені/змінені/видалені без реального застосування:
```bash
terraform plan
```

### Розгортання інфраструктури
Створює всі ресурси в AWS. Потребує підтвердження `yes`:
```bash
terraform apply
```

### Знищення інфраструктури
Видаляє всі створені ресурси. Потребує підтвердження `yes`:
```bash
terraform destroy
```

## Параметри варіанту

| Параметр | Значення |
|---|---|
| VPC CIDR | 10.17.0.0/16 |
| Subnet A (eu-central-1a) | 10.17.10.0/24 |
| Subnet B (eu-central-1b) | 10.17.20.0/24 |
| Web Port | 8081 |
| ServerName | var17.local |
| DocumentRoot | /var/www/site_17 |
| S3 Bucket | tf-state-lab3-savchenko-andrii-17 |
| State Key | env/dev/var17.tfstate |