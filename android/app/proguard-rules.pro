# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.kts.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Keep Flutter wrapper classes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Play Core (componentes diferidos de Flutter): la app no los usa; evita el error de R8
# "Missing classes" (Tarea 105, aviso de Play Console sobre ofuscacion).
-dontwarn com.google.android.play.core.**

# Seguridad: almacenamiento cifrado del token (flutter_secure_storage -> Tink) y Shorebird.
# Se mantienen sin ofuscar por seguridad frente a fallos de reflexion en R8.
-keep class com.google.crypto.tink.** { *; }
-keep class androidx.security.crypto.** { *; }
-keep class dev.shorebird.** { *; }
