# Azure Virtual WAN Hybrid Connectivity & Migration Blueprint

[![Azure vWAN](https://img.shields.io/badge/Azure-Virtual_WAN-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/en-us/products/virtual-wan)
[![ExpressRoute](https://img.shields.io/badge/ExpressRoute-HQ%2FDC-00BCF2?style=for-the-badge)](https://azure.microsoft.com/)
[![SD-WAN](https://img.shields.io/badge/SD--WAN-Site--to--Site_VPN-7B42BC?style=for-the-badge)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

Enterprise migration blueprint, connectivity decision matrix, wave planning, cutover runbook, and validation scripts for **Azure Virtual WAN (vWAN)** hybrid networking connecting **HQ/DC (ExpressRoute)**, **Branches (SD-WAN CPE Site-to-Site VPN)**, **Remote Users (Point-to-Site VPN)**, and **Spoke VNets**.

## Hybrid Connectivity Architecture

```mermaid
graph TD
    vWAN["Azure Virtual WAN Hub"]
    VNet1["Spoke VNet 1"] -->|VNet Connection| vWAN
    VNet2["Spoke VNet 2"] -->|VNet Connection| vWAN
    VNet3["Spoke VNet 3"] -->|VNet Connection| vWAN
    HQ["HQ / Data Center"] -->|ExpressRoute| vWAN
    B1["Branch 1 (SD-WAN CPE)"] -->|Site-to-Site VPN| vWAN
    B2["Branch 2 (SD-WAN CPE)"] -->|Site-to-Site VPN| vWAN
    RU["Remote Users (Windows/macOS/Linux/Android)"] -->|Point-to-Site VPN| vWAN
```

## Connectivity Decision Matrix

| Source | Connectivity Method | Target | Use Case |
| :--- | :--- | :--- | :--- |
| **HQ / DC** | ExpressRoute | Azure Virtual WAN | High-throughput, low-latency private backbone |
| **Branch Offices** | Site-to-Site VPN (SD-WAN CPE) | Azure Virtual WAN | Encrypted branch-to-cloud & branch-to-branch transit |
| **Remote Users** | Point-to-Site VPN | Azure Virtual WAN | Secure remote workforce access (multi-OS) |
| **Azure Workloads** | VNet Connection | Azure Virtual WAN | Spoke-to-hub & any-to-any transitive routing |

## Repository Structure

```text
azure-vwan-hybrid-migration/
├── docs/
│   ├── wave-planning.md        # Migration wave schedule (Wave 1-3)
│   └── cutover-runbook.md      # Pre/During/Post-migration cutover checklist
├── scripts/
│   └── validate-vwan-routes.ps1 # Post-cutover BGP & VNet route validation
├── .gitignore
├── LICENSE
└── README.md
```
