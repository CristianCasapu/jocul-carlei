plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Semnarea de release vine din mediu (CI sau terminalul proprietarului); fără ea, release-ul local
// se semnează cu cheia de debug, ca `flutter run --release` să meargă.
val keystorePath: String? = System.getenv("KEYSTORE_PATH")?.takeIf { it.isNotBlank() }
if (keystorePath == null) logger.warn("KEYSTORE_PATH lipsește: release semnat cu cheia de debug")

android {
    namespace = "ro.cristiancasapu.joculcarlei"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "ro.cristiancasapu.joculcarlei"
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Două variante: `github` (APK din GitHub Releases, cu „Verifică actualizări” și INTERNET)
    // și `play` (pentru Google Play, fără actualizări proprii și fără INTERNET).
    flavorDimensions += "distributie"
    productFlavors {
        create("github") { dimension = "distributie" }
        create("play") { dimension = "distributie" }
    }

    signingConfigs {
        if (keystorePath != null) {
            create("release") {
                storeFile = file(keystorePath)
                storePassword = System.getenv("KEYSTORE_PASSWORD")
                keyAlias = System.getenv("KEY_ALIAS")
                keyPassword = System.getenv("KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (keystorePath != null) "release" else "debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
