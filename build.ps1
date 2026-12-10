param(
    [int[]]$Versions = @(14, 16, 18, 20, 22, 24, 26, 27)
)

$ErrorActionPreference = "Stop"

$variants = @{
    "14" = "bullseye"
    "16" = "bookworm"
    "18" = "bookworm"
    "20" = "trixie"
    "22" = "trixie"
    "24" = "trixie"
    "26" = "trixie"
    "27" = "trixie"
}

foreach ($version in $Versions) {
    $variant = if ($variants.ContainsKey("$version")) {
        $variants["$version"]
    } else {
        "trixie"
    }

    $nodeVersionArg = "$version"

    # Resolve latest alpha tag dynamically if major version is 27
    if ($version -eq 27) {
        Write-Host "Fetching latest Node.js 27 alpha tag for $variant..."
        $apiUrl = "https://hub.docker.com/v2/repositories/library/node/tags?name=27.0.0-alpha&page_size=100"

        $response = Invoke-RestMethod -Uri $apiUrl
        Write-Host "Fetched $(($response.results | Measure-Object).Count) tags from Docker Hub."

        $matchingTag = $response.results |
            Where-Object { $_.name -match "^27\.0\.0-alpha\.[\d\.]+-$variant$" } |
            Sort-Object { [datetime]$_.last_updated } -Descending |
            Select-Object -First 1 -ExpandProperty name

        if (-not $matchingTag) {
            throw "Could not find an active Node.js 27 alpha tag for $variant on Docker Hub."
        }

        $nodeVersionArg = $matchingTag -replace "-$variant$", ""
        Write-Host "Resolved base version to: $nodeVersionArg"
    }


    $tag = "ghcr.io/consolex1/pterodactyl-egg-nodejs:$version"

    Write-Host ""
    Write-Host "========================================"
    Write-Host " Building Node.js $version ($nodeVersionArg)"
    Write-Host " Base: $variant"
    Write-Host " Tag:  $tag"
    Write-Host "========================================"

    docker build `
        --build-arg "NODE_VERSION=$nodeVersionArg" `
        --build-arg "NODE_VARIANT=$variant" `
        -t $tag `
        -f docker/node/Dockerfile .

    if ($LASTEXITCODE -ne 0) {
        throw "Build failed for Node.js $version"
    }

    docker run --rm $tag node --version

    if ($LASTEXITCODE -ne 0) {
        throw "Runtime test failed for Node.js $version"
    }

    Write-Host "Pushing $tag..."

    docker push $tag

    if ($LASTEXITCODE -ne 0) {
        throw "Push failed for Node.js $version"
    }

    Write-Host "Successfully pushed $tag"
}