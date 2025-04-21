package com.daivbharathi.daiv;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.telephony.SmsMessage;
import android.widget.Toast;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "otp_auto_read";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        System.out.println("✅ MainActivity launched successfully!");

        new MethodChannel(getFlutterEngine().getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler(
                        (call, result) -> {
                            if (call.method.equals("startListening")) {
                                System.out.println("📡 startListening method called from Flutter.");
                                startSmsReceiver();
                                result.success("Started listening for OTP");
                            }
                        }
                );
    }

    private void startSmsReceiver() {
        IntentFilter filter = new IntentFilter("android.provider.Telephony.SMS_RECEIVED");
        registerReceiver(new SmsReceiver(), filter);
    }

    public class SmsReceiver extends BroadcastReceiver {
        @Override
        public void onReceive(Context context, Intent intent) {
            System.out.println("📨 SMS Received!");

            if (intent.getAction().equals("android.provider.Telephony.SMS_RECEIVED")) {
                Bundle bundle = intent.getExtras();
                if (bundle != null) {
                    Object[] pdus = (Object[]) bundle.get("pdus");
                    if (pdus != null) {
                        for (Object pdu : pdus) {
                            SmsMessage smsMessage = SmsMessage.createFromPdu((byte[]) pdu);
                            String messageBody = smsMessage.getMessageBody();
                            System.out.println("📩 Message received: " + messageBody);

                            if (messageBody.contains("Use") && messageBody.contains("OTP")) {
                                String otp = extractOtp(messageBody);
                                System.out.println("✅ OTP Extracted: " + otp);
                                sendOtpToFlutter(otp);
                            }
                        }
                    }
                }
            }
        }
    }

    private String extractOtp(String message) {
        String otpPattern = "\\d{4,6}"; // Extract 4 to 6 digits
        java.util.regex.Pattern pattern = java.util.regex.Pattern.compile(otpPattern);
        java.util.regex.Matcher matcher = pattern.matcher(message);

        if (matcher.find()) {
            return matcher.group(0);
        }
        return "";
    }

    private void sendOtpToFlutter(String otp) {
        new MethodChannel(getFlutterEngine().getDartExecutor().getBinaryMessenger(), CHANNEL)
                .invokeMethod("onOtpReceived", otp);
    }
}
