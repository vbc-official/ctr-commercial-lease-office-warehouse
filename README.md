# Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi

> **Nhóm chuyên môn:** Hợp đồng B2B & Hành chính Nghị định 30/2020 | **Kho độc lập:** `vbc-official/ctr-commercial-lease-office-warehouse` | **Giấy phép:** MIT

Soạn thảo Hợp đồng thuê văn phòng, mặt bằng bán lẻ (F&B/Showroom) hoặc kho bãi công nghiệp chặt chẽ về pháp lý tài sản, tiền đặt cọc, thời gian miễn phí sửa chữa (Fit-out), PCCC, tăng giá thuê và chấm dứt trước hạn.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 5 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp thuê văn phòng làm việc trong tòa nhà hoặc nhà phố.
- Thuê mặt bằng kinh doanh bán lẻ, nhà hàng, showroom cần cải tạo nội thất (Fit-out).
- Thuê nhà xưởng, kho bãi chứa hàng hóa cần kiểm tra điều kiện PCCC và công năng sử dụng đất.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ctr-commercial-lease-office-warehouse` để thực hiện: Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn thảo Hợp đồng thuê văn phòng, mặt bằng kinh doanh và kho bãi."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 91/2015/QH13 (Điều 472-482: Hợp đồng thuê tài sản).
- Luật Kinh doanh bất động sản 29/2023/QH15 & Luật Đất đai 2024 (quyền cho thuê lại, công năng đất thương mại/công nghiệp).
- Quy định về Phòng cháy chữa cháy (PCCC) và Nghị định 70/2025/NĐ-CP về xuất hóa đơn tiền thuê.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bên Cho Thuê & Bên Thuê** | Thông tin pháp nhân/cá nhân chủ sở hữu, giấy tờ chứng minh quyền cho thuê (Sổ đỏ/Hợp đồng thuê chính có quyền cho thuê lại). |
| **Đặc điểm mặt bằng thuê** | Địa chỉ, diện tích sàn (m2), hiện trạng bàn giao, trang thiết bị đi kèm. |
| **Thời hạn & Thời gian Fit-out** | Số năm thuê, ngày bàn giao mặt bằng, số ngày miễn tiền thuê để cải tạo (Fit-out). |
| **Giá thuê, Đặt cọc & Lộ trình tăng giá** | Đơn giá thuê/m2/tháng, phí dịch vụ tòa nhà, tiền cọc (2-3 tháng), tỷ lệ tăng giá hàng năm/chu kỳ. |
| **Trách nhiệm sửa chữa & PCCC** | Bên nào chịu chi phí nghiệm thu PCCC, sửa chữa kết cấu lớn vs bảo trì hàng ngày. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bên Cho Thuê & Bên Thuê": "<Thông tin pháp nhân/cá nhân chủ sở hữu, giấy tờ >",
  "Đặc điểm mặt bằng thuê": "<Địa chỉ, diện tích sàn (m2), hiện trạng bàn giao>",
  "Thời hạn & Thời gian Fit-out": "<Số năm thuê, ngày bàn giao mặt bằng, số ngày miễ>",
  "Giá thuê, Đặt cọc & Lộ trình tăng giá": "<Đơn giá thuê/m2/tháng, phí dịch vụ tòa nhà, tiền>",
  "Trách nhiệm sửa chữa & PCCC": "<Bên nào chịu chi phí nghiệm thu PCCC, sửa chữa k>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thẩm định pháp lý mặt bằng và quyền cho thuê
  - Yêu cầu Bên Cho Thuê cung cấp Giấy chứng nhận quyền sử dụng đất/sở hữu nhà, văn bản đồng ý cho thuê lại (nếu là thuê lại) và văn bản nghiệm thu PCCC.
  - Kiểm tra mục đích sử dụng đất/tòa nhà có phù hợp ngành nghề kinh doanh của Bên Thuê (đặc biệt với kho chứa hóa chất, F&B, sản xuất).

### Bước 2: Quy định Bàn giao, Thời gian Fit-out và Cải tạo mặt bằng
  - Lập Biên bản bàn giao hiện trạng kèm hình ảnh và chỉ số điện, nước tại ngày nhận mặt bằng.
  - Quy định rõ thời gian miễn tiền thuê (Fit-out) để sửa chữa, điều kiện hoàn trả hiện trạng (nguyên trạng ban đầu hay giữ lại phần cải tạo gắn liền) khi hết hợp đồng.

### Bước 3: Thiết kế điều khoản Giá thuê, Tiền cọc, Thuế và Hóa đơn
  - Làm rõ giá thuê đã bao gồm thuế GTGT, thuế TNCN (nếu thuê của cá nhân) và phí quản lý tòa nhà hay chưa.
  - Quy định trần tăng giá thuê cho các chu kỳ tiếp theo (ví dụ: không quá 5-10% mỗi 02 năm) và điều kiện hoàn trả tiền đặt cọc trong vòng 07-15 ngày sau khi bàn giao trả mặt bằng.

### Bước 4: Phân định trách nhiệm Bảo trì, PCCC và Tiện ích
  - Bên Cho Thuê chịu trách nhiệm sửa chữa kết cấu chính (mái dột, nứt tường, hệ thống cấp thoát nước trục chính, PCCC chung của tòa nhà).
  - Bên Thuê chịu trách nhiệm bảo trì trang thiết bị lắp đặt thêm và tuân thủ PCCC nội bộ khu vực thuê.

### Bước 5: Cài đặt điều khoản Chấm dứt trước hạn và Gia hạn ưu tiên
  - Quy định chế tài công bằng nếu một bên đơn phương chấm dứt trước hạn trái luật (mất cọc nếu Bên Thuê bỏ cọc; trả lại cọc + bồi thường tương đương tiền cọc nếu Bên Cho Thuê lấy lại nhà).
  - Bổ sung quyền ưu tiên gia hạn thuê tiếp cho Bên Thuê nếu thông báo trước 60-90 ngày và quyền chấm dứt không phạt nếu mặt bằng bị giải tỏa hoặc không đủ điều kiện PCCC từ phía chủ nhà.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thuê nhà/văn phòng từ cá nhân: Nếu doanh thu cho thuê > 100 triệu đồng/năm (hoặc ngưỡng quy định hiện hành), phải xác định rõ bên nào kê khai và nộp thuế GTGT, TNCN, lệ phí môn bài.
- Phạt đơn phương chấm dứt trái luật: Bên Thuê chịu mất tiền đặt cọc; Bên Cho Thuê hoàn trả 100% tiền cọc + bồi thường khoản tiền tương đương tiền đặt cọc + giá trị đầu tư cải tạo còn lại (nếu có).
- Nếu thời hạn thuê từ 06 tháng trở lên: Khuyến nghị công chứng hoặc đăng ký giao dịch (nếu cần tính đối kháng với bên thứ ba khi chủ nhà bán tài sản).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thuê mặt bằng của người thuê trước (Sub-lease) nhưng không có văn bản đồng ý của chủ sở hữu gốc, dẫn đến nguy cơ bị đuổi khỏi mặt bằng bất cứ lúc nào.
- [!] Không kiểm tra hồ sơ nghiệm thu PCCC trước khi ký, khiến Bên Thuê tốn hàng trăm triệu sửa chữa vẫn không xin được giấy phép hoạt động.
- [!] Thiếu điều khoản xử lý khi chủ nhà bán hoặc thế chấp ngân hàng tài sản đang cho thuê.

### Checklist đầu ra bắt buộc
- [ ] Hợp đồng thuê văn phòng/mặt bằng/kho bãi đầy đủ điều khoản bảo vệ hai bên.
- [ ] Phụ lục Biên bản bàn giao hiện trạng, danh mục thiết bị và chỉ số điện nước.
- [ ] Điều khoản rõ ràng về Fit-out, trần tăng giá, thuế cho thuê và hoàn trả tiền cọc.
- [ ] Danh mục kiểm tra pháp lý mặt bằng (Sổ đỏ, PCCC, quyền cho thuê lại).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ctr-commercial-lease-office-warehouse.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ctr-commercial-lease-office-warehouse` (Windows) hoặc `~/.gemini/config/plugins/ctr-commercial-lease-office-warehouse` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ctr-commercial-lease-office-warehouse/` vào `.agents/skills/ctr-commercial-lease-office-warehouse` hoặc `.claude/skills/ctr-commercial-lease-office-warehouse`.

### Cấu trúc tệp trong Repository
```text
ctr-commercial-lease-office-warehouse/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ctr-commercial-lease-office-warehouse/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
