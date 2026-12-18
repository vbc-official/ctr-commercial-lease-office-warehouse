#!/usr/bin/env python3
"""Python runner and input validator for ctr-commercial-lease-office-warehouse."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "109",
  "slug": "ctr-commercial-lease-office-warehouse",
  "title": "Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi",
  "description": "Soạn thảo Hợp đồng thuê văn phòng, mặt bằng bán lẻ (F&B/Showroom) hoặc kho bãi công nghiệp chặt chẽ về pháp lý tài sản, tiền đặt cọc, thời gian miễn phí sửa chữa (Fit-out), PCCC, tăng giá thuê và chấm dứt trước hạn.",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Bên Cho Thuê & Bên Thuê",
      "detail": "Thông tin pháp nhân/cá nhân chủ sở hữu, giấy tờ chứng minh quyền cho thuê (Sổ đỏ/Hợp đồng thuê chính có quyền cho thuê lại)."
    },
    {
      "field": "Đặc điểm mặt bằng thuê",
      "detail": "Địa chỉ, diện tích sàn (m2), hiện trạng bàn giao, trang thiết bị đi kèm."
    },
    {
      "field": "Thời hạn & Thời gian Fit-out",
      "detail": "Số năm thuê, ngày bàn giao mặt bằng, số ngày miễn tiền thuê để cải tạo (Fit-out)."
    },
    {
      "field": "Giá thuê, Đặt cọc & Lộ trình tăng giá",
      "detail": "Đơn giá thuê/m2/tháng, phí dịch vụ tòa nhà, tiền cọc (2-3 tháng), tỷ lệ tăng giá hàng năm/chu kỳ."
    },
    {
      "field": "Trách nhiệm sửa chữa & PCCC",
      "detail": "Bên nào chịu chi phí nghiệm thu PCCC, sửa chữa kết cấu lớn vs bảo trì hàng ngày."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thẩm định pháp lý mặt bằng và quyền cho thuê",
      "actions": [
        "Yêu cầu Bên Cho Thuê cung cấp Giấy chứng nhận quyền sử dụng đất/sở hữu nhà, văn bản đồng ý cho thuê lại (nếu là thuê lại) và văn bản nghiệm thu PCCC.",
        "Kiểm tra mục đích sử dụng đất/tòa nhà có phù hợp ngành nghề kinh doanh của Bên Thuê (đặc biệt với kho chứa hóa chất, F&B, sản xuất)."
      ]
    },
    {
      "stepTitle": "Quy định Bàn giao, Thời gian Fit-out và Cải tạo mặt bằng",
      "actions": [
        "Lập Biên bản bàn giao hiện trạng kèm hình ảnh và chỉ số điện, nước tại ngày nhận mặt bằng.",
        "Quy định rõ thời gian miễn tiền thuê (Fit-out) để sửa chữa, điều kiện hoàn trả hiện trạng (nguyên trạng ban đầu hay giữ lại phần cải tạo gắn liền) khi hết hợp đồng."
      ]
    },
    {
      "stepTitle": "Thiết kế điều khoản Giá thuê, Tiền cọc, Thuế và Hóa đơn",
      "actions": [
        "Làm rõ giá thuê đã bao gồm thuế GTGT, thuế TNCN (nếu thuê của cá nhân) và phí quản lý tòa nhà hay chưa.",
        "Quy định trần tăng giá thuê cho các chu kỳ tiếp theo (ví dụ: không quá 5-10% mỗi 02 năm) và điều kiện hoàn trả tiền đặt cọc trong vòng 07-15 ngày sau khi bàn giao trả mặt bằng."
      ]
    },
    {
      "stepTitle": "Phân định trách nhiệm Bảo trì, PCCC và Tiện ích",
      "actions": [
        "Bên Cho Thuê chịu trách nhiệm sửa chữa kết cấu chính (mái dột, nứt tường, hệ thống cấp thoát nước trục chính, PCCC chung của tòa nhà).",
        "Bên Thuê chịu trách nhiệm bảo trì trang thiết bị lắp đặt thêm và tuân thủ PCCC nội bộ khu vực thuê."
      ]
    },
    {
      "stepTitle": "Cài đặt điều khoản Chấm dứt trước hạn và Gia hạn ưu tiên",
      "actions": [
        "Quy định chế tài công bằng nếu một bên đơn phương chấm dứt trước hạn trái luật (mất cọc nếu Bên Thuê bỏ cọc; trả lại cọc + bồi thường tương đương tiền cọc nếu Bên Cho Thuê lấy lại nhà).",
        "Bổ sung quyền ưu tiên gia hạn thuê tiếp cho Bên Thuê nếu thông báo trước 60-90 ngày và quyền chấm dứt không phạt nếu mặt bằng bị giải tỏa hoặc không đủ điều kiện PCCC từ phía chủ nhà."
      ]
    }
  ],
  "rules": [
    "Thuê nhà/văn phòng từ cá nhân: Nếu doanh thu cho thuê > 100 triệu đồng/năm (hoặc ngưỡng quy định hiện hành), phải xác định rõ bên nào kê khai và nộp thuế GTGT, TNCN, lệ phí môn bài.",
    "Phạt đơn phương chấm dứt trái luật: Bên Thuê chịu mất tiền đặt cọc; Bên Cho Thuê hoàn trả 100% tiền cọc + bồi thường khoản tiền tương đương tiền đặt cọc + giá trị đầu tư cải tạo còn lại (nếu có).",
    "Nếu thời hạn thuê từ 06 tháng trở lên: Khuyến nghị công chứng hoặc đăng ký giao dịch (nếu cần tính đối kháng với bên thứ ba khi chủ nhà bán tài sản)."
  ],
  "pitfalls": [
    "Thuê mặt bằng của người thuê trước (Sub-lease) nhưng không có văn bản đồng ý của chủ sở hữu gốc, dẫn đến nguy cơ bị đuổi khỏi mặt bằng bất cứ lúc nào.",
    "Không kiểm tra hồ sơ nghiệm thu PCCC trước khi ký, khiến Bên Thuê tốn hàng trăm triệu sửa chữa vẫn không xin được giấy phép hoạt động.",
    "Thiếu điều khoản xử lý khi chủ nhà bán hoặc thế chấp ngân hàng tài sản đang cho thuê."
  ],
  "checklist": [
    "Hợp đồng thuê văn phòng/mặt bằng/kho bãi đầy đủ điều khoản bảo vệ hai bên.",
    "Phụ lục Biên bản bàn giao hiện trạng, danh mục thiết bị và chỉ số điện nước.",
    "Điều khoản rõ ràng về Fit-out, trần tăng giá, thuế cho thuê và hoàn trả tiền cọc.",
    "Danh mục kiểm tra pháp lý mặt bằng (Sổ đỏ, PCCC, quyền cho thuê lại)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
