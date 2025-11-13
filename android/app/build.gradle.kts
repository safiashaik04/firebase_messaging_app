plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.firebase_messaging_app"

    // FIX #1 – Needed for flutter_local_notifications
    compileSdk = 35

    // FIX #2 – Required by firebase_core & firebase_messaging
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.firebase_messaging_app"

        // Firebase Messaging MINIMUM supported minSdk = 21
        minSdk = flutter.minSdkVersion

        targetSdk = 35
        versionCode = 1
        versionName = "1.0"
    }

    // FIX #3 – Enable desugaring and set correct version
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11

        // REQUIRED for flutter_local_notifications
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    buildTypes {
        release {
            // debug key signing for now
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // FIX #3 — Latest required desugaring library
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Required for Firebase messaging compatibility
    implementation("com.google.firebase:firebase-messaging:23.4.1")
}
