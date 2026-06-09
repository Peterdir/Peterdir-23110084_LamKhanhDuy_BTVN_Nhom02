<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thanh Toán VNPAY</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .container-custom {
                background: white;
                border-radius: 10px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                padding: 40px;
                max-width: 500px;
            }

            .form-title {
                color: #333;
                margin-bottom: 30px;
                text-align: center;
                font-weight: 600;
            }

            .form-group {
                margin-bottom: 20px;
            }

            .form-label {
                color: #555;
                font-weight: 500;
                margin-bottom: 10px;
            }

            .form-control {
                border: 1px solid #ddd;
                border-radius: 5px;
                padding: 12px;
                font-size: 16px;
            }

            .form-control:focus {
                border-color: #667eea;
                box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            }

            .btn-payment {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
                color: white;
                padding: 12px 30px;
                font-size: 16px;
                font-weight: 600;
                border-radius: 5px;
                width: 100%;
                cursor: pointer;
                transition: transform 0.2s, box-shadow 0.2s;
            }

            .btn-payment:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
                color: white;
            }

            .input-group-text {
                background: #f8f9fa;
                border: 1px solid #ddd;
            }
        </style>
    </head>

    <body>
        <div class="container-custom">
            <h1 class="form-title">Thanh Toán VNPAY</h1>
            <form method="POST" action="/create-payment">
                <div class="form-group">
                    <label for="amount" class="form-label">Số tiền thanh toán</label>
                    <div class="input-group">
                        <input type="number" class="form-control" id="amount" name="amount"
                            placeholder="Nhập số tiền (VND)" min="1" required>
                        <span class="input-group-text">VND</span>
                    </div>
                    <small class="text-muted">Tối thiểu: 1.000 VND</small>
                </div>
                <button type="submit" class="btn btn-payment">Thanh toán qua VNPAY</button>
            </form>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>