[CmdletBinding()]
param(
  [switch]$NoPush,
  [string[]]$NotePaths = @()
)

$ErrorActionPreference = 'Stop'
$SourceRoot = 'D:\learn\FPKS'
$RepoRoot = 'D:\site\website1'
$ContentRoot = Join-Path $RepoRoot 'content'
$LogRoot = Join-Path $env:LOCALAPPDATA 'FPKS-Publish'
$LogFile = Join-Path $LogRoot 'publish.log'
$MutexName = 'Local\FPKS-Website-Publish'
$env:GIT_SSH_COMMAND = '"C:/Program Files/Git/usr/bin/ssh.exe" -F /dev/null -o BatchMode=yes -o ConnectTimeout=15 -o StrictHostKeyChecking=yes'
$AllowedDirectories = @(
  'AISE',
  'assets',
  'Classical Mechanics',
  'DSP',
  'Group',
  '数理方法',
  '统计物理',
  '量子力学'
)
# Only dated Language folders from November 2026 onward are public.
# Discover them on every run so later months and years inherit this boundary.
$LanguageDailyRoot = Join-Path $SourceRoot 'Language\每日'
if (Test-Path -LiteralPath $LanguageDailyRoot -PathType Container) {
  $AllowedDirectories += @(Get-ChildItem -LiteralPath $LanguageDailyRoot -Directory |
    Where-Object { $_.Name -match '^\d{4}-(0[1-9]|1[0-2])$' -and $_.Name -ge '2026-11' } |
    ForEach-Object { "Language/每日/$($_.Name)" })
}
# Excalidraw source notes are never published. scripts/excalidraw-export renders them to SVG.
$DrawingDirectories = @('Excalidraw') + $AllowedDirectories
$DrawingExporter = Join-Path $RepoRoot 'scripts\excalidraw-export'
$AllowedRootFiles = @('笔记写作规范.md')
$AllowedMasks = @('*.md', '*.png', '*.jpg', '*.jpeg', '*.webp', '*.gif', '*.svg', '*.py', '*.tex', '*.csv', '*.txt', '*.yaml', '*.yml', '*.json', '*.css', '*.js')
# A full path excludes only that folder; a bare 'homework' would match any level of the vault.
$ExcludedDirectories = @('.git', '.obsidian', '.codex', '.vscode', '.tmp_pdf_read', 'DRAFT', 'Clippings', 'node_modules', (Join-Path $SourceRoot 'Group\homework'), (Join-Path $SourceRoot 'DSP\hw'), (Join-Path $SourceRoot 'DSP\slides'), (Join-Path $SourceRoot 'DSP\tmp'))
$ExcludedFiles = @('AGENT.md', 'AGENTS.md', 'CLAUDE.md', '.obsidian.vimrc', '*.pdf', '*.ttf', '*.otf', '*.log', '*.aux', '*.out', '*.toc', '*.synctex*', '*.bak*', '.env*', '*.pem', '*.key', '*冲突文件*')
# The owner approved only the twelve official DSP 2026 course decks on 2026-11-30.
# Keep the broad slides/PDF exclusions; copy these exact files separately.
$PublicDspSlidePaths = @(
  'DSP/slides/00_导论.pdf'
  'DSP/slides/01_信号的时域分析.pdf'
  'DSP/slides/02_系统时域分析-卷积.pdf'
  'DSP/slides/03_系统时域分析-微分差分方程.pdf'
  'DSP/slides/04_信号的傅里叶级数.pdf'
  'DSP/slides/05_信号的傅里叶变换.pdf'
  'DSP/slides/06_信号的采样.pdf'
  'DSP/slides/07_调制、解调和滤波.pdf'
  'DSP/slides/08_离散信号的傅里叶变换.pdf'
  'DSP/slides/09_数字图像的傅里叶分析方法.pdf'
  'DSP/slides/10_拉普拉斯变换及其应用.pdf'
  'DSP/slides/11_Z变换.pdf'
)
$SyncDspSlides = $NotePaths.Count -eq 0 -or $NotePaths -contains 'DSP/课程课件.md'

New-Item -ItemType Directory -Force -Path $LogRoot | Out-Null
$mutex = [System.Threading.Mutex]::new($false, $MutexName)
$hasMutex = $false

function Write-Log {
  param([string]$Message)
  $line = '{0:yyyy-MM-dd HH:mm:ss} {1}' -f (Get-Date), $Message
  Add-Content -LiteralPath $LogFile -Value $line -Encoding utf8
  Write-Host $line
}

function Invoke-Checked {
  param(
    [Parameter(Mandatory)][string]$FilePath,
    [Parameter(Mandatory)][string[]]$ArgumentList,
    [int[]]$SuccessCodes = @(0)
  )
  & $FilePath @ArgumentList
  if ($LASTEXITCODE -notin $SuccessCodes) {
    throw "$FilePath failed with exit code $LASTEXITCODE"
  }
}

# Unreviewed vault notes carry `draft: true` in YAML frontmatter; Excalidraw source
# notes carry `excalidraw-plugin:`. Neither may reach the public repository.
function Test-UnpublishableNote {
  param([Parameter(Mandatory)][string]$Path)
  # @() keeps a one-line note as an array; otherwise $lines[0] would be a single character.
  $lines = @(Get-Content -LiteralPath $Path -Encoding utf8 -TotalCount 200)
  if ($lines.Count -eq 0 -or $lines[0].Trim() -ne '---') {
    return $false
  }
  for ($i = 1; $i -lt $lines.Count; $i++) {
    if ($lines[$i].Trim() -eq '---') {
      return $false
    }
    if ($lines[$i] -match '^draft:\s*["'']?true["'']?\s*$' -or $lines[$i] -match '^excalidraw-plugin:') {
      return $true
    }
  }
  return $false
}

try {
  $hasMutex = $mutex.WaitOne(0)
  if (-not $hasMutex) {
    Write-Log 'Another publish is already running; exiting.'
    exit 0
  }

  Write-Log 'Starting FPKS website sync.'
  if (-not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Source folder not found: $SourceRoot"
  }
  if (-not (Test-Path -LiteralPath (Join-Path $RepoRoot '.git') -PathType Container)) {
    throw "Git repository not found: $RepoRoot"
  }

  Push-Location $RepoRoot
  try {
    $workingTreeState = & git.exe status --porcelain
    if ($LASTEXITCODE -ne 0) {
      throw "git status failed with exit code $LASTEXITCODE"
    }
    if ($workingTreeState) {
      throw "Repository has uncommitted changes; refusing to merge or publish:`n$($workingTreeState -join [Environment]::NewLine)"
    }

    $branch = & git.exe branch --show-current
    if ($LASTEXITCODE -ne 0 -or $branch.Trim() -ne 'main') {
      throw "Publisher requires the desktop repository to be on main. Current branch: $branch"
    }

    Write-Log 'Fast-forwarding the desktop checkout from origin/main.'
    Invoke-Checked -FilePath 'git.exe' -ArgumentList @('fetch', '--prune', 'origin', 'main')
    Invoke-Checked -FilePath 'git.exe' -ArgumentList @('merge', '--ff-only', 'FETCH_HEAD')
  } finally {
    Pop-Location
  }

  New-Item -ItemType Directory -Force -Path $ContentRoot | Out-Null

  foreach ($relative in $NotePaths) {
    $normalized = $relative.Replace('\', '/')
    $segments = $normalized.Split('/')
    $isAllowed = @($AllowedDirectories | Where-Object {
      $normalized.StartsWith($_ + '/', [StringComparison]::OrdinalIgnoreCase)
    }).Count -gt 0
    if ($segments.Count -lt 2 -or -not $isAllowed -or
        $segments -contains '..' -or $segments -contains '.' -or
        -not $relative.EndsWith('.md') -or $segments -contains 'AGENTS.md') {
      throw "Invalid scoped note path: $relative"
    }
    $sourceNote = [IO.Path]::GetFullPath((Join-Path $SourceRoot $relative))
    $destinationNote = [IO.Path]::GetFullPath((Join-Path $ContentRoot $relative))
    foreach ($excluded in $ExcludedDirectories) {
      if ([IO.Path]::IsPathRooted($excluded)) {
        if ($sourceNote.StartsWith($excluded.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase) -or
            $sourceNote.StartsWith($excluded.TrimEnd('\') + '/', [StringComparison]::OrdinalIgnoreCase)) {
          throw "Scoped note is in an excluded directory: $relative"
        }
      } elseif ($segments -contains $excluded) {
        throw "Scoped note is in an excluded directory: $relative"
      }
    }
    foreach ($excluded in $ExcludedFiles) {
      if ($segments[-1] -like $excluded) { throw "Scoped note is excluded: $relative" }
    }
    if (-not (Test-Path -LiteralPath $sourceNote -PathType Leaf)) {
      throw "Scoped note not found: $relative"
    }
    New-Item -ItemType Directory -Force -Path ([IO.Directory]::GetParent($destinationNote).FullName) | Out-Null
    Copy-Item -LiteralPath $sourceNote -Destination $destinationNote -Force
  }

  foreach ($directory in $(if ($NotePaths.Count -eq 0) { $AllowedDirectories } else { @() })) {
    $source = Join-Path $SourceRoot $directory
    $destination = Join-Path $ContentRoot $directory
    if (-not (Test-Path -LiteralPath $source -PathType Container)) {
      Write-Log "Skipping missing source directory: $directory"
      continue
    }
    New-Item -ItemType Directory -Force -Path $destination | Out-Null
    $arguments = @($source, $destination) + $AllowedMasks + @('/MIR', '/R:2', '/W:2', '/FFT', '/XJ', '/NP', '/NFL', '/NDL', '/XD') + $ExcludedDirectories + @('/XF') + $ExcludedFiles
    Invoke-Checked -FilePath 'robocopy.exe' -ArgumentList $arguments -SuccessCodes (0..7)
  }

  foreach ($file in $(if ($NotePaths.Count -eq 0) { $AllowedRootFiles } else { @() })) {
    $source = Join-Path $SourceRoot $file
    $destination = Join-Path $ContentRoot $file
    if (Test-Path -LiteralPath $source -PathType Leaf) {
      Copy-Item -LiteralPath $source -Destination $destination -Force
    }
  }

  if ($SyncDspSlides) {
    foreach ($relative in $PublicDspSlidePaths) {
      $sourceSlide = Join-Path $SourceRoot $relative
      if (-not (Test-Path -LiteralPath $sourceSlide -PathType Leaf)) {
        throw "Approved DSP course deck not found: $relative"
      }
      $stream = [IO.File]::OpenRead($sourceSlide)
      try {
        $header = New-Object byte[] 5
        if ($stream.Read($header, 0, 5) -ne 5 -or [Text.Encoding]::ASCII.GetString($header) -ne '%PDF-') {
          throw "Approved DSP course deck is not a PDF: $relative"
        }
      } finally {
        $stream.Dispose()
      }
      $destinationSlide = Join-Path $ContentRoot $relative
      New-Item -ItemType Directory -Force -Path ([IO.Directory]::GetParent($destinationSlide).FullName) | Out-Null
      Copy-Item -LiteralPath $sourceSlide -Destination $destinationSlide -Force
    }
    Write-Log 'Synchronized the twelve approved DSP 2026 course decks.'
  }

  # Exact notes explicitly approved for public copies; private draft markers stay intact.
  Invoke-Checked -FilePath 'node.exe' -ArgumentList @((Join-Path $RepoRoot 'scripts\prepare-approved-notes.mjs'))

  # Quartz skips rendering drafts, but their source must not reach the public repository either.
  $excludedNotes = @(Get-ChildItem -LiteralPath $ContentRoot -Recurse -File -Filter '*.md' | Where-Object { Test-UnpublishableNote -Path $_.FullName })
  foreach ($note in $excludedNotes) {
    Remove-Item -LiteralPath $note.FullName -Force
  }
  if ($excludedNotes.Count -gt 0) {
    Write-Log "Excluded $($excludedNotes.Count) draft or Excalidraw source note(s) from public content."
  }

  # Renders drawings to SVG. A drawing that cannot be rendered is skipped, so a failure here
  # must not stop the note sync: the drawings already published simply stay as they are.
  if ($NotePaths.Count -eq 0) {
  try {
      Push-Location $DrawingExporter
      try {
        if (-not (Test-Path -LiteralPath 'node_modules' -PathType Container)) {
          Write-Log 'Installing pinned Excalidraw exporter dependencies.'
          Invoke-Checked -FilePath 'npm.cmd' -ArgumentList @('ci', '--prefer-offline', '--no-audit')
        }
        Write-Log 'Rendering Excalidraw drawings.'
        $exporterOutput = & node.exe 'export.mjs' '--vault' $SourceRoot '--content' $ContentRoot '--dirs' ($DrawingDirectories -join ',')
        if ($LASTEXITCODE -ne 0) {
          throw "Exporter exited with code $LASTEXITCODE"
        }
        foreach ($line in @($exporterOutput | Where-Object { $_ -match '^(FAIL|exported=)' })) {
          Write-Log $line
        }
      } finally {
        Pop-Location
      }
    } catch {
      Write-Log "WARNING: Excalidraw export did not complete: $($_.Exception.Message)"
    }
  }

  $forbidden = Get-ChildItem -LiteralPath $ContentRoot -Recurse -File | Where-Object {
    $relativePath = $_.FullName.Substring($ContentRoot.Length + 1).Replace('\', '/')
    $_.Length -ge 24MB -or
    ($_.Extension -eq '.pdf' -and $PublicDspSlidePaths -notcontains $relativePath) -or
    $_.Extension -in @('.ttf', '.otf', '.pem', '.key') -or
    $_.Name -like '*.bak*' -or
    $_.Name -like '.env*'
  }
  if ($forbidden) {
    $names = ($forbidden.FullName -join [Environment]::NewLine)
    throw "Publish validation found forbidden or oversized files:`n$names"
  }

  $secretPattern = '(?i)(-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|github_pat_[A-Za-z0-9_]{20,}|gh[pousr]_[A-Za-z0-9]{30,}|sk-[A-Za-z0-9]{32,}|(?:api[_-]?key|secret[_-]?key|access[_-]?token)\s*[:=]\s*["''][^"'']{12,}["''])'
  $textFiles = Get-ChildItem -LiteralPath $ContentRoot -Recurse -File | Where-Object { $_.Extension -in @('.md', '.txt', '.yaml', '.yml', '.json', '.py', '.js', '.css', '.tex', '.svg') }
  $secretHits = $textFiles | Select-String -Pattern $secretPattern
  if ($secretHits) {
    $hitSummary = $secretHits | Select-Object -First 20 Path, LineNumber, Line
    throw "Potential secrets found:`n$($hitSummary | Out-String)"
  }

  Push-Location $RepoRoot
  try {
    $nodeModules = Join-Path $RepoRoot 'node_modules'
    $dependencyStamp = Join-Path $nodeModules '.fpks-dependency-stamp'
    $expectedDependencyStamp = '{0}:{1}' -f `
      (Get-FileHash -LiteralPath (Join-Path $RepoRoot 'package.json') -Algorithm SHA256).Hash,
      (Get-FileHash -LiteralPath (Join-Path $RepoRoot 'package-lock.json') -Algorithm SHA256).Hash
    $installedDependencyStamp = if (Test-Path -LiteralPath $dependencyStamp -PathType Leaf) {
      (Get-Content -LiteralPath $dependencyStamp -Raw).Trim()
    } else {
      ''
    }
    if (-not (Test-Path -LiteralPath $nodeModules -PathType Container) -or $installedDependencyStamp -ne $expectedDependencyStamp) {
      Write-Log 'Installing pinned Node.js dependencies.'
      Invoke-Checked -FilePath 'npm.cmd' -ArgumentList @('ci', '--prefer-offline', '--no-audit')
      Set-Content -LiteralPath $dependencyStamp -Value $expectedDependencyStamp -Encoding ascii
    }

    Write-Log 'Building the static site.'
    Invoke-Checked -FilePath 'npx.cmd' -ArgumentList @('quartz', 'build')

    $paths = @(if ($NotePaths.Count -gt 0) {
      @($NotePaths | ForEach-Object { "content/$_" })
    } else {
      @('content/index.md', 'content/笔记写作规范.md', 'content/Excalidraw') + ($AllowedDirectories | ForEach-Object { "content/$_" })
    })
    if ($SyncDspSlides) {
      $paths += @($PublicDspSlidePaths | ForEach-Object { "content/$_" })
    }
    Invoke-Checked -FilePath 'git.exe' -ArgumentList (@('add', '--') + $paths)
    & git.exe diff --cached --quiet
    $hasChanges = $LASTEXITCODE -eq 1
    if ($LASTEXITCODE -notin @(0, 1)) {
      throw "git diff failed with exit code $LASTEXITCODE"
    }

    if ($hasChanges) {
      $message = 'Update knowledge base {0:yyyy-MM-dd HH:mm}' -f (Get-Date)
      Invoke-Checked -FilePath 'git.exe' -ArgumentList @('commit', '-m', $message)
    } else {
      Write-Log 'No new public content changes.'
    }

    if (-not $NoPush) {
      Invoke-Checked -FilePath 'git.exe' -ArgumentList @('push', 'origin', 'main')
      Write-Log 'Desktop main is synchronized with origin/main.'
    } else {
      Write-Log 'NoPush was specified; local commits were not pushed.'
    }
  } finally {
    Pop-Location
  }
} catch {
  Write-Log "ERROR: $($_.Exception.Message)"
  throw
} finally {
  if ($hasMutex) {
    $mutex.ReleaseMutex()
  }
  $mutex.Dispose()
}
