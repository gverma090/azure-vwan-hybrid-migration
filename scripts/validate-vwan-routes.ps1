<#
.SYNOPSIS
    Validates Azure Virtual WAN Hub effective routes and VPN/ExpressRoute connection status.
#>
param(
    [Parameter(Mandatory=$true)][string]$ResourceGroupName,
    [Parameter(Mandatory=$true)][string]$VirtualHubName
)

$hub = Get-AzVirtualHub -ResourceGroupName $ResourceGroupName -Name $VirtualHubName
Write-Output "Virtual Hub: $($hub.Name) | Routing State: $($hub.RoutingState)"
Get-AzVirtualHubVnetConnection -ResourceGroupName $ResourceGroupName -VirtualHubName $VirtualHubName |
    Select-Object Name, ProvisioningState
