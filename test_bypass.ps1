function ValidateFiles
(
    [Object[]] $Files
) {
    $disallowedExtensions = @('.ps1', '.psm1', '.yml', '.yaml')
    $disallowedFiles = @('CODEOWNERS')

    $Files | ForEach-Object {
        $filename = $_.filename
        $status = $_.status
        Write-Host "- $filename $status"
        $extension = [System.IO.Path]::GetExtension($filename)
        $name = [System.IO.Path]::GetFileName($filename)
        if (($extension -in $disallowedExtensions) -or ($name -in $disallowedFiles) -or $filename.StartsWith(".github/") -or $filename.Contains("/.AL-Go/") -or $filename.StartsWith(".AL-Go/")) {
            throw "Pull Request containing changes to scripts, workflows, CODEOWNERS or AL-Go configuration are not allowed from forks."
        }
    }
}

$files = @(
    @{ filename = "TestApp/.AL-GO/exploit.sh"; status = "added" },
    @{ filename = "TestApp/.AL-GO/PipelineInitialize.ps1 "; status = "added" }
)

try {
    ValidateFiles -Files $files
    Write-Host "SUCCESS: Final bypass worked!"
}
catch {
    Write-Host "FAILURE: Bypass caught! Error: $($_.Exception.Message)"
}
