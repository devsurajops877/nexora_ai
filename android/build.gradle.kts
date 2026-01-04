// Project-level build.gradle.kts
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // Google Services plugin (Firebase)
        classpath("com.google.gms:google-services:4.3.15")
        // Android Gradle Plugin
        classpath("com.android.tools.build:gradle:7.4.0")
    }
}

plugins {
    id("com.android.application") version "7.4.0" apply false
    id("com.android.library") version "7.4.0" apply false
}
