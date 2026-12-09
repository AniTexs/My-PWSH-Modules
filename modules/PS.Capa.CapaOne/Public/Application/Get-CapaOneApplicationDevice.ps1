function Get-CapaOneApplicationDevice {
    <#
    .SYNOPSIS
    Retrieves applications from CapaOne.
    .DESCRIPTION
    Calls the application endpoint for the current organization.
    .EXAMPLE
    PS> Get-CapaOneApplication
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory=$true,ValueFromPipelineByPropertyName=$true)]
        [int]$ApplicationId
    )
    $BaseUri = "/organizations/{{OrgId}}"
    $response = (Invoke-CapaOneApi -Path "$BaseUri/application/match/$ApplicationId")
    $response.content
}