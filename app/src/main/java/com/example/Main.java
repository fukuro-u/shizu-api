package com.example;

import android.app.Application;
import android.content.Intent;
import android.content.pm.PackageManager;
import rikka.shizuku.Shizuku;

public class Main {
    public static void main(String[] args) {
        System.out.println("🔧 Script Started!");

        if (!Shizuku.pingBinder()) {
            System.out.println("❌ Shizuku not available.");
            return;
        }

        if (Shizuku.checkSelfPermission() != 0) {
            System.out.println("❌ No Shizuku permission.");
            return;
        }

        System.out.println("✅ Shizuku permission OK");

        try {
            Application app = (Application) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication")
                    .invoke(null);

            PackageManager pm = app.getPackageManager();
            Intent intent = pm.getLaunchIntentForPackage("com.target.app");

            if (intent != null) {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                app.startActivity(intent);
                System.out.println("🚀 Launched com.target.app");
            } else {
                System.out.println("❌ Không tìm thấy app.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}