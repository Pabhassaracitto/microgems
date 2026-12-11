import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("kotlin-android")
    // Lưu ý: Flutter Gradle Plugin bản mới thường được áp dụng qua file settings.gradle.kts 
    // nhưng nếu bạn dùng ở đây thì giữ nguyên id này
    id("dev.flutter.flutter-gradle-plugin")
}

// PHẢI là `android {` (không phải extensions.configure): Flutter tool đọc
// namespace bằng regex cần chuỗi "android {" — thiếu nó thì flutter drive
// báo "package identifier or launch activity not found" và không mở được app.
android {
    namespace = "com.example.microgems"
    // Sử dụng thuộc tính từ extension flutter
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
    }

    defaultConfig {
        applicationId = "com.example.microgems"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_1_8)
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")
}
// XÓA HOẶC DI CHUYỂN CÁC PHẦN SAU:
// - Bỏ 'allprojects' và 'subprojects' ra khỏi file app/build.gradle.kts. 
// - Các phần đó phải nằm ở file android/build.gradle.kts (file gốc).