# Flutter rules
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Biometric
-keep class androidx.biometric.** { *; }

# Mobile Scanner / ML Kit
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.** { *; }

# QR Flutter
-keep class com.google.zxing.** { *; }

# Kotlin
-dontwarn kotlin.**
-keep class kotlin.** { *; }
