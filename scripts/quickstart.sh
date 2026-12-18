#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="109"
SKILL_SLUG="ctr-commercial-lease-office-warehouse"
REPO_URL="https://github.com/vbc-official/ctr-commercial-lease-office-warehouse.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bên Cho Thuê & Bên Thuê" "Thông tin pháp nhân/cá nhân chủ sở hữu, giấy tờ chứng minh quyền cho thuê (Sổ đỏ/Hợp đồng thuê chính có quyền cho thuê lại)."
  printf '  - %s: %s\n' "Đặc điểm mặt bằng thuê" "Địa chỉ, diện tích sàn (m2), hiện trạng bàn giao, trang thiết bị đi kèm."
  printf '  - %s: %s\n' "Thời hạn & Thời gian Fit-out" "Số năm thuê, ngày bàn giao mặt bằng, số ngày miễn tiền thuê để cải tạo (Fit-out)."
  printf '  - %s: %s\n' "Giá thuê, Đặt cọc & Lộ trình tăng giá" "Đơn giá thuê/m2/tháng, phí dịch vụ tòa nhà, tiền cọc (2-3 tháng), tỷ lệ tăng giá hàng năm/chu kỳ."
  printf '  - %s: %s\n' "Trách nhiệm sửa chữa & PCCC" "Bên nào chịu chi phí nghiệm thu PCCC, sửa chữa kết cấu lớn vs bảo trì hàng ngày."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Hợp đồng thuê văn phòng/mặt bằng/kho bãi đầy đủ điều khoản bảo vệ hai bên."
  printf '%s\n' "2. [ ] Phụ lục Biên bản bàn giao hiện trạng, danh mục thiết bị và chỉ số điện nước."
  printf '%s\n' "3. [ ] Điều khoản rõ ràng về Fit-out, trần tăng giá, thuế cho thuê và hoàn trả tiền cọc."
  printf '%s\n' "4. [ ] Danh mục kiểm tra pháp lý mặt bằng (Sổ đỏ, PCCC, quyền cho thuê lại)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thẩm định pháp lý mặt bằng và quyền cho thuê"
  printf '   - %s\n' "Yêu cầu Bên Cho Thuê cung cấp Giấy chứng nhận quyền sử dụng đất/sở hữu nhà, văn bản đồng ý cho thuê lại (nếu là thuê lại) và văn bản nghiệm thu PCCC."
  printf '   - %s\n' "Kiểm tra mục đích sử dụng đất/tòa nhà có phù hợp ngành nghề kinh doanh của Bên Thuê (đặc biệt với kho chứa hóa chất, F&B, sản xuất)."
  printf '%s\n' "2. Quy định Bàn giao, Thời gian Fit-out và Cải tạo mặt bằng"
  printf '   - %s\n' "Lập Biên bản bàn giao hiện trạng kèm hình ảnh và chỉ số điện, nước tại ngày nhận mặt bằng."
  printf '   - %s\n' "Quy định rõ thời gian miễn tiền thuê (Fit-out) để sửa chữa, điều kiện hoàn trả hiện trạng (nguyên trạng ban đầu hay giữ lại phần cải tạo gắn liền) khi hết hợp đồng."
  printf '%s\n' "3. Thiết kế điều khoản Giá thuê, Tiền cọc, Thuế và Hóa đơn"
  printf '   - %s\n' "Làm rõ giá thuê đã bao gồm thuế GTGT, thuế TNCN (nếu thuê của cá nhân) và phí quản lý tòa nhà hay chưa."
  printf '   - %s\n' "Quy định trần tăng giá thuê cho các chu kỳ tiếp theo (ví dụ: không quá 5-10% mỗi 02 năm) và điều kiện hoàn trả tiền đặt cọc trong vòng 07-15 ngày sau khi bàn giao trả mặt bằng."
  printf '%s\n' "4. Phân định trách nhiệm Bảo trì, PCCC và Tiện ích"
  printf '   - %s\n' "Bên Cho Thuê chịu trách nhiệm sửa chữa kết cấu chính (mái dột, nứt tường, hệ thống cấp thoát nước trục chính, PCCC chung của tòa nhà)."
  printf '   - %s\n' "Bên Thuê chịu trách nhiệm bảo trì trang thiết bị lắp đặt thêm và tuân thủ PCCC nội bộ khu vực thuê."
  printf '%s\n' "5. Cài đặt điều khoản Chấm dứt trước hạn và Gia hạn ưu tiên"
  printf '   - %s\n' "Quy định chế tài công bằng nếu một bên đơn phương chấm dứt trước hạn trái luật (mất cọc nếu Bên Thuê bỏ cọc; trả lại cọc + bồi thường tương đương tiền cọc nếu Bên Cho Thuê lấy lại nhà)."
  printf '   - %s\n' "Bổ sung quyền ưu tiên gia hạn thuê tiếp cho Bên Thuê nếu thông báo trước 60-90 ngày và quyền chấm dứt không phạt nếu mặt bằng bị giải tỏa hoặc không đủ điều kiện PCCC từ phía chủ nhà."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thuê nhà/văn phòng từ cá nhân: Nếu doanh thu cho thuê > 100 triệu đồng/năm (hoặc ngưỡng quy định hiện hành), phải xác định rõ bên nào kê khai và nộp thuế GTGT, TNCN, lệ phí môn bài."
  printf '  * %s\n' "Phạt đơn phương chấm dứt trái luật: Bên Thuê chịu mất tiền đặt cọc; Bên Cho Thuê hoàn trả 100% tiền cọc + bồi thường khoản tiền tương đương tiền đặt cọc + giá trị đầu tư cải tạo còn lại (nếu có)."
  printf '  * %s\n' "Nếu thời hạn thuê từ 06 tháng trở lên: Khuyến nghị công chứng hoặc đăng ký giao dịch (nếu cần tính đối kháng với bên thứ ba khi chủ nhà bán tài sản)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
