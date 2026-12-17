# Beta release: agresif shrink untuk APK kecil (target 25-51 MB)
-dontpreverify
-allowaccessmodification
-optimizationpasses 5
-dontusemixedcaseclassnames
-dontskipnonpubliclibraryclasses
-dontskipnonpubliclibraryclassmembers

# Keep semua kode app agar tidak crash
-keep class app.absentmotion.** { *; }

# Keep Compose dan Camera (digunakan UI)
-keep class androidx.compose.** { *; }
-keep class androidx.camera.** { *; }
-keep class androidx.activity.** { *; }

# Keep Android framework yang diakses reflectif
-keep class android.media.** { *; }
-keep class android.hardware.** { *; }
-keep class android.view.** { *; }
-keep class android.content.** { *; }

# Native methods
-keepclasseswithmembers class * {
    native <methods>;
}

# Parcelable
-keepnames class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Enums
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

-dontwarn androidx.window.extensions.**
-dontwarn androidx.window.sidecar.**
-dontwarn kotlinx.coroutines.**
