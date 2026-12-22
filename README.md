# Phân tích và Dự báo Hành vi Mua hàng của Khách hàng Thương mại điện tử bằng AI

Mã nguồn thực nghiệm, cơ sở dữ liệu và ứng dụng web phục vụ Đồ án Tốt nghiệp ngành Hệ thống thông tin, chuyên ngành Thương mại điện tử — Trường Đại học Tài nguyên và Môi trường TP.HCM.

- **Sinh viên thực hiện:** Nguyễn Xuân Hải (MSSV: 1150070010 — Lớp: 11_ĐH_TMĐT)
- **Giảng viên hướng dẫn:** TS. Dương Thị Thúy Nga
- **Bộ dữ liệu:** Brazilian E-Commerce Public Dataset by Olist (`96.478` đơn giao thành công, `93.358` khách hàng duy nhất)
- **Ứng dụng web trực tuyến (Demo):** https://pulseai-ecommerce-web.onrender.com
- **Video Demo hệ thống (YouTube):** https://youtu.be/FD1s59MOJo4?si=zDl9O-VjHyeyaGkx

## 1. Cấu trúc thư mục

```text
├── data/                # Dữ liệu giao dịch Olist (7 bảng cốt lõi) và 3 bảng đặc trưng đã tổng hợp
├── database/            # Kịch bản SQL khởi tạo 9 bảng PostgreSQL 17 và script nạp dữ liệu
├── notebooks/           # 5 Jupyter Notebook thực nghiệm (01 -> 05)
├── models/              # Các mô hình đã huấn luyện (.joblib), bộ hiệu chuẩn Platt và artifacts tiền xử lý
├── reports/             # Biểu đồ thực nghiệm 300 DPI, sơ đồ ERD, sơ đồ kiến trúc và ảnh giao diện web
├── backend/             # Tầng xử lý API, phân khúc RFM, huấn luyện ML và giải thích SHAP (FastAPI)
├── frontend/            # Giao diện web đơn trang SPA (HTML5, Tailwind CSS, Plotly.js)
├── Nop_Bao_Cao/         # Báo cáo luận văn (.docx) và Slide thuyết trình bảo vệ (.pptx) bản cuối
├── Videodemo/           # Liên kết video demo vận hành hệ thống
├── web_app.py           # Điểm khởi chạy ứng dụng web PulseAI
├── requirements.txt     # Danh sách thư viện Python
└── .env.example         # Mẫu cấu hình kết nối PostgreSQL 17
```

## 2. Cài đặt môi trường

Yêu cầu Python `3.13` và **PostgreSQL 17** (`datn_olist`).

```powershell
pip install -r requirements.txt
```

Sao chép `.env.example` thành `.env` và điền thông tin kết nối PostgreSQL cục bộ.

## 3. Thứ tự chạy thực nghiệm (`notebooks/`)

Toàn bộ các bước có yếu tố ngẫu nhiên cố định `random_state=42`:

1. `01_EDA_v2.ipynb` — Kiểm tra chất lượng 7 bảng giao dịch, làm sạch và xuất `data/customer_features.csv` (`93.358` KH) cùng `data/customer_features_ml.csv` (`52.013` KH, chốt `28/02/2018`, cửa sổ 180 ngày).
2. `02_ML_models.ipynb` — Chia tập 80/20 phân tầng, chọn 11 đặc trưng sạch (`VIF <= 1,56`), tiền xử lý chống rò rỉ, 5-Fold CV tinh chỉnh 4 mô hình (`Logistic Regression`, `Random Forest`, `XGBoost`, `MLP`) và hiệu chuẩn 5-Fold OOF Platt Scaling.
3. `03_Engagement_Analytics.ipynb` — Phân tích chu kỳ quay lại bằng Kaplan–Meier, tách nhóm đơn `< 24` giờ và kiểm định tác động phí vận chuyển, đánh giá sao, số kỳ trả góp bằng hồi quy Logistic đa biến.
4. `04_Customer_Segmentation_KMeans.ipynb` — Biến đổi `log1p(F, M)`, chuẩn hóa Z-score, chọn `k = 4` theo 4 chỉ số độc lập và xuất `data/customer_segments.csv`.
5. `05_Explainable_AI_SHAP.ipynb` — Giải thích toàn cục và cục bộ mô hình XGBoost bằng TreeSHAP trên 100% tập Test (`10.403` KH).

## 4. Khởi chạy ứng dụng web PulseAI

```powershell
python web_app.py
```

Mở trình duyệt tại: `http://127.0.0.1:8000`
