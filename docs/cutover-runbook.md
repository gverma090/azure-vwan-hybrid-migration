# Cutover Runbook: Azure Virtual WAN Migration

## Pre-Migration Checklist
- [ ] Verify ExpressRoute circuit provisioning state (`Enabled` / `Provisioned`)
- [ ] Validate BGP ASN & peering prefixes for HQ/DC and SD-WAN CPEs
- [ ] Confirm P2S VPN root/client certificates and RADIUS/Entra ID auth

## During Cutover
- [ ] Attach Spoke VNets to Virtual WAN Hub via `VNet Connection`
- [ ] Enable BGP route propagation on Hub Route Tables
- [ ] Shift branch SD-WAN CPE tunnels to vWAN S2S VPN Gateway

## Post-Migration Validation
- [ ] Run `scripts/validate-vwan-routes.ps1`
- [ ] Confirm zero packet loss from HQ/DC to PROD/UAT Spoke VNets
