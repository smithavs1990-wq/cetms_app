package com.example.cetms_app;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Bundle;
import android.util.Log;
import android.widget.Toast;

import com.pos.device.printer.PrintCanvas;
import com.pos.device.printer.PrintTask;
import com.pos.device.printer.Printer;
import com.pos.device.printer.PrinterCallback;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import androidx.annotation.NonNull;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodCall;

public class MainActivity extends FlutterActivity {
    private static final String TAG = "MainActivity";
    private static final String CHANNEL = "pos_printer_sdk";
    private static final String PAYMENT_CHANNEL = "worldline_payment";

    // Worldline Payment Configuration
    private static final String CUSTOM_ACTION = "com.example.menusample.INAPPACTION";
    private static final String CONFIG_ACTION = "com.example.menusample.YOUR_ACTION_CONFIG";
    private static final String ACTION = "inApp";
    private static final String PACKAGE_NAME = "com.example.cetms_app";
    private static final String WLPAY_PACKAGE = "com.example.menusample";

    // Transaction Action IDs
    private static final int SALE = 1;
    private static final int VOID = 2;
    private static final int QR_SALE_BQR = 132;
    private static final int QR_SALE_UPI = 133;
    private static final int TRANSSTATUSCHECK = 1006;

    // Configuration Action IDs
    private static final int NETWORK = 1001;
    private static final int CONFIGURATION = 1003;
    private static final int PROXY_DETAILS = 1004;
    private static final int ACTIVATION = 1005;
    private static final int SDKINIT = 1007;

    // Printer configuration
    private static final int PAPER_WIDTH_PX = 384;
    private static final int LINE_SPACING = 4;

    private enum Align { LEFT, CENTER, RIGHT }

    private Printer printer;
    private PrintTask printTask;
    private MethodChannel.Result pendingPaymentResult;
    private static final int PAYMENT_REQUEST_CODE = 1001;

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        initializePrinter();
        setupMethodChannels(flutterEngine);
    }

    private void initializePrinter() {
        try {
            printer = Printer.getInstance();
            printTask = new PrintTask();
            printTask.setGray(120);
        } catch (Exception e) {
            Log.e(TAG, "Printer not available: " + e.getMessage());
        }
    }

    private void setupMethodChannels(FlutterEngine flutterEngine) {
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler((call, result) -> handlePrinterMethods(call, result));

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), PAYMENT_CHANNEL)
                .setMethodCallHandler((call, result) -> handlePaymentMethods(call, result));
    }

    // ==================== PAYMENT METHOD HANDLER ====================
    private void handlePaymentMethods(MethodCall call, MethodChannel.Result result) {
        Log.d(TAG, "Payment method: " + call.method);
        switch (call.method) {
            case "checkWLPAYAvailable": checkWLPAYAvailable(result); break;
            case "processCardPayment": processCardPayment(call, result); break;
            case "processUPIPayment": processUPIPayment(call, result); break;
            case "processBQRPayment": processBQRPayment(call, result); break;
            case "voidTransaction": processVoidTransaction(call, result); break;
            case "checkTransactionStatus": checkTransactionStatus(call, result); break;
            case "checkNetworkConfig": checkNetworkConfig(result); break;
            case "checkTerminalConfig": checkTerminalConfig(result); break;
            case "checkProxyConfig": checkProxyConfig(result); break;
            case "checkTerminalActivation": checkTerminalActivation(call, result); break;
            case "checkSDKInit": checkSDKInit(result); break;
            default: result.notImplemented();
        }
    }

    // ==================== WLPAY AVAILABILITY ====================
    private void checkWLPAYAvailable(MethodChannel.Result result) {
        try {
            PackageManager pm = getPackageManager();
            boolean isAvailable = false;
            String[] packages = {"com.worldline.wlpay", "com.example.menusample", "com.worldline.payment"};
            for (String pkg : packages) {
                try {
                    pm.getPackageInfo(pkg, 0);
                    isAvailable = true;
                    break;
                } catch (PackageManager.NameNotFoundException ignored) {}
            }
            result.success(isAvailable);
        } catch (Exception e) {
            result.error("CHECK_ERROR", e.getMessage(), null);
        }
    }

    // ==================== CARD PAYMENT ====================
    private void processCardPayment(MethodCall call, MethodChannel.Result result) {
        try {
            String amount = call.argument("amount");
            String transactionId = call.argument("transactionId");
            java.util.Map<String, String> udfFields = call.argument("udfFields");

            if (amount == null || amount.length() == 0) {
                result.error("INVALID_PARAMS", "Amount is required", null);
                return;
            }
            if (transactionId == null || transactionId.length() == 0) {
                transactionId = "TXN" + System.currentTimeMillis();
            }

            Intent intent = new Intent();
            intent.setAction(CUSTOM_ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            intent.putExtra("amount", amount);
            intent.putExtra("result_mode", true);
            intent.putExtra("action", ACTION);
            intent.putExtra("receipt", "YES");
            intent.putExtra("actionId", SALE);
            intent.putExtra("transaction_id", transactionId);
            intent.putExtra("result_code", 600);
            addUdfFields(intent, udfFields);

            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("CARD_PAYMENT_ERROR", e.getMessage(), null);
        }
    }

    // ==================== UPI PAYMENT ====================
    private void processUPIPayment(MethodCall call, MethodChannel.Result result) {
        try {
            String amount = call.argument("amount");
            String transactionId = call.argument("transactionId");
            java.util.Map<String, String> udfFields = call.argument("udfFields");

            if (amount == null || amount.length() == 0) {
                result.error("INVALID_PARAMS", "Amount is required", null);
                return;
            }
            if (transactionId == null || transactionId.length() == 0) {
                transactionId = "TXN" + System.currentTimeMillis();
            }

            Intent intent = new Intent();
            intent.setAction(CUSTOM_ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            intent.putExtra("amount", amount);
            intent.putExtra("result_mode", true);
            intent.putExtra("action", ACTION);
            intent.putExtra("receipt", "YES");
            intent.putExtra("actionId", QR_SALE_UPI);
            intent.putExtra("transaction_id", transactionId);
            intent.putExtra("result_code", 600);
            addUdfFields(intent, udfFields);

            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("UPI_PAYMENT_ERROR", e.getMessage(), null);
        }
    }

    // ==================== BQR PAYMENT ====================
    private void processBQRPayment(MethodCall call, MethodChannel.Result result) {
        try {
            String amount = call.argument("amount");
            String transactionId = call.argument("transactionId");
            java.util.Map<String, String> udfFields = call.argument("udfFields");

            if (amount == null || amount.length() == 0) {
                result.error("INVALID_PARAMS", "Amount is required", null);
                return;
            }
            if (transactionId == null || transactionId.length() == 0) {
                transactionId = "TXN" + System.currentTimeMillis();
            }

            Intent intent = new Intent();
            intent.setAction(CUSTOM_ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            intent.putExtra("amount", amount);
            intent.putExtra("result_mode", true);
            intent.putExtra("action", ACTION);
            intent.putExtra("receipt", "YES");
            intent.putExtra("actionId", QR_SALE_BQR);
            intent.putExtra("transaction_id", transactionId);
            intent.putExtra("result_code", 600);
            addUdfFields(intent, udfFields);

            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("BQR_PAYMENT_ERROR", e.getMessage(), null);
        }
    }

    // ==================== VOID TRANSACTION ====================
    private void processVoidTransaction(MethodCall call, MethodChannel.Result result) {
        try {
            String invoiceNumber = call.argument("invoiceNumber");
            String transactionId = call.argument("transactionId");

            if (invoiceNumber == null || invoiceNumber.length() == 0) {
                result.error("INVALID_PARAMS", "Invoice number is required", null);
                return;
            }
            if (transactionId == null || transactionId.length() == 0) {
                transactionId = "TXN" + System.currentTimeMillis();
            }

            Intent intent = new Intent();
            intent.setAction(CUSTOM_ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            intent.putExtra("actionId", VOID);
            intent.putExtra("action", ACTION);
            intent.putExtra("receipt", "YES");
            intent.putExtra("result_mode", true);
            intent.putExtra("transaction_id", transactionId);
            intent.putExtra("void_type", "1");
            intent.putExtra("void_info", invoiceNumber);

            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("VOID_ERROR", e.getMessage(), null);
        }
    }

    // ==================== TRANSACTION STATUS ====================
    private void checkTransactionStatus(MethodCall call, MethodChannel.Result result) {
        try {
            String referenceId = call.argument("referenceId");
            if (referenceId == null || referenceId.length() == 0) {
                result.error("INVALID_PARAMS", "Reference ID is required", null);
                return;
            }

            Intent intent = new Intent();
            intent.setAction(CUSTOM_ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            intent.putExtra("result_mode", true);
            intent.putExtra("action", ACTION);
            intent.putExtra("transaction_id", referenceId);
            intent.putExtra("actionId", TRANSSTATUSCHECK);

            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("STATUS_CHECK_ERROR", e.getMessage(), null);
        }
    }

    // ==================== CONFIGURATION METHODS ====================
    private void checkNetworkConfig(MethodChannel.Result result) {
        try {
            Intent intent = new Intent();
            intent.setAction(CONFIG_ACTION);
            intent.putExtra("actionId", NETWORK);
            intent.putExtra("action", ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("NETWORK_CONFIG_ERROR", e.getMessage(), null);
        }
    }

    private void checkTerminalConfig(MethodChannel.Result result) {
        try {
            Intent intent = new Intent();
            intent.setAction(CONFIG_ACTION);
            intent.putExtra("actionId", CONFIGURATION);
            intent.putExtra("action", ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("TERMINAL_CONFIG_ERROR", e.getMessage(), null);
        }
    }

    private void checkProxyConfig(MethodChannel.Result result) {
        try {
            Intent intent = new Intent();
            intent.setAction(CONFIG_ACTION);
            intent.putExtra("actionId", PROXY_DETAILS);
            intent.putExtra("action", ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("PROXY_CONFIG_ERROR", e.getMessage(), null);
        }
    }

    private void checkTerminalActivation(MethodCall call, MethodChannel.Result result) {
        try {
            String tid = call.argument("tid");
            Intent intent = new Intent();
            intent.setAction(CONFIG_ACTION);
            intent.putExtra("actionId", ACTIVATION);
            intent.putExtra("action", ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            if (tid != null && tid.length() > 0) {
                intent.putExtra("tid", tid);
            }
            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("ACTIVATION_ERROR", e.getMessage(), null);
        }
    }

    private void checkSDKInit(MethodChannel.Result result) {
        try {
            Intent intent = new Intent();
            intent.setAction(CONFIG_ACTION);
            intent.putExtra("actionId", SDKINIT);
            intent.putExtra("action", ACTION);
            intent.putExtra("package", PACKAGE_NAME);
            pendingPaymentResult = result;
            startActivityForResult(intent, PAYMENT_REQUEST_CODE);
        } catch (Exception e) {
            result.error("SDK_INIT_ERROR", e.getMessage(), null);
        }
    }

    // ==================== HELPER METHODS ====================
    private void addUdfFields(Intent intent, java.util.Map<String, String> udfFields) {
        if (udfFields != null && !udfFields.isEmpty()) {
            for (int i = 1; i <= 6; i++) {
                String key = "udf" + i;
                String value = udfFields.get(key);
                if (value != null) intent.putExtra(key, value);
            }
        } else {
            intent.putExtra("udf1", "Value1");
            intent.putExtra("udf2", "Value2");
            intent.putExtra("udf3", "Value3");
            intent.putExtra("udf4", "Value4");
            intent.putExtra("udf5", "Value5");
            intent.putExtra("udf6", "Value6");
        }
    }
// Replace your onActivityResult and handlePaymentResult methods with these:

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);

        Log.d(TAG, "========== onActivityResult ==========");
        Log.d(TAG, "requestCode: " + requestCode);
        Log.d(TAG, "resultCode: " + resultCode);
        Log.d(TAG, "data is null: " + (data == null));
        Log.d(TAG, "pendingPaymentResult is null: " + (pendingPaymentResult == null));

        if (data != null && data.getExtras() != null) {
            Log.d(TAG, "--- Intent Extras ---");
            for (String key : data.getExtras().keySet()) {
                Object value = data.getExtras().get(key);
                Log.d(TAG, key + " = " + (value != null ? value.toString() : "null"));
            }
            Log.d(TAG, "--- End Extras ---");
        }

        if (requestCode == PAYMENT_REQUEST_CODE) {
            if (pendingPaymentResult != null) {
                handlePaymentResult(resultCode, data);
            } else {
                Log.e(TAG, "ERROR: pendingPaymentResult is null!");
            }
        } else {
            Log.d(TAG, "Ignoring result - not our request code");
        }
    }

    private void handlePaymentResult(int resultCode, Intent data) {
        Log.d(TAG, "========== handlePaymentResult ==========");

        if (pendingPaymentResult == null) {
            Log.e(TAG, "pendingPaymentResult is null - cannot send result");
            return;
        }

        try {
            java.util.Map<String, Object> responseMap = new java.util.HashMap<>();
            responseMap.put("result_code", resultCode);

            if (data != null && data.getExtras() != null) {
                for (String key : data.getExtras().keySet()) {
                    Object value = data.getExtras().get(key);
                    if (value != null) {
                        responseMap.put(key, value.toString());
                    }
                }
            }

            Log.d(TAG, "Result code: " + resultCode);
            Log.d(TAG, "RESULT_OK value: " + Activity.RESULT_OK);
            Log.d(TAG, "RESULT_CANCELED value: " + Activity.RESULT_CANCELED);

            if (resultCode == Activity.RESULT_OK) {
                Log.d(TAG, ">>> SUCCESS - RESULT_OK");
                responseMap.put("status", "success");
                pendingPaymentResult.success(responseMap);
            } else if (resultCode == Activity.RESULT_CANCELED) {
                Log.d(TAG, ">>> CANCELLED - RESULT_CANCELED");
                pendingPaymentResult.error("TRANSACTION_CANCELLED", "Transaction cancelled", responseMap);
            } else {
                Log.d(TAG, ">>> OTHER RESULT CODE: " + resultCode);

                // Check for success indicators in response data
                if (data != null) {
                    String respData = data.getStringExtra("resp_data");
                    String status = data.getStringExtra("status");
                    String responseCode = data.getStringExtra("response_code");

                    Log.d(TAG, "resp_data: " + respData);
                    Log.d(TAG, "status: " + status);
                    Log.d(TAG, "response_code: " + responseCode);

                    if ("APPROVED".equalsIgnoreCase(respData) ||
                            "SUCCESS".equalsIgnoreCase(status) ||
                            "00".equals(responseCode)) {
                        Log.d(TAG, ">>> Detected SUCCESS from response data");
                        responseMap.put("status", "success");
                        pendingPaymentResult.success(responseMap);
                        return;
                    }
                }

                responseMap.put("status", "failed");
                pendingPaymentResult.error("TRANSACTION_FAILED", "Result code: " + resultCode, responseMap);
            }
        } catch (Exception e) {
            Log.e(TAG, "Exception in handlePaymentResult: " + e.getMessage());
            e.printStackTrace();
            pendingPaymentResult.error("RESPONSE_ERROR", e.getMessage(), null);
        } finally {
            pendingPaymentResult = null;
            Log.d(TAG, "========== handlePaymentResult END ==========");
        }
    }
    // ==================== PRINTER METHODS ====================
    private void handlePrinterMethods(MethodCall call, MethodChannel.Result result) {
        switch (call.method) {
            case "printText": {
                String text = call.argument("text");
                int feed = call.argument("feed");
                printSimpleText(text, feed);
                result.success(null);
                break;
            }
            case "printTextWithLogosAndQr": {
                String text2 = call.argument("text");
                int feed2 = call.argument("feed");
                String qrText = call.argument("qrText");
                byte[] leftLogoBytes = call.argument("leftLogo");
                byte[] rightLogoBytes = call.argument("rightLogo");
                byte[] qrBytes = call.argument("qrPng");
                byte[] bottomLeftLogoBytes = call.argument("bottomLeftLogo");
                byte[] bottomRightLogoBytes = call.argument("bottomRightLogo");

                Bitmap leftLogo = leftLogoBytes != null ? BitmapFactory.decodeByteArray(leftLogoBytes, 0, leftLogoBytes.length) : null;
                Bitmap rightLogo = rightLogoBytes != null ? BitmapFactory.decodeByteArray(rightLogoBytes, 0, rightLogoBytes.length) : null;
                Bitmap qr = qrBytes != null ? BitmapFactory.decodeByteArray(qrBytes, 0, qrBytes.length) : null;
                Bitmap bottomLeftLogo = bottomLeftLogoBytes != null ? BitmapFactory.decodeByteArray(bottomLeftLogoBytes, 0, bottomLeftLogoBytes.length) : null;
                Bitmap bottomRightLogo = bottomRightLogoBytes != null ? BitmapFactory.decodeByteArray(bottomRightLogoBytes, 0, bottomRightLogoBytes.length) : null;

                printWithLogosAndQr(text2, feed2, leftLogo, rightLogo, qr, qrText, bottomLeftLogo, bottomRightLogo);
                result.success(null);
                break;
            }
            default:
                result.notImplemented();
        }
    }

    private void printSimpleText(String text, int feed) {
        PrintCanvas canvas = new PrintCanvas();
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        setFontStyle(paint, 2, false);
        int y = getLineAscent(paint);
        String[] lines = text == null ? new String[0] : text.split("\n");
        for (String raw : lines) {
            String line = raw == null ? "" : raw.trim();
            if (line.length() == 0) { y = advanceLines(canvas, paint, 1, y); continue; }
            y = drawAlignedLine(canvas, paint, line, Align.CENTER, y);
        }
        y = feedBlankLines(canvas, paint, y, feed);
        printData(canvas);
    }

    private void printWithLogosAndQr(String text, int feed, Bitmap leftLogo, Bitmap rightLogo, Bitmap qr, String qrText, Bitmap bottomLeftLogo, Bitmap bottomRightLogo) {
        PrintCanvas canvas = new PrintCanvas();
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        setFontStyle(paint, 2, true);
        int y = getLineAscent(paint);

        Bitmap leftProcessed = leftLogo != null ? ditherFS(leftLogo) : null;
        Bitmap rightProcessed = rightLogo != null ? ditherFS(rightLogo) : null;
        if (leftProcessed != null || rightProcessed != null) {
            Bitmap row = composeEdgeLogosRow(leftProcessed, rightProcessed, PAPER_WIDTH_PX, 120, 12, 12);
            printBitmapCentered(canvas, paint, row);
            y = advanceLines(canvas, paint, 1, y);
        }

        String[] lines = text == null ? new String[0] : text.split("\n");
        for (String raw : lines) {
            if (raw == null) continue;
            String line = raw.trim();
            if (line.length() == 0) { y = advanceLines(canvas, paint, 1, y); continue; }
            y = drawAlignedLine(canvas, paint, line, Align.CENTER, y);
        }

        if (qr != null) {
            int qrTarget = Math.min(150, PAPER_WIDTH_PX - 16);
            Bitmap scaledQr = qr.getWidth() > qrTarget
                    ? Bitmap.createScaledBitmap(qr, qrTarget, Math.max(1, qr.getHeight() * qrTarget / Math.max(1, qr.getWidth())), true)
                    : qr;
            printBitmapCentered(canvas, paint, scaledQr);
            y = advanceLines(canvas, paint, 1, y);
        }

        if (qrText != null && qrText.trim().length() > 0) {
            String[] qrTextLines = qrText.split("\n");
            for (String qrLine : qrTextLines) {
                if (qrLine != null && qrLine.trim().length() > 0) {
                    y = drawAlignedLine(canvas, paint, qrLine.trim(), Align.CENTER, y);
                }
            }
            y = advanceLines(canvas, paint, 1, y);
        }

        Bitmap bottomLeftProcessed = bottomLeftLogo != null ? ditherFS(bottomLeftLogo) : null;
        Bitmap bottomRightProcessed = bottomRightLogo != null ? ditherFS(bottomRightLogo) : null;
        if (bottomLeftProcessed != null || bottomRightProcessed != null) {
            Bitmap bottomRow = composeEdgeLogosRow(bottomLeftProcessed, bottomRightProcessed, PAPER_WIDTH_PX, 120, 12, 12);
            printBitmapCentered(canvas, paint, bottomRow);
            y = advanceLines(canvas, paint, 1, y);
        }

        y = feedBlankLines(canvas, paint, y, feed);
        printData(canvas);
    }

    private int drawAlignedLine(PrintCanvas canvas, Paint paint, String text, Align align, int currentY) {
        if (text == null) text = "";
        float textWidth = paint.measureText(text);
        float padPx;
        switch (align) {
            case CENTER: padPx = Math.max(0f, (PAPER_WIDTH_PX - textWidth) / 2f); break;
            case RIGHT: padPx = Math.max(0f, PAPER_WIDTH_PX - textWidth); break;
            default: padPx = 0f; break;
        }
        float spacePx = Math.max(1f, paint.measureText(" "));
        int padSpaces = Math.max(0, Math.round(padPx / spacePx));
        String out = (padSpaces > 0 ? repeatSpaces(padSpaces) : "") + text;
        paint.setTextAlign(Paint.Align.LEFT);
        canvas.drawText(out, paint);
        int y = currentY <= 0 ? getLineAscent(paint) : currentY;
        return y + getLineAdvance(paint);
    }

    private Bitmap composeEdgeLogosRow(Bitmap left, Bitmap right, int rowWidthPx, int targetHeightPx, int leftMarginPx, int rightMarginPx) {
        if (left == null && right == null) return null;
        Bitmap l = left, r = right;
        if (targetHeightPx > 0) {
            if (l != null) l = Bitmap.createScaledBitmap(l, Math.max(1, l.getWidth() * targetHeightPx / Math.max(1, l.getHeight())), targetHeightPx, true);
            if (r != null) r = Bitmap.createScaledBitmap(r, Math.max(1, r.getWidth() * targetHeightPx / Math.max(1, r.getHeight())), targetHeightPx, true);
        }
        int h = Math.max(l != null ? l.getHeight() : 0, r != null ? r.getHeight() : 0);
        int rowW = Math.max(1, rowWidthPx);
        Bitmap row = Bitmap.createBitmap(rowW, Math.max(1, h), Bitmap.Config.ARGB_8888);
        android.graphics.Canvas c = new android.graphics.Canvas(row);
        android.graphics.Paint bg = new android.graphics.Paint();
        bg.setColor(0xFFFFFFFF);
        c.drawRect(0f, 0f, rowW, h, bg);
        if (l != null) c.drawBitmap(l, (float) Math.max(0, leftMarginPx), (float) ((h - l.getHeight()) / 2), null);
        if (r != null) c.drawBitmap(r, (float) Math.max(0, rowW - (r.getWidth() + rightMarginPx)), (float) ((h - r.getHeight()) / 2), null);
        return row;
    }

    private void printBitmapCentered(PrintCanvas canvas, Paint paint, Bitmap bmp) {
        if (bmp == null) return;
        Bitmap finalBmp = bmp;
        if (bmp.getWidth() > PAPER_WIDTH_PX) {
            int nh = Math.max(1, bmp.getHeight() * PAPER_WIDTH_PX / Math.max(1, bmp.getWidth()));
            finalBmp = Bitmap.createScaledBitmap(bmp, PAPER_WIDTH_PX, nh, true);
        }
        int leftOffset = (PAPER_WIDTH_PX - finalBmp.getWidth()) / 2;
        Bitmap centeredBitmap = Bitmap.createBitmap(PAPER_WIDTH_PX, finalBmp.getHeight(), Bitmap.Config.ARGB_8888);
        android.graphics.Canvas c = new android.graphics.Canvas(centeredBitmap);
        android.graphics.Paint bgPaint = new android.graphics.Paint();
        bgPaint.setColor(0xFFFFFFFF);
        c.drawRect(0f, 0f, PAPER_WIDTH_PX, finalBmp.getHeight(), bgPaint);
        c.drawBitmap(finalBmp, (float) leftOffset, 0f, null);
        canvas.drawBitmap(centeredBitmap, paint);
    }

    private static String repeatSpaces(int n) {
        if (n <= 0) return "";
        char[] arr = new char[n];
        for (int i = 0; i < n; i++) arr[i] = ' ';
        return new String(arr);
    }

    private Bitmap flattenToWhite(Bitmap src) {
        Bitmap in = src.copy(Bitmap.Config.ARGB_8888, true);
        int w = in.getWidth(), h = in.getHeight();
        int[] p = new int[w * h];
        in.getPixels(p, 0, w, 0, 0, w, h);
        for (int i = 0; i < p.length; i++) {
            int a = (p[i] >>> 24) & 0xFF;
            if (a < 10) p[i] = 0xFFFFFFFF;
        }
        in.setPixels(p, 0, w, 0, 0, w, h);
        return in;
    }

    private Bitmap ditherFS(Bitmap src) {
        Bitmap base = flattenToWhite(src);
        Bitmap bmp = base.copy(Bitmap.Config.ARGB_8888, true);
        int w = bmp.getWidth(), h = bmp.getHeight();
        int[] p = new int[w * h];
        bmp.getPixels(p, 0, w, 0, 0, w, h);
        float[] lum = new float[p.length];
        for (int i = 0; i < p.length; i++) {
            int c = p[i];
            int r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, b = c & 0xFF;
            lum[i] = 0.299f * r + 0.587f * g + 0.114f * b;
        }
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int idx = y * w + x;
                float old = lum[idx];
                float newV = old <= 32 ? 0 : (old >= 224 ? 255 : (old < 128 ? 0 : 255));
                float err = old - newV;
                int bw = (int) newV;
                p[idx] = 0xFF000000 | (bw << 16) | (bw << 8) | bw;
                if (x + 1 < w) lum[idx + 1] += err * 7f / 16f;
                if (y + 1 < h) {
                    if (x > 0) lum[idx + w - 1] += err * 3f / 16f;
                    lum[idx + w] += err * 5f / 16f;
                    if (x + 1 < w) lum[idx + w + 1] += err * 1f / 16f;
                }
            }
        }
        bmp.setPixels(p, 0, w, 0, 0, w, h);
        return bmp;
    }

    private int feedBlankLines(PrintCanvas canvas, Paint paint, int currentY, int lines) {
        return advanceLines(canvas, paint, lines, currentY);
    }

    private int advanceLines(PrintCanvas canvas, Paint paint, int lines, int currentY) {
        for (int i = 0; i < lines; i++) canvas.drawText("\n", paint);
        int y = currentY <= 0 ? getLineAscent(paint) : currentY;
        return y + lines * getLineAdvance(paint);
    }

    private static int getLineAdvance(Paint paint) {
        Paint.FontMetrics fm = paint.getFontMetrics();
        return Math.round((fm.descent - fm.ascent) + LINE_SPACING);
    }

    private static int getLineAscent(Paint paint) {
        Paint.FontMetrics fm = paint.getFontMetrics();
        return Math.round(-fm.ascent);
    }

    private static void setFontStyle(Paint paint, int size, boolean isBold) {
        paint.setSubpixelText(true);
        paint.setTypeface(isBold ? Typeface.create(Typeface.MONOSPACE, Typeface.BOLD) : Typeface.MONOSPACE);
        switch (size) {
            case 1: paint.setTextSize(14F); break;
            case 2: paint.setTextSize(16F); break;
            case 3: paint.setTextSize(18F); break;
            default: paint.setTextSize(16F); break;
        }
        paint.setTextAlign(Paint.Align.LEFT);
    }

    private int printData(final PrintCanvas pCanvas) {
        int ret = printer.getStatus();
        if (ret == Printer.PRINTER_OK) {
            byte[] result = draw2PxPoint(pCanvas.getBitmap());
            printTask.setPrintBuffer(result);
            printer.startPrint(printTask, new PrinterCallback() {
                @Override
                public void onResult(int i, PrintTask task) {
                    if (i == Printer.PRINTER_OK) {
                        Log.d(TAG, "Print successful");
                    } else {
                        Log.e(TAG, "Print failed: " + i);
                    }
                }
            });
        }
        return ret;
    }

    public static byte[] draw2PxPoint(Bitmap bitmap) {
        int height = bitmap.getHeight();
        int width = bitmap.getWidth();
        int square = height * width;
        int[] pixels = new int[square];
        bitmap.getPixels(pixels, 0, width, 0, 0, width, height);
        byte[] data = new byte[square >> 3];
        int B = 0, b = 0;
        byte[] bits = {(byte) 0x80, 0x40, 0x20, 0x10, 0x08, 0x04, 0x02, 0x01};
        for (int i = 0; i < square; i++) {
            if (pixels[i] < -7829368) {
                data[B] |= bits[b];
            }
            if (b == 7) { b = 0; B++; } else { b++; }
        }
        return data;
    }
}