<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Kết Quả Thanh Toán</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body {
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    min-height: 100vh;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    padding: 20px;
                }

                .result-container {
                    background: white;
                    border-radius: 10px;
                    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                    padding: 40px;
                    max-width: 700px;
                    width: 100%;
                }

                .result-header {
                    text-align: center;
                    margin-bottom: 30px;
                }

                .success-badge {
                    display: inline-block;
                    width: 80px;
                    height: 80px;
                    background: #28a745;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-bottom: 20px;
                }

                .success-badge svg {
                    width: 50px;
                    height: 50px;
                    color: white;
                }

                .failed-badge {
                    display: inline-block;
                    width: 80px;
                    height: 80px;
                    background: #dc3545;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-bottom: 20px;
                }

                .failed-badge svg {
                    width: 50px;
                    height: 50px;
                    color: white;
                }

                .result-message {
                    font-size: 24px;
                    font-weight: 600;
                    margin-bottom: 30px;
                    color: #333;
                }

                .result-table {
                    margin-bottom: 30px;
                }

                .result-table thead {
                    background: #f8f9fa;
                }

                .result-table th {
                    border: 1px solid #dee2e6;
                    padding: 12px;
                    font-weight: 600;
                    color: #333;
                }

                .result-table td {
                    border: 1px solid #dee2e6;
                    padding: 12px;
                    color: #555;
                }

                .action-buttons {
                    display: flex;
                    gap: 10px;
                    justify-content: center;
                }

                .btn-home {
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    border: none;
                    color: white;
                    padding: 10px 30px;
                    border-radius: 5px;
                    text-decoration: none;
                    font-weight: 600;
                    transition: transform 0.2s, box-shadow 0.2s;
                }

                .btn-home:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
                    color: white;
                }

                .status-success {
                    color: #28a745;
                    font-weight: 600;
                }

                .status-failed {
                    color: #dc3545;
                    font-weight: 600;
                }
            </style>
        </head>

        <body>
            <div class="result-container">
                <div class="result-header">
                    <c:choose>
                        <c:when test="${isSuccess}">
                            <div class="success-badge">
                                <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" class="bi bi-check-circle"
                                    viewBox="0 0 16 16">
                                    <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14zm0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16z" />
                                    <path
                                        d="m10.97 4.97-.02.02-3.6 3.85-1.74-1.885a.5.5 0 0 0-.712.712l2.55 2.75a.5.5 0 0 0 .74-.037l4.005-4.287a.5.5 0 0 0-.738-.847z" />
                                </svg>
                            </div>
                            <p class="result-message status-success">${message}</p>
                        </c:when>
                        <c:otherwise>
                            <div class="failed-badge">
                                <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" class="bi bi-x-circle"
                                    viewBox="0 0 16 16">
                                    <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14zm0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16z" />
                                    <path
                                        d="M4.646 4.646a.5.5 0 0 1 .708 0L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708l2.647-2.646-2.647-2.646a.5.5 0 0 1 0-.708z" />
                                </svg>
                            </div>
                            <p class="result-message status-failed">${message}</p>
                        </c:otherwise>
                    </c:choose>
                </div>

                <table class="table result-table">
                    <thead>
                        <tr>
                            <th>Thông Tin</th>
                            <th>Giá Trị</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Mã Đơn Hàng</td>
                            <td>${txnRef}</td>
                        </tr>
                        <tr>
                            <td>Số Tiền</td>
                            <td>${amount} VND</td>
                        </tr>
                        <tr>
                            <td>Ngân Hàng Thanh Toán</td>
                            <td>${bankCode != null && !bankCode.isEmpty() ? bankCode : 'N/A'}</td>
                        </tr>
                        <tr>
                            <td>Mã Giao Dịch VNPAY</td>
                            <td>${transactionNo != null && !transactionNo.isEmpty() ? transactionNo : 'N/A'}</td>
                        </tr>
                        <tr>
                            <td>Thời Gian Thanh Toán</td>
                            <td>
                                <c:choose>
                                    <c:when test="${payDate != null && !payDate.isEmpty()}">
                                        ${payDate.substring(0, 4)}-${payDate.substring(4, 6)}-${payDate.substring(6, 8)}
                                        ${payDate.substring(8, 10)}:${payDate.substring(10, 12)}:${payDate.substring(12,
                                        14)}
                                    </c:when>
                                    <c:otherwise>
                                        N/A
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        <tr>
                            <td>Mã Phản Hồi</td>
                            <td>${responseCode}</td>
                        </tr>
                    </tbody>
                </table>

                <div class="action-buttons">
                    <a href="/" class="btn btn-home">Trở về Trang Chủ</a>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>