<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-commercial-lease-office-warehouse.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-commercial-lease-office-warehouse'
)

$ErrorActionPreference = 'Stop'
$SkillId = '109'
$SkillSlug = 'ctr-commercial-lease-office-warehouse'
$RepoUrl = 'https://github.com/vbc-official/ctr-commercial-lease-office-warehouse.git'

$RequiredInputs = @(
    @{ Field = 'Bên Cho Thuê & Bên Thuê'; Detail = 'Thông tin pháp nhân/cá nhân chủ sở hữu, giấy tờ chứng minh quyền cho thuê (Sổ đỏ/Hợp đồng thuê chính có quyền cho thuê lại).' },
    @{ Field = 'Đặc điểm mặt bằng thuê'; Detail = 'Địa chỉ, diện tích sàn (m2), hiện trạng bàn giao, trang thiết bị đi kèm.' },
    @{ Field = 'Thời hạn & Thời gian Fit-out'; Detail = 'Số năm thuê, ngày bàn giao mặt bằng, số ngày miễn tiền thuê để cải tạo (Fit-out).' },
    @{ Field = 'Giá thuê, Đặt cọc & Lộ trình tăng giá'; Detail = 'Đơn giá thuê/m2/tháng, phí dịch vụ tòa nhà, tiền cọc (2-3 tháng), tỷ lệ tăng giá hàng năm/chu kỳ.' },
    @{ Field = 'Trách nhiệm sửa chữa & PCCC'; Detail = 'Bên nào chịu chi phí nghiệm thu PCCC, sửa chữa kết cấu lớn vs bảo trì hàng ngày.' }
)
$Checklist = @(
    'Hợp đồng thuê văn phòng/mặt bằng/kho bãi đầy đủ điều khoản bảo vệ hai bên.',
    'Phụ lục Biên bản bàn giao hiện trạng, danh mục thiết bị và chỉ số điện nước.',
    'Điều khoản rõ ràng về Fit-out, trần tăng giá, thuế cho thuê và hoàn trả tiền cọc.',
    'Danh mục kiểm tra pháp lý mặt bằng (Sổ đỏ, PCCC, quyền cho thuê lại).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
