## Sinh note Obsidian "docs/10 Lịch sử nhánh.md": sơ đồ nhánh (Mermaid gitGraph),
## bảng các nhánh (đã lên GitHub chưa) và các commit gần nhất kèm phần bị sửa.
## Chạy tự động bởi git hook trong tools/git_hooks/ (sau commit, merge, chuyển nhánh).
## Chạy tay: powershell -NoProfile -ExecutionPolicy Bypass -File tools/git/update_branch_note.ps1
## File phải lưu UTF-8 CÓ BOM (PowerShell 5.1 mới đọc đúng tiếng Việt).
param([int]$MaxCommits = 40)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding $false

$SEP = [string][char]0x1f
$REC = [char]0x1e
$MAIN = 'main'

function Invoke-Git {
	$out = & git -c i18n.logOutputEncoding=UTF-8 -c core.quotepath=false @args
	if ($LASTEXITCODE -ne 0) { throw "git $args thất bại" }
	return @($out)
}

## Tên nhánh an toàn cho Mermaid (chỉ chữ, số, '-', '_').
function Get-MermaidName([string]$name) {
	$s = $name -replace '[^A-Za-z0-9_\-]', '-'
	if ($s -notmatch '^[A-Za-z]') { $s = "b-$s" }
	return $s
}

## Đường dẫn file → "phần" của game bị sửa (hệ thống, dữ liệu, tài liệu...).
function Get-Part([string]$path) {
	$seg = $path.Split('/')
	if ($seg[0] -eq 'systems' -and $seg.Count -gt 2) { return $seg[1] }
	if ($seg[0] -eq 'data' -and $seg.Count -gt 2) { return "data/$($seg[1])" }
	if ($seg.Count -gt 1 -and @('systems', 'data', 'core', 'ui', 'docs', 'tools', 'assets') -contains $seg[0]) { return $seg[0] }
	return 'gốc'
}

function Format-Cell([string]$s) { return ($s -replace '\|', '\|') }

## Gán làn (nhánh) cho chuỗi commit đi theo cha thứ nhất, dừng ở commit đã có làn.
function Set-LaneFirstParent([string]$start, [string]$lane) {
	$h = $start
	while ($h -and $script:byHash.ContainsKey($h) -and -not $script:byHash[$h].Lane) {
		$script:byHash[$h].Lane = $lane
		$p = $script:byHash[$h].Parents
		if ($p.Count -gt 0) { $h = $p[0] } else { $h = $null }
	}
}

# --- Chuẩn bị ---
$root = & git rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) { exit 0 }
Set-Location $root
& git rev-parse --verify --quiet HEAD > $null
if ($LASTEXITCODE -ne 0) { exit 0 }
$outPath = Join-Path $root 'docs/10 Lịch sử nhánh.md'

# --- Đọc commit (cũ → mới) ---
$commits = New-Object System.Collections.ArrayList
$script:byHash = @{}
$lines = Invoke-Git log --branches --date-order --reverse -n $MaxCommits '--date=format:%Y-%m-%d %H:%M' '--format=%H%x1f%h%x1f%P%x1f%ad%x1f%s'
foreach ($line in $lines) {
	if (-not $line) { continue }
	$f = $line.Split($SEP)
	$c = [pscustomobject]@{
		Hash = $f[0]; Short = $f[1]
		Parents = @($f[2].Split(' ', [StringSplitOptions]::RemoveEmptyEntries))
		Date = $f[3]; Subject = $f[4]; Lane = $null
	}
	[void]$commits.Add($c)
	$script:byHash[$c.Hash] = $c
}
if ($commits.Count -eq 0) { exit 0 }

# --- Đọc nhánh ---
$branches = New-Object System.Collections.ArrayList
$tips = @{}
$branchLines = Invoke-Git for-each-ref refs/heads '--sort=-committerdate' '--format=%(refname:short)%1f%(objectname)%1f%(upstream:short)%1f%(upstream:track)%1f%(committerdate:short)%1f%(contents:subject)'
foreach ($line in $branchLines) {
	if (-not $line) { continue }
	$f = $line.Split($SEP)
	$b = [pscustomobject]@{ Name = $f[0]; Tip = $f[1]; Upstream = $f[2]; Track = $f[3]; Date = $f[4]; Subject = $f[5] }
	[void]$branches.Add($b)
	if (-not $tips.ContainsKey($b.Tip)) { $tips[$b.Tip] = New-Object System.Collections.Generic.List[string] }
	$tips[$b.Tip].Add($b.Name)
}
$current = & git branch --show-current

# --- Gán làn: main trước, rồi các nhánh khác, rồi nhánh đã merge & xoá ---
foreach ($b in @($branches | Where-Object { $_.Name -eq $MAIN })) { Set-LaneFirstParent $b.Tip $b.Name }
foreach ($b in @($branches | Where-Object { $_.Name -ne $MAIN })) { Set-LaneFirstParent $b.Tip $b.Name }
$changed = $true
while ($changed) {
	$changed = $false
	for ($i = $commits.Count - 1; $i -ge 0; $i--) {
		$m = $commits[$i]
		if ($m.Parents.Count -lt 2 -or -not $m.Lane) { continue }
		$p2 = $m.Parents[1]
		if ($script:byHash.ContainsKey($p2) -and -not $script:byHash[$p2].Lane) {
			$name = "nhanh-$($script:byHash[$p2].Short)"
			if ($m.Subject -match "Merge branch '([^']+)'") { $name = $Matches[1] }
			Set-LaneFirstParent $p2 $name
			$changed = $true
		}
	}
}
foreach ($c in $commits) { if (-not $c.Lane) { $c.Lane = $MAIN } }

# --- Phần bị sửa của mỗi commit ---
$parts = @{}
$cur = $null
foreach ($line in (Invoke-Git log --branches --date-order -n $MaxCommits '--diff-merges=first-parent' --name-only '--format=%x1e%H')) {
	if (-not $line) { continue }
	if ($line[0] -eq $REC) {
		$cur = $line.Substring(1)
		$parts[$cur] = New-Object System.Collections.Generic.List[string]
		continue
	}
	$p = Get-Part $line
	if ($cur -and -not $parts[$cur].Contains($p)) { $parts[$cur].Add($p) }
}

# --- Sơ đồ Mermaid gitGraph ---
$mainM = Get-MermaidName $MAIN
$mm = New-Object System.Collections.Generic.List[string]
$mm.Add('```mermaid')
$mm.Add("%%{init: {'gitGraph': {'mainBranchName': '$mainM', 'rotateCommitLabel': true}} }%%")
$mm.Add('gitGraph')
$created = @{ $mainM = $true }
$head = @{}
$mergedHead = @{}
$curLane = $mainM
foreach ($c in $commits) {
	$lane = Get-MermaidName $c.Lane
	if (-not $created.ContainsKey($lane)) {
		$from = $mainM
		if ($c.Parents.Count -gt 0 -and $script:byHash.ContainsKey($c.Parents[0])) {
			$from = Get-MermaidName $script:byHash[$c.Parents[0]].Lane
		}
		if ($curLane -ne $from) { $mm.Add("  checkout $from"); $curLane = $from }
		$mm.Add("  branch $lane")
		$created[$lane] = $true
		$curLane = $lane
	}
	if ($curLane -ne $lane) { $mm.Add("  checkout $lane"); $curLane = $lane }
	$subj = $c.Subject
	if ($subj.Length -gt 32) { $subj = $subj.Substring(0, 31) + '…' }
	$label = ("$($c.Short) $subj") -replace '"', "'"
	$src = $null
	if ($c.Parents.Count -ge 2 -and $script:byHash.ContainsKey($c.Parents[1])) {
		$s = Get-MermaidName $script:byHash[$c.Parents[1]].Lane
		if ($s -ne $lane -and $head.ContainsKey($s) -and $mergedHead["$s>$lane"] -ne $head[$s]) { $src = $s }
	}
	if ($src) {
		$mm.Add("  merge $src id: `"$label`"")
		$mergedHead["$src>$lane"] = $head[$src]
	} else {
		$mm.Add("  commit id: `"$label`"")
	}
	$head[$lane] = $c.Hash
}
$mm.Add('```')

# --- Ghép note ---
$o = New-Object System.Collections.Generic.List[string]
$o.Add('---')
$o.Add('tags: [game, git, tu-dong]')
$o.Add('---')
$o.Add('# 10 Lịch sử nhánh')
$o.Add('')
$o.Add('> [!warning] File tự sinh — đừng sửa tay')
$o.Add("> Tự cập nhật sau mỗi commit / merge / chuyển nhánh (script ``tools/git/update_branch_note.ps1``). Lần cập nhật: **$(Get-Date -Format 'yyyy-MM-dd HH:mm')**")
$o.Add('')
if ($current) { $here = "**$current**" } else { $here = '**(đang xem mốc cũ — detached)**' }
$o.Add("Đang ở nhánh: $here · [[00 Trang chủ]] · [[09 Git - quay về code cũ]]")
$o.Add('')
$o.Add("## Sơ đồ nhánh ($($commits.Count) commit gần nhất)")
$o.Add('Mỗi chấm = 1 commit (mốc). Đường tách ra = nhánh phụ, đường nhập lại = merge vào nhánh chính.')
$o.Add('')
foreach ($l in $mm) { $o.Add($l) }
$o.Add('')
$o.Add('## Các nhánh')
$o.Add('| Nhánh | GitHub | Commit cuối | Ngày |')
$o.Add('|---|---|---|---|')
foreach ($b in $branches) {
	if (-not $b.Upstream) { $gh = '⬜ chưa lên GitHub' }
	elseif ($b.Track -match 'gone') { $gh = '⚠️ đã bị xoá trên GitHub' }
	elseif (-not $b.Track) { $gh = '✅ đã đồng bộ' }
	else {
		$gh = @()
		if ($b.Track -match 'ahead (\d+)') { $gh += "⬆️ còn $($Matches[1]) commit chưa đẩy" }
		if ($b.Track -match 'behind (\d+)') { $gh += "⬇️ GitHub có $($Matches[1]) commit mới" }
		$gh = $gh -join ', '
	}
	$name = $b.Name
	if ($name -eq $current) { $name = "👉 $name" }
	$o.Add("| ``$(Format-Cell $name)`` | $gh | $(Format-Cell $b.Subject) | $($b.Date) |")
}
$o.Add('')
$o.Add('## Commit gần nhất (mới → cũ)')
$o.Add('| Mã | Ngày | Nhánh | Nội dung | Phần bị sửa |')
$o.Add('|---|---|---|---|---|')
for ($i = $commits.Count - 1; $i -ge 0; $i--) {
	$c = $commits[$i]
	$tag = ''
	if ($tips.ContainsKey($c.Hash)) { $tag = ' 🏷️ ' + (($tips[$c.Hash] | ForEach-Object { "``$_``" }) -join ' ') }
	$pp = ''
	if ($parts.ContainsKey($c.Hash)) { $pp = ($parts[$c.Hash] -join ', ') }
	$o.Add("| ``$($c.Short)``$tag | $($c.Date) | $(Format-Cell $c.Lane) | $(Format-Cell $c.Subject) | $(Format-Cell $pp) |")
}
$o.Add('')
$o.Add('> Trạng thái GitHub tính theo lần đồng bộ gần nhất (push / pull / fetch).')

[System.IO.File]::WriteAllText($outPath, (($o -join "`n") + "`n"), (New-Object System.Text.UTF8Encoding $false))
