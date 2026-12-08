# MicroGem Spec v2.0 — DEPLOYMENT EDITION

> **Nguồn:** Giao thức Handoff đa AI v2.8 — Vòng 10 (Pre-Deployment Audit), do người dùng cung cấp ngày 2026-12-03.
> **Trạng thái:** Bàn giao cho Human Team. Bản lưu trong repo để dev team tham chiếu.
> **Đối chiếu với code thực tế:** xem [`AUDIT_v2.0.md`](./AUDIT_v2.0.md) · **Kế hoạch thực thi:** xem [`../Plan.md`](../Plan.md)
>
> Nguyên tắc vòng 10: Không thêm feature. Không inflate score. Chỉ verify thứ cần verify trước khi code.

---

## Phần 0 — Honest Status Report

| Hạng mục | Trạng thái |
|---|---|
| AI-verified | ✅ 96/100 (tự đánh giá của Spec) |
| Human-required | ⏳ 4 điểm còn lại |
| Sẵn sàng: Dev setup | ✅ |
| Sẵn sàng: Architecture | ✅ |
| Sẵn sàng: UI/UX design | ✅ |
| Sẵn sàng: Content production | ⏳ cần human QA trước |

**3 điểm chưa verify được bằng AI:**

1. "Sn 2.4 v.258" — đánh số kệ theo hệ PTS hay Fausbøll? Hai hệ thống đánh số khác nhau.
2. "Andersen & Smith, PTS 1913, p.46" — trang 46 của lần in nào? PTS in lại nhiều lần (1913, 1948, 1965, 1990), số trang có thể khác.
3. Toàn bộ 10 levels Mangala chưa đối chiếu với bản dịch HT. Thích Minh Châu (VTN), nguồn chuẩn đã lock từ D5.

---

## Phần 1 — Deployment Checklist

### 🔴 Phase 0 — Trước khi code (Tuần 1–2) · Human tasks

| ID | Việc | Kiểm tra / Output | Deadline | Owner |
|---|---|---|---|---|
| 0.1 | **Academic Verification** — học giả Pali verify: hệ đánh số kệ (PTS Fausbøll vs Andersen); số trang 3 lần in PTS (1913/1948/1990); đối chiếu 10 levels Mangala với HT. Thích Minh Châu | `Verified_Citations_v1.pdf` | Tuần 1 | Product Owner |
| 0.2 | **Native Pali Audio Pilot** — thu thử 5 Bits (Mangala levels 1–5) | Rõ âm tiết, 120–140 wpm, không tụng có giai điệu → 5 file .mp3 approved | Tuần 2 | Content Lead |
| 0.3 | **Legal & License Check** — bản quyền văn bản PTS (1913 = public domain theo Spec; bản hiện đại cần kiểm tra); license ảnh infographic Abhidhamma | Kết luận pháp lý | Tuần 1 | Product Owner |
| 0.4 | **Shape Code Mockup** — 3 mockup ▲ Akusala · ● Sobhaṇa · ■ Abyākata (kích thước, vị trí, màu trung tính) | Test trên màn hình 360px và 428px | Tuần 2 | UI Designer |

### 🟡 Phase 1 — Foundation (Tuần 3–6) · Dev tasks

| ID | Việc | Chi tiết | AC |
|---|---|---|---|
| 1.1 | **Database Schema Setup** | Theo JSON schema Spec v1.7. Trường bắt buộc: `id`, `bit_type`, `realm`, `pitaka`, `nikaya`, `intelligence_programs[]` (10 entries), `citations[]` (mỗi level), `qa_status`: `draft`\|`approved`\|`disputed`, `audio_vi`, `audio_pali` (native). Test: import 1 Bit (Mangala), render đúng trên Flutter | — |
| 1.2 | **Intelligence Program Renderer** | Parent-view: text level hiện tại. Child-view: ảnh toàn màn hình + audio đồng thời. Mở khóa level theo lifecycle (30 views). Chuyển thẻ 800ms mặc định, khoảng 500–2000ms | AC-06, AC-07, AC-08, AC-52 |
| 1.3 | **Citation Panel (chỉ cha mẹ)** | Tab riêng trong parent-view, **KHÔNG hiển thị trong child session**. Hiển thị `citation_full` + `reviewed_by` + `qa_status` | AC-53 (revised) |
| 1.4 | **QA Status Gate** | `if qa_status != "approved" → block render`. Admin panel cho phép đổi `qa_status` | AC-56, AC-57 |
| 1.5 | **Offline-First Setup** | Cấu trúc Hive cho MicroGem Bits, tích hợp chiến lược offline của MicroView. Starter pack 49 Bits MVP (Trường Bộ + Trung Bộ), ước tính 80–120MB (WebP + MP3 Pali) | — |

### 🟢 Phase 2 — Content Production (Tuần 4–16, song song)

| ID | Việc | Chi tiết | Timeline |
|---|---|---|---|
| 2.1 | **Content Pipeline** | Google Sheets template: `bit_id \| level \| fact_vi \| citation \| qa_status`. Workflow: Creator → Self-check → Peer review → Approve | — |
| 2.2 | **Batch 1: Mangala Sutta** (Bit mẫu) | Hoàn thiện 10 levels sau khi 0.1 xong. QA 3 tầng bắt buộc | Tuần 3–4 |
| 2.3 | **Batch 2: 10 kinh Trường Bộ tiêu biểu** | Ưu tiên: Sa-môn Quả, Đại Bát Niết-bàn, Đại Duyên, Phạm Võng. Template A (Sutta Bit). Peer review bởi Pháp sư | Tuần 5–10 |
| 2.4 | **Batch 3: 5 Khái niệm nền** (Dhamma Bits) | Tứ Diệu Đế, Bát Chánh Đạo, Ba Đặc Tính, Thập Nhị Nhân Duyên, Ngũ Uẩn. Template B (Dhamma Bit) | Tuần 8–14 |
| 2.5 | **Audio Production Batch 1** | Batch 1+2+3 (Spec ghi: 15 Bits × 10 levels = 150 clips). 44.1kHz, 128kbps, mono. Tên file: `[bit_id]_L[level]_pali.mp3` | Tuần 10–16 |

### 🔵 Phase 3 — Integration Test (Tuần 14–18)

| ID | Việc | Tiêu chí |
|---|---|---|
| 3.1 | **Doman Compliance Audit** — 5 gia đình thực tế: 800ms/thẻ có phù hợp? trẻ có bị quá tải? cha mẹ đọc được IP? | Session completion rate ≥ 80% |
| 3.2 | **Academic Accuracy Final Check** — học giả Pali review toàn bộ 49 Bits | Sign-off `Verified_Citations_v2.pdf`. Chỉ push PROD sau sign-off |
| 3.3 | **Performance Test** (PRD v4.0) — Samsung A52, Xiaomi Redmi Note 10 | Cold start < 200ms · Audio lag < 50ms · ≥60FPS trên Android tầm trung 2020+ |
| 3.4 | **Offline Test** | Airplane mode: 49 Bits chạy đủ · Resume download khi bị ngắt · Tổng dung lượng ≤ 150MB |

---

## Phần 2 — Dependency Map (Critical Path)

```
0.1 Academic Verify ──────────────► 2.2 Content Batch 1 ──┐
0.2 Audio Pilot ──────────────────► 2.5 Audio Production ─┤
                                                          │
1.1 DB Schema ─┐                                          │
1.2 IP Renderer ┤                                         │
1.3 Citation Panel ┤                                      │
1.4 QA Status Gate ┴──────────────────────────────────────┤
                                                          ▼
                                            3.1 Doman Compliance
                                                          ▼
                                            3.2 Academic Sign-off
                                                          ▼
                                                     🚀 LAUNCH
```

---

## Phần 3 — Team & Ownership

| Role | Owner | Phase |
|---|---|---|
| Product Owner | [Tên] | 0, 3 |
| Lead Dev | [Tên] | 1, 3 |
| Flutter Dev | [Tên] | 1 |
| Content Lead | [Tên] | 2 |
| Pali Scholar | [Tên/TBD] | 0.1, 2.2, 3.2 |
| UI Designer | [Tên] | 0.4, 1.2 |
| Audio Record | [Tên/TBD] | 0.2, 2.5 |

---

## Phần 4 — Risk Mitigation

| Rủi ro | Xác suất | Mitigation |
|---|---|---|
| Không tìm được Pali scholar | 60% | Liên hệ ĐH KHXH&NV TP.HCM, Học viện Phật giáo VN, nhóm dịch Tam Tạng online |
| Audio native không đạt chuẩn | 40% | Pilot 5 clips (0.2); fail → thử speaker khác trước khi làm 150 clips |
| Citation tranh chấp PTS vs Myanmar | 30% | Ghi "Sn 2.4" (không ghi vagga/trang) + note "Multiple editions vary" |
| Content batch chậm | 70% | Bắt đầu content Tuần 4 song song dev |
| Scope creep | 80% | Hardlock: không thêm feature đến sau launch 49 Bits MVP |

---

## Phần 5 — MVP Launch Criteria (thiếu 1 = KHÔNG launch)

1. 49 Bits (34 Trường Bộ + 15 Trung Bộ tiêu biểu)
2. Mỗi Bit có 10 Intelligence Program levels
3. Mỗi Bit có `audio_pali` (native) + `audio_vi`
4. Mỗi Bit có `qa_status = "approved"`
5. `Verified_Citations_v2.pdf` đã có sign-off
6. Session chạy ≥60FPS offline
7. Cold start < 200ms
8. 5 gia đình test: completion rate ≥ 80%
9. Tích hợp MicroView PRD v4.0: Lifecycle + Dashboard

---

## Sổ quyết định (bổ sung Vòng 10)

| ID | Quyết định | Trạng thái |
|---|---|---|
| D1–D17 | Giữ nguyên toàn bộ | ✅ Locked |
| D18 | Score cap: AI không tự chấm >97 cho Spec chờ human verify | ✅ Locked |
| D19 | Launch Criteria: 9 điều kiện — thiếu 1 = không launch | ✅ Locked |
| D20 | Critical Path: Content bắt đầu Tuần 4, song song với dev | ✅ Locked |
| D21 | Scope Hardlock: Không thêm feature sau vòng 10 | ✅ Locked |

## Nhật ký vòng review

| Vòng | Điểm | Lỗi High | Ý mới |
|---|---|---|---|
| 7 | 97 | 0 | QA Protocol, Sn Vagga fixed |
| 8 | 95 | 1 | Color Code + Audio |
| 9 | 96 | 0 | Shape Code + Citation format (100 bị điều chỉnh) |
| 10 | 96 | 0 | Deployment Checklist + Launch Criteria |

## 3 rủi ro thực tế cuối cùng

1. **Pali scholar bottleneck (60%)** — single point of failure. Tìm từ Tuần 1.
2. **Scope creep sau khi dev bắt đầu (80%)** — D21 phải được toàn team đồng thuận trước dòng code đầu tiên.
3. **Abhidhamma quá sớm (50%)** — MVP chỉ Kinh Tạng; Abhidhamma là Phase 3.
