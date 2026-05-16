# Flutter通用
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**
-keep class io.flutter.plugins.** { *; }

# Dio + OkHttp
-keep class okhttp3.** { *; }
-dontwarn okhttp3.**
-keep class okio.** { *; }
-dontwarn okio.**
-keep class dio.** { *; }
-dontwarn dio.**

# Retrofit
-keep class retrofit2.** { *; }
-dontwarn retrofit2.**
-keepattributes Signature, InnerClasses, EnclosingMethod, RuntimeVisibleAnnotations, RuntimeVisibleParameterAnnotations

# Freezed 生成类
-keep class * { @com.fasterxml.jackson.annotation.* <fields>; }
-keepclassmembers class * { @com.fasterxml.jackson.annotation.* <init>(...); }
-keep class **.freezed { *; }
-keep class **.g { *; }

# 保留 package 下所有类（防止 Shrink 误裁）
-keep class com.shiroha.microvibe.** { *; }
