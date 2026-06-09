package vn.edu.vnpay_demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

@Controller
public class PaymentController {

    @Autowired
    private VnPayConfig vnPayConfig;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @PostMapping("/create-payment")
    public String createPayment(@RequestParam("amount") Long amount, Model model) throws UnsupportedEncodingException {
        String orderId = vnPayConfig.generateOrderId();
        long amountInVND = amount * 100;

        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
        dateFormat.setTimeZone(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));

        String createDate = dateFormat.format(calendar.getTime());
        String expireDate = dateFormat.format(new Date(calendar.getTimeInMillis() + 15 * 60000));

        Map<String, String> params = new TreeMap<>();
        params.put("vnp_Version", "2.1.0");
        params.put("vnp_Command", "pay");
        params.put("vnp_TmnCode", vnPayConfig.getTmnCode());
        params.put("vnp_Amount", String.valueOf(amountInVND));
        params.put("vnp_CurrCode", "VND");
        params.put("vnp_TxnRef", orderId);
        params.put("vnp_OrderInfo", "Thanh toan don hang " + orderId);
        params.put("vnp_OrderType", "other");
        params.put("vnp_Locale", "vn");
        params.put("vnp_ReturnUrl", vnPayConfig.getReturnUrl());
        params.put("vnp_CreateDate", createDate);
        params.put("vnp_ExpireDate", expireDate);
        params.put("vnp_IpAddr", "127.0.0.1");

        String secureHash = vnPayConfig.buildSecureHash(params);
        params.put("vnp_SecureHash", secureHash);

        StringBuilder hashDataBuilder = new StringBuilder();
        boolean firstHash = true;
        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (!firstHash) {
                hashDataBuilder.append("&");
            }
            firstHash = false;
            hashDataBuilder.append(entry.getKey()).append("=")
                    .append(URLEncoder.encode(entry.getValue(), StandardCharsets.US_ASCII.toString()));
        }
        String hashData = hashDataBuilder.toString();
        System.out.println("Chuỗi dữ liệu trước khi băm: " + hashData);
        System.out.println("Mã băm sinh ra: " + secureHash);

        StringBuilder paymentUrl = new StringBuilder(vnPayConfig.getPayUrl());
        paymentUrl.append("?");

        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (paymentUrl.charAt(paymentUrl.length() - 1) != '?') {
                paymentUrl.append("&");
            }
            paymentUrl.append(URLEncoder.encode(entry.getKey(), StandardCharsets.UTF_8.toString()));
            paymentUrl.append("=");
            paymentUrl.append(URLEncoder.encode(entry.getValue(), StandardCharsets.UTF_8.toString()));
        }

        return "redirect:" + paymentUrl.toString();
    }

    @GetMapping("/vnpay-return")
    public String vnpayReturn(@RequestParam Map<String, String> params, Model model) {
        String secureHashFromVnPay = params.get("vnp_SecureHash");
        String secureHashType = params.get("vnp_SecureHashType");

        Map<String, String> paramsForHash = new TreeMap<>();
        for (String key : params.keySet()) {
            if (!key.equals("vnp_SecureHash") && !key.equals("vnp_SecureHashType")) {
                paramsForHash.put(key, params.get(key));
            }
        }

        String calculatedSecureHash = vnPayConfig.buildSecureHash(paramsForHash);

        String responseCode = params.get("vnp_ResponseCode");
        String transactionNo = params.get("vnp_TransactionNo");
        String bankCode = params.get("vnp_BankCode");
        String amount = params.get("vnp_Amount");
        String txnRef = params.get("vnp_TxnRef");
        String payDate = params.get("vnp_PayDate");

        boolean isValidHash = secureHashFromVnPay != null && secureHashFromVnPay.equals(calculatedSecureHash);
        boolean isSuccess = isValidHash && "00".equals(responseCode);

        model.addAttribute("isSuccess", isSuccess);
        model.addAttribute("responseCode", responseCode);
        model.addAttribute("transactionNo", transactionNo);
        model.addAttribute("bankCode", bankCode);
        model.addAttribute("amount", amount != null ? Long.parseLong(amount) / 100 : 0);
        model.addAttribute("txnRef", txnRef);
        model.addAttribute("payDate", payDate);
        model.addAttribute("message", isSuccess ? "Thanh toán thành công" : "Giao dịch thất bại");

        return "result";
    }
}