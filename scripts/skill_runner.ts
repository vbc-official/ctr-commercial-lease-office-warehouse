import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
