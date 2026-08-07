# Source Bundle

Berikut adalah bundle sumber lengkap dari project aplikasi ini. File ini berisi isi kode penuh dari file-file utama yang relevan.


## analysis_options.yaml

```yaml
# This file configures the analyzer, which statically analyzes Dart code to
# check for errors, warnings, and lints.
#
# The issues identified by the analyzer are surfaced in the UI of Dart-enabled
# IDEs (https://dart.dev/tools#ides-and-editors). The analyzer can also be
# invoked from the command line by running `flutter analyze`.

# The following line activates a set of recommended lints for Flutter apps,
# packages, and plugins designed to encourage good coding practices.
include: package:flutter_lints/flutter.yaml

linter:
  # The lint rules applied to this project can be customized in the
  # section below to disable rules from the `package:flutter_lints/flutter.yaml`
  # included above or to enable additional rules. A list of all available lints
  # and their documentation is published at https://dart.dev/lints.
  #
  # Instead of disabling a lint rule for the entire project in the
  # section below, it can also be suppressed for a single line of code
  # or a specific dart file by using the `// ignore: name_of_lint` and
  # `// ignore_for_file: name_of_lint` syntax on the line or in the file
  # producing the lint.
  rules:
    # avoid_print: false  # Uncomment to disable the `avoid_print` rule
    # prefer_single_quotes: true  # Uncomment to enable the `prefer_single_quotes` rule

# Additional information about this file can be found at
# https://dart.dev/guides/language/analysis-options
```

## android/app/build.gradle.kts

```kotlin
plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.firdan_farma"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.firdan_farma"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
```

## android/app/src/debug/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- The INTERNET permission is required for development. Specifically,
         the Flutter tool needs it to communicate with the running application
         to allow setting breakpoints, to provide hot reload, etc.
    -->
    <uses-permission android:name="android.permission.INTERNET"/>
</manifest>
```

## android/app/src/main/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="firdan_farma"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:taskAffinity=""
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            <!-- Specifies an Android theme to apply to this Activity as soon as
                 the Android process has started. This theme is visible to the user
                 while the Flutter UI initializes. After that, this theme continues
                 to determine the Window background behind the Flutter UI. -->
            <meta-data
              android:name="io.flutter.embedding.android.NormalTheme"
              android:resource="@style/NormalTheme"
              />
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <!-- Don't delete the meta-data below.
             This is used by the Flutter tool to generate GeneratedPluginRegistrant.java -->
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>
    <!-- Required to query activities that can process text, see:
         https://developer.android.com/training/package-visibility and
         https://developer.android.com/reference/android/content/Intent#ACTION_PROCESS_TEXT.

         In particular, this is used by the Flutter engine in io.flutter.plugin.text.ProcessTextPlugin. -->
    <queries>
        <intent>
            <action android:name="android.intent.action.PROCESS_TEXT"/>
            <data android:mimeType="text/plain"/>
        </intent>
    </queries>
</manifest>
```

## android/app/src/main/res/drawable/launch_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- Modify this file to customize your launch splash screen -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@android:color/white" />

    <!-- You can insert your own image assets here -->
    <!-- <item>
        <bitmap
            android:gravity="center"
            android:src="@mipmap/launch_image" />
    </item> -->
</layer-list>
```

## android/app/src/main/res/drawable-v21/launch_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- Modify this file to customize your launch splash screen -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="?android:colorBackground" />

    <!-- You can insert your own image assets here -->
    <!-- <item>
        <bitmap
            android:gravity="center"
            android:src="@mipmap/launch_image" />
    </item> -->
</layer-list>
```

## android/app/src/main/res/values/styles.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <!-- Theme applied to the Android Window while the process is starting when the OS's Dark Mode setting is off -->
    <style name="LaunchTheme" parent="@android:style/Theme.Light.NoTitleBar">
        <!-- Show a splash screen on the activity. Automatically removed when
             the Flutter engine draws its first frame -->
        <item name="android:windowBackground">@drawable/launch_background</item>
    </style>
    <!-- Theme applied to the Android Window as soon as the process has started.
         This theme determines the color of the Android Window while your
         Flutter UI initializes, as well as behind your Flutter UI while its
         running.

         This Theme is only used starting with V2 of Flutter's Android embedding. -->
    <style name="NormalTheme" parent="@android:style/Theme.Light.NoTitleBar">
        <item name="android:windowBackground">?android:colorBackground</item>
    </style>
</resources>
```

## android/app/src/main/res/values-night/styles.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <!-- Theme applied to the Android Window while the process is starting when the OS's Dark Mode setting is on -->
    <style name="LaunchTheme" parent="@android:style/Theme.Black.NoTitleBar">
        <!-- Show a splash screen on the activity. Automatically removed when
             the Flutter engine draws its first frame -->
        <item name="android:windowBackground">@drawable/launch_background</item>
    </style>
    <!-- Theme applied to the Android Window as soon as the process has started.
         This theme determines the color of the Android Window while your
         Flutter UI initializes, as well as behind your Flutter UI while its
         running.

         This Theme is only used starting with V2 of Flutter's Android embedding. -->
    <style name="NormalTheme" parent="@android:style/Theme.Black.NoTitleBar">
        <item name="android:windowBackground">?android:colorBackground</item>
    </style>
</resources>
```

## android/app/src/profile/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- The INTERNET permission is required for development. Specifically,
         the Flutter tool needs it to communicate with the running application
         to allow setting breakpoints, to provide hot reload, etc.
    -->
    <uses-permission android:name="android.permission.INTERNET"/>
</manifest>
```

## android/build.gradle.kts

```kotlin
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
```

## android/firdan_farma_android.iml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="FacetManager">
    <facet type="android" name="Android">
      <configuration>
        <option name="ALLOW_USER_CONFIGURATION" value="false" />
        <option name="GEN_FOLDER_RELATIVE_PATH_APT" value="/gen" />
        <option name="GEN_FOLDER_RELATIVE_PATH_AIDL" value="/gen" />
        <option name="MANIFEST_FILE_RELATIVE_PATH" value="/app/src/main/AndroidManifest.xml" />
        <option name="RES_FOLDER_RELATIVE_PATH" value="/app/src/main/res" />
        <option name="ASSETS_FOLDER_RELATIVE_PATH" value="/app/src/main/assets" />
        <option name="LIBS_FOLDER_RELATIVE_PATH" value="/app/src/main/libs" />
        <option name="PROGUARD_LOGS_FOLDER_RELATIVE_PATH" value="/app/src/main/proguard_logs" />
      </configuration>
    </facet>
  </component>
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$/app/src/main/java" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/app/src/main/kotlin" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/gen" isTestSource="false" generated="true" />
    </content>
    <orderEntry type="jdk" jdkName="Android API 24 Platform" jdkType="Android SDK" />
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Flutter for Android" level="project" />
    <orderEntry type="library" name="KotlinJavaRuntime" level="project" />
  </component>
</module>
```

## android/gradle/wrapper/gradle-wrapper.properties

```properties
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.14-all.zip
```

## android/gradle.properties

```properties
org.gradle.jvmargs=-Xmx3G -XX:MaxMetaspaceSize=1G -XX:ReservedCodeCacheSize=256m -XX:+HeapDumpOnOutOfMemoryError -Dfile.encoding=UTF-8
org.gradle.daemon=false
org.gradle.parallel=false
org.gradle.workers.max=2
kotlin.incremental=false
kotlin.daemon.enabled=false
kotlin.compiler.execution.strategy=in-process
android.useAndroidX=true
```

## android/gradlew

```
#!/usr/bin/env bash

##############################################################################
##
##  Gradle start up script for UN*X
##
##############################################################################

# Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
DEFAULT_JVM_OPTS=""

APP_NAME="Gradle"
APP_BASE_NAME=`basename "$0"`

# Use the maximum available, or set MAX_FD != -1 to use that value.
MAX_FD="maximum"

warn ( ) {
    echo "$*"
}

die ( ) {
    echo
    echo "$*"
    echo
    exit 1
}

# OS specific support (must be 'true' or 'false').
cygwin=false
msys=false
darwin=false
case "`uname`" in
  CYGWIN* )
    cygwin=true
    ;;
  Darwin* )
    darwin=true
    ;;
  MINGW* )
    msys=true
    ;;
esac

# Attempt to set APP_HOME
# Resolve links: $0 may be a link
PRG="$0"
# Need this for relative symlinks.
while [ -h "$PRG" ] ; do
    ls=`ls -ld "$PRG"`
    link=`expr "$ls" : '.*-> \(.*\)$'`
    if expr "$link" : '/.*' > /dev/null; then
        PRG="$link"
    else
        PRG=`dirname "$PRG"`"/$link"
    fi
done
SAVED="`pwd`"
cd "`dirname \"$PRG\"`/" >/dev/null
APP_HOME="`pwd -P`"
cd "$SAVED" >/dev/null

CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        # IBM's JDK on AIX uses strange locations for the executables
        JAVACMD="$JAVA_HOME/jre/sh/java"
    else
        JAVACMD="$JAVA_HOME/bin/java"
    fi
    if [ ! -x "$JAVACMD" ] ; then
        die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
    fi
else
    JAVACMD="java"
    which java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
fi

# Increase the maximum file descriptors if we can.
if [ "$cygwin" = "false" -a "$darwin" = "false" ] ; then
    MAX_FD_LIMIT=`ulimit -H -n`
    if [ $? -eq 0 ] ; then
        if [ "$MAX_FD" = "maximum" -o "$MAX_FD" = "max" ] ; then
            MAX_FD="$MAX_FD_LIMIT"
        fi
        ulimit -n $MAX_FD
        if [ $? -ne 0 ] ; then
            warn "Could not set maximum file descriptor limit: $MAX_FD"
        fi
    else
        warn "Could not query maximum file descriptor limit: $MAX_FD_LIMIT"
    fi
fi

# For Darwin, add options to specify how the application appears in the dock
if $darwin; then
    GRADLE_OPTS="$GRADLE_OPTS \"-Xdock:name=$APP_NAME\" \"-Xdock:icon=$APP_HOME/media/gradle.icns\""
fi

# For Cygwin, switch paths to Windows format before running java
if $cygwin ; then
    APP_HOME=`cygpath --path --mixed "$APP_HOME"`
    CLASSPATH=`cygpath --path --mixed "$CLASSPATH"`
    JAVACMD=`cygpath --unix "$JAVACMD"`

    # We build the pattern for arguments to be converted via cygpath
    ROOTDIRSRAW=`find -L / -maxdepth 1 -mindepth 1 -type d 2>/dev/null`
    SEP=""
    for dir in $ROOTDIRSRAW ; do
        ROOTDIRS="$ROOTDIRS$SEP$dir"
        SEP="|"
    done
    OURCYGPATTERN="(^($ROOTDIRS))"
    # Add a user-defined pattern to the cygpath arguments
    if [ "$GRADLE_CYGPATTERN" != "" ] ; then
        OURCYGPATTERN="$OURCYGPATTERN|($GRADLE_CYGPATTERN)"
    fi
    # Now convert the arguments - kludge to limit ourselves to /bin/sh
    i=0
    for arg in "$@" ; do
        CHECK=`echo "$arg"|egrep -c "$OURCYGPATTERN" -`
        CHECK2=`echo "$arg"|egrep -c "^-"`                                 ### Determine if an option

        if [ $CHECK -ne 0 ] && [ $CHECK2 -eq 0 ] ; then                    ### Added a condition
            eval `echo args$i`=`cygpath --path --ignore --mixed "$arg"`
        else
            eval `echo args$i`="\"$arg\""
        fi
        i=$((i+1))
    done
    case $i in
        (0) set -- ;;
        (1) set -- "$args0" ;;
        (2) set -- "$args0" "$args1" ;;
        (3) set -- "$args0" "$args1" "$args2" ;;
        (4) set -- "$args0" "$args1" "$args2" "$args3" ;;
        (5) set -- "$args0" "$args1" "$args2" "$args3" "$args4" ;;
        (6) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" ;;
        (7) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" ;;
        (8) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" ;;
        (9) set -- "$args0" "$args1" "$args2" "$args3" "$args4" "$args5" "$args6" "$args7" "$args8" ;;
    esac
fi

# Split up the JVM_OPTS And GRADLE_OPTS values into an array, following the shell quoting and substitution rules
function splitJvmOpts() {
    JVM_OPTS=("$@")
}
eval splitJvmOpts $DEFAULT_JVM_OPTS $JAVA_OPTS $GRADLE_OPTS
JVM_OPTS[${#JVM_OPTS[*]}]="-Dorg.gradle.appname=$APP_BASE_NAME"

exec "$JAVACMD" "${JVM_OPTS[@]}" -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
```

## android/gradlew.bat

```
@if "%DEBUG%" == "" @echo off
@rem ##########################################################################
@rem
@rem  Gradle startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables with windows NT shell
if "%OS%"=="Windows_NT" setlocal

@rem Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS=

set DIRNAME=%~dp0
if "%DIRNAME%" == "" set DIRNAME=.
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if "%ERRORLEVEL%" == "0" goto init

echo.
echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto init

echo.
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:init
@rem Get command-line arguments, handling Windowz variants

if not "%OS%" == "Windows_NT" goto win9xME_args
if "%@eval[2+2]" == "4" goto 4NT_args

:win9xME_args
@rem Slurp the command line arguments.
set CMD_LINE_ARGS=
set _SKIP=2

:win9xME_args_slurp
if "x%~1" == "x" goto execute

set CMD_LINE_ARGS=%*
goto execute

:4NT_args
@rem Get arguments from the 4NT Shell from JP Software
set CMD_LINE_ARGS=%$

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\gradle\wrapper\gradle-wrapper.jar

@rem Execute Gradle
"%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %GRADLE_OPTS% "-Dorg.gradle.appname=%APP_BASE_NAME%" -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %CMD_LINE_ARGS%

:end
@rem End local scope for the variables with windows NT shell
if "%ERRORLEVEL%"=="0" goto mainEnd

:fail
rem Set variable GRADLE_EXIT_CONSOLE if you need the _script_ return code instead of
rem the _cmd.exe /c_ return code!
if  not "" == "%GRADLE_EXIT_CONSOLE%" exit 1
exit /b 1

:mainEnd
if "%OS%"=="Windows_NT" endlocal

:omega
```

## android/local.properties

```properties
sdk.dir=D:\\DEV\\SDK\\Android
flutter.sdk=D:\\DEV\\SDK\\flutter
flutter.buildMode=debug
flutter.versionName=1.0.0
flutter.versionCode=1
```

## android/settings.gradle.kts

```kotlin
pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.11.1" apply false
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
}

include(":app")
```

## Apotek-Firdan-Farma/analysis_options.yaml

```yaml
# This file configures the analyzer, which statically analyzes Dart code to
# check for errors, warnings, and lints.
#
# The issues identified by the analyzer are surfaced in the UI of Dart-enabled
# IDEs (https://dart.dev/tools#ides-and-editors). The analyzer can also be
# invoked from the command line by running `flutter analyze`.

# The following line activates a set of recommended lints for Flutter apps,
# packages, and plugins designed to encourage good coding practices.
include: package:flutter_lints/flutter.yaml

linter:
  # The lint rules applied to this project can be customized in the
  # section below to disable rules from the `package:flutter_lints/flutter.yaml`
  # included above or to enable additional rules. A list of all available lints
  # and their documentation is published at https://dart.dev/lints.
  #
  # Instead of disabling a lint rule for the entire project in the
  # section below, it can also be suppressed for a single line of code
  # or a specific dart file by using the `// ignore: name_of_lint` and
  # `// ignore_for_file: name_of_lint` syntax on the line or in the file
  # producing the lint.
  rules:
    # avoid_print: false  # Uncomment to disable the `avoid_print` rule
    # prefer_single_quotes: true  # Uncomment to enable the `prefer_single_quotes` rule

# Additional information about this file can be found at
# https://dart.dev/guides/language/analysis-options
```

## Apotek-Firdan-Farma/android/app/build.gradle.kts

```kotlin
plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.firdan_farma"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.firdan_farma"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
```

## Apotek-Firdan-Farma/android/app/src/debug/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- The INTERNET permission is required for development. Specifically,
         the Flutter tool needs it to communicate with the running application
         to allow setting breakpoints, to provide hot reload, etc.
    -->
    <uses-permission android:name="android.permission.INTERNET"/>
</manifest>
```

## Apotek-Firdan-Farma/android/app/src/main/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="firdan_farma"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:taskAffinity=""
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            <!-- Specifies an Android theme to apply to this Activity as soon as
                 the Android process has started. This theme is visible to the user
                 while the Flutter UI initializes. After that, this theme continues
                 to determine the Window background behind the Flutter UI. -->
            <meta-data
              android:name="io.flutter.embedding.android.NormalTheme"
              android:resource="@style/NormalTheme"
              />
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <!-- Don't delete the meta-data below.
             This is used by the Flutter tool to generate GeneratedPluginRegistrant.java -->
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>
    <!-- Required to query activities that can process text, see:
         https://developer.android.com/training/package-visibility and
         https://developer.android.com/reference/android/content/Intent#ACTION_PROCESS_TEXT.

         In particular, this is used by the Flutter engine in io.flutter.plugin.text.ProcessTextPlugin. -->
    <queries>
        <intent>
            <action android:name="android.intent.action.PROCESS_TEXT"/>
            <data android:mimeType="text/plain"/>
        </intent>
    </queries>
</manifest>
```

## Apotek-Firdan-Farma/android/app/src/main/res/drawable/launch_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- Modify this file to customize your launch splash screen -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@android:color/white" />

    <!-- You can insert your own image assets here -->
    <!-- <item>
        <bitmap
            android:gravity="center"
            android:src="@mipmap/launch_image" />
    </item> -->
</layer-list>
```

## Apotek-Firdan-Farma/android/app/src/main/res/drawable-v21/launch_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- Modify this file to customize your launch splash screen -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="?android:colorBackground" />

    <!-- You can insert your own image assets here -->
    <!-- <item>
        <bitmap
            android:gravity="center"
            android:src="@mipmap/launch_image" />
    </item> -->
</layer-list>
```

## Apotek-Firdan-Farma/android/app/src/main/res/values/styles.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <!-- Theme applied to the Android Window while the process is starting when the OS's Dark Mode setting is off -->
    <style name="LaunchTheme" parent="@android:style/Theme.Light.NoTitleBar">
        <!-- Show a splash screen on the activity. Automatically removed when
             the Flutter engine draws its first frame -->
        <item name="android:windowBackground">@drawable/launch_background</item>
    </style>
    <!-- Theme applied to the Android Window as soon as the process has started.
         This theme determines the color of the Android Window while your
         Flutter UI initializes, as well as behind your Flutter UI while its
         running.

         This Theme is only used starting with V2 of Flutter's Android embedding. -->
    <style name="NormalTheme" parent="@android:style/Theme.Light.NoTitleBar">
        <item name="android:windowBackground">?android:colorBackground</item>
    </style>
</resources>
```

## Apotek-Firdan-Farma/android/app/src/main/res/values-night/styles.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <!-- Theme applied to the Android Window while the process is starting when the OS's Dark Mode setting is on -->
    <style name="LaunchTheme" parent="@android:style/Theme.Black.NoTitleBar">
        <!-- Show a splash screen on the activity. Automatically removed when
             the Flutter engine draws its first frame -->
        <item name="android:windowBackground">@drawable/launch_background</item>
    </style>
    <!-- Theme applied to the Android Window as soon as the process has started.
         This theme determines the color of the Android Window while your
         Flutter UI initializes, as well as behind your Flutter UI while its
         running.

         This Theme is only used starting with V2 of Flutter's Android embedding. -->
    <style name="NormalTheme" parent="@android:style/Theme.Black.NoTitleBar">
        <item name="android:windowBackground">?android:colorBackground</item>
    </style>
</resources>
```

## Apotek-Firdan-Farma/android/app/src/profile/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- The INTERNET permission is required for development. Specifically,
         the Flutter tool needs it to communicate with the running application
         to allow setting breakpoints, to provide hot reload, etc.
    -->
    <uses-permission android:name="android.permission.INTERNET"/>
</manifest>
```

## Apotek-Firdan-Farma/android/build.gradle.kts

```kotlin
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
```

## Apotek-Firdan-Farma/android/gradle/wrapper/gradle-wrapper.properties

```properties
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.14-all.zip
```

## Apotek-Firdan-Farma/android/gradle.properties

```properties
org.gradle.jvmargs=-Xmx3G -XX:MaxMetaspaceSize=1G -XX:ReservedCodeCacheSize=256m -XX:+HeapDumpOnOutOfMemoryError -Dfile.encoding=UTF-8
org.gradle.daemon=false
org.gradle.parallel=false
org.gradle.workers.max=2
kotlin.incremental=false
kotlin.daemon.enabled=false
kotlin.compiler.execution.strategy=in-process
android.useAndroidX=true
```

## Apotek-Firdan-Farma/android/settings.gradle.kts

```kotlin
pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.11.1" apply false
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
}

include(":app")
```

## Apotek-Firdan-Farma/lib/database/database_helper.dart

```dart
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/app_constants.dart';

class DatabaseHelper {
  static const dbFileName = AppConstants.databaseFileName;

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<String> getDbPath() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return p.join(documentsDirectory.path, dbFileName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDbPath();

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  /// Menutup koneksi database aktif dan mereset cache.
  /// Wajib dipanggil sebelum menimpa file .db (misalnya saat restore backup).
  Future<void> closeAndReset() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
    _database = null;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori_obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kontak TEXT,
        alamat TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kode_obat TEXT NOT NULL UNIQUE,
        kategori_id INTEGER NOT NULL,
        supplier_id INTEGER,
        harga_beli REAL NOT NULL,
        harga_jual REAL NOT NULL,
        stok_minimal INTEGER NOT NULL DEFAULT 5,
        stok_tersedia INTEGER NOT NULL DEFAULT 0,
        deskripsi TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (kategori_id) REFERENCES kategori_obat(id),
        FOREIGN KEY (supplier_id) REFERENCES supplier(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE stok (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        obat_id INTEGER NOT NULL,
        jenis TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        catatan TEXT,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_transaksi TEXT NOT NULL UNIQUE,
        total REAL NOT NULL,
        bayar REAL NOT NULL,
        kembali REAL NOT NULL,
        tanggal TEXT NOT NULL,
        jumlah_item INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE detail_transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaksi_id INTEGER NOT NULL,
        obat_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        harga_satuan REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (transaksi_id) REFERENCES transaksi(id),
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('CREATE INDEX idx_obat_kategori ON obat(kategori_id)');
    await db.execute('CREATE INDEX idx_stok_obat ON stok(obat_id)');
    await db.execute('CREATE INDEX idx_detail_transaksi ON detail_transaksi(transaksi_id)');

    await seedInitialData(db);
  }

  Future<void> seedInitialData(Database db) async {
    await db.insert('kategori_obat', {
      'nama': 'Analgesik',
      'deskripsi': 'Obat pereda nyeri',
    });
    await db.insert('kategori_obat', {
      'nama': 'Antibiotik',
      'deskripsi': 'Obat untuk infeksi',
    });
    await db.insert('kategori_obat', {
      'nama': 'Vitamin',
      'deskripsi': 'Obat penunjang kesehatan',
    });

    await db.insert('supplier', {
      'nama': 'PT Sehat Jaya',
      'kontak': '08123456789',
      'alamat': 'Bandung',
    });
    await db.insert('supplier', {
      'nama': 'CV Farma Mandiri',
      'kontak': '08234567890',
      'alamat': 'Jakarta',
    });

    await db.insert('obat', {
      'nama': 'Paracetamol',
      'kode_obat': 'PAR001',
      'kategori_id': 1,
      'supplier_id': 1,
      'harga_beli': 2500,
      'harga_jual': 5000,
      'stok_minimal': 5,
      'stok_tersedia': 20,
      'deskripsi': 'Obat penurun demam',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Amoxicillin',
      'kode_obat': 'AMX002',
      'kategori_id': 2,
      'supplier_id': 2,
      'harga_beli': 8000,
      'harga_jual': 12000,
      'stok_minimal': 5,
      'stok_tersedia': 10,
      'deskripsi': 'Antibiotik kapsul',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Vitamin C',
      'kode_obat': 'VIT003',
      'kategori_id': 3,
      'supplier_id': 1,
      'harga_beli': 4000,
      'harga_jual': 7000,
      'stok_minimal': 5,
      'stok_tersedia': 15,
      'deskripsi': 'Vitamin untuk imun',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 1,
      'jenis': 'masuk',
      'jumlah': 20,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 2,
      'jenis': 'masuk',
      'jumlah': 10,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}
```

## Apotek-Firdan-Farma/lib/main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'providers/obat_provider.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/obat/obat_list_screen.dart';
import 'screens/pin/pin_screen.dart';
import 'screens/stok/stok_screen.dart';
import 'screens/transaksi/transaksi_screen.dart';
import 'utils/app_constants.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FirdanFarmaApp());
}

class FirdanFarmaApp extends StatelessWidget {
  const FirdanFarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ObatProvider())],
      child: MaterialApp(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme(),
        home: const AppShell(),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final _storage = const FlutterSecureStorage();

  final List<Widget> _pages = const [
    DashboardScreen(),
    ObatListScreen(),
    StokScreen(),
    TransaksiScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final pin = await _storage.read(key: AppConstants.appPinStorageKey);
    if (!mounted) return;
    if (pin == null || pin.isEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const PinScreen(requireSetup: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Obat'),
          NavigationDestination(icon: Icon(Icons.inventory), label: 'Stok'),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }
}
```

## Apotek-Firdan-Farma/lib/models/detail_transaksi.dart

```dart
class DetailTransaksi {
  final int? id;
  final int transaksiId;
  final int obatId;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  DetailTransaksi({
    this.id,
    required this.transaksiId,
    required this.obatId,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      transaksiId: map['transaksi_id'] as int,
      obatId: map['obat_id'] as int,
      jumlah: map['jumlah'] as int,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaksi_id': transaksiId,
      'obat_id': obatId,
      'jumlah': jumlah,
      'harga_satuan': hargaSatuan,
      'subtotal': subtotal,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/models/kategori_obat.dart

```dart
class KategoriObat {
  final int? id;
  final String nama;
  final String? deskripsi;

  KategoriObat({this.id, required this.nama, this.deskripsi});

  factory KategoriObat.fromMap(Map<String, dynamic> map) {
    return KategoriObat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      deskripsi: map['deskripsi'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/models/obat.dart

```dart
import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/models/stok.dart

```dart
class Stok {
  final int? id;
  final int obatId;
  final String jenis;
  final int jumlah;
  final String? catatan;
  final String tanggal;

  Stok({
    this.id,
    required this.obatId,
    required this.jenis,
    required this.jumlah,
    this.catatan,
    required this.tanggal,
  });

  factory Stok.fromMap(Map<String, dynamic> map) {
    return Stok(
      id: map['id'] as int?,
      obatId: map['obat_id'] as int,
      jenis: map['jenis'] as String,
      jumlah: map['jumlah'] as int,
      catatan: map['catatan'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': tanggal,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/models/supplier.dart

```dart
class Supplier {
  final int? id;
  final String nama;
  final String? kontak;
  final String? alamat;

  Supplier({this.id, required this.nama, this.kontak, this.alamat});

  factory Supplier.fromMap(Map<String, dynamic> map) {
    return Supplier(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kontak: map['kontak'] as String?,
      alamat: map['alamat'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kontak': kontak,
      'alamat': alamat,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/models/transaksi.dart

```dart
class Transaksi {
  final int? id;
  final String nomorTransaksi;
  final double total;
  final double bayar;
  final double kembali;
  final String tanggal;
  final int? jumlahItem;

  Transaksi({
    this.id,
    required this.nomorTransaksi,
    required this.total,
    required this.bayar,
    required this.kembali,
    required this.tanggal,
    this.jumlahItem,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'] as int?,
      nomorTransaksi: map['nomor_transaksi'] as String,
      total: (map['total'] as num).toDouble(),
      bayar: (map['bayar'] as num).toDouble(),
      kembali: (map['kembali'] as num).toDouble(),
      tanggal: map['tanggal'] as String,
      jumlahItem: map['jumlah_item'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_transaksi': nomorTransaksi,
      'total': total,
      'bayar': bayar,
      'kembali': kembali,
      'tanggal': tanggal,
      'jumlah_item': jumlahItem,
    };
  }
}
```

## Apotek-Firdan-Farma/lib/providers/obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await load();
  }
}
```

## Apotek-Firdan-Farma/lib/screens/dashboard/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;
  final _spreadsheetService = SpreadsheetService();
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _load();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final totalObat = await _obatService.getTotalCount();
    final transaksiHariIni = await _transaksiService.getTodayCount();
    final lowStock = await _obatService.getLowStock();
    if (!mounted) return;
    setState(() {
      _totalObat = totalObat;
      _transaksiHariIni = transaksiHariIni;
      _stokMenipis = lowStock.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.dashboardTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: AppConstants.syncSpreadsheetLabel,
            onPressed: _spreadsheetConnected ? _syncSpreadsheet : null,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                await _load();
                await _checkSpreadsheet();
              },
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Text(
                          'Ringkasan Apotek',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: _connectSpreadsheet,
                        icon: const Icon(Icons.file_open),
                        label: Text(AppConstants.connectSpreadsheetLabel),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          Icon(
                            _spreadsheetConnected
                                ? Icons.check_circle
                                : Icons.warning_amber,
                            color: _spreadsheetConnected
                                ? Colors.green
                                : AppTheme.warning,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _spreadsheetConnected
                                  ? AppConstants.connectedSpreadsheetMessage
                                  : AppConstants.noSpreadsheetConnectedMessage,
                              style: TextStyle(
                                color: _spreadsheetConnected
                                    ? AppTheme.textPrimary
                                    : AppTheme.warning,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: 'Total Obat',
                          value: '$_totalObat',
                          icon: Icons.medical_services,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: 'Transaksi Hari Ini',
                          value: '$_transaksiHariIni',
                          icon: Icons.point_of_sale,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Stok Menipis',
                    value: '$_stokMenipis obat',
                    highlight: _stokMenipis > 0,
                    icon: Icons.inventory_2,
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _connectSpreadsheet() async {
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      if (!mounted) return;
      setState(() {
        _spreadsheetConnected = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.spreadsheetSavedMessage)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.spreadsheetImportedMessage)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppConstants.spreadsheetSyncFailedMessage),
        ),
      );
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;
  final IconData? icon;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.highlight = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? AppTheme.warning.withValues(alpha: 0.15) : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            if (icon != null)
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: AppTheme.primary),
              ),
            if (icon != null) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Apotek-Firdan-Farma/lib/screens/obat/obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _kategoriService = KategoriService();
  List<KategoriObat> _kategoriList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      context.read<ObatProvider>().load();
      final kategori = await _kategoriService.getAll();
      if (mounted) setState(() => _kategoriList = kategori);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.obatTitle)),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: AppConstants.searchObatHint,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value.isEmpty ? null : value);
                  },
                ),
              ),
              if (provider.items.isEmpty)
                const Expanded(
                  child: Center(child: Text(AppConstants.noObatData)),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: provider.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return Card(
                        child: ListTile(
                          title: Text(obat.nama),
                          subtitle: Text(
                            '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                          ),
                          trailing: Text(
                            'Rp ${obat.hargaJual.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: lowStock ? AppTheme.danger : null,
                            ),
                          ),
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(obat.nama),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${obat.kodeObat}'),
            Text('Kategori: ${obat.kategoriNama ?? '-'}'),
            Text('Harga Beli: Rp ${obat.hargaBeli.toStringAsFixed(0)}'),
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia} (ubah lewat menu Stok)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppConstants.closeButton),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text(AppConstants.editButton),
          ),
        ],
      ),
    );
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaBeliController = TextEditingController(
      text: obat?.hargaBeli.toString() ?? '',
    );
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokMinimalController = TextEditingController(
      text: (obat?.stokMinimal ?? 5).toString(),
    );
    int? kategoriId =
        obat?.kategoriId ??
        (_kategoriList.isNotEmpty ? _kategoriList.first.id : null);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(obat == null ? 'Tambah Obat' : 'Edit Obat'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama obat'),
                ),
                TextField(
                  controller: kodeController,
                  decoration: const InputDecoration(labelText: 'Kode obat'),
                ),
                DropdownButtonFormField<int>(
                  initialValue: kategoriId,
                  items: _kategoriList
                      .map(
                        (k) =>
                            DropdownMenuItem(value: k.id, child: Text(k.nama)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => kategoriId = value),
                  decoration: const InputDecoration(labelText: 'Kategori'),
                ),
                TextField(
                  controller: hargaBeliController,
                  decoration: const InputDecoration(labelText: 'Harga beli'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: hargaJualController,
                  decoration: const InputDecoration(labelText: 'Harga jual'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: stokMinimalController,
                  decoration: const InputDecoration(
                    labelText: 'Stok minimal (ambang batas warning)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                if (obat == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(AppConstants.cancelButton),
            ),
            ElevatedButton(
              onPressed: () async {
                if (namaController.text.trim().isEmpty ||
                    kodeController.text.trim().isEmpty ||
                    kategoriId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama, kode, dan kategori wajib diisi'),
                    ),
                  );
                  return;
                }
                final provider = context.read<ObatProvider>();
                final data = Obat(
                  id: obat?.id,
                  nama: namaController.text.trim(),
                  kodeObat: kodeController.text.trim(),
                  kategoriId: kategoriId!,
                  supplierId: obat?.supplierId,
                  hargaBeli: double.tryParse(hargaBeliController.text) ?? 0,
                  hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                  stokMinimal: int.tryParse(stokMinimalController.text) ?? 5,
                  stokTersedia: obat?.stokTersedia ?? 0,
                  createdAt:
                      obat?.createdAt ?? DateTime.now().toIso8601String(),
                );
                try {
                  if (obat == null) {
                    await provider.create(data);
                  } else {
                    await provider.update(data);
                  }
                  if (context.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text(AppConstants.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Apotek-Firdan-Farma/lib/screens/pin/pin_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  String _status = AppConstants.pinStatusPrompt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.requireSetup
              ? AppConstants.pinSetupTitle
              : AppConstants.pinVerifyTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: AppConstants.pinLength,
              decoration: const InputDecoration(
                labelText: AppConstants.pinLabel,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: Text(
                widget.requireSetup
                    ? AppConstants.savePinButton
                    : AppConstants.verifyPinButton,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final pin = _controller.text;
    if (widget.requireSetup) {
      await _pinService.setPin(pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = AppConstants.pinWrongMessage);
    }
  }
}
```

## Apotek-Firdan-Farma/lib/screens/stok/stok_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/stok_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _spreadsheetService = SpreadsheetService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _loadObat();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Stok')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _jenis,
                    items: const [
                      DropdownMenuItem(
                        value: 'masuk',
                        child: Text('Stok Masuk'),
                      ),
                      DropdownMenuItem(
                        value: 'keluar',
                        child: Text('Stok Keluar'),
                      ),
                    ],
                    onChanged: (value) =>
                        setState(() => _jenis = value ?? 'masuk'),
                    decoration: const InputDecoration(
                      labelText: 'Jenis mutasi',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<int>(
                    initialValue: _selectedObatId,
                    items: _obatList
                        .map(
                          (o) => DropdownMenuItem(
                            value: o.id,
                            child: Text('${o.nama} (stok: ${o.stokTersedia})'),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedObatId = value),
                    decoration: const InputDecoration(labelText: 'Pilih Obat'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _jumlahController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Jumlah'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _catatanController,
                    decoration: const InputDecoration(labelText: 'Catatan'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Simpan Perubahan Stok'),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _submit() async {
    if (_selectedObatId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pilih obat dulu')));
      return;
    }
    final jumlah = int.tryParse(_jumlahController.text);
    if (jumlah == null || jumlah <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Jumlah tidak valid')));
      return;
    }
    try {
      await _stokService.updateStok(
        obatId: _selectedObatId!,
        jenis: _jenis,
        jumlah: jumlah,
        catatan: _catatanController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Stok berhasil diperbarui')));
      _jumlahController.clear();
      _catatanController.clear();
      await _loadObat();
      if (_spreadsheetConnected) {
        try {
          await _spreadsheetService.syncDatabaseToSpreadsheet();
        } catch (_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.spreadsheetSyncFailedMessage),
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
```

## Apotek-Firdan-Farma/lib/screens/transaksi/riwayat_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _service = TransaksiService();
  List<Transaksi> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.getAll();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.riwayatTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
          ? const Center(child: Text(AppConstants.noTransactionData))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: _list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final trx = _list[index];
                  return Card(
                    child: ListTile(
                      title: Text(trx.nomorTransaksi),
                      subtitle: Text(
                        '${trx.tanggal.substring(0, 16).replaceAll('T', ' ')} • ${trx.jumlahItem ?? 0} item',
                      ),
                      trailing: Text(
                        '${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
                      ),
                      onTap: () => _showDetail(trx),
                    ),
                  );
                },
              ),
            ),
    );
  }

  void _showDetail(Transaksi trx) async {
    final detail = await _service.getDetail(trx.id!);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(trx.nomorTransaksi),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...detail.map(
                (d) => Text(
                  '${d['nama_obat']} x${d['jumlah']} - Rp ${d['subtotal']}',
                ),
              ),
              const Divider(),
              Text(
                'Total: ${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
              ),
              Text(
                'Bayar: ${AppConstants.currencySymbol} ${trx.bayar.toStringAsFixed(0)}',
              ),
              Text(
                'Kembali: ${AppConstants.currencySymbol} ${trx.kembali.toStringAsFixed(0)}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
```

## Apotek-Firdan-Farma/lib/screens/transaksi/transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class _CartItem {
  final Obat obat;
  int jumlah;
  _CartItem({required this.obat, required this.jumlah});
  double get subtotal => obat.hargaJual * jumlah;
}

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _spreadsheetService = SpreadsheetService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);

  @override
  void initState() {
    super.initState();
    _loadObat();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  void _addToCart() {
    if (_selectedObatId == null) return;
    final obat = _obatList.firstWhere((o) => o.id == _selectedObatId);
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) return;

    setState(() {
      final existingIndex = _cart.indexWhere((c) => c.obat.id == obat.id);
      if (existingIndex >= 0) {
        _cart[existingIndex].jumlah += jumlah;
      } else {
        _cart.add(_CartItem(obat: obat, jumlah: jumlah));
      }
      _jumlahController.text = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.transaksiTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: _selectedObatId,
                        items: _obatList
                            .map(
                              (o) => DropdownMenuItem(
                                value: o.id,
                                child: Text(
                                  '${o.nama} • ${AppConstants.currencySymbol} ${o.hargaJual.toStringAsFixed(0)}',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _selectedObatId = value),
                        decoration: const InputDecoration(
                          labelText: 'Pilih Obat',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _jumlahController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Jumlah',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addToCart,
                            child: const Text(AppConstants.addToCartButton),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _cart.isEmpty
                      ? const Center(child: Text('Belum ada item di keranjang'))
                      : ListView.builder(
                          itemCount: _cart.length,
                          itemBuilder: (context, index) {
                            final item = _cart[index];
                            return ListTile(
                              title: Text(item.obat.nama),
                              subtitle: Text(
                                '${item.jumlah} x ${AppConstants.currencySymbol} ${item.obat.hargaJual.toStringAsFixed(0)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${AppConstants.currencySymbol} ${item.subtotal.toStringAsFixed(0)}',
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppTheme.danger,
                                    ),
                                    onPressed: () =>
                                        setState(() => _cart.removeAt(index)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${AppConstants.currencySymbol} ${_total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _bayarController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah Bayar',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(
                        onPressed: _cart.isEmpty ? null : _submit,
                        child: const Text(AppConstants.submitTransactionButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _submit() async {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    if (bayar < _total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar kurang dari total')),
      );
      return;
    }

    try {
      final nomorTransaksi =
          '${AppConstants.transactionPrefix}${DateTime.now().millisecondsSinceEpoch}';
      final items = _cart
          .map(
            (c) => DetailTransaksi(
              transaksiId: 0,
              obatId: c.obat.id!,
              jumlah: c.jumlah,
              hargaSatuan: c.obat.hargaJual,
              subtotal: c.subtotal,
            ),
          )
          .toList();

      await _transaksiService.createTransaksi(
        nomorTransaksi: nomorTransaksi,
        total: _total,
        bayar: bayar,
        items: items,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
      if (_spreadsheetConnected) {
        try {
          await _spreadsheetService.syncDatabaseToSpreadsheet();
        } catch (_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.spreadsheetSyncFailedMessage),
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
```

## Apotek-Firdan-Farma/lib/services/backup_service.dart

```dart
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../database/database_helper.dart';
import '../utils/app_constants.dart';

class BackupService {
  Future<String> exportDatabase() async {
    final dbHelper = DatabaseHelper.instance;
    final dbPath = await dbHelper.getDbPath();
    final source = File(dbPath);
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final fileName =
        '${AppConstants.backupFilePrefix}_${DateTime.now().millisecondsSinceEpoch}.db';
    final target = File(p.join(exportDir.path, fileName));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: AppConstants.backupShareText),
    );
  }

  Future<bool> importDatabase(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) return false;

    final dbHelper = DatabaseHelper.instance;
    await dbHelper.closeAndReset();

    final dbPath = await dbHelper.getDbPath();
    final target = File(dbPath);
    await target.writeAsBytes(await source.readAsBytes());

    await dbHelper.database;
    return true;
  }
}
```

## Apotek-Firdan-Farma/lib/services/kategori_service.dart

```dart
import '../database/database_helper.dart';
import '../models/kategori_obat.dart';

class KategoriService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<KategoriObat>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('kategori_obat', orderBy: 'nama ASC');
    return rows.map((r) => KategoriObat.fromMap(r)).toList();
  }

  Future<int> insert(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.insert('kategori_obat', kategori.toMap()..remove('id'));
  }

  Future<int> update(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.update(
      'kategori_obat',
      kategori.toMap(),
      where: 'id = ?',
      whereArgs: [kategori.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'kategori_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Kategori masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('kategori_obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

## Apotek-Firdan-Farma/lib/services/laporan_service.dart

```dart
import '../database/database_helper.dart';

class LaporanHarian {
  final String tanggal;
  final double totalPenjualan;
  final int jumlahTransaksi;

  LaporanHarian({
    required this.tanggal,
    required this.totalPenjualan,
    required this.jumlahTransaksi,
  });
}

class ObatTerlaris {
  final String namaObat;
  final int totalTerjual;

  ObatTerlaris({required this.namaObat, required this.totalTerjual});
}

class LaporanService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<LaporanHarian>> getLaporanHarian({
    required DateTime dari,
    required DateTime sampai,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT date(tanggal) as hari, SUM(total) as total, COUNT(*) as jumlah
      FROM transaksi
      WHERE date(tanggal) BETWEEN date(?) AND date(?)
      GROUP BY date(tanggal)
      ORDER BY hari DESC
    ''', [dari.toIso8601String(), sampai.toIso8601String()]);

    return rows
        .map((r) => LaporanHarian(
              tanggal: r['hari'] as String,
              totalPenjualan: (r['total'] as num?)?.toDouble() ?? 0,
              jumlahTransaksi: (r['jumlah'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }

  Future<List<ObatTerlaris>> getObatTerlaris({
    required DateTime dari,
    required DateTime sampai,
    int limit = 5,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.nama as nama, SUM(dt.jumlah) as total
      FROM detail_transaksi dt
      JOIN transaksi t ON dt.transaksi_id = t.id
      JOIN obat o ON dt.obat_id = o.id
      WHERE date(t.tanggal) BETWEEN date(?) AND date(?)
      GROUP BY dt.obat_id
      ORDER BY total DESC
      LIMIT ?
    ''', [dari.toIso8601String(), sampai.toIso8601String(), limit]);

    return rows
        .map((r) => ObatTerlaris(
              namaObat: r['nama'] as String,
              totalTerjual: (r['total'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }
}
```

## Apotek-Firdan-Farma/lib/services/obat_service.dart

```dart
import '../database/database_helper.dart';
import '../models/obat.dart';

class ObatService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Obat>> getAll({String? keyword, int? kategoriId}) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE (? IS NULL OR o.nama LIKE ?)
        AND (? IS NULL OR o.kategori_id = ?)
      ORDER BY o.nama ASC
    ''',
      [keyword, keyword != null ? '%$keyword%' : null, kategoriId, kategoriId],
    );

    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<Obat?> getById(int id) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.id = ?
    ''',
      [id],
    );

    if (rows.isEmpty) return null;
    return Obat.fromMap(rows.first);
  }

  Future<int> getTotalCount() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as c FROM obat');
    return (result.first['c'] as num).toInt();
  }

  Future<List<Obat>> getLowStock() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.stok_tersedia <= o.stok_minimal
      ORDER BY o.stok_tersedia ASC
    ''');
    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<int> insert(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.insert('obat', obat.toMap()..remove('id'));
  }

  Future<int> update(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.update(
      'obat',
      obat.toMap(),
      where: 'id = ?',
      whereArgs: [obat.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

## Apotek-Firdan-Farma/lib/services/pin_service.dart

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}
```

## Apotek-Firdan-Farma/lib/services/spreadsheet_service.dart

```dart
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database_helper.dart';
import '../models/obat.dart';
import '../utils/app_constants.dart';

class SpreadsheetService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getConnectedSpreadsheetPath() async {
    return await _storage.read(key: AppConstants.xlsxPathStorageKey);
  }

  Future<bool> hasConnectedSpreadsheet() async {
    final path = await getConnectedSpreadsheetPath();
    return path != null && path.isNotEmpty && await File(path).exists();
  }

  Future<String?> connectSpreadsheet() async {
    final typeGroup = XTypeGroup(label: 'excel', extensions: ['xlsx']);
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null || file.path.isEmpty) {
      return null;
    }
    await _storage.write(
      key: AppConstants.xlsxPathStorageKey,
      value: file.path,
    );
    return file.path;
  }

  Future<void> importSpreadsheetToDb() async {
    final path = await getConnectedSpreadsheetPath();
    if (path == null || path.isEmpty) {
      throw Exception(AppConstants.noSpreadsheetConnectedMessage);
    }
    final file = File(path);
    if (!await file.exists()) {
      throw Exception('Spreadsheet tidak ditemukan pada path terhubung');
    }

    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    if (excel.tables.isEmpty) {
      throw Exception('Spreadsheet kosong atau tidak valid');
    }

    final sheet = excel.tables.values.first;
    if (sheet.rows.isEmpty) {
      throw Exception('Spreadsheet tidak memiliki data');
    }

    final headerMap = _buildHeaderMap(sheet.rows.first);
    final db = await _dbHelper.database;

    await db.transaction((txn) async {
      for (var rowIndex = 1; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        final nama = _stringAt(row, headerMap, [
          'nama obat',
          'nama barang',
          'nama',
        ]);
        final kodeObat = _stringAt(row, headerMap, [
          'kode obat',
          'kode',
          'kode_obat',
        ]);
        if (nama == null ||
            nama.isEmpty ||
            kodeObat == null ||
            kodeObat.isEmpty) {
          continue;
        }

        final hargaBeli =
            _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ?? 0;
        final hargaJual =
            _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ?? 0;
        final sisa =
            _intAt(row, headerMap, [
              'sisa',
              'stok tersisa',
              'stok_tersedia',
              'sisa stok',
            ]) ??
            0;
        final stokMinimal =
            _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi = _stringAt(row, headerMap, ['deskripsi']);

        final existing = await txn.query(
          'obat',
          where: 'kode_obat = ?',
          whereArgs: [kodeObat],
          limit: 1,
        );

        final values = {
          'nama': nama,
          'kode_obat': kodeObat,
          'kategori_id': 1,
          'supplier_id': null,
          'harga_beli': hargaBeli,
          'harga_jual': hargaJual,
          'stok_minimal': stokMinimal,
          'stok_tersedia': sisa,
          'deskripsi': deskripsi,
          'created_at': DateTime.now().toIso8601String(),
        };

        if (existing.isEmpty) {
          await txn.insert('obat', values);
        } else {
          await txn.update(
            'obat',
            values,
            where: 'kode_obat = ?',
            whereArgs: [kodeObat],
          );
        }
      }
    });
  }

  Future<String> exportDatabaseToSpreadsheet({String? outputPath}) async {
    final db = await _dbHelper.database;
    final rows = await db.query('obat', orderBy: 'nama ASC');

    final excel = Excel.createExcel();
    final sheetName = excel.tables.keys.first;
    final sheet = excel[sheetName];

    sheet.appendRow([
      'Kode Obat',
      'Nama Obat',
      'Harga Beli',
      'Harga Jual',
      'Stok Tersedia',
      'Stok Minimal',
      'Sisa',
      'Deskripsi',
    ]);

    for (final row in rows) {
      final obat = Obat.fromMap(row);
      sheet.appendRow([
        obat.kodeObat,
        obat.nama,
        obat.hargaBeli,
        obat.hargaJual,
        obat.stokTersedia,
        obat.stokMinimal,
        obat.stokTersedia,
        obat.deskripsi ?? '',
      ]);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw Exception('Gagal membuat file spreadsheet');
    }

    final path = outputPath ?? await getConnectedSpreadsheetPath();
    final targetPath = (path != null && path.isNotEmpty)
        ? path
        : p.join(
            (await getTemporaryDirectory()).path,
            'firdan_farma_export_${DateTime.now().millisecondsSinceEpoch}.xlsx',
          );

    final file = File(targetPath);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> syncDatabaseToSpreadsheet() async {
    if (await hasConnectedSpreadsheet()) {
      await exportDatabaseToSpreadsheet();
    }
  }

  Map<String, int> _buildHeaderMap(List<Data?> row) {
    final map = <String, int>{};
    for (var index = 0; index < row.length; index++) {
      final raw = row[index]?.value;
      if (raw == null) continue;
      final key = _normalizeHeader(raw.toString());
      if (key.isEmpty) continue;
      map[key] = index;
    }
    return map;
  }

  String _normalizeHeader(String value) {
    return value.toLowerCase().trim().replaceAll(RegExp(r'[\s_]+'), ' ');
  }

  String? _stringAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final raw = _valueAt(row, index);
      if (raw == null) continue;
      final text = raw.toString().trim();
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  int? _intAt(List<Data?> row, Map<String, int> headerMap, List<String> keys) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  double? _doubleAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  dynamic _valueForKeys(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final value = _valueAt(row, index);
      if (value != null) return value;
    }
    return null;
  }

  dynamic _valueAt(List<Data?> row, int index) {
    if (index < 0 || index >= row.length) return null;
    return row[index]?.value;
  }
}
```

## Apotek-Firdan-Farma/lib/services/stok_service.dart

```dart
import '../database/database_helper.dart';
import '../models/stok.dart';

class StokService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Stok>> getHistory(int obatId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('stok', where: 'obat_id = ?', whereArgs: [obatId], orderBy: 'tanggal DESC');
    return rows.map((row) => Stok.fromMap(row)).toList();
  }

  Future<int> updateStok({required int obatId, required String jenis, required int jumlah, String? catatan}) async {
    final db = await _dbHelper.database;
    final obatRow = await db.query('obat', where: 'id = ?', whereArgs: [obatId], limit: 1);
    if (obatRow.isEmpty) throw Exception('Obat tidak ditemukan');

    final currentStock = (obatRow.first['stok_tersedia'] as int?) ?? 0;
    if (jenis == 'keluar' && currentStock < jumlah) {
      throw Exception('Stok tidak mencukupi');
    }

    final newStock = jenis == 'masuk' ? currentStock + jumlah : currentStock - jumlah;

    await db.update('obat', {'stok_tersedia': newStock}, where: 'id = ?', whereArgs: [obatId]);
    return await db.insert('stok', {
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}
```

## Apotek-Firdan-Farma/lib/services/supplier_service.dart

```dart
import '../database/database_helper.dart';
import '../models/supplier.dart';

class SupplierService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Supplier>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('supplier', orderBy: 'nama ASC');
    return rows.map((r) => Supplier.fromMap(r)).toList();
  }

  Future<int> insert(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.insert('supplier', supplier.toMap()..remove('id'));
  }

  Future<int> update(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.update(
      'supplier',
      supplier.toMap(),
      where: 'id = ?',
      whereArgs: [supplier.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'supplier_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Supplier masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('supplier', where: 'id = ?', whereArgs: [id]);
  }
}
```

## Apotek-Firdan-Farma/lib/services/transaksi_service.dart

```dart
import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> getTodayCount() async {
    final db = await _dbHelper.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final result = await db.rawQuery(
      "SELECT COUNT(*) as c FROM transaksi WHERE date(tanggal) = date(?)",
      [today],
    );
    return (result.first['c'] as num).toInt();
  }

  Future<List<Map<String, Object?>>> getDetail(int transaksiId) async {
    final db = await _dbHelper.database;
    return db.rawQuery('''
      SELECT dt.*, o.nama as nama_obat
      FROM detail_transaksi dt
      JOIN obat o ON dt.obat_id = o.id
      WHERE dt.transaksi_id = ?
    ''', [transaksiId]);
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;

    final transaksiId = await db.transaction<int>((txn) async {
      final id = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) {
          throw Exception('Obat dengan id ${item.obatId} tidak ditemukan');
        }
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          final namaObat = obatRows.first['nama'] as String? ?? 'obat';
          throw Exception('Stok $namaObat tidak mencukupi (tersisa $currentStock)');
        }

        await txn.insert(
          'detail_transaksi',
          item.toMap()
            ..remove('id')
            ..['transaksi_id'] = id,
        );
        await txn.update(
          'obat',
          {'stok_tersedia': currentStock - item.jumlah},
          where: 'id = ?',
          whereArgs: [item.obatId],
        );
      }

      return id;
    });

    return transaksiId;
  }
}
```

## Apotek-Firdan-Farma/lib/utils/app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const String xlsxPathStorageKey = 'xlsx_path';
  static const String connectSpreadsheetLabel = 'Sambungkan Spreadsheet';
  static const String syncSpreadsheetLabel = 'Sinkronkan Spreadsheet';
  static const String importSpreadsheetLabel = 'Impor Spreadsheet';
  static const String exportSpreadsheetLabel = 'Ekspor Spreadsheet';
  static const String connectedSpreadsheetMessage = 'Spreadsheet terhubung';
  static const String noSpreadsheetConnectedMessage = 'Belum ada spreadsheet terhubung';
  static const String spreadsheetSavedMessage = 'Spreadsheet berhasil disimpan';
  static const String spreadsheetImportedMessage = 'Data spreadsheet berhasil disinkronkan';
  static const String spreadsheetSyncFailedMessage = 'Sinkronisasi spreadsheet gagal';
  static const int pinLength = 6;
  static const int defaultStokMinimal = 5;
  static const String currencySymbol = 'Rp';
  static const String transactionPrefix = 'TRX';

  static const String dashboardTitle = 'Dashboard';
  static const String obatTitle = 'Data Obat';
  static const String stokTitle = 'Stok';
  static const String transaksiTitle = 'Input Transaksi';
  static const String pinSetupTitle = 'Set PIN';
  static const String pinVerifyTitle = 'PIN';
  static const String riwayatTitle = 'Riwayat Transaksi';
  static const String searchObatHint = 'Cari obat';
  static const String noObatData = 'Belum ada data obat';
  static const String noTransactionData = 'Belum ada transaksi';
  static const String pinStatusPrompt = 'Masukkan PIN';
  static const String pinWrongMessage = 'PIN salah';
  static const String pinLabel = 'PIN';
  static const String savePinButton = 'Simpan PIN';
  static const String verifyPinButton = 'Verifikasi PIN';
  static const String submitTransactionButton = 'Simpan Transaksi';
  static const String addToCartButton = 'Tambah';
  static const String closeButton = 'Tutup';
  static const String editButton = 'Edit';
  static const String cancelButton = 'Batal';
  static const String saveButton = 'Simpan';
}
```

## Apotek-Firdan-Farma/lib/utils/theme.dart

```dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1E7A4B);
  static const Color secondary = Color(0xFF2E7D32);
  static const Color accent = Color(0xFF0D47A1);
  static const Color danger = Color(0xFFC62828);
  static const Color warning = Color(0xFFF9A825);
  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textSecondary,
        elevation: 8,
      ),
      cardTheme: const CardThemeData(
        color: surface,
        elevation: 4,
        shadowColor: primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          elevation: 3,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.8)),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, color: textPrimary),
        titleMedium: TextStyle(fontWeight: FontWeight.w600, color: textPrimary),
        bodyMedium: TextStyle(color: textPrimary),
        bodySmall: TextStyle(color: textSecondary),
      ),
    );
  }
}

class AppSpacing {
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}
```

## Apotek-Firdan-Farma/lib/widgets/pin_gate.dart

```dart
import 'package:flutter/material.dart';
import '../services/pin_service.dart';
import '../utils/theme.dart';

class PinGate extends StatefulWidget {
  final Widget child;
  const PinGate({super.key, required this.child});

  @override
  State<PinGate> createState() => _PinGateState();
}

class _PinGateState extends State<PinGate> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  bool _unlocked = false;
  String? _error;

  Future<void> _verify() async {
    final valid = await _pinService.verifyPin(_controller.text);
    if (!mounted) return;
    if (valid) {
      setState(() => _unlocked = true);
    } else {
      setState(() => _error = 'PIN salah');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked) return widget.child;

    return Scaffold(
      appBar: AppBar(title: const Text('Verifikasi PIN')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: AppSpacing.md),
            const Text('Halaman ini khusus owner, masukkan PIN'),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(labelText: 'PIN', errorText: _error),
              onSubmitted: (_) => _verify(),
            ),
            ElevatedButton(onPressed: _verify, child: const Text('Buka')),
          ],
        ),
      ),
    );
  }
}
```

## Apotek-Firdan-Farma/pubspec.lock

```text
# Generated by pub
# See https://dart.dev/tools/pub/glossary#lockfile
packages:
  archive:
    dependency: transitive
    description:
      name: archive
      sha256: cb6a278ef2dbb298455e1a713bda08524a175630ec643a242c399c932a0a1f7d
      url: "https://pub.dev"
    source: hosted
    version: "3.6.1"
  args:
    dependency: transitive
    description:
      name: args
      sha256: d0481093c50b1da8910eb0bb301626d4d8eb7284aa739614d2b394ee09e3ea04
      url: "https://pub.dev"
    source: hosted
    version: "2.7.0"
  async:
    dependency: transitive
    description:
      name: async
      sha256: e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37
      url: "https://pub.dev"
    source: hosted
    version: "2.13.1"
  boolean_selector:
    dependency: transitive
    description:
      name: boolean_selector
      sha256: "8aab1771e1243a5063b8b0ff68042d67334e3feab9e95b9490f9a6ebf73b42ea"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.2"
  characters:
    dependency: transitive
    description:
      name: characters
      sha256: faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b
      url: "https://pub.dev"
    source: hosted
    version: "1.4.1"
  clock:
    dependency: transitive
    description:
      name: clock
      sha256: fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b
      url: "https://pub.dev"
    source: hosted
    version: "1.1.2"
  code_assets:
    dependency: transitive
    description:
      name: code_assets
      sha256: bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8
      url: "https://pub.dev"
    source: hosted
    version: "1.2.1"
  collection:
    dependency: transitive
    description:
      name: collection
      sha256: "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76"
      url: "https://pub.dev"
    source: hosted
    version: "1.19.1"
  cross_file:
    dependency: transitive
    description:
      name: cross_file
      sha256: "92c9c43c383bfa1c32079d3bc492d55d6d4318044b7b47edaff8971cbb555c51"
      url: "https://pub.dev"
    source: hosted
    version: "0.3.5+4"
  crypto:
    dependency: transitive
    description:
      name: crypto
      sha256: c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf
      url: "https://pub.dev"
    source: hosted
    version: "3.0.7"
  cupertino_icons:
    dependency: "direct main"
    description:
      name: cupertino_icons
      sha256: "41e005c33bd814be4d3096aff55b1908d419fde52ca656c8c47719ec745873cd"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.9"
  equatable:
    dependency: transitive
    description:
      name: equatable
      sha256: "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.0"
  excel:
    dependency: "direct main"
    description:
      name: excel
      sha256: f6a76fff6ac14f48fd44a6528e72705965e02cbc593e00427ab1d9a9f5d3bffa
      url: "https://pub.dev"
    source: hosted
    version: "2.1.0"
  fake_async:
    dependency: transitive
    description:
      name: fake_async
      sha256: "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44"
      url: "https://pub.dev"
    source: hosted
    version: "1.3.3"
  ffi:
    dependency: transitive
    description:
      name: ffi
      sha256: "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  file:
    dependency: transitive
    description:
      name: file
      sha256: a3b4f84adafef897088c160faf7dfffb7696046cb13ae90b508c2cbc95d3b8d4
      url: "https://pub.dev"
    source: hosted
    version: "7.0.1"
  file_selector:
    dependency: "direct main"
    description:
      name: file_selector
      sha256: bd15e43e9268db636b53eeaca9f56324d1622af30e5c34d6e267649758c84d9a
      url: "https://pub.dev"
    source: hosted
    version: "1.1.0"
  file_selector_android:
    dependency: transitive
    description:
      name: file_selector_android
      sha256: "89243030ea4b3463fb402b44d5eeacc4ccb1c46a88870cb2a5080d693200c1ed"
      url: "https://pub.dev"
    source: hosted
    version: "0.5.2+6"
  file_selector_ios:
    dependency: transitive
    description:
      name: file_selector_ios
      sha256: e2ecf2885c121691ce13b60db3508f53c01f869fb6e8dc5c1cfa771e4c46aeca
      url: "https://pub.dev"
    source: hosted
    version: "0.5.3+5"
  file_selector_linux:
    dependency: transitive
    description:
      name: file_selector_linux
      sha256: "2567f398e06ac72dcf2e98a0c95df2a9edd03c2c2e0cacd4780f20cdf56263a0"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.4"
  file_selector_macos:
    dependency: transitive
    description:
      name: file_selector_macos
      sha256: "5e0bbe9c312416f1787a68259ea1505b52f258c587f12920422671807c4d618a"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.5"
  file_selector_platform_interface:
    dependency: transitive
    description:
      name: file_selector_platform_interface
      sha256: "35e0bd61ebcdb91a3505813b055b09b79dfdc7d0aee9c09a7ba59ae4bb13dc85"
      url: "https://pub.dev"
    source: hosted
    version: "2.7.0"
  file_selector_web:
    dependency: transitive
    description:
      name: file_selector_web
      sha256: "73181fbc5257776d8ecaa6a94ab3c8e920ad143b9132a6d984a9271dfc6928d3"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.5"
  file_selector_windows:
    dependency: transitive
    description:
      name: file_selector_windows
      sha256: "62197474ae75893a62df75939c777763d39c2bc5f73ce5b88497208bc269abfd"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.3+5"
  fixnum:
    dependency: transitive
    description:
      name: fixnum
      sha256: b6dc7065e46c974bc7c5f143080a6764ec7a4be6da1285ececdc37be96de53be
      url: "https://pub.dev"
    source: hosted
    version: "1.1.1"
  flutter:
    dependency: "direct main"
    description: flutter
    source: sdk
    version: "0.0.0"
  flutter_lints:
    dependency: "direct dev"
    description:
      name: flutter_lints
      sha256: "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1"
      url: "https://pub.dev"
    source: hosted
    version: "6.0.0"
  flutter_secure_storage:
    dependency: "direct main"
    description:
      name: flutter_secure_storage
      sha256: "7686b1d6a29985dcbb808c59518226e603e3bfa7c0ddfd1a0d00e4cda77c868e"
      url: "https://pub.dev"
    source: hosted
    version: "10.3.1"
  flutter_secure_storage_darwin:
    dependency: transitive
    description:
      name: flutter_secure_storage_darwin
      sha256: "82329fa5cdf343773b1b6897dea959105a29f092454259edff92f9f6637e8149"
      url: "https://pub.dev"
    source: hosted
    version: "0.3.2"
  flutter_secure_storage_linux:
    dependency: transitive
    description:
      name: flutter_secure_storage_linux
      sha256: a5f35ddab43cf5c8215d2feb4ce1957851f28c5c37e6f04335066a0602087bf5
      url: "https://pub.dev"
    source: hosted
    version: "3.0.1"
  flutter_secure_storage_platform_interface:
    dependency: transitive
    description:
      name: flutter_secure_storage_platform_interface
      sha256: "06686df417f34fe9f963ed217b7fdce250e2f637ddd6c374d7eb054549770633"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.2"
  flutter_secure_storage_web:
    dependency: transitive
    description:
      name: flutter_secure_storage_web
      sha256: "073a62b3aeb866ab4ce795f960413948e51e5a42a9b0c8333b6daf5bb3208a1c"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.1"
  flutter_secure_storage_windows:
    dependency: transitive
    description:
      name: flutter_secure_storage_windows
      sha256: "3b7c8e068875dfd46719ff57c90d8c459c87f2302ed6b00ff006b3c9fcad1613"
      url: "https://pub.dev"
    source: hosted
    version: "4.1.0"
  flutter_test:
    dependency: "direct dev"
    description: flutter
    source: sdk
    version: "0.0.0"
  flutter_web_plugins:
    dependency: transitive
    description: flutter
    source: sdk
    version: "0.0.0"
  hooks:
    dependency: transitive
    description:
      name: hooks
      sha256: "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.2"
  http:
    dependency: transitive
    description:
      name: http
      sha256: "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412"
      url: "https://pub.dev"
    source: hosted
    version: "1.6.0"
  http_parser:
    dependency: transitive
    description:
      name: http_parser
      sha256: "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571"
      url: "https://pub.dev"
    source: hosted
    version: "4.1.2"
  intl:
    dependency: "direct main"
    description:
      name: intl
      sha256: "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867"
      url: "https://pub.dev"
    source: hosted
    version: "0.20.3"
  jni:
    dependency: transitive
    description:
      name: jni
      sha256: "5bc9a9daac5ccfbd6a758377600b9f7fdce13d93f26e8012a8941014a5d978d1"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.2"
  jni_flutter:
    dependency: transitive
    description:
      name: jni_flutter
      sha256: "7b717011ea40d04fd47c2731d3d1d36eb99eba3435c2753d62489e8c3c9991d5"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.2"
  jni_util:
    dependency: transitive
    description:
      name: jni_util
      sha256: "1ba86da04a5f2bf18fde2edb235587e70c5b0fc5bd4ba955f46b00942c3fc35f"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.0"
  leak_tracker:
    dependency: transitive
    description:
      name: leak_tracker
      sha256: "33e2e26bdd85a0112ec15400c8cbffea70d0f9c3407491f672a2fad47915e2de"
      url: "https://pub.dev"
    source: hosted
    version: "11.0.2"
  leak_tracker_flutter_testing:
    dependency: transitive
    description:
      name: leak_tracker_flutter_testing
      sha256: "1dbc140bb5a23c75ea9c4811222756104fbcd1a27173f0c34ca01e16bea473c1"
      url: "https://pub.dev"
    source: hosted
    version: "3.0.10"
  leak_tracker_testing:
    dependency: transitive
    description:
      name: leak_tracker_testing
      sha256: "8d5a2d49f4a66b49744b23b018848400d23e54caf9463f4eb20df3eb8acb2eb1"
      url: "https://pub.dev"
    source: hosted
    version: "3.0.2"
  lints:
    dependency: transitive
    description:
      name: lints
      sha256: "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.0"
  logging:
    dependency: transitive
    description:
      name: logging
      sha256: c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61
      url: "https://pub.dev"
    source: hosted
    version: "1.3.0"
  matcher:
    dependency: transitive
    description:
      name: matcher
      sha256: dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861
      url: "https://pub.dev"
    source: hosted
    version: "0.12.19"
  material_color_utilities:
    dependency: transitive
    description:
      name: material_color_utilities
      sha256: "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b"
      url: "https://pub.dev"
    source: hosted
    version: "0.13.0"
  meta:
    dependency: transitive
    description:
      name: meta
      sha256: "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394"
      url: "https://pub.dev"
    source: hosted
    version: "1.17.0"
  mime:
    dependency: transitive
    description:
      name: mime
      sha256: "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.0"
  nested:
    dependency: transitive
    description:
      name: nested
      sha256: "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.0"
  objective_c:
    dependency: transitive
    description:
      name: objective_c
      sha256: b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e
      url: "https://pub.dev"
    source: hosted
    version: "9.5.0"
  package_config:
    dependency: transitive
    description:
      name: package_config
      sha256: ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d
      url: "https://pub.dev"
    source: hosted
    version: "3.0.0"
  path:
    dependency: "direct main"
    description:
      name: path
      sha256: "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5"
      url: "https://pub.dev"
    source: hosted
    version: "1.9.1"
  path_provider:
    dependency: "direct main"
    description:
      name: path_provider
      sha256: a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825
      url: "https://pub.dev"
    source: hosted
    version: "2.1.6"
  path_provider_android:
    dependency: transitive
    description:
      name: path_provider_android
      sha256: "69cbd515a62b94d32a7944f086b2f82b4ac40a1d45bebfc00813a430ab2dabcd"
      url: "https://pub.dev"
    source: hosted
    version: "2.3.1"
  path_provider_foundation:
    dependency: transitive
    description:
      name: path_provider_foundation
      sha256: "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699"
      url: "https://pub.dev"
    source: hosted
    version: "2.6.0"
  path_provider_linux:
    dependency: transitive
    description:
      name: path_provider_linux
      sha256: "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.2"
  path_provider_platform_interface:
    dependency: transitive
    description:
      name: path_provider_platform_interface
      sha256: "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.3"
  path_provider_windows:
    dependency: transitive
    description:
      name: path_provider_windows
      sha256: bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7
      url: "https://pub.dev"
    source: hosted
    version: "2.3.0"
  petitparser:
    dependency: transitive
    description:
      name: petitparser
      sha256: "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675"
      url: "https://pub.dev"
    source: hosted
    version: "7.0.2"
  platform:
    dependency: transitive
    description:
      name: platform
      sha256: "5d6b1b0036a5f331ebc77c850ebc8506cbc1e9416c27e59b439f917a902a4984"
      url: "https://pub.dev"
    source: hosted
    version: "3.1.6"
  plugin_platform_interface:
    dependency: transitive
    description:
      name: plugin_platform_interface
      sha256: "4820fbfdb9478b1ebae27888254d445073732dae3d6ea81f0b7e06d5dedc3f02"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.8"
  provider:
    dependency: "direct main"
    description:
      name: provider
      sha256: "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.5+1"
  pub_semver:
    dependency: transitive
    description:
      name: pub_semver
      sha256: "5bfcf68ca79ef689f8990d1160781b4bad40a3bd5e5218ad4076ddb7f4081585"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  record_use:
    dependency: transitive
    description:
      name: record_use
      sha256: "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed"
      url: "https://pub.dev"
    source: hosted
    version: "0.6.0"
  share_plus:
    dependency: "direct main"
    description:
      name: share_plus
      sha256: "223873d106614442ea6f20db5a038685cc5b32a2fba81cdecaefbbae0523f7fa"
      url: "https://pub.dev"
    source: hosted
    version: "12.0.2"
  share_plus_platform_interface:
    dependency: transitive
    description:
      name: share_plus_platform_interface
      sha256: "88023e53a13429bd65d8e85e11a9b484f49d4c190abbd96c7932b74d6927cc9a"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.0"
  sky_engine:
    dependency: transitive
    description: flutter
    source: sdk
    version: "0.0.0"
  source_span:
    dependency: transitive
    description:
      name: source_span
      sha256: "56a02f1f4cd1a2d96303c0144c93bd6d909eea6bee6bf5a0e0b685edbd4c47ab"
      url: "https://pub.dev"
    source: hosted
    version: "1.10.2"
  sqflite:
    dependency: "direct main"
    description:
      name: sqflite
      sha256: "564cfed0746fe53140c23b70b308e045c3b31f17778f2f326ccb7d804ea0250a"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2+1"
  sqflite_android:
    dependency: transitive
    description:
      name: sqflite_android
      sha256: "881e28efdcc9950fd8e9bb42713dcf1103e62a2e7168f23c9338d82db13dec40"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2+3"
  sqflite_common:
    dependency: transitive
    description:
      name: sqflite_common
      sha256: "1581ffbf7a0e333b380d6a30737d78516b826cb35beb7fb0bf8a3ea0c678b465"
      url: "https://pub.dev"
    source: hosted
    version: "2.5.8"
  sqflite_darwin:
    dependency: transitive
    description:
      name: sqflite_darwin
      sha256: "279832e5cde3fe99e8571879498c9211f3ca6391b0d818df4e17d9fff5c6ccb3"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2"
  sqflite_platform_interface:
    dependency: transitive
    description:
      name: sqflite_platform_interface
      sha256: "8dd4515c7bdcae0a785b0062859336de775e8c65db81ae33dd5445f35be61920"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.0"
  stack_trace:
    dependency: transitive
    description:
      name: stack_trace
      sha256: "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1"
      url: "https://pub.dev"
    source: hosted
    version: "1.12.1"
  stream_channel:
    dependency: transitive
    description:
      name: stream_channel
      sha256: "969e04c80b8bcdf826f8f16579c7b14d780458bd97f56d107d3950fdbeef059d"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.4"
  string_scanner:
    dependency: transitive
    description:
      name: string_scanner
      sha256: "921cd31725b72fe181906c6a94d987c78e3b98c2e205b397ea399d4054872b43"
      url: "https://pub.dev"
    source: hosted
    version: "1.4.1"
  synchronized:
    dependency: transitive
    description:
      name: synchronized
      sha256: "63896c27e81b28f8cb4e69ead0d3e8f03f1d1e5fc531a3e579cabed6a2c7c9e5"
      url: "https://pub.dev"
    source: hosted
    version: "3.4.0+1"
  term_glyph:
    dependency: transitive
    description:
      name: term_glyph
      sha256: "7f554798625ea768a7518313e58f83891c7f5024f88e46e7182a4558850a4b8e"
      url: "https://pub.dev"
    source: hosted
    version: "1.2.2"
  test_api:
    dependency: transitive
    description:
      name: test_api
      sha256: "8161c84903fd860b26bfdefb7963b3f0b68fee7adea0f59ef805ecca346f0c7a"
      url: "https://pub.dev"
    source: hosted
    version: "0.7.10"
  typed_data:
    dependency: transitive
    description:
      name: typed_data
      sha256: f9049c039ebfeb4cf7a7104a675823cd72dba8297f264b6637062516699fa006
      url: "https://pub.dev"
    source: hosted
    version: "1.4.0"
  url_launcher_linux:
    dependency: transitive
    description:
      name: url_launcher_linux
      sha256: d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a
      url: "https://pub.dev"
    source: hosted
    version: "3.2.2"
  url_launcher_platform_interface:
    dependency: transitive
    description:
      name: url_launcher_platform_interface
      sha256: "552f8a1e663569be95a8190206a38187b531910283c3e982193e4f2733f01029"
      url: "https://pub.dev"
    source: hosted
    version: "2.3.2"
  url_launcher_web:
    dependency: transitive
    description:
      name: url_launcher_web
      sha256: "85c81589622fbc87c1c683aaea164d3604a7777495a79d91e39ffcdec39ddb34"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.3"
  url_launcher_windows:
    dependency: transitive
    description:
      name: url_launcher_windows
      sha256: "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f"
      url: "https://pub.dev"
    source: hosted
    version: "3.1.5"
  uuid:
    dependency: transitive
    description:
      name: uuid
      sha256: "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd"
      url: "https://pub.dev"
    source: hosted
    version: "4.6.0"
  vector_math:
    dependency: transitive
    description:
      name: vector_math
      sha256: d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  vm_service:
    dependency: transitive
    description:
      name: vm_service
      sha256: "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360"
      url: "https://pub.dev"
    source: hosted
    version: "15.2.0"
  web:
    dependency: transitive
    description:
      name: web
      sha256: "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a"
      url: "https://pub.dev"
    source: hosted
    version: "1.1.1"
  win32:
    dependency: transitive
    description:
      name: win32
      sha256: d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e
      url: "https://pub.dev"
    source: hosted
    version: "5.15.0"
  xdg_directories:
    dependency: transitive
    description:
      name: xdg_directories
      sha256: "7a3f37b05d989967cdddcbb571f1ea834867ae2faa29725fd085180e0883aa15"
      url: "https://pub.dev"
    source: hosted
    version: "1.1.0"
  xml:
    dependency: transitive
    description:
      name: xml
      sha256: "971043b3a0d3da28727e40ed3e0b5d18b742fa5a68665cca88e74b7876d5e025"
      url: "https://pub.dev"
    source: hosted
    version: "6.6.1"
  yaml:
    dependency: transitive
    description:
      name: yaml
      sha256: b9da305ac7c39faa3f030eccd175340f968459dae4af175130b3fc47e40d76ce
      url: "https://pub.dev"
    source: hosted
    version: "3.1.3"
sdks:
  dart: ">=3.11.1 <4.0.0"
  flutter: ">=3.38.4"
```

## Apotek-Firdan-Farma/pubspec.yaml

```yaml
name: firdan_farma
description: "A new Flutter project."
# The following line prevents the package from being accidentally published to
# pub.dev using `flutter pub publish`. This is preferred for private packages.
publish_to: "none" # Remove this line if you wish to publish to pub.dev

# The following defines the version and build number for your application.
# A version number is three numbers separated by dots, like 1.2.43
# followed by an optional build number separated by a +.
# Both the version and the builder number may be overridden in flutter
# build by specifying --build-name and --build-number, respectively.
# In Android, build-name is used as versionName while build-number used as versionCode.
# Read more about Android versioning at https://developer.android.com/studio/publish/versioning
# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
# Read more about iOS versioning at
# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
# In Windows, build-name is used as the major, minor, and patch parts
# of the product and file versions while build-number is used as the build suffix.
version: 1.0.0+1

environment:
  sdk: ^3.11.1

# Dependencies specify other packages that your package needs in order to work.
# To automatically upgrade your package dependencies to the latest versions
# consider running `flutter pub upgrade --major-versions`. Alternatively,
# dependencies can be manually updated by changing the version numbers below to
# the latest version available on pub.dev. To see which dependencies have newer
# versions available, run `flutter pub outdated`.
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2+1
  path_provider: 2.1.6
  flutter_secure_storage: ^10.3.1
  provider: ^6.1.5+1
  share_plus: ^12.0.2
  intl: ^0.20.3
  path: ^1.9.1
  excel: ^2.1.0
  file_selector: ^1.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  # The "flutter_lints" package below contains a set of recommended lints to
  # encourage good coding practices. The lint set provided by the package is
  # activated in the `analysis_options.yaml` file located at the root of your
  # package. See that file for information about deactivating specific lint
  # rules and activating additional ones.
  flutter_lints: ^6.0.0

# For information on the generic Dart part of this file, see the
# following page: https://dart.dev/tools/pub/pubspec

# The following section is specific to Flutter packages.
flutter:
  # The following line ensures that the Material Icons font is
  # included with your application, so that you can use the icons in
  # the material Icons class.
  uses-material-design: true

  # To add assets to your application, add an assets section, like this:
  # assets:
  #   - images/a_dot_burr.jpeg
  #   - images/a_dot_ham.jpeg

  # An image asset can refer to one or more resolution-specific "variants", see
  # https://flutter.dev/to/resolution-aware-images

  # For details regarding adding assets from package dependencies, see
  # https://flutter.dev/to/asset-from-package

  # To add custom fonts to your application, add a fonts section here,
  # in this "flutter" section. Each entry in this list should have a
  # "family" key with the font family name, and a "fonts" key with a
  # list giving the asset and other descriptors for the font. For
  # example:
  # fonts:
  #   - family: Schyler
  #     fonts:
  #       - asset: fonts/Schyler-Regular.ttf
  #       - asset: fonts/Schyler-Italic.ttf
  #         style: italic
  #   - family: Trajan Pro
  #     fonts:
  #       - asset: fonts/TrajanPro.ttf
  #       - asset: fonts/TrajanPro_Bold.ttf
  #         weight: 700
  #
  # For details regarding fonts from package dependencies,
  # see https://flutter.dev/to/font-from-package
```

## Apotek-Firdan-Farma/README.md

```markdown
# Project Overview & Context

Proyek ini adalah aplikasi Flutter berbasis mobile untuk manajemen apotek sederhana dengan fitur utama:

- dashboard ringkasan data obat dan transaksi,
- manajemen data obat,
- pencatatan stok masuk/keluar,
- pencatatan transaksi penjualan,
- pengaturan PIN untuk akses aplikasi,
- backup database.

Tujuan perubahan yang dilakukan adalah memperbaiki struktur kode, mengurangi hardcode, menstandardisasi konstanta aplikasi, memperbaiki dependency yang memblokir build, serta memastikan aplikasi dapat berjalan dan diuji dengan baik.

---

# Modified Files & Full Source Code

## 1. lib/main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'providers/obat_provider.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/obat/obat_list_screen.dart';
import 'screens/pin/pin_screen.dart';
import 'screens/stok/stok_screen.dart';
import 'screens/transaksi/transaksi_screen.dart';
import 'utils/app_constants.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FirdanFarmaApp());
}

class FirdanFarmaApp extends StatelessWidget {
  const FirdanFarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ObatProvider())],
      child: MaterialApp(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme(),
        home: const AppShell(),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final _storage = const FlutterSecureStorage();

  final List<Widget> _pages = const [
    DashboardScreen(),
    ObatListScreen(),
    StokScreen(),
    TransaksiScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final pin = await _storage.read(key: AppConstants.appPinStorageKey);
    if (!mounted) return;
    if (pin == null || pin.isEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const PinScreen(requireSetup: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Obat'),
          NavigationDestination(icon: Icon(Icons.inventory), label: 'Stok'),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }
}
```

## 2. lib/database/database_helper.dart

```dart
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/app_constants.dart';

class DatabaseHelper {
  static const dbFileName = AppConstants.databaseFileName;

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<String> getDbPath() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return p.join(documentsDirectory.path, dbFileName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDbPath();

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  /// Menutup koneksi database aktif dan mereset cache.
  /// Wajib dipanggil sebelum menimpa file .db (misalnya saat restore backup).
  Future<void> closeAndReset() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
    _database = null;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori_obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kontak TEXT,
        alamat TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kode_obat TEXT NOT NULL UNIQUE,
        kategori_id INTEGER NOT NULL,
        supplier_id INTEGER,
        harga_beli REAL NOT NULL,
        harga_jual REAL NOT NULL,
        stok_minimal INTEGER NOT NULL DEFAULT 5,
        stok_tersedia INTEGER NOT NULL DEFAULT 0,
        deskripsi TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (kategori_id) REFERENCES kategori_obat(id),
        FOREIGN KEY (supplier_id) REFERENCES supplier(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE stok (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        obat_id INTEGER NOT NULL,
        jenis TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        catatan TEXT,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_transaksi TEXT NOT NULL UNIQUE,
        total REAL NOT NULL,
        bayar REAL NOT NULL,
        kembali REAL NOT NULL,
        tanggal TEXT NOT NULL,
        jumlah_item INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE detail_transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaksi_id INTEGER NOT NULL,
        obat_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        harga_satuan REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (transaksi_id) REFERENCES transaksi(id),
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('CREATE INDEX idx_obat_kategori ON obat(kategori_id)');
    await db.execute('CREATE INDEX idx_stok_obat ON stok(obat_id)');
    await db.execute('CREATE INDEX idx_detail_transaksi ON detail_transaksi(transaksi_id)');

    await seedInitialData(db);
  }

  Future<void> seedInitialData(Database db) async {
    await db.insert('kategori_obat', {
      'nama': 'Analgesik',
      'deskripsi': 'Obat pereda nyeri',
    });
    await db.insert('kategori_obat', {
      'nama': 'Antibiotik',
      'deskripsi': 'Obat untuk infeksi',
    });
    await db.insert('kategori_obat', {
      'nama': 'Vitamin',
      'deskripsi': 'Obat penunjang kesehatan',
    });

    await db.insert('supplier', {
      'nama': 'PT Sehat Jaya',
      'kontak': '08123456789',
      'alamat': 'Bandung',
    });
    await db.insert('supplier', {
      'nama': 'CV Farma Mandiri',
      'kontak': '08234567890',
      'alamat': 'Jakarta',
    });

    await db.insert('obat', {
      'nama': 'Paracetamol',
      'kode_obat': 'PAR001',
      'kategori_id': 1,
      'supplier_id': 1,
      'harga_beli': 2500,
      'harga_jual': 5000,
      'stok_minimal': 5,
      'stok_tersedia': 20,
      'deskripsi': 'Obat penurun demam',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Amoxicillin',
      'kode_obat': 'AMX002',
      'kategori_id': 2,
      'supplier_id': 2,
      'harga_beli': 8000,
      'harga_jual': 12000,
      'stok_minimal': 5,
      'stok_tersedia': 10,
      'deskripsi': 'Antibiotik kapsul',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Vitamin C',
      'kode_obat': 'VIT003',
      'kategori_id': 3,
      'supplier_id': 1,
      'harga_beli': 4000,
      'harga_jual': 7000,
      'stok_minimal': 5,
      'stok_tersedia': 15,
      'deskripsi': 'Vitamin untuk imun',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 1,
      'jenis': 'masuk',
      'jumlah': 20,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 2,
      'jenis': 'masuk',
      'jumlah': 10,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}
```

## 3. lib/utils/app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const int pinLength = 6;
  static const int defaultStokMinimal = 5;
  static const String currencySymbol = 'Rp';
  static const String transactionPrefix = 'TRX';

  static const String dashboardTitle = 'Dashboard';
  static const String obatTitle = 'Data Obat';
  static const String stokTitle = 'Stok';
  static const String transaksiTitle = 'Input Transaksi';
  static const String pinSetupTitle = 'Set PIN';
  static const String pinVerifyTitle = 'PIN';
  static const String riwayatTitle = 'Riwayat Transaksi';
  static const String searchObatHint = 'Cari obat';
  static const String noObatData = 'Belum ada data obat';
  static const String noTransactionData = 'Belum ada transaksi';
  static const String pinStatusPrompt = 'Masukkan PIN';
  static const String pinWrongMessage = 'PIN salah';
  static const String pinLabel = 'PIN';
  static const String savePinButton = 'Simpan PIN';
  static const String verifyPinButton = 'Verifikasi PIN';
  static const String submitTransactionButton = 'Simpan Transaksi';
  static const String addToCartButton = 'Tambah';
  static const String closeButton = 'Tutup';
  static const String editButton = 'Edit';
  static const String cancelButton = 'Batal';
  static const String saveButton = 'Simpan';
}
```

## 4. lib/models/obat.dart

```dart
import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}
```

## 5. lib/providers/obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await load();
  }
}
```

## 6. lib/services/obat_service.dart

```dart
import '../database/database_helper.dart';
import '../models/obat.dart';

class ObatService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Obat>> getAll({String? keyword, int? kategoriId}) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE (? IS NULL OR o.nama LIKE ?)
        AND (? IS NULL OR o.kategori_id = ?)
      ORDER BY o.nama ASC
    ''',
      [keyword, keyword != null ? '%$keyword%' : null, kategoriId, kategoriId],
    );

    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<Obat?> getById(int id) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.id = ?
    ''',
      [id],
    );

    if (rows.isEmpty) return null;
    return Obat.fromMap(rows.first);
  }

  Future<int> getTotalCount() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as c FROM obat');
    return (result.first['c'] as num).toInt();
  }

  Future<List<Obat>> getLowStock() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.stok_tersedia <= o.stok_minimal
      ORDER BY o.stok_tersedia ASC
    ''');
    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<int> insert(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.insert('obat', obat.toMap()..remove('id'));
  }

  Future<int> update(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.update(
      'obat',
      obat.toMap(),
      where: 'id = ?',
      whereArgs: [obat.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

## 7. lib/services/transaksi_service.dart

```dart
import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> getTodayCount() async {
    final db = await _dbHelper.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final result = await db.rawQuery(
      "SELECT COUNT(*) as c FROM transaksi WHERE date(tanggal) = date(?)",
      [today],
    );
    return (result.first['c'] as num).toInt();
  }

  Future<List<Map<String, Object?>>> getDetail(int transaksiId) async {
    final db = await _dbHelper.database;
    return db.rawQuery('''
      SELECT dt.*, o.nama as nama_obat
      FROM detail_transaksi dt
      JOIN obat o ON dt.obat_id = o.id
      WHERE dt.transaksi_id = ?
    ''', [transaksiId]);
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;

    final transaksiId = await db.transaction<int>((txn) async {
      final id = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) {
          throw Exception('Obat dengan id ${item.obatId} tidak ditemukan');
        }
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          final namaObat = obatRows.first['nama'] as String? ?? 'obat';
          throw Exception('Stok $namaObat tidak mencukupi (tersisa $currentStock)');
        }

        await txn.insert(
          'detail_transaksi',
          item.toMap()
            ..remove('id')
            ..['transaksi_id'] = id,
        );
        await txn.update(
          'obat',
          {'stok_tersedia': currentStock - item.jumlah},
          where: 'id = ?',
          whereArgs: [item.obatId],
        );
      }

      return id;
    });

    return transaksiId;
  }
}
```

## 8. lib/services/backup_service.dart

```dart
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../database/database_helper.dart';
import '../utils/app_constants.dart';

class BackupService {
  Future<String> exportDatabase() async {
    final dbHelper = DatabaseHelper.instance;
    final dbPath = await dbHelper.getDbPath();
    final source = File(dbPath);
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final fileName =
        '${AppConstants.backupFilePrefix}_${DateTime.now().millisecondsSinceEpoch}.db';
    final target = File(p.join(exportDir.path, fileName));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: AppConstants.backupShareText),
    );
  }

  Future<bool> importDatabase(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) return false;

    final dbHelper = DatabaseHelper.instance;
    await dbHelper.closeAndReset();

    final dbPath = await dbHelper.getDbPath();
    final target = File(dbPath);
    await target.writeAsBytes(await source.readAsBytes());

    await dbHelper.database;
    return true;
  }
}
```

## 9. lib/services/pin_service.dart

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}
```

## 10. lib/screens/dashboard/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final totalObat = await _obatService.getTotalCount();
    final transaksiHariIni = await _transaksiService.getTodayCount();
    final lowStock = await _obatService.getLowStock();
    if (!mounted) return;
    setState(() {
      _totalObat = totalObat;
      _transaksiHariIni = transaksiHariIni;
      _stokMenipis = lowStock.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.dashboardTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  const Text(
                    'Ringkasan Apotek',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: 'Total Obat',
                          value: '$_totalObat',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: 'Transaksi Hari Ini',
                          value: '$_transaksiHariIni',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Stok Menipis',
                    value: '$_stokMenipis obat',
                    highlight: _stokMenipis > 0,
                  ),
                ],
              ),
            ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? AppTheme.warning.withValues(alpha: 0.15) : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 11. lib/screens/obat/obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _kategoriService = KategoriService();
  List<KategoriObat> _kategoriList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      context.read<ObatProvider>().load();
      final kategori = await _kategoriService.getAll();
      if (mounted) setState(() => _kategoriList = kategori);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.obatTitle)),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: AppConstants.searchObatHint,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value.isEmpty ? null : value);
                  },
                ),
              ),
              if (provider.items.isEmpty)
                const Expanded(
                  child: Center(child: Text(AppConstants.noObatData)),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: provider.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return Card(
                        child: ListTile(
                          title: Text(obat.nama),
                          subtitle: Text(
                            '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                          ),
                          trailing: Text(
                            'Rp ${obat.hargaJual.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: lowStock ? AppTheme.danger : null,
                            ),
                          ),
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(obat.nama),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${obat.kodeObat}'),
            Text('Kategori: ${obat.kategoriNama ?? '-'}'),
            Text('Harga Beli: Rp ${obat.hargaBeli.toStringAsFixed(0)}'),
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia} (ubah lewat menu Stok)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppConstants.closeButton),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text(AppConstants.editButton),
          ),
        ],
      ),
    );
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaBeliController = TextEditingController(
      text: obat?.hargaBeli.toString() ?? '',
    );
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokMinimalController = TextEditingController(
      text: (obat?.stokMinimal ?? 5).toString(),
    );
    int? kategoriId =
        obat?.kategoriId ??
        (_kategoriList.isNotEmpty ? _kategoriList.first.id : null);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(obat == null ? 'Tambah Obat' : 'Edit Obat'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama obat'),
                ),
                TextField(
                  controller: kodeController,
                  decoration: const InputDecoration(labelText: 'Kode obat'),
                ),
                DropdownButtonFormField<int>(
                  initialValue: kategoriId,
                  items: _kategoriList
                      .map(
                        (k) =>
                            DropdownMenuItem(value: k.id, child: Text(k.nama)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => kategoriId = value),
                  decoration: const InputDecoration(labelText: 'Kategori'),
                ),
                TextField(
                  controller: hargaBeliController,
                  decoration: const InputDecoration(labelText: 'Harga beli'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: hargaJualController,
                  decoration: const InputDecoration(labelText: 'Harga jual'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: stokMinimalController,
                  decoration: const InputDecoration(
                    labelText: 'Stok minimal (ambang batas warning)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                if (obat == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(AppConstants.cancelButton),
            ),
            ElevatedButton(
              onPressed: () async {
                if (namaController.text.trim().isEmpty ||
                    kodeController.text.trim().isEmpty ||
                    kategoriId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama, kode, dan kategori wajib diisi'),
                    ),
                  );
                  return;
                }
                final provider = context.read<ObatProvider>();
                final data = Obat(
                  id: obat?.id,
                  nama: namaController.text.trim(),
                  kodeObat: kodeController.text.trim(),
                  kategoriId: kategoriId!,
                  supplierId: obat?.supplierId,
                  hargaBeli: double.tryParse(hargaBeliController.text) ?? 0,
                  hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                  stokMinimal: int.tryParse(stokMinimalController.text) ?? 5,
                  stokTersedia: obat?.stokTersedia ?? 0,
                  createdAt:
                      obat?.createdAt ?? DateTime.now().toIso8601String(),
                );
                try {
                  if (obat == null) {
                    await provider.create(data);
                  } else {
                    await provider.update(data);
                  }
                  if (context.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text(AppConstants.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 12. lib/screens/pin/pin_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  String _status = AppConstants.pinStatusPrompt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.requireSetup
              ? AppConstants.pinSetupTitle
              : AppConstants.pinVerifyTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: AppConstants.pinLength,
              decoration: const InputDecoration(
                labelText: AppConstants.pinLabel,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: Text(
                widget.requireSetup
                    ? AppConstants.savePinButton
                    : AppConstants.verifyPinButton,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final pin = _controller.text;
    if (widget.requireSetup) {
      await _pinService.setPin(pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = AppConstants.pinWrongMessage);
    }
  }
}
```

## 13. lib/screens/transaksi/transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class _CartItem {
  final Obat obat;
  int jumlah;
  _CartItem({required this.obat, required this.jumlah});
  double get subtotal => obat.hargaJual * jumlah;
}

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);

  @override
  void initState() {
    super.initState();
    _loadObat();
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  void _addToCart() {
    if (_selectedObatId == null) return;
    final obat = _obatList.firstWhere((o) => o.id == _selectedObatId);
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) return;

    setState(() {
      final existingIndex = _cart.indexWhere((c) => c.obat.id == obat.id);
      if (existingIndex >= 0) {
        _cart[existingIndex].jumlah += jumlah;
      } else {
        _cart.add(_CartItem(obat: obat, jumlah: jumlah));
      }
      _jumlahController.text = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.transaksiTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: _selectedObatId,
                        items: _obatList
                            .map(
                              (o) => DropdownMenuItem(
                                value: o.id,
                                child: Text(
                                  '${o.nama} • ${AppConstants.currencySymbol} ${o.hargaJual.toStringAsFixed(0)}',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _selectedObatId = value),
                        decoration: const InputDecoration(
                          labelText: 'Pilih Obat',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _jumlahController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Jumlah',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addToCart,
                            child: const Text(AppConstants.addToCartButton),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _cart.isEmpty
                      ? const Center(child: Text('Belum ada item di keranjang'))
                      : ListView.builder(
                          itemCount: _cart.length,
                          itemBuilder: (context, index) {
                            final item = _cart[index];
                            return ListTile(
                              title: Text(item.obat.nama),
                              subtitle: Text(
                                '${item.jumlah} x ${AppConstants.currencySymbol} ${item.obat.hargaJual.toStringAsFixed(0)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${AppConstants.currencySymbol} ${item.subtotal.toStringAsFixed(0)}',
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppTheme.danger,
                                    ),
                                    onPressed: () =>
                                        setState(() => _cart.removeAt(index)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${AppConstants.currencySymbol} ${_total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _bayarController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah Bayar',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(
                        onPressed: _cart.isEmpty ? null : _submit,
                        child: const Text(AppConstants.submitTransactionButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _submit() async {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    if (bayar < _total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar kurang dari total')),
      );
      return;
    }

    try {
      final nomorTransaksi =
          '${AppConstants.transactionPrefix}${DateTime.now().millisecondsSinceEpoch}';
      final items = _cart
          .map(
            (c) => DetailTransaksi(
              transaksiId: 0,
              obatId: c.obat.id!,
              jumlah: c.jumlah,
              hargaSatuan: c.obat.hargaJual,
              subtotal: c.subtotal,
            ),
          )
          .toList();

      await _transaksiService.createTransaksi(
        nomorTransaksi: nomorTransaksi,
        total: _total,
        bayar: bayar,
        items: items,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
```

## 14. lib/screens/transaksi/riwayat_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _service = TransaksiService();
  List<Transaksi> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.getAll();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.riwayatTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
          ? const Center(child: Text(AppConstants.noTransactionData))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: _list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final trx = _list[index];
                  return Card(
                    child: ListTile(
                      title: Text(trx.nomorTransaksi),
                      subtitle: Text(
                        '${trx.tanggal.substring(0, 16).replaceAll('T', ' ')} • ${trx.jumlahItem ?? 0} item',
                      ),
                      trailing: Text(
                        '${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
                      ),
                      onTap: () => _showDetail(trx),
                    ),
                  );
                },
              ),
            ),
    );
  }

  void _showDetail(Transaksi trx) async {
    final detail = await _service.getDetail(trx.id!);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(trx.nomorTransaksi),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...detail.map(
                (d) => Text(
                  '${d['nama_obat']} x${d['jumlah']} - Rp ${d['subtotal']}',
                ),
              ),
              const Divider(),
              Text(
                'Total: ${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
              ),
              Text(
                'Bayar: ${AppConstants.currencySymbol} ${trx.bayar.toStringAsFixed(0)}',
              ),
              Text(
                'Kembali: ${AppConstants.currencySymbol} ${trx.kembali.toStringAsFixed(0)}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
```

---

# Summary of Changes (Diff & Changelog)

## Perubahan utama

1. Struktur aplikasi diperjelas menjadi arsitektur Flutter modular dengan:

- entry point di [lib/main.dart](lib/main.dart),
- layer model di [lib/models](lib/models),
- provider di [lib/providers](lib/providers),
- service dan database di [lib/services](lib/services) dan [lib/database](lib/database),
- UI screen di [lib/screens](lib/screens).

2. Semua string tekstual yang sering dipakai dipindahkan ke konstanta terpusat di [lib/utils/app_constants.dart](lib/utils/app_constants.dart).

3. Database lokal SQLite dibuat dan diinisialisasi melalui [lib/database/database_helper.dart](lib/database/database_helper.dart) dengan tabel:

- kategori_obat,
- supplier,
- obat,
- stok,
- transaksi,
- detail_transaksi.

4. Fitur obat dan transaksi dihubungkan ke service/database sehingga data dapat disimpan dan dibaca secara konsisten.

5. Fitur PIN ditambahkan melalui [lib/screens/pin/pin_screen.dart](lib/screens/pin/pin_screen.dart) dan [lib/services/pin_service.dart](lib/services/pin_service.dart).

6. Fitur backup database ditambahkan melalui [lib/services/backup_service.dart](lib/services/backup_service.dart).

7. Dependency proyek diperbaiki agar Flutter dapat menjalankan `pub get` dan aplikasi dapat diuji.

---

# State & Current Progress

Status aplikasi saat ini:

- Aplikasi Flutter sudah dapat dijalankan dan uji widget berhasil.
- Fitur utama manajemen obat, dashboard, transaksi, PIN, dan backup database sudah tersedia dalam struktur kode yang lebih rapi.
- Beberapa bagian masih dapat dikembangkan lebih lanjut, misalnya validasi input yang lebih kuat, UI yang lebih polished, dan integrasi fitur backup/share yang lebih luas.

Masalah/bug yang masih mungkin perlu diteliti lebih lanjut:

- Beberapa teks UI masih hardcoded di bagian tertentu (misalnya label yang belum dipindahkan ke constants).
- Fitur stok saat ini masih berbasis input manual dan belum terhubung ke alur inventori yang lebih kompleks.
- Backup/restore perlu diuji lebih lanjut pada perangkat nyata.

---

# Next Steps for AI Research

Pertanyaan/arah riset berikut yang bisa dipakai pada sesi berikutnya:

1. Apakah arsitektur saat ini sudah cukup cocok untuk aplikasi apotek yang lebih besar dan kompleks?
2. Bagaimana cara memperbaiki alur stok agar lebih aman dan lebih sesuai dengan logika bisnis apotek?
3. Apakah ada bagian UI yang bisa dirapikan lebih lanjut untuk pengalaman pengguna yang lebih baik?
4. Bagaimana cara menambahkan fitur laporan harian/mingguan dengan data yang sudah ada?
5. Bagaimana cara meningkatkan keamanan PIN dan backup database agar lebih robust?
```

## Apotek-Firdan-Farma/test/widget_test.dart

```dart
// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:firdan_farma/main.dart';

void main() {
  testWidgets('app launches with dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const FirdanFarmaApp());
    expect(find.text('Dashboard'), findsAtLeastNWidgets(1));
  });
}
```

## Apotek-Firdan-Farma/web/index.html

```html
<!DOCTYPE html>
<html>
<head>
  <!--
    If you are serving your web app in a path other than the root, change the
    href value below to reflect the base path you are serving from.

    The path provided below has to start and end with a slash "/" in order for
    it to work correctly.

    For more details:
    * https://developer.mozilla.org/en-US/docs/Web/HTML/Element/base

    This is a placeholder for base href that will be replaced by the value of
    the `--base-href` argument provided to `flutter build`.
  -->
  <base href="$FLUTTER_BASE_HREF">

  <meta charset="UTF-8">
  <meta content="IE=Edge" http-equiv="X-UA-Compatible">
  <meta name="description" content="A new Flutter project.">

  <!-- iOS meta tags & icons -->
  <meta name="mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black">
  <meta name="apple-mobile-web-app-title" content="firdan_farma">
  <link rel="apple-touch-icon" href="icons/Icon-192.png">

  <!-- Favicon -->
  <link rel="icon" type="image/png" href="favicon.png"/>

  <title>firdan_farma</title>
  <link rel="manifest" href="manifest.json">
</head>
<body>
  <!--
    You can customize the "flutter_bootstrap.js" script.
    This is useful to provide a custom configuration to the Flutter loader
    or to give the user feedback during the initialization process.

    For more details:
    * https://docs.flutter.dev/platform-integration/web/initialization
  -->
  <script src="flutter_bootstrap.js" async></script>
</body>
</html>
```

## Apotek-Firdan-Farma/web/manifest.json

```json
{
    "name": "firdan_farma",
    "short_name": "firdan_farma",
    "start_url": ".",
    "display": "standalone",
    "background_color": "#0175C2",
    "theme_color": "#0175C2",
    "description": "A new Flutter project.",
    "orientation": "portrait-primary",
    "prefer_related_applications": false,
    "icons": [
        {
            "src": "icons/Icon-192.png",
            "sizes": "192x192",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-512.png",
            "sizes": "512x512",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-maskable-192.png",
            "sizes": "192x192",
            "type": "image/png",
            "purpose": "maskable"
        },
        {
            "src": "icons/Icon-maskable-512.png",
            "sizes": "512x512",
            "type": "image/png",
            "purpose": "maskable"
        }
    ]
}
```

## firdan_farma.iml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$/lib" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/test" isTestSource="true" />
      <excludeFolder url="file://$MODULE_DIR$/.dart_tool" />
      <excludeFolder url="file://$MODULE_DIR$/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/build" />
    </content>
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Dart SDK" level="project" />
    <orderEntry type="library" name="Flutter Plugins" level="project" />
    <orderEntry type="library" name="Dart Packages" level="project" />
  </component>
</module>
```

## lib/database/database_helper.dart

```dart
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/app_constants.dart';

class DatabaseHelper {
  static const dbFileName = AppConstants.databaseFileName;

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<String> getDbPath() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return p.join(documentsDirectory.path, dbFileName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDbPath();

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  /// Menutup koneksi database aktif dan mereset cache.
  /// Wajib dipanggil sebelum menimpa file .db (misalnya saat restore backup).
  Future<void> closeAndReset() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
    _database = null;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori_obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kontak TEXT,
        alamat TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kode_obat TEXT NOT NULL UNIQUE,
        kategori_id INTEGER NOT NULL,
        supplier_id INTEGER,
        harga_beli REAL NOT NULL,
        harga_jual REAL NOT NULL,
        stok_minimal INTEGER NOT NULL DEFAULT 5,
        stok_tersedia INTEGER NOT NULL DEFAULT 0,
        deskripsi TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (kategori_id) REFERENCES kategori_obat(id),
        FOREIGN KEY (supplier_id) REFERENCES supplier(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE stok (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        obat_id INTEGER NOT NULL,
        jenis TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        catatan TEXT,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_transaksi TEXT NOT NULL UNIQUE,
        total REAL NOT NULL,
        bayar REAL NOT NULL,
        kembali REAL NOT NULL,
        tanggal TEXT NOT NULL,
        jumlah_item INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE detail_transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaksi_id INTEGER NOT NULL,
        obat_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        harga_satuan REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (transaksi_id) REFERENCES transaksi(id),
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('CREATE INDEX idx_obat_kategori ON obat(kategori_id)');
    await db.execute('CREATE INDEX idx_stok_obat ON stok(obat_id)');
    await db.execute('CREATE INDEX idx_detail_transaksi ON detail_transaksi(transaksi_id)');

    await seedInitialData(db);
  }

  Future<void> seedInitialData(Database db) async {
    await db.insert('kategori_obat', {
      'nama': 'Analgesik',
      'deskripsi': 'Obat pereda nyeri',
    });
    await db.insert('kategori_obat', {
      'nama': 'Antibiotik',
      'deskripsi': 'Obat untuk infeksi',
    });
    await db.insert('kategori_obat', {
      'nama': 'Vitamin',
      'deskripsi': 'Obat penunjang kesehatan',
    });

    await db.insert('supplier', {
      'nama': 'PT Sehat Jaya',
      'kontak': '08123456789',
      'alamat': 'Bandung',
    });
    await db.insert('supplier', {
      'nama': 'CV Farma Mandiri',
      'kontak': '08234567890',
      'alamat': 'Jakarta',
    });

    await db.insert('obat', {
      'nama': 'Paracetamol',
      'kode_obat': 'PAR001',
      'kategori_id': 1,
      'supplier_id': 1,
      'harga_beli': 2500,
      'harga_jual': 5000,
      'stok_minimal': 5,
      'stok_tersedia': 20,
      'deskripsi': 'Obat penurun demam',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Amoxicillin',
      'kode_obat': 'AMX002',
      'kategori_id': 2,
      'supplier_id': 2,
      'harga_beli': 8000,
      'harga_jual': 12000,
      'stok_minimal': 5,
      'stok_tersedia': 10,
      'deskripsi': 'Antibiotik kapsul',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Vitamin C',
      'kode_obat': 'VIT003',
      'kategori_id': 3,
      'supplier_id': 1,
      'harga_beli': 4000,
      'harga_jual': 7000,
      'stok_minimal': 5,
      'stok_tersedia': 15,
      'deskripsi': 'Vitamin untuk imun',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 1,
      'jenis': 'masuk',
      'jumlah': 20,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 2,
      'jenis': 'masuk',
      'jumlah': 10,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}
```

## lib/main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'providers/obat_provider.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/obat/obat_list_screen.dart';
import 'screens/pin/pin_screen.dart';
import 'screens/stok/stok_screen.dart';
import 'screens/transaksi/transaksi_screen.dart';
import 'utils/app_constants.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const FirdanFarmaApp());
}

class FirdanFarmaApp extends StatelessWidget {
  const FirdanFarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ObatProvider())],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme(),
        home: const AppShell(),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final _storage = const FlutterSecureStorage();

  final List<Widget> _pages = const [
    DashboardScreen(),
    ObatListScreen(),
    StokScreen(),
    TransaksiScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final pin = await _storage.read(key: AppConstants.appPinStorageKey);
    if (!mounted) return;
    if (pin == null || pin.isEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const PinScreen(requireSetup: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          border: Border(top: BorderSide(color: AppTheme.borderLight, width: 1)),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) =>
              setState(() => _currentIndex = index),
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_rounded),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.medication_outlined),
              selectedIcon: Icon(Icons.medication_rounded),
              label: 'Obat',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2_rounded),
              label: 'Stok',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Transaksi',
            ),
          ],
        ),
      ),
    );
  }
}
```

## lib/models/detail_transaksi.dart

```dart
class DetailTransaksi {
  final int? id;
  final int transaksiId;
  final int obatId;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  DetailTransaksi({
    this.id,
    required this.transaksiId,
    required this.obatId,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      transaksiId: map['transaksi_id'] as int,
      obatId: map['obat_id'] as int,
      jumlah: map['jumlah'] as int,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaksi_id': transaksiId,
      'obat_id': obatId,
      'jumlah': jumlah,
      'harga_satuan': hargaSatuan,
      'subtotal': subtotal,
    };
  }
}
```

## lib/models/kategori_obat.dart

```dart
class KategoriObat {
  final int? id;
  final String nama;
  final String? deskripsi;

  KategoriObat({this.id, required this.nama, this.deskripsi});

  factory KategoriObat.fromMap(Map<String, dynamic> map) {
    return KategoriObat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      deskripsi: map['deskripsi'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
    };
  }
}
```

## lib/models/obat.dart

```dart
import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}
```

## lib/models/stok.dart

```dart
class Stok {
  final int? id;
  final int obatId;
  final String jenis;
  final int jumlah;
  final String? catatan;
  final String tanggal;

  Stok({
    this.id,
    required this.obatId,
    required this.jenis,
    required this.jumlah,
    this.catatan,
    required this.tanggal,
  });

  factory Stok.fromMap(Map<String, dynamic> map) {
    return Stok(
      id: map['id'] as int?,
      obatId: map['obat_id'] as int,
      jenis: map['jenis'] as String,
      jumlah: map['jumlah'] as int,
      catatan: map['catatan'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': tanggal,
    };
  }
}
```

## lib/models/supplier.dart

```dart
class Supplier {
  final int? id;
  final String nama;
  final String? kontak;
  final String? alamat;

  Supplier({this.id, required this.nama, this.kontak, this.alamat});

  factory Supplier.fromMap(Map<String, dynamic> map) {
    return Supplier(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kontak: map['kontak'] as String?,
      alamat: map['alamat'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kontak': kontak,
      'alamat': alamat,
    };
  }
}
```

## lib/models/transaksi.dart

```dart
class Transaksi {
  final int? id;
  final String nomorTransaksi;
  final double total;
  final double bayar;
  final double kembali;
  final String tanggal;
  final int? jumlahItem;

  Transaksi({
    this.id,
    required this.nomorTransaksi,
    required this.total,
    required this.bayar,
    required this.kembali,
    required this.tanggal,
    this.jumlahItem,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'] as int?,
      nomorTransaksi: map['nomor_transaksi'] as String,
      total: (map['total'] as num).toDouble(),
      bayar: (map['bayar'] as num).toDouble(),
      kembali: (map['kembali'] as num).toDouble(),
      tanggal: map['tanggal'] as String,
      jumlahItem: map['jumlah_item'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_transaksi': nomorTransaksi,
      'total': total,
      'bayar': bayar,
      'kembali': kembali,
      'tanggal': tanggal,
      'jumlah_item': jumlahItem,
    };
  }
}
```

## lib/providers/obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';
import '../services/spreadsheet_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  final SpreadsheetService _spreadsheetService = SpreadsheetService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<int> importFromSpreadsheet() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final count = await _spreadsheetService.importSpreadsheetToDb();
      _items = await _service.getAll();
      return count;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await _syncSpreadsheet();
    await load();
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error: $e');
    }
  }
}
```

## lib/screens/dashboard/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _spreadsheetService = SpreadsheetService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _load();
    _checkSpreadsheet();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    _animController.reset();
    final totalObat = await _obatService.getTotalCount();
    final transaksiHariIni = await _transaksiService.getTodayCount();
    final lowStock = await _obatService.getLowStock();
    if (!mounted) return;
    setState(() {
      _totalObat = totalObat;
      _transaksiHariIni = transaksiHariIni;
      _stokMenipis = lowStock.length;
      _loading = false;
    });
    _animController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final hour = now.hour;
    final String greeting;
    if (hour < 12) {
      greeting = 'Selamat Pagi';
    } else if (hour < 15) {
      greeting = 'Selamat Siang';
    } else if (hour < 18) {
      greeting = 'Selamat Sore';
    } else {
      greeting = 'Selamat Malam';
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primary,
                  strokeWidth: 2.5,
                ),
              )
            : RefreshIndicator(
                onRefresh: () async {
                  await _load();
                  await _checkSpreadsheet();
                },
                color: AppTheme.primary,
                child: CustomScrollView(
                  slivers: [
                    // Header
                    SliverToBoxAdapter(
                      child: _buildHeader(greeting),
                    ),

                    // Summary cards
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildSummaryRow(),
                          const SizedBox(height: AppSpacing.sm),
                          _buildLowStockCard(),
                          const SizedBox(height: AppSpacing.md),
                          _buildSpreadsheetCard(),
                          const SizedBox(height: AppSpacing.lg),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader(String greeting) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  AppConstants.appName,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),
          // Sync button
          if (_spreadsheetConnected)
            _ActionChip(
              icon: Icons.sync_rounded,
              label: 'Sync',
              onTap: _syncSpreadsheet,
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan Hari Ini',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: AnimatedListItem(
                index: 0,
                child: _StatCard(
                  title: 'Total Obat',
                  value: '$_totalObat',
                  icon: Icons.medication_rounded,
                  iconColor: const Color(0xFF6C63FF),
                  iconBg: const Color(0xFF6C63FF),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AnimatedListItem(
                index: 1,
                child: _StatCard(
                  title: 'Transaksi',
                  value: '$_transaksiHariIni',
                  icon: Icons.receipt_long_rounded,
                  iconColor: AppTheme.primary,
                  iconBg: AppTheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLowStockCard() {
    final isAlert = _stokMenipis > 0;
    return AnimatedListItem(
      index: 2,
      child: Container(
        decoration: BoxDecoration(
          color: isAlert
              ? AppTheme.warning.withValues(alpha: 0.08)
              : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isAlert
                ? AppTheme.warning.withValues(alpha: 0.3)
                : AppTheme.borderLight,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isAlert
                    ? AppTheme.warning.withValues(alpha: 0.15)
                    : AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                isAlert ? Icons.warning_amber_rounded : Icons.inventory_2_rounded,
                color: isAlert ? AppTheme.warning : AppTheme.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Stok Menipis',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isAlert
                          ? AppTheme.warning
                          : AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$_stokMenipis obat',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: isAlert ? AppTheme.warning : AppTheme.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            if (isAlert)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppTheme.warning,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Perlu Restok',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpreadsheetCard() {
    return AnimatedListItem(
      index: 3,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.borderLight, width: 1),
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _spreadsheetConnected
                        ? AppTheme.primary.withValues(alpha: 0.12)
                        : AppTheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _spreadsheetConnected
                        ? Icons.check_circle_rounded
                        : Icons.table_chart_outlined,
                    color: _spreadsheetConnected
                        ? AppTheme.primary
                        : AppTheme.textSecondary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spreadsheet Excel',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        _spreadsheetConnected
                            ? AppConstants.connectedSpreadsheetMessage
                            : AppConstants.noSpreadsheetConnectedMessage,
                        style: TextStyle(
                          fontSize: 11,
                          color: _spreadsheetConnected
                              ? AppTheme.primary
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            if (_spreadsheetConnected) ...[
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.download_rounded,
                      label: 'Import Ulang',
                      onTap: _importSpreadsheetData,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _ActionButton(
                      icon: Icons.upload_rounded,
                      label: 'Simpan Excel',
                      onTap: _syncSpreadsheet,
                      isPrimary: true,
                    ),
                  ),
                ],
              ),
            ] else ...[
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _connectSpreadsheet,
                  icon: const Icon(Icons.link_rounded, size: 18),
                  label: Text(AppConstants.connectSpreadsheetLabel),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _connectSpreadsheet() async {
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      if (!mounted) return;
      setState(() => _spreadsheetConnected = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari spreadsheet...')),
      );
      final count = await context.read<ObatProvider>().importFromSpreadsheet();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Berhasil mengimpor $count data obat dari Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _importSpreadsheetData() async {
    try {
      final count = await context.read<ObatProvider>().importFromSpreadsheet();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Berhasil memperbarui $count data obat dari Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengimpor Excel: $e')),
      );
    }
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data aplikasi berhasil disinkronkan ke Excel!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyinkronkan ke Excel: $e')),
      );
    }
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: iconBg, size: 22),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: isPrimary
              ? AppTheme.primary
              : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 15,
              color: isPrimary ? Colors.white : AppTheme.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.primary.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: AppTheme.primary),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## lib/screens/obat/obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _kategoriService = KategoriService();
  final _spreadsheetService = SpreadsheetService();
  List<KategoriObat> _kategoriList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      context.read<ObatProvider>().load();
      final kategori = await _kategoriService.getAll();
      if (mounted) setState(() => _kategoriList = kategori);
    });
  }

  Future<void> _importFromDevice() async {
    final messenger = ScaffoldMessenger.of(context);
    final provider = context.read<ObatProvider>();
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      messenger.showSnackBar(
        const SnackBar(content: Text('Mengimpor data dari file perangkat...')),
      );
      final count = await provider.importFromSpreadsheet();
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Berhasil mengimpor $count data obat dari perangkat!',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Gagal mengimpor file: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppConstants.obatTitle,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                  // Import button
                  GestureDetector(
                    onTap: _importFromDevice,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderLight),
                      ),
                      child: const Icon(
                        Icons.file_open_outlined,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: AppConstants.searchObatHint,
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppTheme.textSecondary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            context.read<ObatProvider>().load();
                          },
                        )
                      : null,
                ),
                onChanged: (value) async {
                  setState(() {}); // refresh suffix icon
                  await context
                      .read<ObatProvider>()
                      .load(keyword: value.isEmpty ? null : value);
                },
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // List
            Expanded(
              child: Consumer<ObatProvider>(
                builder: (context, provider, _) {
                  if (provider.loading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppTheme.primary,
                        strokeWidth: 2.5,
                      ),
                    );
                  }
                  if (provider.error != null) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            size: 48,
                            color: AppTheme.textTertiary,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            provider.error!,
                            style: const TextStyle(color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }
                  if (provider.items.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.medication_outlined,
                              size: 36,
                              color: AppTheme.textTertiary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          const Text(
                            AppConstants.noObatData,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.xl,
                    ),
                    itemCount: provider.items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: AppSpacing.xs),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return AnimatedListItem(
                        index: index,
                        child: _ObatCard(
                          obat: obat,
                          lowStock: lowStock,
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ObatDetailSheet(
        obat: obat,
        onEdit: () {
          Navigator.pop(context);
          _showForm(obat);
        },
        onDelete: () => _deleteObat(obat),
      ),
    );
  }

  Future<void> _deleteObat(Obat obat) async {
    final provider = context.read<ObatProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Obat'),
        content: Text('Yakin ingin menghapus ${obat.nama}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(AppConstants.cancelButton),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.danger),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await provider.delete(obat.id!);
        if (mounted) {
          navigator.pop();
          messenger.showSnackBar(
            const SnackBar(
              content: Text('Obat berhasil dihapus!'),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          messenger.showSnackBar(
            SnackBar(content: Text('Gagal menghapus: $e')),
          );
        }
      }
    }
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaBeliController = TextEditingController(
      text: obat?.hargaBeli.toString() ?? '',
    );
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokMinimalController = TextEditingController(
      text: (obat?.stokMinimal ?? AppConstants.defaultStokMinimal).toString(),
    );
    int? kategoriId =
        obat?.kategoriId ??
        (_kategoriList.isNotEmpty ? _kategoriList.first.id : null);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(obat == null ? 'Tambah Obat' : 'Edit Obat'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _FormField(
                  controller: namaController,
                  label: 'Nama obat',
                  icon: Icons.medication_outlined,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: kodeController,
                  label: 'Kode obat',
                  icon: Icons.qr_code_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<int>(
                  initialValue: kategoriId,
                  items: _kategoriList
                      .map(
                        (k) => DropdownMenuItem(
                          value: k.id,
                          child: Text(k.nama),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => kategoriId = value),
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon: Icon(Icons.category_outlined, size: 18),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: hargaBeliController,
                  label: 'Harga beli',
                  icon: Icons.shopping_cart_outlined,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: hargaJualController,
                  label: 'Harga jual',
                  icon: Icons.sell_outlined,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppSpacing.sm),
                _FormField(
                  controller: stokMinimalController,
                  label: 'Stok minimal (ambang batas warning)',
                  icon: Icons.warning_amber_outlined,
                  keyboardType: TextInputType.number,
                ),
                if (obat == null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 15,
                          color: AppTheme.primary,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(AppConstants.cancelButton),
            ),
            ElevatedButton(
              onPressed: () async {
                if (namaController.text.trim().isEmpty ||
                    kodeController.text.trim().isEmpty ||
                    kategoriId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama, kode, dan kategori wajib diisi'),
                    ),
                  );
                  return;
                }
                final provider = context.read<ObatProvider>();
                final data = Obat(
                  id: obat?.id,
                  nama: namaController.text.trim(),
                  kodeObat: kodeController.text.trim(),
                  kategoriId: kategoriId!,
                  supplierId: obat?.supplierId,
                  hargaBeli: double.tryParse(hargaBeliController.text) ?? 0,
                  hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                  stokMinimal:
                      int.tryParse(stokMinimalController.text) ??
                      AppConstants.defaultStokMinimal,
                  stokTersedia: obat?.stokTersedia ?? 0,
                  createdAt:
                      obat?.createdAt ?? DateTime.now().toIso8601String(),
                );
                try {
                  if (obat == null) {
                    await provider.create(data);
                  } else {
                    await provider.update(data);
                  }
                  if (context.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text(AppConstants.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}

class _ObatCard extends StatelessWidget {
  final Obat obat;
  final bool lowStock;
  final VoidCallback onTap;

  const _ObatCard({
    required this.obat,
    required this.lowStock,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      borderColor: lowStock ? AppTheme.danger.withValues(alpha: 0.3) : null,
      color: lowStock ? AppTheme.danger.withValues(alpha: 0.04) : AppTheme.surface,
      child: Row(
        children: [
          // Icon kategori
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.medication_rounded,
              color: AppTheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  obat.nama,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      obat.kodeObat,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textTertiary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '•',
                      style: TextStyle(color: AppTheme.textTertiary, fontSize: 11),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: lowStock
                            ? AppTheme.danger.withValues(alpha: 0.12)
                            : AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        'Stok: ${obat.stokTersedia}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: lowStock
                              ? AppTheme.danger
                              : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${AppConstants.currencySymbol} ${_formatNumber(obat.hargaJual)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: AppTheme.textTertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(double n) {
    if (n >= 1000) {
      return n.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (m) => '.',
      );
    }
    return n.toStringAsFixed(0);
  }
}

class _ObatDetailSheet extends StatelessWidget {
  final Obat obat;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ObatDetailSheet({
    required this.obat,
    required this.onEdit,
    required this.onDelete,
  });

  String _formatRp(double n) =>
      '${AppConstants.currencySymbol} ${n.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

  @override
  Widget build(BuildContext context) {
    final lowStock = obat.stokTersedia <= obat.stokMinimal;
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.borderLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.medication_rounded,
                        color: AppTheme.primary,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            obat.nama,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                              letterSpacing: -0.3,
                            ),
                          ),
                          Text(
                            '${obat.kodeObat} • ${obat.kategoriNama ?? '-'}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                const Divider(height: 1),
                const SizedBox(height: AppSpacing.md),

                // Info rows
                _InfoRow(
                  label: 'Harga Beli',
                  value: _formatRp(obat.hargaBeli),
                  icon: Icons.shopping_cart_outlined,
                ),
                _InfoRow(
                  label: 'Harga Jual',
                  value: _formatRp(obat.hargaJual),
                  icon: Icons.sell_outlined,
                ),
                _InfoRow(
                  label: 'Stok Tersedia',
                  value: '${obat.stokTersedia} unit',
                  icon: Icons.inventory_2_outlined,
                  valueColor: lowStock ? AppTheme.danger : null,
                ),
                _InfoRow(
                  label: 'Stok Minimal',
                  value: '${obat.stokMinimal} unit',
                  icon: Icons.warning_amber_outlined,
                ),
                if (obat.deskripsi != null && obat.deskripsi!.isNotEmpty)
                  _InfoRow(
                    label: 'Deskripsi',
                    value: obat.deskripsi!,
                    icon: Icons.notes_rounded,
                  ),

                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    // Hapus
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete_outline_rounded, size: 16),
                        label: const Text('Hapus'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.danger,
                          side: const BorderSide(color: AppTheme.danger),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Edit
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_rounded, size: 16),
                        label: const Text(AppConstants.editButton),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.textTertiary),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;

  const _FormField({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18),
      ),
    );
  }
}
```

## lib/screens/pin/pin_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen>
    with SingleTickerProviderStateMixin {
  final _pinService = PinService();
  String _pin = '';
  String _status = AppConstants.pinStatusPrompt;
  bool _isError = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10, end: 10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10, end: -8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8, end: 8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8, end: 0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeController, curve: Curves.linear));
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKeyPress(String digit) {
    HapticFeedback.lightImpact();
    if (_pin.length >= AppConstants.pinLength) return;
    setState(() {
      _pin += digit;
      _isError = false;
      _status = widget.requireSetup
          ? AppConstants.pinSetupTitle
          : AppConstants.pinStatusPrompt;
    });
    if (_pin.length == AppConstants.pinLength) {
      _submit();
    }
  }

  void _onDelete() {
    HapticFeedback.lightImpact();
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _submit() async {
    if (_pin.length < AppConstants.pinLength) return;

    if (widget.requireSetup) {
      await _pinService.setPin(_pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(_pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      HapticFeedback.mediumImpact();
      _shakeController.forward(from: 0);
      setState(() {
        _status = AppConstants.pinWrongMessage;
        _isError = true;
        _pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon apotek
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.local_pharmacy_rounded,
                  color: AppTheme.primary,
                  size: 36,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Title
              Text(
                widget.requireSetup
                    ? AppConstants.pinSetupTitle
                    : AppConstants.appName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),

              // Status
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  _status,
                  key: ValueKey(_status),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _isError ? AppTheme.danger : AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // PIN dots dengan shake animation
              AnimatedBuilder(
                animation: _shakeAnim,
                builder: (context, child) => Transform.translate(
                  offset: Offset(_shakeAnim.value, 0),
                  child: child,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(AppConstants.pinLength, (i) {
                    final filled = i < _pin.length;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isError
                            ? AppTheme.danger
                            : filled
                                ? AppTheme.primary
                                : AppTheme.borderLight,
                        border: Border.all(
                          color: _isError
                              ? AppTheme.danger
                              : filled
                                  ? AppTheme.primary
                                  : AppTheme.textTertiary,
                          width: 1.5,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Numpad
              _buildNumpad(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumpad() {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];

    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map((key) {
              if (key.isEmpty) return const SizedBox(width: 80, height: 72);
              if (key == 'del') {
                return _NumKey(
                  onTap: _onDelete,
                  child: const Icon(
                    Icons.backspace_outlined,
                    size: 22,
                    color: AppTheme.textSecondary,
                  ),
                );
              }
              return _NumKey(
                label: key,
                onTap: () => _onKeyPress(key),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

class _NumKey extends StatefulWidget {
  final String? label;
  final Widget? child;
  final VoidCallback onTap;

  const _NumKey({this.label, this.child, required this.onTap});

  @override
  State<_NumKey> createState() => _NumKeyState();
}

class _NumKeyState extends State<_NumKey> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0.9,
      upperBound: 1.0,
      value: 1.0,
    );
    _scale = _ctrl;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.forward();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.forward(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 80,
          height: 72,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderLight, width: 1),
          ),
          child: Center(
            child: widget.child ??
                Text(
                  widget.label!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
```

## lib/screens/stok/stok_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/stok_service.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadObat();
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  Obat? get _selectedObat =>
      _selectedObatId != null
          ? _obatList.firstWhere(
              (o) => o.id == _selectedObatId,
              orElse: () => _obatList.first,
            )
          : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primary,
                  strokeWidth: 2.5,
                ),
              )
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.lg,
                      ),
                      child: const Text(
                        'Update Stok',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Jenis Toggle
                        _buildJenisToggle(),
                        const SizedBox(height: AppSpacing.md),

                        // Pilih obat
                        _buildObatDropdown(),
                        const SizedBox(height: AppSpacing.md),

                        // Stok tersedia info (jika ada obat dipilih)
                        if (_selectedObat != null)
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: _buildStokInfo(_selectedObat!),
                          ),
                        if (_selectedObat != null)
                          const SizedBox(height: AppSpacing.md),

                        // Jumlah
                        TextField(
                          controller: _jumlahController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Jumlah',
                            prefixIcon: Icon(
                              _jenis == 'masuk'
                                  ? Icons.add_circle_outline_rounded
                                  : Icons.remove_circle_outline_rounded,
                              size: 18,
                              color: _jenis == 'masuk'
                                  ? AppTheme.primary
                                  : AppTheme.danger,
                            ),
                            suffixText: 'unit',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),

                        // Catatan
                        TextField(
                          controller: _catatanController,
                          decoration: const InputDecoration(
                            labelText: 'Catatan (opsional)',
                            prefixIcon: Icon(
                              Icons.notes_rounded,
                              size: 18,
                            ),
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: AppSpacing.xl),

                        // Submit button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _jenis == 'masuk'
                                  ? AppTheme.primary
                                  : AppTheme.danger,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _jenis == 'masuk'
                                      ? Icons.add_circle_rounded
                                      : Icons.remove_circle_rounded,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                const Text('Simpan Perubahan Stok'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                      ]),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildJenisToggle() {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: _ToggleButton(
              label: 'Stok Masuk',
              icon: Icons.arrow_downward_rounded,
              isSelected: _jenis == 'masuk',
              color: AppTheme.primary,
              onTap: () => setState(() => _jenis = 'masuk'),
            ),
          ),
          Expanded(
            child: _ToggleButton(
              label: 'Stok Keluar',
              icon: Icons.arrow_upward_rounded,
              isSelected: _jenis == 'keluar',
              color: AppTheme.danger,
              onTap: () => setState(() => _jenis = 'keluar'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObatDropdown() {
    return DropdownButtonFormField<int>(
      initialValue: _selectedObatId,
      items: _obatList
          .map(
            (o) => DropdownMenuItem(
              value: o.id,
              child: Text(o.nama, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: (value) => setState(() => _selectedObatId = value),
      decoration: const InputDecoration(
        labelText: 'Pilih Obat',
        prefixIcon: Icon(Icons.medication_outlined, size: 18),
      ),
      isExpanded: true,
    );
  }

  Widget _buildStokInfo(Obat obat) {
    final lowStock = obat.stokTersedia <= obat.stokMinimal;
    return Container(
      key: ValueKey(obat.id),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: lowStock
            ? AppTheme.warning.withValues(alpha: 0.08)
            : AppTheme.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: lowStock
              ? AppTheme.warning.withValues(alpha: 0.3)
              : AppTheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(
            lowStock ? Icons.warning_amber_rounded : Icons.inventory_2_rounded,
            size: 18,
            color: lowStock ? AppTheme.warning : AppTheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Stok saat ini: ${obat.stokTersedia} unit'
              '${lowStock ? ' (menipis!)' : ''}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: lowStock ? AppTheme.warning : AppTheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (_selectedObatId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pilih obat dulu')));
      return;
    }
    final jumlah = int.tryParse(_jumlahController.text);
    if (jumlah == null || jumlah <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Jumlah tidak valid')));
      return;
    }
    try {
      await _stokService.updateStok(
        obatId: _selectedObatId!,
        jenis: _jenis,
        jumlah: jumlah,
        catatan: _catatanController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Stok berhasil diperbarui!'),
        ),
      );
      _jumlahController.clear();
      _catatanController.clear();
      setState(() => _selectedObatId = null);
      await _loadObat();
      if (mounted) {
        context.read<ObatProvider>().load();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

class _ToggleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _ToggleButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? color : AppTheme.textTertiary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color : AppTheme.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## lib/screens/transaksi/riwayat_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _service = TransaksiService();
  List<Transaksi> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await _service.getAll();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  String _formatRp(double n) =>
      '${AppConstants.currencySymbol} ${n.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

  String _formatDate(String tanggal) {
    try {
      final dt = DateTime.parse(tanggal);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
        'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des',
      ];
      return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
    } catch (_) {
      return tanggal.substring(0, 10);
    }
  }

  String _formatTime(String tanggal) {
    try {
      final dt = DateTime.parse(tanggal);
      final h = dt.hour.toString().padLeft(2, '0');
      final m = dt.minute.toString().padLeft(2, '0');
      return '$h:$m';
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderLight),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Text(
                    AppConstants.riwayatTitle,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),

            // List
            Expanded(
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppTheme.primary,
                        strokeWidth: 2.5,
                      ),
                    )
                  : _list.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.receipt_long_outlined,
                              size: 36,
                              color: AppTheme.textTertiary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          const Text(
                            AppConstants.noTransactionData,
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      color: AppTheme.primary,
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          0,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        itemCount: _list.length,
                        itemBuilder: (context, index) {
                          final trx = _list[index];
                          final showDateHeader = index == 0 ||
                              _formatDate(_list[index - 1].tanggal) !=
                                  _formatDate(trx.tanggal);

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showDateHeader)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    0,
                                    16,
                                    0,
                                    8,
                                  ),
                                  child: Text(
                                    _formatDate(trx.tanggal),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.textSecondary,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              AnimatedListItem(
                                index: index,
                                child: _TrxCard(
                                  trx: trx,
                                  time: _formatTime(trx.tanggal),
                                  formatRp: _formatRp,
                                  onTap: () => _showDetail(trx),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                            ],
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetail(Transaksi trx) async {
    final detail = await _service.getDetail(trx.id!);
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (_, scrollController) => Container(
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.borderLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.xl,
                  ),
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.receipt_long_rounded,
                            color: AppTheme.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trx.nomorTransaksi,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              Text(
                                '${_formatDate(trx.tanggal)} • ${_formatTime(trx.tanggal)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const Divider(height: 1),
                    const SizedBox(height: AppSpacing.md),

                    // Detail items
                    const Text(
                      'Item',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ...detail.map(
                      (d) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceVariant,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: const Icon(
                                Icons.medication_outlined,
                                size: 16,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${d['nama_obat']}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    'x${d['jumlah']}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              _formatRp((d['subtotal'] as num).toDouble()),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.sm),
                    const Divider(height: 1),
                    const SizedBox(height: AppSpacing.sm),

                    // Summary
                    _SummaryRow(
                      label: 'Total',
                      value: _formatRp(trx.total),
                      isBold: true,
                    ),
                    _SummaryRow(
                      label: 'Bayar',
                      value: _formatRp(trx.bayar),
                    ),
                    _SummaryRow(
                      label: 'Kembali',
                      value: _formatRp(trx.kembali),
                      valueColor: AppTheme.primary,
                    ),

                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(AppConstants.closeButton),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrxCard extends StatelessWidget {
  final Transaksi trx;
  final String time;
  final String Function(double) formatRp;
  final VoidCallback onTap;

  const _TrxCard({
    required this.trx,
    required this.time,
    required this.formatRp,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trx.nomorTransaksi,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 11,
                      color: AppTheme.textTertiary,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '$time • ${trx.jumlahItem ?? 0} item',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRp(trx.total),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: AppTheme.textTertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: isBold ? AppTheme.textPrimary : AppTheme.textSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isBold ? 16 : 13,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
              color: valueColor ?? AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
```

## lib/screens/transaksi/transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/obat_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';
import '../transaksi/riwayat_screen.dart';

class _CartItem {
  final Obat obat;
  int jumlah;
  _CartItem({required this.obat, required this.jumlah});
  double get subtotal => obat.hargaJual * jumlah;
}

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);
  double get _kembali {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    return bayar - _total;
  }

  @override
  void initState() {
    super.initState();
    _loadObat();
    _bayarController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _bayarController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  void _addToCart() {
    if (_selectedObatId == null) return;
    final obat = _obatList.firstWhere((o) => o.id == _selectedObatId);
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) return;

    setState(() {
      final existingIndex = _cart.indexWhere((c) => c.obat.id == obat.id);
      if (existingIndex >= 0) {
        _cart[existingIndex].jumlah += jumlah;
      } else {
        _cart.add(_CartItem(obat: obat, jumlah: jumlah));
      }
      _jumlahController.text = '1';
    });
  }

  String _formatRp(double n) =>
      '${AppConstants.currencySymbol} ${n.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primary,
                  strokeWidth: 2.5,
                ),
              )
            : Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.lg,
                      AppSpacing.md,
                      AppSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            AppConstants.transaksiTitle,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                        // Riwayat button
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RiwayatScreen(),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppTheme.borderLight),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.history_rounded,
                                  size: 16,
                                  color: AppTheme.textSecondary,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Riwayat',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Input section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.borderLight),
                      ),
                      child: Column(
                        children: [
                          DropdownButtonFormField<int>(
                            initialValue: _selectedObatId,
                            items: _obatList
                                .map(
                                  (o) => DropdownMenuItem(
                                    value: o.id,
                                    child: Text(
                                      '${o.nama} • ${_formatRp(o.hargaJual)}',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _selectedObatId = value),
                            decoration: const InputDecoration(
                              labelText: 'Pilih Obat',
                              prefixIcon: Icon(
                                Icons.medication_outlined,
                                size: 18,
                              ),
                            ),
                            isExpanded: true,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _jumlahController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Jumlah',
                                    prefixIcon: Icon(
                                      Icons.numbers_rounded,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              ElevatedButton(
                                onPressed: _addToCart,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 16,
                                  ),
                                ),
                                child: const Text(AppConstants.addToCartButton),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Cart header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'Keranjang',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        if (_cart.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${_cart.length}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  // Cart list
                  Expanded(
                    child: _cart.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: AppTheme.surfaceVariant,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.shopping_cart_outlined,
                                    size: 28,
                                    color: AppTheme.textTertiary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                const Text(
                                  'Belum ada item di keranjang',
                                  style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: _cart.length,
                            itemBuilder: (context, index) {
                              final item = _cart[index];
                              return AnimatedListItem(
                                index: index,
                                child: _CartItemCard(
                                  item: item,
                                  onDelete: () =>
                                      setState(() => _cart.removeAt(index)),
                                  onIncrement: () =>
                                      setState(() => item.jumlah++),
                                  onDecrement: () {
                                    if (item.jumlah > 1) {
                                      setState(() => item.jumlah--);
                                    }
                                  },
                                  formatRp: _formatRp,
                                ),
                              );
                            },
                          ),
                  ),

                  // Payment section
                  if (_cart.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: const BoxDecoration(
                        color: AppTheme.surface,
                        border: Border(
                          top: BorderSide(color: AppTheme.borderLight),
                        ),
                      ),
                      child: Column(
                        children: [
                          // Total row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              Text(
                                _formatRp(_total),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _bayarController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Jumlah Bayar',
                                    prefixIcon: const Icon(
                                      Icons.payments_outlined,
                                      size: 18,
                                    ),
                                    suffixText: _kembali >= 0 &&
                                            _bayarController.text.isNotEmpty
                                        ? 'Kembali ${_formatRp(_kembali)}'
                                        : null,
                                    suffixStyle: const TextStyle(
                                      color: AppTheme.primary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              ElevatedButton(
                                onPressed: _cart.isEmpty ? null : _submit,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 18,
                                  ),
                                ),
                                child: const Text(
                                  AppConstants.submitTransactionButton,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  Future<void> _submit() async {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    if (bayar < _total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar kurang dari total')),
      );
      return;
    }

    try {
      final nomorTransaksi =
          '${AppConstants.transactionPrefix}${DateTime.now().millisecondsSinceEpoch}';
      final items = _cart
          .map(
            (c) => DetailTransaksi(
              transaksiId: 0,
              obatId: c.obat.id!,
              jumlah: c.jumlah,
              hargaSatuan: c.obat.hargaJual,
              subtotal: c.subtotal,
            ),
          )
          .toList();

      await _transaksiService.createTransaksi(
        nomorTransaksi: nomorTransaksi,
        total: _total,
        bayar: bayar,
        items: items,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan!')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
      if (mounted) {
        context.read<ObatProvider>().load();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

class _CartItemCard extends StatelessWidget {
  final _CartItem item;
  final VoidCallback onDelete;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final String Function(double) formatRp;

  const _CartItemCard({
    required this.item,
    required this.onDelete,
    required this.onIncrement,
    required this.onDecrement,
    required this.formatRp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xs),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.medication_rounded,
              color: AppTheme.primary,
              size: 18,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.obat.nama,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  formatRp(item.obat.hargaJual),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Qty controls
          Row(
            children: [
              _QtyButton(
                icon: Icons.remove_rounded,
                onTap: onDecrement,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.jumlah}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              _QtyButton(
                icon: Icons.add_rounded,
                onTap: onIncrement,
                isPrimary: true,
              ),
            ],
          ),
          const SizedBox(width: 8),
          // Subtotal
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRp(item.subtotal),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: onDelete,
                child: const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 16,
                    color: AppTheme.danger,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: isPrimary ? AppTheme.primary : AppTheme.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 14,
          color: isPrimary ? Colors.white : AppTheme.textSecondary,
        ),
      ),
    );
  }
}
```

## lib/services/backup_service.dart

```dart
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../database/database_helper.dart';
import '../utils/app_constants.dart';

class BackupService {
  Future<String> exportDatabase() async {
    final dbHelper = DatabaseHelper.instance;
    final dbPath = await dbHelper.getDbPath();
    final source = File(dbPath);
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final fileName =
        '${AppConstants.backupFilePrefix}_${DateTime.now().millisecondsSinceEpoch}.db';
    final target = File(p.join(exportDir.path, fileName));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: AppConstants.backupShareText),
    );
  }

  Future<bool> importDatabase(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) return false;

    final dbHelper = DatabaseHelper.instance;
    await dbHelper.closeAndReset();

    final dbPath = await dbHelper.getDbPath();
    final target = File(dbPath);
    await target.writeAsBytes(await source.readAsBytes());

    await dbHelper.database;
    return true;
  }
}
```

## lib/services/kategori_service.dart

```dart
import '../database/database_helper.dart';
import '../models/kategori_obat.dart';

class KategoriService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<KategoriObat>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('kategori_obat', orderBy: 'nama ASC');
    return rows.map((r) => KategoriObat.fromMap(r)).toList();
  }

  Future<int> insert(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.insert('kategori_obat', kategori.toMap()..remove('id'));
  }

  Future<int> update(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.update(
      'kategori_obat',
      kategori.toMap(),
      where: 'id = ?',
      whereArgs: [kategori.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'kategori_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Kategori masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('kategori_obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

## lib/services/laporan_service.dart

```dart
import '../database/database_helper.dart';

class LaporanHarian {
  final String tanggal;
  final double totalPenjualan;
  final int jumlahTransaksi;

  LaporanHarian({
    required this.tanggal,
    required this.totalPenjualan,
    required this.jumlahTransaksi,
  });
}

class ObatTerlaris {
  final String namaObat;
  final int totalTerjual;

  ObatTerlaris({required this.namaObat, required this.totalTerjual});
}

class LaporanService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<LaporanHarian>> getLaporanHarian({
    required DateTime dari,
    required DateTime sampai,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT date(tanggal) as hari, SUM(total) as total, COUNT(*) as jumlah
      FROM transaksi
      WHERE date(tanggal) BETWEEN date(?) AND date(?)
      GROUP BY date(tanggal)
      ORDER BY hari DESC
    ''', [dari.toIso8601String(), sampai.toIso8601String()]);

    return rows
        .map((r) => LaporanHarian(
              tanggal: r['hari'] as String,
              totalPenjualan: (r['total'] as num?)?.toDouble() ?? 0,
              jumlahTransaksi: (r['jumlah'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }

  Future<List<ObatTerlaris>> getObatTerlaris({
    required DateTime dari,
    required DateTime sampai,
    int limit = 5,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.nama as nama, SUM(dt.jumlah) as total
      FROM detail_transaksi dt
      JOIN transaksi t ON dt.transaksi_id = t.id
      JOIN obat o ON dt.obat_id = o.id
      WHERE date(t.tanggal) BETWEEN date(?) AND date(?)
      GROUP BY dt.obat_id
      ORDER BY total DESC
      LIMIT ?
    ''', [dari.toIso8601String(), sampai.toIso8601String(), limit]);

    return rows
        .map((r) => ObatTerlaris(
              namaObat: r['nama'] as String,
              totalTerjual: (r['total'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }
}
```

## lib/services/obat_service.dart

```dart
import '../database/database_helper.dart';
import '../models/obat.dart';

class ObatService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Obat>> getAll({String? keyword, int? kategoriId}) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE (? IS NULL OR o.nama LIKE ?)
        AND (? IS NULL OR o.kategori_id = ?)
      ORDER BY o.nama ASC
    ''',
      [keyword, keyword != null ? '%$keyword%' : null, kategoriId, kategoriId],
    );

    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<Obat?> getById(int id) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.id = ?
    ''',
      [id],
    );

    if (rows.isEmpty) return null;
    return Obat.fromMap(rows.first);
  }

  Future<int> getTotalCount() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as c FROM obat');
    return (result.first['c'] as num).toInt();
  }

  Future<List<Obat>> getLowStock() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.stok_tersedia <= o.stok_minimal
      ORDER BY o.stok_tersedia ASC
    ''');
    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<int> insert(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.insert('obat', obat.toMap()..remove('id'));
  }

  Future<int> update(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.update(
      'obat',
      obat.toMap(),
      where: 'id = ?',
      whereArgs: [obat.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

## lib/services/pin_service.dart

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}
```

## lib/services/spreadsheet_service.dart

```dart
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database_helper.dart';
import '../models/obat.dart';
import '../utils/app_constants.dart';

class SpreadsheetService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getConnectedSpreadsheetPath() async {
    return await _storage.read(key: AppConstants.xlsxPathStorageKey);
  }

  Future<bool> hasConnectedSpreadsheet() async {
    final path = await getConnectedSpreadsheetPath();
    return path != null && path.isNotEmpty && await File(path).exists();
  }

  Future<String?> connectSpreadsheet() async {
    final typeGroup = XTypeGroup(label: 'excel', extensions: ['xlsx']);
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null || file.path.isEmpty) {
      return null;
    }
    await _storage.write(
      key: AppConstants.xlsxPathStorageKey,
      value: file.path,
    );
    return file.path;
  }

  Future<int> importSpreadsheetToDb() async {
    final path = await getConnectedSpreadsheetPath();
    if (path == null || path.isEmpty) {
      throw Exception(AppConstants.noSpreadsheetConnectedMessage);
    }
    final file = File(path);
    if (!await file.exists()) {
      throw Exception('Spreadsheet tidak ditemukan pada path terhubung');
    }

    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    if (excel.tables.isEmpty) {
      throw Exception('Spreadsheet kosong atau tidak valid');
    }

    final sheet = excel.tables.values.first;
    if (sheet.rows.isEmpty) {
      throw Exception('Spreadsheet tidak memiliki data');
    }

    final headerMap = _buildMultiRowHeaderMap(sheet.rows);
    final db = await _dbHelper.database;
    int importedCount = 0;

    final knownUnits = {
      'FLES', 'GR', 'TUBE', 'STRIP', 'SACH', 'TAB', 'TABLET',
      'BOTOL', 'BOX', 'PCS', 'SUPP', 'AMP', 'VIAL', 'KAPLET', 'PIL'
    };

    await db.transaction((txn) async {
      for (var rowIndex = 0; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        // Try headerMap extraction first
        String? nama = _stringAt(row, headerMap, ['nama obat', 'nama barang', 'nama']);
        
        // Fallback: check Col B (index 1) & Col C (index 2)
        final valB = _valueAt(row, 1)?.toString().trim();
        final valC = _valueAt(row, 2)?.toString().trim();

        if (valB != null && knownUnits.contains(valB.toUpperCase()) && valC != null && valC.isNotEmpty) {
          nama = valC;
        } else if (valB != null && valB.isNotEmpty && valB.toUpperCase() != 'TOTAL' && valB.toUpperCase() != 'NO') {
          nama = valB;
        } else if (valC != null && valC.isNotEmpty) {
          nama = valC;
        }

        if (nama == null ||
            nama.isEmpty ||
            nama.toUpperCase() == 'NAMA BARANG' ||
            nama.toUpperCase() == 'NAMA OBAT' ||
            nama.toUpperCase() == 'TOTAL' ||
            nama.toUpperCase() == 'NO') {
          continue;
        }

        String? kodeObat = _stringAt(row, headerMap, ['kode obat', 'kode', 'kode_obat']);
        if (kodeObat == null || kodeObat.isEmpty) {
          kodeObat = 'OBT-${(importedCount + 1).toString().padLeft(4, '0')}';
        }

        final hargaBeli = _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ??
            _doubleFromCol(row, 8) ?? 0;
        final hargaJual = _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ??
            _doubleFromCol(row, 21) ?? 0;
        final sisa = _intAt(row, headerMap, ['sisa', 'stok tersisa', 'stok_tersedia', 'sisa stok', 'stok']) ??
            _intFromCol(row, 6) ?? _intFromCol(row, 22) ?? 0;
        final stokMinimal = _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi = _stringAt(row, headerMap, ['deskripsi', 'satuan']) ??
            (valB != null && knownUnits.contains(valB.toUpperCase()) ? valB : null);

        final existing = await txn.query(
          'obat',
          where: 'kode_obat = ? OR nama = ?',
          whereArgs: [kodeObat, nama],
          limit: 1,
        );

        final values = {
          'nama': nama,
          'kode_obat': kodeObat,
          'kategori_id': 1,
          'supplier_id': null,
          'harga_beli': hargaBeli,
          'harga_jual': hargaJual,
          'stok_minimal': stokMinimal,
          'stok_tersedia': sisa,
          'deskripsi': deskripsi,
          'created_at': DateTime.now().toIso8601String(),
        };

        if (existing.isEmpty) {
          await txn.insert('obat', values);
        } else {
          final existingId = existing.first['id'] as int;
          await txn.update(
            'obat',
            values,
            where: 'id = ?',
            whereArgs: [existingId],
          );
        }
        importedCount++;
      }
    });

    return importedCount;
  }

  Future<String> exportDatabaseToSpreadsheet({String? outputPath}) async {
    final db = await _dbHelper.database;
    final rows = await db.query('obat', orderBy: 'nama ASC');

    final excel = Excel.createExcel();
    final sheetName = excel.tables.keys.first;
    final sheet = excel[sheetName];

    sheet.appendRow([
      'Kode Obat',
      'Nama Obat',
      'Harga Beli',
      'Harga Jual',
      'Stok Tersedia',
      'Stok Minimal',
      'Sisa',
      'Deskripsi',
    ]);

    for (final row in rows) {
      final obat = Obat.fromMap(row);
      sheet.appendRow([
        obat.kodeObat,
        obat.nama,
        obat.hargaBeli,
        obat.hargaJual,
        obat.stokTersedia,
        obat.stokMinimal,
        obat.stokTersedia,
        obat.deskripsi ?? '',
      ]);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw Exception('Gagal membuat file spreadsheet');
    }

    final path = outputPath ?? await getConnectedSpreadsheetPath();
    final targetPath = (path != null && path.isNotEmpty)
        ? path
        : p.join(
            (await getTemporaryDirectory()).path,
            'firdan_farma_export_${DateTime.now().millisecondsSinceEpoch}.xlsx',
          );

    final file = File(targetPath);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> syncDatabaseToSpreadsheet() async {
    if (await hasConnectedSpreadsheet()) {
      await exportDatabaseToSpreadsheet();
    }
  }

  Map<String, int> _buildMultiRowHeaderMap(List<List<Data?>> rows) {
    final map = <String, int>{};
    final maxHeaderRows = rows.length < 5 ? rows.length : 5;
    for (var r = 0; r < maxHeaderRows; r++) {
      final row = rows[r];
      for (var index = 0; index < row.length; index++) {
        final raw = row[index]?.value;
        if (raw == null) continue;
        final key = _normalizeHeader(raw.toString());
        if (key.isEmpty) continue;
        if (!map.containsKey(key)) {
          map[key] = index;
        }
      }
    }
    return map;
  }

  String _normalizeHeader(String value) {
    return value.toLowerCase().trim().replaceAll(RegExp(r'[\s_]+'), ' ');
  }

  String? _stringAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final raw = _valueAt(row, index);
      if (raw == null) continue;
      final text = raw.toString().trim();
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  int? _intAt(List<Data?> row, Map<String, int> headerMap, List<String> keys) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  double? _doubleAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  double? _doubleFromCol(List<Data?> row, int index) {
    final raw = _valueAt(row, index);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  int? _intFromCol(List<Data?> row, int index) {
    final raw = _valueAt(row, index);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  dynamic _valueForKeys(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final value = _valueAt(row, index);
      if (value != null) return value;
    }
    return null;
  }

  dynamic _valueAt(List<Data?> row, int index) {
    if (index < 0 || index >= row.length) return null;
    return row[index]?.value;
  }
}
```

## lib/services/stok_service.dart

```dart
import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/stok.dart';
import '../services/spreadsheet_service.dart';

class StokService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final SpreadsheetService _spreadsheetService = SpreadsheetService();

  Future<List<Stok>> getHistory(int obatId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('stok', where: 'obat_id = ?', whereArgs: [obatId], orderBy: 'tanggal DESC');
    return rows.map((row) => Stok.fromMap(row)).toList();
  }

  Future<int> updateStok({required int obatId, required String jenis, required int jumlah, String? catatan}) async {
    final db = await _dbHelper.database;
    final obatRow = await db.query('obat', where: 'id = ?', whereArgs: [obatId], limit: 1);
    if (obatRow.isEmpty) throw Exception('Obat tidak ditemukan');

    final currentStock = (obatRow.first['stok_tersedia'] as int?) ?? 0;
    if (jenis == 'keluar' && currentStock < jumlah) {
      throw Exception('Stok tidak mencukupi');
    }

    final newStock = jenis == 'masuk' ? currentStock + jumlah : currentStock - jumlah;

    await db.update('obat', {'stok_tersedia': newStock}, where: 'id = ?', whereArgs: [obatId]);
    final result = await db.insert('stok', {
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': DateTime.now().toIso8601String(),
    });

    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error on stock update: $e');
    }

    return result;
  }
}
```

## lib/services/supplier_service.dart

```dart
import '../database/database_helper.dart';
import '../models/supplier.dart';

class SupplierService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Supplier>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('supplier', orderBy: 'nama ASC');
    return rows.map((r) => Supplier.fromMap(r)).toList();
  }

  Future<int> insert(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.insert('supplier', supplier.toMap()..remove('id'));
  }

  Future<int> update(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.update(
      'supplier',
      supplier.toMap(),
      where: 'id = ?',
      whereArgs: [supplier.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'supplier_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Supplier masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('supplier', where: 'id = ?', whereArgs: [id]);
  }
}
```

## lib/services/transaksi_service.dart

```dart
import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';
import '../services/spreadsheet_service.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final SpreadsheetService _spreadsheetService = SpreadsheetService();

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> getTodayCount() async {
    final db = await _dbHelper.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final result = await db.rawQuery(
      "SELECT COUNT(*) as c FROM transaksi WHERE date(tanggal) = date(?)",
      [today],
    );
    return (result.first['c'] as num).toInt();
  }

  Future<List<Map<String, Object?>>> getDetail(int transaksiId) async {
    final db = await _dbHelper.database;
    return db.rawQuery('''
      SELECT dt.*, o.nama as nama_obat
      FROM detail_transaksi dt
      JOIN obat o ON dt.obat_id = o.id
      WHERE dt.transaksi_id = ?
    ''', [transaksiId]);
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;

    final transaksiId = await db.transaction<int>((txn) async {
      final id = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) {
          throw Exception('Obat dengan id ${item.obatId} tidak ditemukan');
        }
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          final namaObat = obatRows.first['nama'] as String? ?? 'obat';
          throw Exception('Stok $namaObat tidak mencukupi (tersisa $currentStock)');
        }

        await txn.insert(
          'detail_transaksi',
          item.toMap()
            ..remove('id')
            ..['transaksi_id'] = id,
        );
        await txn.update(
          'obat',
          {'stok_tersedia': currentStock - item.jumlah},
          where: 'id = ?',
          whereArgs: [item.obatId],
        );
      }

      return id;
    });

    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
    } catch (e) {
      debugPrint('Realtime XLSX sync error on sale transaction: $e');
    }

    return transaksiId;
  }
}
```

## lib/utils/app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const String xlsxPathStorageKey = 'xlsx_path';
  static const String connectSpreadsheetLabel = 'Sambungkan Spreadsheet';
  static const String syncSpreadsheetLabel = 'Sinkronkan Spreadsheet';
  static const String importSpreadsheetLabel = 'Impor Spreadsheet';
  static const String exportSpreadsheetLabel = 'Ekspor Spreadsheet';
  static const String connectedSpreadsheetMessage = 'Spreadsheet terhubung';
  static const String noSpreadsheetConnectedMessage = 'Belum ada spreadsheet terhubung';
  static const String spreadsheetSavedMessage = 'Spreadsheet berhasil disimpan';
  static const String spreadsheetImportedMessage = 'Data spreadsheet berhasil disinkronkan';
  static const String spreadsheetSyncFailedMessage = 'Sinkronisasi spreadsheet gagal';
  static const int pinLength = 6;
  static const int defaultStokMinimal = 5;
  static const String currencySymbol = 'Rp';
  static const String transactionPrefix = 'TRX';

  static const String dashboardTitle = 'Dashboard';
  static const String obatTitle = 'Data Obat';
  static const String stokTitle = 'Stok';
  static const String transaksiTitle = 'Input Transaksi';
  static const String pinSetupTitle = 'Set PIN';
  static const String pinVerifyTitle = 'PIN';
  static const String riwayatTitle = 'Riwayat Transaksi';
  static const String searchObatHint = 'Cari obat';
  static const String noObatData = 'Belum ada data obat';
  static const String noTransactionData = 'Belum ada transaksi';
  static const String pinStatusPrompt = 'Masukkan PIN';
  static const String pinWrongMessage = 'PIN salah';
  static const String pinLabel = 'PIN';
  static const String savePinButton = 'Simpan PIN';
  static const String verifyPinButton = 'Verifikasi PIN';
  static const String submitTransactionButton = 'Simpan Transaksi';
  static const String addToCartButton = 'Tambah';
  static const String closeButton = 'Tutup';
  static const String editButton = 'Edit';
  static const String cancelButton = 'Batal';
  static const String saveButton = 'Simpan';
}
```

## lib/utils/theme.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // Core palette — dark-neutral dengan aksen hijau apotek
  static const Color primary = Color(0xFF00C897);
  static const Color primaryDark = Color(0xFF00A37A);
  static const Color secondary = Color(0xFF0A0A0A);
  static const Color accent = Color(0xFF6C63FF);
  static const Color danger = Color(0xFFFF4D4D);
  static const Color warning = Color(0xFFFFA726);
  static const Color success = Color(0xFF00C897);

  // Backgrounds
  static const Color background = Color(0xFFF8F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F4F8);
  static const Color cardBg = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF0A0A0A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFFADB5BD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Border
  static const Color borderLight = Color(0xFFE8ECF0);
  static const Color borderFocus = primary;

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: primary,
        onPrimary: Colors.white,
        secondary: accent,
        onSecondary: Colors.white,
        error: danger,
        onError: Colors.white,
        surface: surface,
        onSurface: textPrimary,
        primaryContainer: primary.withValues(alpha: 0.12),
        onPrimaryContainer: primaryDark,
        secondaryContainer: accent.withValues(alpha: 0.12),
        onSecondaryContainer: accent,
        surfaceContainerHighest: surfaceVariant,
        outline: borderLight,
        outlineVariant: borderLight,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: textPrimary),
        actionsIconTheme: IconThemeData(color: textSecondary),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        elevation: 0,
        height: 70,
        indicatorColor: primary.withValues(alpha: 0.12),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: primary,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primary, size: 22);
          }
          return const IconThemeData(color: textSecondary, size: 22);
        }),
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: borderLight, width: 1),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: borderLight,
          disabledForegroundColor: textTertiary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          shadowColor: Colors.transparent,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: const BorderSide(color: primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: CircleBorder(),
        extendedPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 0),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: borderLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: danger, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: danger, width: 1.5),
        ),
        labelStyle: const TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: const TextStyle(color: textTertiary, fontSize: 14),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
      ),
      dividerTheme: const DividerThemeData(
        color: borderLight,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: secondary,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 8,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.3,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 14,
          color: textSecondary,
          height: 1.5,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceVariant,
        selectedColor: primary.withValues(alpha: 0.12),
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: textPrimary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: textPrimary,
          letterSpacing: -1,
        ),
        displayMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        headlineLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.3,
        ),
        headlineMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.2,
        ),
        titleLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          letterSpacing: -0.2,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        titleSmall: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(fontSize: 15, color: textPrimary, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, color: textPrimary, height: 1.5),
        bodySmall: TextStyle(fontSize: 12, color: textSecondary, height: 1.4),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textSecondary,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: textTertiary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class AppSpacing {
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

/// Helper widget untuk animasi list item masuk secara berurutan
class AnimatedListItem extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;

  const AnimatedListItem({
    super.key,
    required this.child,
    required this.index,
    this.delay = const Duration(milliseconds: 50),
  });

  @override
  State<AnimatedListItem> createState() => _AnimatedListItemState();
}

class _AnimatedListItemState extends State<AnimatedListItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(widget.delay * widget.index, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Card modern dengan hover effect
class AppCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;
  final BorderRadius? borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.color,
    this.borderColor,
    this.borderRadius,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
    _scaleAnim = _scaleController;
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? BorderRadius.circular(20);
    return GestureDetector(
      onTapDown: widget.onTap != null ? (_) => _scaleController.reverse() : null,
      onTapUp: widget.onTap != null
          ? (_) {
              _scaleController.forward();
              widget.onTap!();
            }
          : null,
      onTapCancel: widget.onTap != null ? () => _scaleController.forward() : null,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          decoration: BoxDecoration(
            color: widget.color ?? AppTheme.surface,
            borderRadius: radius,
            border: Border.all(
              color: widget.borderColor ?? AppTheme.borderLight,
              width: 1,
            ),
          ),
          child: Padding(
            padding: widget.padding ?? const EdgeInsets.all(AppSpacing.md),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
```

## lib/widgets/pin_gate.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/pin_service.dart';
import '../utils/app_constants.dart';
import '../utils/theme.dart';

class PinGate extends StatefulWidget {
  final Widget child;
  const PinGate({super.key, required this.child});

  @override
  State<PinGate> createState() => _PinGateState();
}

class _PinGateState extends State<PinGate>
    with SingleTickerProviderStateMixin {
  final _pinService = PinService();
  String _pin = '';
  bool _unlocked = false;
  bool _isError = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10, end: 10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10, end: -8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8, end: 8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8, end: 0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeController, curve: Curves.linear));
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKeyPress(String digit) {
    HapticFeedback.lightImpact();
    if (_pin.length >= AppConstants.pinLength) return;
    setState(() {
      _pin += digit;
      _isError = false;
    });
    if (_pin.length == AppConstants.pinLength) {
      _verify();
    }
  }

  void _onDelete() {
    HapticFeedback.lightImpact();
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _verify() async {
    final valid = await _pinService.verifyPin(_pin);
    if (!mounted) return;
    if (valid) {
      setState(() => _unlocked = true);
    } else {
      HapticFeedback.mediumImpact();
      _shakeController.forward(from: 0);
      setState(() {
        _isError = true;
        _pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked) return widget.child;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.lock_rounded,
                  color: AppTheme.primary,
                  size: 34,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Text(
                'Verifikasi PIN',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  _isError
                      ? 'PIN salah, coba lagi'
                      : 'Halaman ini khusus owner',
                  key: ValueKey(_isError),
                  style: TextStyle(
                    fontSize: 13,
                    color: _isError ? AppTheme.danger : AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // PIN dots
              AnimatedBuilder(
                animation: _shakeAnim,
                builder: (context, child) => Transform.translate(
                  offset: Offset(_shakeAnim.value, 0),
                  child: child,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(AppConstants.pinLength, (i) {
                    final filled = i < _pin.length;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isError
                            ? AppTheme.danger
                            : filled
                                ? AppTheme.primary
                                : AppTheme.borderLight,
                        border: Border.all(
                          color: _isError
                              ? AppTheme.danger
                              : filled
                                  ? AppTheme.primary
                                  : AppTheme.textTertiary,
                          width: 1.5,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Numpad
              _buildNumpad(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumpad() {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];

    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map((key) {
              if (key.isEmpty) return const SizedBox(width: 80, height: 72);
              if (key == 'del') {
                return _NumKeyGate(
                  onTap: _onDelete,
                  child: const Icon(
                    Icons.backspace_outlined,
                    size: 22,
                    color: AppTheme.textSecondary,
                  ),
                );
              }
              return _NumKeyGate(
                label: key,
                onTap: () => _onKeyPress(key),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

class _NumKeyGate extends StatefulWidget {
  final String? label;
  final Widget? child;
  final VoidCallback onTap;

  const _NumKeyGate({this.label, this.child, required this.onTap});

  @override
  State<_NumKeyGate> createState() => _NumKeyGateState();
}

class _NumKeyGateState extends State<_NumKeyGate>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0.9,
      upperBound: 1.0,
      value: 1.0,
    );
    _scale = _ctrl;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.forward();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.forward(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 80,
          height: 72,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderLight, width: 1),
          ),
          child: Center(
            child: widget.child ??
                Text(
                  widget.label!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
```

## prd.md

```markdown
# Product Requirements Document (PRD)

Project: Apotek Firdan Farma
Versi: 1.0
Tanggal: 2026-08-06
Penulis: Tim Produk

## 1. Ringkasan Eksekutif

Aplikasi "Apotek Firdan Farma" adalah aplikasi manajemen apotek berbasis Flutter yang membantu apotek skala kecil-menengah mengelola katalog obat, stok, supplier, transaksi penjualan, laporan, dan backup data. Aplikasi ditargetkan untuk perangkat Android dan Web, menyediakan antarmuka kasir sederhana, manajemen inventori, dan laporan untuk akuntansi dan pelaporan inventori.

## 2. Tujuan dan Sasaran

- Menyediakan sistem inventaris obat yang mudah digunakan.
- Mempermudah pencatatan transaksi penjualan dan penerimaan supplier.
- Menyediakan laporan stok, penjualan, dan laba/rugi sederhana.
- Menjamin keamanan akses (PIN) dan kemampuan backup/restore data.
- Mendukung operasi offline dasar (lokal DB) dengan opsi ekspor spreadsheet.

## 3. Ruang Lingkup

Fitur yang disertakan pada fase awal (MVP):

- Manajemen obat: tambah/edit/hapus obat, kategori.
- Manajemen stok: penambahan stok dari supplier, pengurangan saat transaksi.
- Transaksi penjualan: kasir, cetak ringkas/struk, simpan detail transaksi.
- Supplier: CRUD supplier dan pencatatan pembelian.
- Laporan: stok tersedia, laporan penjualan per periode, laporan transaksi.
- Autentikasi sederhana: PIN gate untuk akses aplikasi.
- Backup & Restore: ekspor/import data (lokal/file/spreadsheet).

Fitur di luar ruang lingkup MVP:

- Integrasi pembayaran gateway online.
- Multi-user sinkronisasi cloud real-time.
- Pembukuan akuntansi penuh (hanya ringkasan laporan saja).

## 4. Target Pengguna

- Pemilik apotek kecil sampai menengah.
- Kasir yang melakukan transaksi harian.
- Manajer inventori yang mengawasi stok dan pemesanan.
- Akuntan kecil yang memerlukan laporan penjualan dan stok.

## 5. Asumsi & Batasan

- Aplikasi berjalan pada perangkat Android (prioritas) dan Web.
- Data utama disimpan lokal (SQLite/room-equivalent via Flutter plugin).
- Pengguna menghadapi konektivitas internet terbatas; backup/ekspor diperlukan.
- Aplikasi harus tetap ringan dan mudah dipakai tanpa pelatihan intensif.

## 6. Istilah Glossary

- Obat: item yang dijual di apotek.
- Stok: jumlah fisik obat yang tersedia.
- Transaksi: penjualan yang mencatat detail item, qty, harga.
- Supplier: pemasok obat.

## 7. Fitur Utama (Rinci)

- Manajemen Obat
  - CRUD data obat: nama, kategori, harga jual, harga beli, kode, stok awal, satuan.
  - Pencarian dan filter berdasarkan kategori atau nama.
- Kategori Obat
  - CRUD kategori untuk mengelompokkan obat.
- Stok & Penerimaan
  - Pencatatan penerimaan barang dari supplier (qty, harga beli, tanggal).
  - Penyesuaian stok manual (stock opname).
- Transaksi Penjualan
  - Tambah item ke keranjang, hitung otomatis total dan pajak jika ada.
  - Simpan transaksi lengkap dengan `DetailTransaksi` (item-level).
  - Fungsi returan dan pembatalan transaksi (MVP: pembatalan sederhana).
- Supplier
  - CRUD supplier, informasi kontak dasar.
- Laporan & Export
  - Laporan stok (tersedia, minimum), laporan penjualan per hari/minggu/bulan.
  - Ekspor laporan ke CSV/Spreadsheet.
- Keamanan & Akses
  - PIN Gate (`pin_gate.dart`) untuk membuka aplikasi.
  - Pembatasan akses ke fitur sensitif (contoh: penghapusan data).
- Backup & Restore
  - Backup data lokal ke file; restore dari file.
  - Integrasi sederhana dengan `spreadsheet_service.dart` untuk ekspor.

## 8. User Stories (Contoh)

- Sebagai kasir, saya ingin menambahkan item ke transaksi sehingga saya bisa memproses penjualan.
- Sebagai manajer inventori, saya ingin mencatat penerimaan dari supplier sehingga stok diperbarui.
- Sebagai pemilik, saya ingin melihat laporan penjualan harian sehingga saya dapat memantau pendapatan.
- Sebagai pengguna, saya ingin melakukan backup data sehingga data aman bila perangkat rusak.

## 9. Alur Pengguna (High-level)

1. Buka aplikasi → Masuk lewat PIN.
2. Dashboard menampilkan ringkasan stok rendah dan omset hari ini.
3. Kasir memilih `Transaksi` → tambah obat ke keranjang → bayar → simpan transaksi.
4. Manajer menambahkan `Penerimaan` untuk supplier → stok terupdate.
5. Pemilik men-download laporan dan/atau melakukan backup data.

## 10. Model Data (Entitas Utama)

Berdasarkan kode di `lib/models`:

- `Obat` (id, nama, kode, kategoriId, hargaBeli, hargaJual, satuan, stok)
- `KategoriObat` (id, nama)
- `Supplier` (id, nama, kontak)
- `Stok` / `StokAdjustment` (id, obatId, qty, tipe, keterangan, tanggal)
- `Transaksi` (id, tanggal, total, metodePembayaran, list<DetailTransaksi>)
- `DetailTransaksi` (transaksiId, obatId, qty, hargaSatuan, subtotal)

Catatan: Pastikan skema basis data konsisten dengan `database_helper.dart`.

## 11. Arsitektur & Komponen

- Platform: Flutter (single codebase) — target Android & Web.
- Lapisan data: SQLite lokal melalui helper (`database_helper.dart`).
- Lapisan layanan: service classes di `lib/services/*_service.dart` (obat, stok, transaksi, backup, supplier, laporan).
- State management: saat ini menggunakan provider (`lib/providers/obat_provider.dart`) — pertahankan untuk konsistensi.
- UI: layar modular di `lib/screens/*` dan widget di `lib/widgets/*`.

## 12. Spesifikasi API Internal / Contract Layanan

- `ObatService`:
  - `List<Obat> getAll()`
  - `Obat getById(id)`
  - `insert/update/delete` methods
- `StokService`:
  - `adjustStock(obatId, qty, reason)`
  - `recordReceipt(supplierId, items)`
- `TransaksiService`:
  - `createTransaction(Transaksi t)`
  - `getTransactions(filter)`
- `BackupService`:
  - `exportToFile()`
  - `importFromFile(file)`
- `SpreadsheetService`:
  - `exportReport(reportType, params)`

(Implementasi actual lihat `lib/services/*.dart`)

## 13. Non-Functional Requirements

- Keamanan: PIN minimal 4 digit; enkripsi lokal sensitif jika memungkinkan.
- Ketersediaan: Fungsi dasar (transaksi, stok) harus dapat berjalan offline.
- Performa: Respon UI < 300ms untuk operasi CRUD sederhana.
- Skalabilitas: Mendukung katalog hingga ~10.000 item tanpa degradasi signifikan.
- Internasionalisasi: Bahasa utama Bahasa Indonesia; siap tambahan bahasa.
- Backup: Backup manual tersedia; ukuran file backup sebaiknya < 50MB untuk dataset kecil.

## 14. Acceptance Criteria (Kriteria Penerimaan)

- Bisa membuat, mengubah, menghapus obat dan kategori.
- Stok meningkat saat pencatatan penerimaan dan menurun saat transaksi.
- Transaksi tersimpan dengan detail item dan total yang sesuai.
- Laporan penjualan dan stok dapat dihasilkan untuk rentang tanggal.
- Pengguna dapat melakukan backup dan restore data berhasil.
- PIN Gate meminta PIN saat membuka aplikasi dan memblokir akses jika salah.

## 15. Roadmap & Milestones

- Milestone 1 (MVP) — 2 minggu
  - CRUD Obat, Kategori, Supplier
  - Transaksi penjualan dasar
  - Stok penerimaan dan penyesuaian
  - PIN Gate
- Milestone 2 — 2 minggu
  - Laporan dasar (penjualan, stok)
  - Export CSV / Spreadsheet
  - Backup & Restore
- Milestone 3 — 2 minggu
  - UX polish, search & filter, print struk sederhana
  - Bugfix & testing

## 16. Risiko & Mitigasi

- Risiko: Kehilangan data bila backup tidak berjalan.
  - Mitigasi: Validasi backup setelah ekspor, panduan restore, dan opsi ekspor manual.
- Risiko: Kesalahan input stok (human error).
  - Mitigasi: Batasi fitur hapus otomatis; tambahkan konfirmasi dan log audit perubahan stok.
- Risiko: Skalabilitas saat jumlah item besar.
  - Mitigasi: Pagination, index pada DB, dan optimisasi query.

## 17. KPI & Metrics

- Waktu rata-rata transaksi (goal: < 1 menit per transaksi).
- Jumlah transaksi per hari.
- Persentase stok yang mengalami selisih saat stock opname.
- Jumlah backup yang berhasil dibuat per minggu.

## 18. Testing & QA

- Unit tests untuk service utama (database operations, transaksi logic).
- Integration tests: skenario penuh (terima barang → transaksi → laporan).
- Manual QA: uji pada perangkat Android low-end dan browser Web.

## 19. Dokumentasi & Support

- README harus mencakup cara build untuk Android dan Web, serta panduan backup/restore.
- Panduan pengguna singkat di dalam aplikasinya (help screen).

## 20. Lampiran: Peta File Penting

- `lib/main.dart` — entry aplikasi.
- `lib/database/database_helper.dart` — skema DB.
- `lib/models/` — model entitas (Obat, Transaksi, Stok, Supplier, Kategori).
- `lib/services/` — logika bisnis dan operasi DB.
- `lib/providers/obat_provider.dart` — state management contoh.
- `lib/widgets/pin_gate.dart` — implementasi PIN gate.

---

Catatan: Dokumen PRD ini disusun berdasarkan struktur proyek yang ada pada repository. Jika Anda ingin penyesuaian (mis. menambahkan modul online sync, multi-user, atau integrasi POS printer), beri tahu saya agar saya perbarui PRD dan tambahkan spesifikasi teknis lebih rinci.
```

## pubspec.lock

```text
# Generated by pub
# See https://dart.dev/tools/pub/glossary#lockfile
packages:
  archive:
    dependency: transitive
    description:
      name: archive
      sha256: cb6a278ef2dbb298455e1a713bda08524a175630ec643a242c399c932a0a1f7d
      url: "https://pub.dev"
    source: hosted
    version: "3.6.1"
  args:
    dependency: transitive
    description:
      name: args
      sha256: d0481093c50b1da8910eb0bb301626d4d8eb7284aa739614d2b394ee09e3ea04
      url: "https://pub.dev"
    source: hosted
    version: "2.7.0"
  async:
    dependency: transitive
    description:
      name: async
      sha256: e2eb0491ba5ddb6177742d2da23904574082139b07c1e33b8503b9f46f3e1a37
      url: "https://pub.dev"
    source: hosted
    version: "2.13.1"
  boolean_selector:
    dependency: transitive
    description:
      name: boolean_selector
      sha256: "8aab1771e1243a5063b8b0ff68042d67334e3feab9e95b9490f9a6ebf73b42ea"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.2"
  characters:
    dependency: transitive
    description:
      name: characters
      sha256: faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b
      url: "https://pub.dev"
    source: hosted
    version: "1.4.1"
  clock:
    dependency: transitive
    description:
      name: clock
      sha256: fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b
      url: "https://pub.dev"
    source: hosted
    version: "1.1.2"
  code_assets:
    dependency: transitive
    description:
      name: code_assets
      sha256: bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8
      url: "https://pub.dev"
    source: hosted
    version: "1.2.1"
  collection:
    dependency: transitive
    description:
      name: collection
      sha256: "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76"
      url: "https://pub.dev"
    source: hosted
    version: "1.19.1"
  cross_file:
    dependency: transitive
    description:
      name: cross_file
      sha256: "92c9c43c383bfa1c32079d3bc492d55d6d4318044b7b47edaff8971cbb555c51"
      url: "https://pub.dev"
    source: hosted
    version: "0.3.5+4"
  crypto:
    dependency: transitive
    description:
      name: crypto
      sha256: c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf
      url: "https://pub.dev"
    source: hosted
    version: "3.0.7"
  cupertino_icons:
    dependency: "direct main"
    description:
      name: cupertino_icons
      sha256: "41e005c33bd814be4d3096aff55b1908d419fde52ca656c8c47719ec745873cd"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.9"
  equatable:
    dependency: transitive
    description:
      name: equatable
      sha256: "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.0"
  excel:
    dependency: "direct main"
    description:
      name: excel
      sha256: f6a76fff6ac14f48fd44a6528e72705965e02cbc593e00427ab1d9a9f5d3bffa
      url: "https://pub.dev"
    source: hosted
    version: "2.1.0"
  fake_async:
    dependency: transitive
    description:
      name: fake_async
      sha256: "5368f224a74523e8d2e7399ea1638b37aecfca824a3cc4dfdf77bf1fa905ac44"
      url: "https://pub.dev"
    source: hosted
    version: "1.3.3"
  ffi:
    dependency: transitive
    description:
      name: ffi
      sha256: "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  file:
    dependency: transitive
    description:
      name: file
      sha256: a3b4f84adafef897088c160faf7dfffb7696046cb13ae90b508c2cbc95d3b8d4
      url: "https://pub.dev"
    source: hosted
    version: "7.0.1"
  file_selector:
    dependency: "direct main"
    description:
      name: file_selector
      sha256: bd15e43e9268db636b53eeaca9f56324d1622af30e5c34d6e267649758c84d9a
      url: "https://pub.dev"
    source: hosted
    version: "1.1.0"
  file_selector_android:
    dependency: transitive
    description:
      name: file_selector_android
      sha256: "89243030ea4b3463fb402b44d5eeacc4ccb1c46a88870cb2a5080d693200c1ed"
      url: "https://pub.dev"
    source: hosted
    version: "0.5.2+6"
  file_selector_ios:
    dependency: transitive
    description:
      name: file_selector_ios
      sha256: e2ecf2885c121691ce13b60db3508f53c01f869fb6e8dc5c1cfa771e4c46aeca
      url: "https://pub.dev"
    source: hosted
    version: "0.5.3+5"
  file_selector_linux:
    dependency: transitive
    description:
      name: file_selector_linux
      sha256: "2567f398e06ac72dcf2e98a0c95df2a9edd03c2c2e0cacd4780f20cdf56263a0"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.4"
  file_selector_macos:
    dependency: transitive
    description:
      name: file_selector_macos
      sha256: "5e0bbe9c312416f1787a68259ea1505b52f258c587f12920422671807c4d618a"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.5"
  file_selector_platform_interface:
    dependency: transitive
    description:
      name: file_selector_platform_interface
      sha256: "35e0bd61ebcdb91a3505813b055b09b79dfdc7d0aee9c09a7ba59ae4bb13dc85"
      url: "https://pub.dev"
    source: hosted
    version: "2.7.0"
  file_selector_web:
    dependency: transitive
    description:
      name: file_selector_web
      sha256: "73181fbc5257776d8ecaa6a94ab3c8e920ad143b9132a6d984a9271dfc6928d3"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.5"
  file_selector_windows:
    dependency: transitive
    description:
      name: file_selector_windows
      sha256: "62197474ae75893a62df75939c777763d39c2bc5f73ce5b88497208bc269abfd"
      url: "https://pub.dev"
    source: hosted
    version: "0.9.3+5"
  fixnum:
    dependency: transitive
    description:
      name: fixnum
      sha256: b6dc7065e46c974bc7c5f143080a6764ec7a4be6da1285ececdc37be96de53be
      url: "https://pub.dev"
    source: hosted
    version: "1.1.1"
  flutter:
    dependency: "direct main"
    description: flutter
    source: sdk
    version: "0.0.0"
  flutter_lints:
    dependency: "direct dev"
    description:
      name: flutter_lints
      sha256: "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1"
      url: "https://pub.dev"
    source: hosted
    version: "6.0.0"
  flutter_secure_storage:
    dependency: "direct main"
    description:
      name: flutter_secure_storage
      sha256: "7686b1d6a29985dcbb808c59518226e603e3bfa7c0ddfd1a0d00e4cda77c868e"
      url: "https://pub.dev"
    source: hosted
    version: "10.3.1"
  flutter_secure_storage_darwin:
    dependency: transitive
    description:
      name: flutter_secure_storage_darwin
      sha256: "82329fa5cdf343773b1b6897dea959105a29f092454259edff92f9f6637e8149"
      url: "https://pub.dev"
    source: hosted
    version: "0.3.2"
  flutter_secure_storage_linux:
    dependency: transitive
    description:
      name: flutter_secure_storage_linux
      sha256: a5f35ddab43cf5c8215d2feb4ce1957851f28c5c37e6f04335066a0602087bf5
      url: "https://pub.dev"
    source: hosted
    version: "3.0.1"
  flutter_secure_storage_platform_interface:
    dependency: transitive
    description:
      name: flutter_secure_storage_platform_interface
      sha256: "06686df417f34fe9f963ed217b7fdce250e2f637ddd6c374d7eb054549770633"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.2"
  flutter_secure_storage_web:
    dependency: transitive
    description:
      name: flutter_secure_storage_web
      sha256: "073a62b3aeb866ab4ce795f960413948e51e5a42a9b0c8333b6daf5bb3208a1c"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.1"
  flutter_secure_storage_windows:
    dependency: transitive
    description:
      name: flutter_secure_storage_windows
      sha256: "3b7c8e068875dfd46719ff57c90d8c459c87f2302ed6b00ff006b3c9fcad1613"
      url: "https://pub.dev"
    source: hosted
    version: "4.1.0"
  flutter_test:
    dependency: "direct dev"
    description: flutter
    source: sdk
    version: "0.0.0"
  flutter_web_plugins:
    dependency: transitive
    description: flutter
    source: sdk
    version: "0.0.0"
  hooks:
    dependency: transitive
    description:
      name: hooks
      sha256: "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.2"
  http:
    dependency: transitive
    description:
      name: http
      sha256: "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412"
      url: "https://pub.dev"
    source: hosted
    version: "1.6.0"
  http_parser:
    dependency: transitive
    description:
      name: http_parser
      sha256: "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571"
      url: "https://pub.dev"
    source: hosted
    version: "4.1.2"
  intl:
    dependency: "direct main"
    description:
      name: intl
      sha256: "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867"
      url: "https://pub.dev"
    source: hosted
    version: "0.20.3"
  jni:
    dependency: transitive
    description:
      name: jni
      sha256: "5bc9a9daac5ccfbd6a758377600b9f7fdce13d93f26e8012a8941014a5d978d1"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.2"
  jni_flutter:
    dependency: transitive
    description:
      name: jni_flutter
      sha256: "7b717011ea40d04fd47c2731d3d1d36eb99eba3435c2753d62489e8c3c9991d5"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.2"
  jni_util:
    dependency: transitive
    description:
      name: jni_util
      sha256: "1ba86da04a5f2bf18fde2edb235587e70c5b0fc5bd4ba955f46b00942c3fc35f"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.0"
  leak_tracker:
    dependency: transitive
    description:
      name: leak_tracker
      sha256: "33e2e26bdd85a0112ec15400c8cbffea70d0f9c3407491f672a2fad47915e2de"
      url: "https://pub.dev"
    source: hosted
    version: "11.0.2"
  leak_tracker_flutter_testing:
    dependency: transitive
    description:
      name: leak_tracker_flutter_testing
      sha256: "1dbc140bb5a23c75ea9c4811222756104fbcd1a27173f0c34ca01e16bea473c1"
      url: "https://pub.dev"
    source: hosted
    version: "3.0.10"
  leak_tracker_testing:
    dependency: transitive
    description:
      name: leak_tracker_testing
      sha256: "8d5a2d49f4a66b49744b23b018848400d23e54caf9463f4eb20df3eb8acb2eb1"
      url: "https://pub.dev"
    source: hosted
    version: "3.0.2"
  lints:
    dependency: transitive
    description:
      name: lints
      sha256: "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.0"
  logging:
    dependency: transitive
    description:
      name: logging
      sha256: c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61
      url: "https://pub.dev"
    source: hosted
    version: "1.3.0"
  matcher:
    dependency: transitive
    description:
      name: matcher
      sha256: dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861
      url: "https://pub.dev"
    source: hosted
    version: "0.12.19"
  material_color_utilities:
    dependency: transitive
    description:
      name: material_color_utilities
      sha256: "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b"
      url: "https://pub.dev"
    source: hosted
    version: "0.13.0"
  meta:
    dependency: transitive
    description:
      name: meta
      sha256: "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394"
      url: "https://pub.dev"
    source: hosted
    version: "1.17.0"
  mime:
    dependency: transitive
    description:
      name: mime
      sha256: "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6"
      url: "https://pub.dev"
    source: hosted
    version: "2.0.0"
  nested:
    dependency: transitive
    description:
      name: nested
      sha256: "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20"
      url: "https://pub.dev"
    source: hosted
    version: "1.0.0"
  objective_c:
    dependency: transitive
    description:
      name: objective_c
      sha256: b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e
      url: "https://pub.dev"
    source: hosted
    version: "9.5.0"
  package_config:
    dependency: transitive
    description:
      name: package_config
      sha256: ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d
      url: "https://pub.dev"
    source: hosted
    version: "3.0.0"
  path:
    dependency: "direct main"
    description:
      name: path
      sha256: "75cca69d1490965be98c73ceaea117e8a04dd21217b37b292c9ddbec0d955bc5"
      url: "https://pub.dev"
    source: hosted
    version: "1.9.1"
  path_provider:
    dependency: "direct main"
    description:
      name: path_provider
      sha256: a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825
      url: "https://pub.dev"
    source: hosted
    version: "2.1.6"
  path_provider_android:
    dependency: transitive
    description:
      name: path_provider_android
      sha256: "69cbd515a62b94d32a7944f086b2f82b4ac40a1d45bebfc00813a430ab2dabcd"
      url: "https://pub.dev"
    source: hosted
    version: "2.3.1"
  path_provider_foundation:
    dependency: transitive
    description:
      name: path_provider_foundation
      sha256: "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699"
      url: "https://pub.dev"
    source: hosted
    version: "2.6.0"
  path_provider_linux:
    dependency: transitive
    description:
      name: path_provider_linux
      sha256: "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.2"
  path_provider_platform_interface:
    dependency: transitive
    description:
      name: path_provider_platform_interface
      sha256: "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.3"
  path_provider_windows:
    dependency: transitive
    description:
      name: path_provider_windows
      sha256: bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7
      url: "https://pub.dev"
    source: hosted
    version: "2.3.0"
  petitparser:
    dependency: transitive
    description:
      name: petitparser
      sha256: "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675"
      url: "https://pub.dev"
    source: hosted
    version: "7.0.2"
  platform:
    dependency: transitive
    description:
      name: platform
      sha256: "5d6b1b0036a5f331ebc77c850ebc8506cbc1e9416c27e59b439f917a902a4984"
      url: "https://pub.dev"
    source: hosted
    version: "3.1.6"
  plugin_platform_interface:
    dependency: transitive
    description:
      name: plugin_platform_interface
      sha256: "4820fbfdb9478b1ebae27888254d445073732dae3d6ea81f0b7e06d5dedc3f02"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.8"
  provider:
    dependency: "direct main"
    description:
      name: provider
      sha256: "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.5+1"
  pub_semver:
    dependency: transitive
    description:
      name: pub_semver
      sha256: "5bfcf68ca79ef689f8990d1160781b4bad40a3bd5e5218ad4076ddb7f4081585"
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  record_use:
    dependency: transitive
    description:
      name: record_use
      sha256: "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed"
      url: "https://pub.dev"
    source: hosted
    version: "0.6.0"
  share_plus:
    dependency: "direct main"
    description:
      name: share_plus
      sha256: "223873d106614442ea6f20db5a038685cc5b32a2fba81cdecaefbbae0523f7fa"
      url: "https://pub.dev"
    source: hosted
    version: "12.0.2"
  share_plus_platform_interface:
    dependency: transitive
    description:
      name: share_plus_platform_interface
      sha256: "88023e53a13429bd65d8e85e11a9b484f49d4c190abbd96c7932b74d6927cc9a"
      url: "https://pub.dev"
    source: hosted
    version: "6.1.0"
  sky_engine:
    dependency: transitive
    description: flutter
    source: sdk
    version: "0.0.0"
  source_span:
    dependency: transitive
    description:
      name: source_span
      sha256: "56a02f1f4cd1a2d96303c0144c93bd6d909eea6bee6bf5a0e0b685edbd4c47ab"
      url: "https://pub.dev"
    source: hosted
    version: "1.10.2"
  sqflite:
    dependency: "direct main"
    description:
      name: sqflite
      sha256: "564cfed0746fe53140c23b70b308e045c3b31f17778f2f326ccb7d804ea0250a"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2+1"
  sqflite_android:
    dependency: transitive
    description:
      name: sqflite_android
      sha256: "881e28efdcc9950fd8e9bb42713dcf1103e62a2e7168f23c9338d82db13dec40"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2+3"
  sqflite_common:
    dependency: transitive
    description:
      name: sqflite_common
      sha256: "1581ffbf7a0e333b380d6a30737d78516b826cb35beb7fb0bf8a3ea0c678b465"
      url: "https://pub.dev"
    source: hosted
    version: "2.5.8"
  sqflite_darwin:
    dependency: transitive
    description:
      name: sqflite_darwin
      sha256: "279832e5cde3fe99e8571879498c9211f3ca6391b0d818df4e17d9fff5c6ccb3"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.2"
  sqflite_platform_interface:
    dependency: transitive
    description:
      name: sqflite_platform_interface
      sha256: "8dd4515c7bdcae0a785b0062859336de775e8c65db81ae33dd5445f35be61920"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.0"
  stack_trace:
    dependency: transitive
    description:
      name: stack_trace
      sha256: "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1"
      url: "https://pub.dev"
    source: hosted
    version: "1.12.1"
  stream_channel:
    dependency: transitive
    description:
      name: stream_channel
      sha256: "969e04c80b8bcdf826f8f16579c7b14d780458bd97f56d107d3950fdbeef059d"
      url: "https://pub.dev"
    source: hosted
    version: "2.1.4"
  string_scanner:
    dependency: transitive
    description:
      name: string_scanner
      sha256: "921cd31725b72fe181906c6a94d987c78e3b98c2e205b397ea399d4054872b43"
      url: "https://pub.dev"
    source: hosted
    version: "1.4.1"
  synchronized:
    dependency: transitive
    description:
      name: synchronized
      sha256: "63896c27e81b28f8cb4e69ead0d3e8f03f1d1e5fc531a3e579cabed6a2c7c9e5"
      url: "https://pub.dev"
    source: hosted
    version: "3.4.0+1"
  term_glyph:
    dependency: transitive
    description:
      name: term_glyph
      sha256: "7f554798625ea768a7518313e58f83891c7f5024f88e46e7182a4558850a4b8e"
      url: "https://pub.dev"
    source: hosted
    version: "1.2.2"
  test_api:
    dependency: transitive
    description:
      name: test_api
      sha256: "8161c84903fd860b26bfdefb7963b3f0b68fee7adea0f59ef805ecca346f0c7a"
      url: "https://pub.dev"
    source: hosted
    version: "0.7.10"
  typed_data:
    dependency: transitive
    description:
      name: typed_data
      sha256: f9049c039ebfeb4cf7a7104a675823cd72dba8297f264b6637062516699fa006
      url: "https://pub.dev"
    source: hosted
    version: "1.4.0"
  url_launcher_linux:
    dependency: transitive
    description:
      name: url_launcher_linux
      sha256: d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a
      url: "https://pub.dev"
    source: hosted
    version: "3.2.2"
  url_launcher_platform_interface:
    dependency: transitive
    description:
      name: url_launcher_platform_interface
      sha256: "552f8a1e663569be95a8190206a38187b531910283c3e982193e4f2733f01029"
      url: "https://pub.dev"
    source: hosted
    version: "2.3.2"
  url_launcher_web:
    dependency: transitive
    description:
      name: url_launcher_web
      sha256: "85c81589622fbc87c1c683aaea164d3604a7777495a79d91e39ffcdec39ddb34"
      url: "https://pub.dev"
    source: hosted
    version: "2.4.3"
  url_launcher_windows:
    dependency: transitive
    description:
      name: url_launcher_windows
      sha256: "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f"
      url: "https://pub.dev"
    source: hosted
    version: "3.1.5"
  uuid:
    dependency: transitive
    description:
      name: uuid
      sha256: "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd"
      url: "https://pub.dev"
    source: hosted
    version: "4.6.0"
  vector_math:
    dependency: transitive
    description:
      name: vector_math
      sha256: d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b
      url: "https://pub.dev"
    source: hosted
    version: "2.2.0"
  vm_service:
    dependency: transitive
    description:
      name: vm_service
      sha256: "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360"
      url: "https://pub.dev"
    source: hosted
    version: "15.2.0"
  web:
    dependency: transitive
    description:
      name: web
      sha256: "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a"
      url: "https://pub.dev"
    source: hosted
    version: "1.1.1"
  win32:
    dependency: transitive
    description:
      name: win32
      sha256: d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e
      url: "https://pub.dev"
    source: hosted
    version: "5.15.0"
  xdg_directories:
    dependency: transitive
    description:
      name: xdg_directories
      sha256: "7a3f37b05d989967cdddcbb571f1ea834867ae2faa29725fd085180e0883aa15"
      url: "https://pub.dev"
    source: hosted
    version: "1.1.0"
  xml:
    dependency: transitive
    description:
      name: xml
      sha256: "971043b3a0d3da28727e40ed3e0b5d18b742fa5a68665cca88e74b7876d5e025"
      url: "https://pub.dev"
    source: hosted
    version: "6.6.1"
  yaml:
    dependency: transitive
    description:
      name: yaml
      sha256: b9da305ac7c39faa3f030eccd175340f968459dae4af175130b3fc47e40d76ce
      url: "https://pub.dev"
    source: hosted
    version: "3.1.3"
sdks:
  dart: ">=3.11.1 <4.0.0"
  flutter: ">=3.38.4"
```

## pubspec.yaml

```yaml
name: firdan_farma
description: "A new Flutter project."
# The following line prevents the package from being accidentally published to
# pub.dev using `flutter pub publish`. This is preferred for private packages.
publish_to: "none" # Remove this line if you wish to publish to pub.dev

# The following defines the version and build number for your application.
# A version number is three numbers separated by dots, like 1.2.43
# followed by an optional build number separated by a +.
# Both the version and the builder number may be overridden in flutter
# build by specifying --build-name and --build-number, respectively.
# In Android, build-name is used as versionName while build-number used as versionCode.
# Read more about Android versioning at https://developer.android.com/studio/publish/versioning
# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
# Read more about iOS versioning at
# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
# In Windows, build-name is used as the major, minor, and patch parts
# of the product and file versions while build-number is used as the build suffix.
version: 1.0.0+1

environment:
  sdk: ^3.11.1

# Dependencies specify other packages that your package needs in order to work.
# To automatically upgrade your package dependencies to the latest versions
# consider running `flutter pub upgrade --major-versions`. Alternatively,
# dependencies can be manually updated by changing the version numbers below to
# the latest version available on pub.dev. To see which dependencies have newer
# versions available, run `flutter pub outdated`.
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2+1
  path_provider: 2.1.6
  flutter_secure_storage: ^10.3.1
  provider: ^6.1.5+1
  share_plus: ^12.0.2
  intl: ^0.20.3
  path: ^1.9.1
  excel: ^2.1.0
  file_selector: ^1.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  # The "flutter_lints" package below contains a set of recommended lints to
  # encourage good coding practices. The lint set provided by the package is
  # activated in the `analysis_options.yaml` file located at the root of your
  # package. See that file for information about deactivating specific lint
  # rules and activating additional ones.
  flutter_lints: ^6.0.0

# For information on the generic Dart part of this file, see the
# following page: https://dart.dev/tools/pub/pubspec

# The following section is specific to Flutter packages.
flutter:
  # The following line ensures that the Material Icons font is
  # included with your application, so that you can use the icons in
  # the material Icons class.
  uses-material-design: true

  # To add assets to your application, add an assets section, like this:
  # assets:
  #   - images/a_dot_burr.jpeg
  #   - images/a_dot_ham.jpeg

  # An image asset can refer to one or more resolution-specific "variants", see
  # https://flutter.dev/to/resolution-aware-images

  # For details regarding adding assets from package dependencies, see
  # https://flutter.dev/to/asset-from-package

  # To add custom fonts to your application, add a fonts section here,
  # in this "flutter" section. Each entry in this list should have a
  # "family" key with the font family name, and a "fonts" key with a
  # list giving the asset and other descriptors for the font. For
  # example:
  # fonts:
  #   - family: Schyler
  #     fonts:
  #       - asset: fonts/Schyler-Regular.ttf
  #       - asset: fonts/Schyler-Italic.ttf
  #         style: italic
  #   - family: Trajan Pro
  #     fonts:
  #       - asset: fonts/TrajanPro.ttf
  #       - asset: fonts/TrajanPro_Bold.ttf
  #         weight: 700
  #
  # For details regarding fonts from package dependencies,
  # see https://flutter.dev/to/font-from-package
```

## README.md

```markdown
# Firdan Farma

Aplikasi Flutter untuk manajemen apotek sederhana yang digunakan untuk mencatat data obat, stok, transaksi, PIN akses, dan backup database.

## Kebutuhan Aplikasi

- Flutter SDK 3.11.1 atau yang lebih baru
- Dart SDK sesuai versi Flutter yang dipakai
- Android/iOS/Web emulator atau perangkat fisik untuk menjalankan aplikasi
- Dependensi utama: sqflite, path_provider, flutter_secure_storage, provider, share_plus, intl, path, excel, file_selector

## Fitur Utama

- Dashboard ringkasan obat, stok, dan transaksi
- Manajemen data obat (tambah, edit, lihat, cari)
- Manajemen stok masuk/keluar
- Input transaksi penjualan
- Riwayat transaksi
- Pengaturan PIN aplikasi untuk akses awal
- Backup database dan export data
- Penyimpanan lokal berbasis SQLite

## Struktur Proyek

```text
lib/
  database/
  models/
  providers/
  screens/
  services/
  utils/
  widgets/
test/
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Source Code Lengkap

### lib\database\database_helper.dart

```dart
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/app_constants.dart';

class DatabaseHelper {
  static const dbFileName = AppConstants.databaseFileName;

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<String> getDbPath() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    return p.join(documentsDirectory.path, dbFileName);
  }

  Future<Database> _initDatabase() async {
    final path = await getDbPath();

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  /// Menutup koneksi database aktif dan mereset cache.
  /// Wajib dipanggil sebelum menimpa file .db (misalnya saat restore backup).
  Future<void> closeAndReset() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
    _database = null;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE kategori_obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        deskripsi TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kontak TEXT,
        alamat TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE obat (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kode_obat TEXT NOT NULL UNIQUE,
        kategori_id INTEGER NOT NULL,
        supplier_id INTEGER,
        harga_beli REAL NOT NULL,
        harga_jual REAL NOT NULL,
        stok_minimal INTEGER NOT NULL DEFAULT 5,
        stok_tersedia INTEGER NOT NULL DEFAULT 0,
        deskripsi TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (kategori_id) REFERENCES kategori_obat(id),
        FOREIGN KEY (supplier_id) REFERENCES supplier(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE stok (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        obat_id INTEGER NOT NULL,
        jenis TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        catatan TEXT,
        tanggal TEXT NOT NULL,
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nomor_transaksi TEXT NOT NULL UNIQUE,
        total REAL NOT NULL,
        bayar REAL NOT NULL,
        kembali REAL NOT NULL,
        tanggal TEXT NOT NULL,
        jumlah_item INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE detail_transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaksi_id INTEGER NOT NULL,
        obat_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        harga_satuan REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (transaksi_id) REFERENCES transaksi(id),
        FOREIGN KEY (obat_id) REFERENCES obat(id)
      )
    ''');

    await db.execute('CREATE INDEX idx_obat_kategori ON obat(kategori_id)');
    await db.execute('CREATE INDEX idx_stok_obat ON stok(obat_id)');
    await db.execute('CREATE INDEX idx_detail_transaksi ON detail_transaksi(transaksi_id)');

    await seedInitialData(db);
  }

  Future<void> seedInitialData(Database db) async {
    await db.insert('kategori_obat', {
      'nama': 'Analgesik',
      'deskripsi': 'Obat pereda nyeri',
    });
    await db.insert('kategori_obat', {
      'nama': 'Antibiotik',
      'deskripsi': 'Obat untuk infeksi',
    });
    await db.insert('kategori_obat', {
      'nama': 'Vitamin',
      'deskripsi': 'Obat penunjang kesehatan',
    });

    await db.insert('supplier', {
      'nama': 'PT Sehat Jaya',
      'kontak': '08123456789',
      'alamat': 'Bandung',
    });
    await db.insert('supplier', {
      'nama': 'CV Farma Mandiri',
      'kontak': '08234567890',
      'alamat': 'Jakarta',
    });

    await db.insert('obat', {
      'nama': 'Paracetamol',
      'kode_obat': 'PAR001',
      'kategori_id': 1,
      'supplier_id': 1,
      'harga_beli': 2500,
      'harga_jual': 5000,
      'stok_minimal': 5,
      'stok_tersedia': 20,
      'deskripsi': 'Obat penurun demam',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Amoxicillin',
      'kode_obat': 'AMX002',
      'kategori_id': 2,
      'supplier_id': 2,
      'harga_beli': 8000,
      'harga_jual': 12000,
      'stok_minimal': 5,
      'stok_tersedia': 10,
      'deskripsi': 'Antibiotik kapsul',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('obat', {
      'nama': 'Vitamin C',
      'kode_obat': 'VIT003',
      'kategori_id': 3,
      'supplier_id': 1,
      'harga_beli': 4000,
      'harga_jual': 7000,
      'stok_minimal': 5,
      'stok_tersedia': 15,
      'deskripsi': 'Vitamin untuk imun',
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 1,
      'jenis': 'masuk',
      'jumlah': 20,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });

    await db.insert('stok', {
      'obat_id': 2,
      'jenis': 'masuk',
      'jumlah': 10,
      'catatan': 'Stok awal',
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}
```

### lib\main.dart

```dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'providers/obat_provider.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/obat/obat_list_screen.dart';
import 'screens/pin/pin_screen.dart';
import 'screens/stok/stok_screen.dart';
import 'screens/transaksi/transaksi_screen.dart';
import 'utils/app_constants.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FirdanFarmaApp());
}

class FirdanFarmaApp extends StatelessWidget {
  const FirdanFarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ObatProvider())],
      child: MaterialApp(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme(),
        home: const AppShell(),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final _storage = const FlutterSecureStorage();

  final List<Widget> _pages = const [
    DashboardScreen(),
    ObatListScreen(),
    StokScreen(),
    TransaksiScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final pin = await _storage.read(key: AppConstants.appPinStorageKey);
    if (!mounted) return;
    if (pin == null || pin.isEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const PinScreen(requireSetup: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(icon: Icon(Icons.medication), label: 'Obat'),
          NavigationDestination(icon: Icon(Icons.inventory), label: 'Stok'),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }
}

```

### lib\models\detail_transaksi.dart

```dart
class DetailTransaksi {
  final int? id;
  final int transaksiId;
  final int obatId;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  DetailTransaksi({
    this.id,
    required this.transaksiId,
    required this.obatId,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      transaksiId: map['transaksi_id'] as int,
      obatId: map['obat_id'] as int,
      jumlah: map['jumlah'] as int,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaksi_id': transaksiId,
      'obat_id': obatId,
      'jumlah': jumlah,
      'harga_satuan': hargaSatuan,
      'subtotal': subtotal,
    };
  }
}

```

### lib\models\kategori_obat.dart

```dart
class KategoriObat {
  final int? id;
  final String nama;
  final String? deskripsi;

  KategoriObat({this.id, required this.nama, this.deskripsi});

  factory KategoriObat.fromMap(Map<String, dynamic> map) {
    return KategoriObat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      deskripsi: map['deskripsi'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
    };
  }
}

```

### lib\models\obat.dart

```dart
import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}

```

### lib\models\stok.dart

```dart
class Stok {
  final int? id;
  final int obatId;
  final String jenis;
  final int jumlah;
  final String? catatan;
  final String tanggal;

  Stok({
    this.id,
    required this.obatId,
    required this.jenis,
    required this.jumlah,
    this.catatan,
    required this.tanggal,
  });

  factory Stok.fromMap(Map<String, dynamic> map) {
    return Stok(
      id: map['id'] as int?,
      obatId: map['obat_id'] as int,
      jenis: map['jenis'] as String,
      jumlah: map['jumlah'] as int,
      catatan: map['catatan'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': tanggal,
    };
  }
}

```

### lib\models\supplier.dart

```dart
class Supplier {
  final int? id;
  final String nama;
  final String? kontak;
  final String? alamat;

  Supplier({this.id, required this.nama, this.kontak, this.alamat});

  factory Supplier.fromMap(Map<String, dynamic> map) {
    return Supplier(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kontak: map['kontak'] as String?,
      alamat: map['alamat'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kontak': kontak,
      'alamat': alamat,
    };
  }
}

```

### lib\models\transaksi.dart

```dart
class Transaksi {
  final int? id;
  final String nomorTransaksi;
  final double total;
  final double bayar;
  final double kembali;
  final String tanggal;
  final int? jumlahItem;

  Transaksi({
    this.id,
    required this.nomorTransaksi,
    required this.total,
    required this.bayar,
    required this.kembali,
    required this.tanggal,
    this.jumlahItem,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'] as int?,
      nomorTransaksi: map['nomor_transaksi'] as String,
      total: (map['total'] as num).toDouble(),
      bayar: (map['bayar'] as num).toDouble(),
      kembali: (map['kembali'] as num).toDouble(),
      tanggal: map['tanggal'] as String,
      jumlahItem: map['jumlah_item'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomor_transaksi': nomorTransaksi,
      'total': total,
      'bayar': bayar,
      'kembali': kembali,
      'tanggal': tanggal,
      'jumlah_item': jumlahItem,
    };
  }
}

```

### lib\providers\obat_provider.dart

```dart
import 'package:flutter/foundation.dart';
import '../models/obat.dart';
import '../services/obat_service.dart';

class ObatProvider extends ChangeNotifier {
  final ObatService _service = ObatService();
  List<Obat> _items = [];
  bool _loading = false;
  String? _error;

  List<Obat> get items => _items;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> load({String? keyword, int? kategoriId}) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await _service.getAll(keyword: keyword, kategoriId: kategoriId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Obat obat) async {
    await _service.insert(obat);
    await load();
  }

  Future<void> update(Obat obat) async {
    await _service.update(obat);
    await load();
  }

  Future<void> delete(int id) async {
    await _service.delete(id);
    await load();
  }
}

```

### lib\screens\dashboard\dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();

  int _totalObat = 0;
  int _transaksiHariIni = 0;
  int _stokMenipis = 0;
  bool _loading = true;
  final _spreadsheetService = SpreadsheetService();
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _load();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final totalObat = await _obatService.getTotalCount();
    final transaksiHariIni = await _transaksiService.getTodayCount();
    final lowStock = await _obatService.getLowStock();
    if (!mounted) return;
    setState(() {
      _totalObat = totalObat;
      _transaksiHariIni = transaksiHariIni;
      _stokMenipis = lowStock.length;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.dashboardTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: AppConstants.syncSpreadsheetLabel,
            onPressed: _spreadsheetConnected ? _syncSpreadsheet : null,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                await _load();
                await _checkSpreadsheet();
              },
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Text(
                          'Ringkasan Apotek',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: _connectSpreadsheet,
                        icon: const Icon(Icons.file_open),
                        label: Text(AppConstants.connectSpreadsheetLabel),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          Icon(
                            _spreadsheetConnected
                                ? Icons.check_circle
                                : Icons.warning_amber,
                            color: _spreadsheetConnected
                                ? Colors.green
                                : AppTheme.warning,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _spreadsheetConnected
                                  ? AppConstants.connectedSpreadsheetMessage
                                  : AppConstants.noSpreadsheetConnectedMessage,
                              style: TextStyle(
                                color: _spreadsheetConnected
                                    ? AppTheme.textPrimary
                                    : AppTheme.warning,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SummaryCard(
                          title: 'Total Obat',
                          value: '$_totalObat',
                          icon: Icons.medical_services,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SummaryCard(
                          title: 'Transaksi Hari Ini',
                          value: '$_transaksiHariIni',
                          icon: Icons.point_of_sale,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Stok Menipis',
                    value: '$_stokMenipis obat',
                    highlight: _stokMenipis > 0,
                    icon: Icons.inventory_2,
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _connectSpreadsheet() async {
    try {
      final path = await _spreadsheetService.connectSpreadsheet();
      if (path == null) return;
      if (!mounted) return;
      setState(() {
        _spreadsheetConnected = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.spreadsheetSavedMessage)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _syncSpreadsheet() async {
    try {
      await _spreadsheetService.syncDatabaseToSpreadsheet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppConstants.spreadsheetImportedMessage)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppConstants.spreadsheetSyncFailedMessage),
        ),
      );
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;
  final IconData? icon;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.highlight = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlight ? AppTheme.warning.withValues(alpha: 0.15) : null,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            if (icon != null)
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Icon(icon, color: AppTheme.primary),
              ),
            if (icon != null) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

```

### lib\screens\obat\obat_list_screen.dart

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/kategori_obat.dart';
import '../../models/obat.dart';
import '../../providers/obat_provider.dart';
import '../../services/kategori_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class ObatListScreen extends StatefulWidget {
  const ObatListScreen({super.key});

  @override
  State<ObatListScreen> createState() => _ObatListScreenState();
}

class _ObatListScreenState extends State<ObatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _kategoriService = KategoriService();
  List<KategoriObat> _kategoriList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      context.read<ObatProvider>().load();
      final kategori = await _kategoriService.getAll();
      if (mounted) setState(() => _kategoriList = kategori);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.obatTitle)),
      body: Consumer<ObatProvider>(
        builder: (context, provider, _) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: AppConstants.searchObatHint,
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) async {
                    await provider.load(keyword: value.isEmpty ? null : value);
                  },
                ),
              ),
              if (provider.items.isEmpty)
                const Expanded(
                  child: Center(child: Text(AppConstants.noObatData)),
                )
              else
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: provider.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final obat = provider.items[index];
                      final lowStock = obat.stokTersedia <= obat.stokMinimal;
                      return Card(
                        child: ListTile(
                          title: Text(obat.nama),
                          subtitle: Text(
                            '${obat.kodeObat} • Stok: ${obat.stokTersedia}',
                          ),
                          trailing: Text(
                            'Rp ${obat.hargaJual.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: lowStock ? AppTheme.danger : null,
                            ),
                          ),
                          onTap: () => _showDetail(obat),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDetail(Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(obat.nama),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${obat.kodeObat}'),
            Text('Kategori: ${obat.kategoriNama ?? '-'}'),
            Text('Harga Beli: Rp ${obat.hargaBeli.toStringAsFixed(0)}'),
            Text('Harga Jual: Rp ${obat.hargaJual.toStringAsFixed(0)}'),
            Text('Stok: ${obat.stokTersedia} (ubah lewat menu Stok)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppConstants.closeButton),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showForm(obat);
            },
            child: const Text(AppConstants.editButton),
          ),
        ],
      ),
    );
  }

  void _showForm(Obat? obat) {
    final namaController = TextEditingController(text: obat?.nama ?? '');
    final kodeController = TextEditingController(text: obat?.kodeObat ?? '');
    final hargaBeliController = TextEditingController(
      text: obat?.hargaBeli.toString() ?? '',
    );
    final hargaJualController = TextEditingController(
      text: obat?.hargaJual.toString() ?? '',
    );
    final stokMinimalController = TextEditingController(
      text: (obat?.stokMinimal ?? 5).toString(),
    );
    int? kategoriId =
        obat?.kategoriId ??
        (_kategoriList.isNotEmpty ? _kategoriList.first.id : null);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(obat == null ? 'Tambah Obat' : 'Edit Obat'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama obat'),
                ),
                TextField(
                  controller: kodeController,
                  decoration: const InputDecoration(labelText: 'Kode obat'),
                ),
                DropdownButtonFormField<int>(
                  initialValue: kategoriId,
                  items: _kategoriList
                      .map(
                        (k) =>
                            DropdownMenuItem(value: k.id, child: Text(k.nama)),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => kategoriId = value),
                  decoration: const InputDecoration(labelText: 'Kategori'),
                ),
                TextField(
                  controller: hargaBeliController,
                  decoration: const InputDecoration(labelText: 'Harga beli'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: hargaJualController,
                  decoration: const InputDecoration(labelText: 'Harga jual'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: stokMinimalController,
                  decoration: const InputDecoration(
                    labelText: 'Stok minimal (ambang batas warning)',
                  ),
                  keyboardType: TextInputType.number,
                ),
                if (obat == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Stok awal diinput lewat menu Stok setelah obat ini disimpan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(AppConstants.cancelButton),
            ),
            ElevatedButton(
              onPressed: () async {
                if (namaController.text.trim().isEmpty ||
                    kodeController.text.trim().isEmpty ||
                    kategoriId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama, kode, dan kategori wajib diisi'),
                    ),
                  );
                  return;
                }
                final provider = context.read<ObatProvider>();
                final data = Obat(
                  id: obat?.id,
                  nama: namaController.text.trim(),
                  kodeObat: kodeController.text.trim(),
                  kategoriId: kategoriId!,
                  supplierId: obat?.supplierId,
                  hargaBeli: double.tryParse(hargaBeliController.text) ?? 0,
                  hargaJual: double.tryParse(hargaJualController.text) ?? 0,
                  stokMinimal: int.tryParse(stokMinimalController.text) ?? 5,
                  stokTersedia: obat?.stokTersedia ?? 0,
                  createdAt:
                      obat?.createdAt ?? DateTime.now().toIso8601String(),
                );
                try {
                  if (obat == null) {
                    await provider.create(data);
                  } else {
                    await provider.update(data);
                  }
                  if (context.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                }
              },
              child: const Text(AppConstants.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}

```

### lib\screens\pin\pin_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../services/pin_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class PinScreen extends StatefulWidget {
  final bool requireSetup;
  const PinScreen({super.key, this.requireSetup = false});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  String _status = AppConstants.pinStatusPrompt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.requireSetup
              ? AppConstants.pinSetupTitle
              : AppConstants.pinVerifyTitle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: AppConstants.pinLength,
              decoration: const InputDecoration(
                labelText: AppConstants.pinLabel,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: _submit,
              child: Text(
                widget.requireSetup
                    ? AppConstants.savePinButton
                    : AppConstants.verifyPinButton,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final pin = _controller.text;
    if (widget.requireSetup) {
      await _pinService.setPin(pin);
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    final valid = await _pinService.verifyPin(pin);
    if (!mounted) return;
    if (valid) {
      Navigator.pop(context, true);
    } else {
      setState(() => _status = AppConstants.pinWrongMessage);
    }
  }
}

```

### lib\screens\stok\stok_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/stok_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class StokScreen extends StatefulWidget {
  const StokScreen({super.key});

  @override
  State<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends State<StokScreen> {
  final _stokService = StokService();
  final _obatService = ObatService();
  final _spreadsheetService = SpreadsheetService();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();
  String _jenis = 'masuk';

  List<Obat> _obatList = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  @override
  void initState() {
    super.initState();
    _loadObat();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Stok')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _jenis,
                    items: const [
                      DropdownMenuItem(
                        value: 'masuk',
                        child: Text('Stok Masuk'),
                      ),
                      DropdownMenuItem(
                        value: 'keluar',
                        child: Text('Stok Keluar'),
                      ),
                    ],
                    onChanged: (value) =>
                        setState(() => _jenis = value ?? 'masuk'),
                    decoration: const InputDecoration(
                      labelText: 'Jenis mutasi',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<int>(
                    initialValue: _selectedObatId,
                    items: _obatList
                        .map(
                          (o) => DropdownMenuItem(
                            value: o.id,
                            child: Text('${o.nama} (stok: ${o.stokTersedia})'),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedObatId = value),
                    decoration: const InputDecoration(labelText: 'Pilih Obat'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _jumlahController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Jumlah'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _catatanController,
                    decoration: const InputDecoration(labelText: 'Catatan'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Simpan Perubahan Stok'),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _submit() async {
    if (_selectedObatId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pilih obat dulu')));
      return;
    }
    final jumlah = int.tryParse(_jumlahController.text);
    if (jumlah == null || jumlah <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Jumlah tidak valid')));
      return;
    }
    try {
      await _stokService.updateStok(
        obatId: _selectedObatId!,
        jenis: _jenis,
        jumlah: jumlah,
        catatan: _catatanController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Stok berhasil diperbarui')));
      _jumlahController.clear();
      _catatanController.clear();
      await _loadObat();
      if (_spreadsheetConnected) {
        try {
          await _spreadsheetService.syncDatabaseToSpreadsheet();
        } catch (_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.spreadsheetSyncFailedMessage),
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

```

### lib\screens\transaksi\riwayat_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/transaksi.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _service = TransaksiService();
  List<Transaksi> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _service.getAll();
    if (!mounted) return;
    setState(() {
      _list = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.riwayatTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _list.isEmpty
          ? const Center(child: Text(AppConstants.noTransactionData))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: _list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final trx = _list[index];
                  return Card(
                    child: ListTile(
                      title: Text(trx.nomorTransaksi),
                      subtitle: Text(
                        '${trx.tanggal.substring(0, 16).replaceAll('T', ' ')} • ${trx.jumlahItem ?? 0} item',
                      ),
                      trailing: Text(
                        '${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
                      ),
                      onTap: () => _showDetail(trx),
                    ),
                  );
                },
              ),
            ),
    );
  }

  void _showDetail(Transaksi trx) async {
    final detail = await _service.getDetail(trx.id!);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(trx.nomorTransaksi),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...detail.map(
                (d) => Text(
                  '${d['nama_obat']} x${d['jumlah']} - Rp ${d['subtotal']}',
                ),
              ),
              const Divider(),
              Text(
                'Total: ${AppConstants.currencySymbol} ${trx.total.toStringAsFixed(0)}',
              ),
              Text(
                'Bayar: ${AppConstants.currencySymbol} ${trx.bayar.toStringAsFixed(0)}',
              ),
              Text(
                'Kembali: ${AppConstants.currencySymbol} ${trx.kembali.toStringAsFixed(0)}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

```

### lib\screens\transaksi\transaksi_screen.dart

```dart
import 'package:flutter/material.dart';
import '../../models/detail_transaksi.dart';
import '../../models/obat.dart';
import '../../services/obat_service.dart';
import '../../services/spreadsheet_service.dart';
import '../../services/transaksi_service.dart';
import '../../utils/app_constants.dart';
import '../../utils/theme.dart';

class _CartItem {
  final Obat obat;
  int jumlah;
  _CartItem({required this.obat, required this.jumlah});
  double get subtotal => obat.hargaJual * jumlah;
}

class TransaksiScreen extends StatefulWidget {
  const TransaksiScreen({super.key});

  @override
  State<TransaksiScreen> createState() => _TransaksiScreenState();
}

class _TransaksiScreenState extends State<TransaksiScreen> {
  final _obatService = ObatService();
  final _transaksiService = TransaksiService();
  final _spreadsheetService = SpreadsheetService();
  final _bayarController = TextEditingController();
  final _jumlahController = TextEditingController(text: '1');

  List<Obat> _obatList = [];
  final List<_CartItem> _cart = [];
  int? _selectedObatId;
  bool _loading = true;
  bool _spreadsheetConnected = false;

  double get _total => _cart.fold(0, (sum, item) => sum + item.subtotal);

  @override
  void initState() {
    super.initState();
    _loadObat();
    _checkSpreadsheet();
  }

  Future<void> _checkSpreadsheet() async {
    final connected = await _spreadsheetService.hasConnectedSpreadsheet();
    if (!mounted) return;
    setState(() => _spreadsheetConnected = connected);
  }

  Future<void> _loadObat() async {
    final list = await _obatService.getAll();
    if (!mounted) return;
    setState(() {
      _obatList = list;
      _loading = false;
    });
  }

  void _addToCart() {
    if (_selectedObatId == null) return;
    final obat = _obatList.firstWhere((o) => o.id == _selectedObatId);
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) return;

    setState(() {
      final existingIndex = _cart.indexWhere((c) => c.obat.id == obat.id);
      if (existingIndex >= 0) {
        _cart[existingIndex].jumlah += jumlah;
      } else {
        _cart.add(_CartItem(obat: obat, jumlah: jumlah));
      }
      _jumlahController.text = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.transaksiTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: _selectedObatId,
                        items: _obatList
                            .map(
                              (o) => DropdownMenuItem(
                                value: o.id,
                                child: Text(
                                  '${o.nama} • ${AppConstants.currencySymbol} ${o.hargaJual.toStringAsFixed(0)}',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _selectedObatId = value),
                        decoration: const InputDecoration(
                          labelText: 'Pilih Obat',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _jumlahController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Jumlah',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addToCart,
                            child: const Text(AppConstants.addToCartButton),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: _cart.isEmpty
                      ? const Center(child: Text('Belum ada item di keranjang'))
                      : ListView.builder(
                          itemCount: _cart.length,
                          itemBuilder: (context, index) {
                            final item = _cart[index];
                            return ListTile(
                              title: Text(item.obat.nama),
                              subtitle: Text(
                                '${item.jumlah} x ${AppConstants.currencySymbol} ${item.obat.hargaJual.toStringAsFixed(0)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${AppConstants.currencySymbol} ${item.subtotal.toStringAsFixed(0)}',
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppTheme.danger,
                                    ),
                                    onPressed: () =>
                                        setState(() => _cart.removeAt(index)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${AppConstants.currencySymbol} ${_total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _bayarController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah Bayar',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(
                        onPressed: _cart.isEmpty ? null : _submit,
                        child: const Text(AppConstants.submitTransactionButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _submit() async {
    final bayar = double.tryParse(_bayarController.text) ?? 0;
    if (bayar < _total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar kurang dari total')),
      );
      return;
    }

    try {
      final nomorTransaksi =
          '${AppConstants.transactionPrefix}${DateTime.now().millisecondsSinceEpoch}';
      final items = _cart
          .map(
            (c) => DetailTransaksi(
              transaksiId: 0,
              obatId: c.obat.id!,
              jumlah: c.jumlah,
              hargaSatuan: c.obat.hargaJual,
              subtotal: c.subtotal,
            ),
          )
          .toList();

      await _transaksiService.createTransaksi(
        nomorTransaksi: nomorTransaksi,
        total: _total,
        bayar: bayar,
        items: items,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
      setState(() {
        _cart.clear();
        _bayarController.clear();
      });
      await _loadObat();
      if (_spreadsheetConnected) {
        try {
          await _spreadsheetService.syncDatabaseToSpreadsheet();
        } catch (_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.spreadsheetSyncFailedMessage),
            ),
          );
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}

```

### lib\services\backup_service.dart

```dart
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../database/database_helper.dart';
import '../utils/app_constants.dart';

class BackupService {
  Future<String> exportDatabase() async {
    final dbHelper = DatabaseHelper.instance;
    final dbPath = await dbHelper.getDbPath();
    final source = File(dbPath);
    if (!await source.exists()) {
      throw Exception('Database tidak ditemukan');
    }

    final exportDir = await getTemporaryDirectory();
    final fileName =
        '${AppConstants.backupFilePrefix}_${DateTime.now().millisecondsSinceEpoch}.db';
    final target = File(p.join(exportDir.path, fileName));
    await source.copy(target.path);
    return target.path;
  }

  Future<void> shareBackup(String path) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(path)], text: AppConstants.backupShareText),
    );
  }

  Future<bool> importDatabase(String sourcePath) async {
    final source = File(sourcePath);
    if (!await source.exists()) return false;

    final dbHelper = DatabaseHelper.instance;
    await dbHelper.closeAndReset();

    final dbPath = await dbHelper.getDbPath();
    final target = File(dbPath);
    await target.writeAsBytes(await source.readAsBytes());

    await dbHelper.database;
    return true;
  }
}

```

### lib\services\kategori_service.dart

```dart
import '../database/database_helper.dart';
import '../models/kategori_obat.dart';

class KategoriService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<KategoriObat>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('kategori_obat', orderBy: 'nama ASC');
    return rows.map((r) => KategoriObat.fromMap(r)).toList();
  }

  Future<int> insert(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.insert('kategori_obat', kategori.toMap()..remove('id'));
  }

  Future<int> update(KategoriObat kategori) async {
    final db = await _dbHelper.database;
    return db.update(
      'kategori_obat',
      kategori.toMap(),
      where: 'id = ?',
      whereArgs: [kategori.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'kategori_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Kategori masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('kategori_obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

### lib\services\laporan_service.dart

```dart
import '../database/database_helper.dart';

class LaporanHarian {
  final String tanggal;
  final double totalPenjualan;
  final int jumlahTransaksi;

  LaporanHarian({
    required this.tanggal,
    required this.totalPenjualan,
    required this.jumlahTransaksi,
  });
}

class ObatTerlaris {
  final String namaObat;
  final int totalTerjual;

  ObatTerlaris({required this.namaObat, required this.totalTerjual});
}

class LaporanService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<LaporanHarian>> getLaporanHarian({
    required DateTime dari,
    required DateTime sampai,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT date(tanggal) as hari, SUM(total) as total, COUNT(*) as jumlah
      FROM transaksi
      WHERE date(tanggal) BETWEEN date(?) AND date(?)
      GROUP BY date(tanggal)
      ORDER BY hari DESC
    ''', [dari.toIso8601String(), sampai.toIso8601String()]);

    return rows
        .map((r) => LaporanHarian(
              tanggal: r['hari'] as String,
              totalPenjualan: (r['total'] as num?)?.toDouble() ?? 0,
              jumlahTransaksi: (r['jumlah'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }

  Future<List<ObatTerlaris>> getObatTerlaris({
    required DateTime dari,
    required DateTime sampai,
    int limit = 5,
  }) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.nama as nama, SUM(dt.jumlah) as total
      FROM detail_transaksi dt
      JOIN transaksi t ON dt.transaksi_id = t.id
      JOIN obat o ON dt.obat_id = o.id
      WHERE date(t.tanggal) BETWEEN date(?) AND date(?)
      GROUP BY dt.obat_id
      ORDER BY total DESC
      LIMIT ?
    ''', [dari.toIso8601String(), sampai.toIso8601String(), limit]);

    return rows
        .map((r) => ObatTerlaris(
              namaObat: r['nama'] as String,
              totalTerjual: (r['total'] as num?)?.toInt() ?? 0,
            ))
        .toList();
  }
}
```

### lib\services\obat_service.dart

```dart
import '../database/database_helper.dart';
import '../models/obat.dart';

class ObatService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Obat>> getAll({String? keyword, int? kategoriId}) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE (? IS NULL OR o.nama LIKE ?)
        AND (? IS NULL OR o.kategori_id = ?)
      ORDER BY o.nama ASC
    ''',
      [keyword, keyword != null ? '%$keyword%' : null, kategoriId, kategoriId],
    );

    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<Obat?> getById(int id) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      '''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.id = ?
    ''',
      [id],
    );

    if (rows.isEmpty) return null;
    return Obat.fromMap(rows.first);
  }

  Future<int> getTotalCount() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as c FROM obat');
    return (result.first['c'] as num).toInt();
  }

  Future<List<Obat>> getLowStock() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT o.*, k.nama as kategori_nama
      FROM obat o
      LEFT JOIN kategori_obat k ON o.kategori_id = k.id
      WHERE o.stok_tersedia <= o.stok_minimal
      ORDER BY o.stok_tersedia ASC
    ''');
    return rows.map((row) => Obat.fromMap(row)).toList();
  }

  Future<int> insert(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.insert('obat', obat.toMap()..remove('id'));
  }

  Future<int> update(Obat obat) async {
    final db = await _dbHelper.database;
    return await db.update(
      'obat',
      obat.toMap(),
      where: 'id = ?',
      whereArgs: [obat.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('obat', where: 'id = ?', whereArgs: [id]);
  }
}
```

### lib\services\pin_service.dart

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/app_constants.dart';

class PinService {
  static const _storageKey = AppConstants.appPinStorageKey;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _storageKey);
    return pin != null && pin.isNotEmpty;
  }

  Future<void> setPin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<void> updatePin(String pin) async {
    await _storage.write(key: _storageKey, value: pin);
  }

  Future<bool> verifyPin(String pin) async {
    final savedPin = await _storage.read(key: _storageKey);
    return savedPin == pin;
  }

  Future<void> clearPin() async {
    await _storage.delete(key: _storageKey);
  }
}

```

### lib\services\spreadsheet_service.dart

```dart
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database_helper.dart';
import '../models/obat.dart';
import '../utils/app_constants.dart';

class SpreadsheetService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getConnectedSpreadsheetPath() async {
    return await _storage.read(key: AppConstants.xlsxPathStorageKey);
  }

  Future<bool> hasConnectedSpreadsheet() async {
    final path = await getConnectedSpreadsheetPath();
    return path != null && path.isNotEmpty && await File(path).exists();
  }

  Future<String?> connectSpreadsheet() async {
    final typeGroup = XTypeGroup(label: 'excel', extensions: ['xlsx']);
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file == null || file.path.isEmpty) {
      return null;
    }
    await _storage.write(
      key: AppConstants.xlsxPathStorageKey,
      value: file.path,
    );
    return file.path;
  }

  Future<void> importSpreadsheetToDb() async {
    final path = await getConnectedSpreadsheetPath();
    if (path == null || path.isEmpty) {
      throw Exception(AppConstants.noSpreadsheetConnectedMessage);
    }
    final file = File(path);
    if (!await file.exists()) {
      throw Exception('Spreadsheet tidak ditemukan pada path terhubung');
    }

    final bytes = await file.readAsBytes();
    final excel = Excel.decodeBytes(bytes);
    if (excel.tables.isEmpty) {
      throw Exception('Spreadsheet kosong atau tidak valid');
    }

    final sheet = excel.tables.values.first;
    if (sheet.rows.isEmpty) {
      throw Exception('Spreadsheet tidak memiliki data');
    }

    final headerMap = _buildHeaderMap(sheet.rows.first);
    final db = await _dbHelper.database;

    await db.transaction((txn) async {
      for (var rowIndex = 1; rowIndex < sheet.rows.length; rowIndex++) {
        final row = sheet.rows[rowIndex];
        if (row.isEmpty) continue;

        final nama = _stringAt(row, headerMap, [
          'nama obat',
          'nama barang',
          'nama',
        ]);
        final kodeObat = _stringAt(row, headerMap, [
          'kode obat',
          'kode',
          'kode_obat',
        ]);
        if (nama == null ||
            nama.isEmpty ||
            kodeObat == null ||
            kodeObat.isEmpty) {
          continue;
        }

        final hargaBeli =
            _doubleAt(row, headerMap, ['hb', 'harga beli', 'harga_beli']) ?? 0;
        final hargaJual =
            _doubleAt(row, headerMap, ['hj', 'harga jual', 'harga_jual']) ?? 0;
        final sisa =
            _intAt(row, headerMap, [
              'sisa',
              'stok tersisa',
              'stok_tersedia',
              'sisa stok',
            ]) ??
            0;
        final stokMinimal =
            _intAt(row, headerMap, ['stok minimal', 'stok_minimal']) ??
            AppConstants.defaultStokMinimal;
        final deskripsi = _stringAt(row, headerMap, ['deskripsi']);

        final existing = await txn.query(
          'obat',
          where: 'kode_obat = ?',
          whereArgs: [kodeObat],
          limit: 1,
        );

        final values = {
          'nama': nama,
          'kode_obat': kodeObat,
          'kategori_id': 1,
          'supplier_id': null,
          'harga_beli': hargaBeli,
          'harga_jual': hargaJual,
          'stok_minimal': stokMinimal,
          'stok_tersedia': sisa,
          'deskripsi': deskripsi,
          'created_at': DateTime.now().toIso8601String(),
        };

        if (existing.isEmpty) {
          await txn.insert('obat', values);
        } else {
          await txn.update(
            'obat',
            values,
            where: 'kode_obat = ?',
            whereArgs: [kodeObat],
          );
        }
      }
    });
  }

  Future<String> exportDatabaseToSpreadsheet({String? outputPath}) async {
    final db = await _dbHelper.database;
    final rows = await db.query('obat', orderBy: 'nama ASC');

    final excel = Excel.createExcel();
    final sheetName = excel.tables.keys.first;
    final sheet = excel[sheetName];

    sheet.appendRow([
      'Kode Obat',
      'Nama Obat',
      'Harga Beli',
      'Harga Jual',
      'Stok Tersedia',
      'Stok Minimal',
      'Sisa',
      'Deskripsi',
    ]);

    for (final row in rows) {
      final obat = Obat.fromMap(row);
      sheet.appendRow([
        obat.kodeObat,
        obat.nama,
        obat.hargaBeli,
        obat.hargaJual,
        obat.stokTersedia,
        obat.stokMinimal,
        obat.stokTersedia,
        obat.deskripsi ?? '',
      ]);
    }

    final bytes = excel.encode();
    if (bytes == null) {
      throw Exception('Gagal membuat file spreadsheet');
    }

    final path = outputPath ?? await getConnectedSpreadsheetPath();
    final targetPath = (path != null && path.isNotEmpty)
        ? path
        : p.join(
            (await getTemporaryDirectory()).path,
            'firdan_farma_export_${DateTime.now().millisecondsSinceEpoch}.xlsx',
          );

    final file = File(targetPath);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> syncDatabaseToSpreadsheet() async {
    if (await hasConnectedSpreadsheet()) {
      await exportDatabaseToSpreadsheet();
    }
  }

  Map<String, int> _buildHeaderMap(List<Data?> row) {
    final map = <String, int>{};
    for (var index = 0; index < row.length; index++) {
      final raw = row[index]?.value;
      if (raw == null) continue;
      final key = _normalizeHeader(raw.toString());
      if (key.isEmpty) continue;
      map[key] = index;
    }
    return map;
  }

  String _normalizeHeader(String value) {
    return value.toLowerCase().trim().replaceAll(RegExp(r'[\s_]+'), ' ');
  }

  String? _stringAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final raw = _valueAt(row, index);
      if (raw == null) continue;
      final text = raw.toString().trim();
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  int? _intAt(List<Data?> row, Map<String, int> headerMap, List<String> keys) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return int.tryParse(text.replaceAll(RegExp(r'[^0-9-]'), ''));
  }

  double? _doubleAt(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    final raw = _valueForKeys(row, headerMap, keys);
    if (raw == null) return null;
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    return double.tryParse(
      text.replaceAll(RegExp(r'[^0-9\.,-]'), '').replaceAll(',', '.'),
    );
  }

  dynamic _valueForKeys(
    List<Data?> row,
    Map<String, int> headerMap,
    List<String> keys,
  ) {
    for (final key in keys) {
      final index = headerMap[_normalizeHeader(key)];
      if (index == null) continue;
      final value = _valueAt(row, index);
      if (value != null) return value;
    }
    return null;
  }

  dynamic _valueAt(List<Data?> row, int index) {
    if (index < 0 || index >= row.length) return null;
    return row[index]?.value;
  }
}

```

### lib\services\stok_service.dart

```dart
import '../database/database_helper.dart';
import '../models/stok.dart';

class StokService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Stok>> getHistory(int obatId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('stok', where: 'obat_id = ?', whereArgs: [obatId], orderBy: 'tanggal DESC');
    return rows.map((row) => Stok.fromMap(row)).toList();
  }

  Future<int> updateStok({required int obatId, required String jenis, required int jumlah, String? catatan}) async {
    final db = await _dbHelper.database;
    final obatRow = await db.query('obat', where: 'id = ?', whereArgs: [obatId], limit: 1);
    if (obatRow.isEmpty) throw Exception('Obat tidak ditemukan');

    final currentStock = (obatRow.first['stok_tersedia'] as int?) ?? 0;
    if (jenis == 'keluar' && currentStock < jumlah) {
      throw Exception('Stok tidak mencukupi');
    }

    final newStock = jenis == 'masuk' ? currentStock + jumlah : currentStock - jumlah;

    await db.update('obat', {'stok_tersedia': newStock}, where: 'id = ?', whereArgs: [obatId]);
    return await db.insert('stok', {
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': DateTime.now().toIso8601String(),
    });
  }
}

```

### lib\services\supplier_service.dart

```dart
import '../database/database_helper.dart';
import '../models/supplier.dart';

class SupplierService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Supplier>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('supplier', orderBy: 'nama ASC');
    return rows.map((r) => Supplier.fromMap(r)).toList();
  }

  Future<int> insert(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.insert('supplier', supplier.toMap()..remove('id'));
  }

  Future<int> update(Supplier supplier) async {
    final db = await _dbHelper.database;
    return db.update(
      'supplier',
      supplier.toMap(),
      where: 'id = ?',
      whereArgs: [supplier.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    final used = await db.query('obat', where: 'supplier_id = ?', whereArgs: [id], limit: 1);
    if (used.isNotEmpty) {
      throw Exception('Supplier masih dipakai oleh obat, tidak bisa dihapus');
    }
    return db.delete('supplier', where: 'id = ?', whereArgs: [id]);
  }
}
```

### lib\services\transaksi_service.dart

```dart
import '../database/database_helper.dart';
import '../models/detail_transaksi.dart';
import '../models/transaksi.dart';

class TransaksiService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<List<Transaksi>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transaksi', orderBy: 'tanggal DESC');
    return rows.map((row) => Transaksi.fromMap(row)).toList();
  }

  Future<int> getTodayCount() async {
    final db = await _dbHelper.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final result = await db.rawQuery(
      "SELECT COUNT(*) as c FROM transaksi WHERE date(tanggal) = date(?)",
      [today],
    );
    return (result.first['c'] as num).toInt();
  }

  Future<List<Map<String, Object?>>> getDetail(int transaksiId) async {
    final db = await _dbHelper.database;
    return db.rawQuery('''
      SELECT dt.*, o.nama as nama_obat
      FROM detail_transaksi dt
      JOIN obat o ON dt.obat_id = o.id
      WHERE dt.transaksi_id = ?
    ''', [transaksiId]);
  }

  Future<int> createTransaksi({
    required String nomorTransaksi,
    required double total,
    required double bayar,
    required List<DetailTransaksi> items,
  }) async {
    final db = await _dbHelper.database;

    final transaksiId = await db.transaction<int>((txn) async {
      final id = await txn.insert('transaksi', {
        'nomor_transaksi': nomorTransaksi,
        'total': total,
        'bayar': bayar,
        'kembali': bayar - total,
        'tanggal': DateTime.now().toIso8601String(),
        'jumlah_item': items.length,
      });

      for (final item in items) {
        final obatRows = await txn.query('obat', where: 'id = ?', whereArgs: [item.obatId], limit: 1);
        if (obatRows.isEmpty) {
          throw Exception('Obat dengan id ${item.obatId} tidak ditemukan');
        }
        final currentStock = (obatRows.first['stok_tersedia'] as int?) ?? 0;
        if (currentStock < item.jumlah) {
          final namaObat = obatRows.first['nama'] as String? ?? 'obat';
          throw Exception('Stok $namaObat tidak mencukupi (tersisa $currentStock)');
        }

        await txn.insert(
          'detail_transaksi',
          item.toMap()
            ..remove('id')
            ..['transaksi_id'] = id,
        );
        await txn.update(
          'obat',
          {'stok_tersedia': currentStock - item.jumlah},
          where: 'id = ?',
          whereArgs: [item.obatId],
        );
      }

      return id;
    });

    return transaksiId;
  }
}
```

### lib\utils\app_constants.dart

```dart
class AppConstants {
  static const String appName = 'Firdan Farma';
  static const String appPinStorageKey = 'app_pin';
  static const String databaseFileName = 'apotek.db';
  static const String backupFilePrefix = 'backup_apotek';
  static const String backupShareText = 'Backup database apotek';
  static const String xlsxPathStorageKey = 'xlsx_path';
  static const String connectSpreadsheetLabel = 'Sambungkan Spreadsheet';
  static const String syncSpreadsheetLabel = 'Sinkronkan Spreadsheet';
  static const String importSpreadsheetLabel = 'Impor Spreadsheet';
  static const String exportSpreadsheetLabel = 'Ekspor Spreadsheet';
  static const String connectedSpreadsheetMessage = 'Spreadsheet terhubung';
  static const String noSpreadsheetConnectedMessage = 'Belum ada spreadsheet terhubung';
  static const String spreadsheetSavedMessage = 'Spreadsheet berhasil disimpan';
  static const String spreadsheetImportedMessage = 'Data spreadsheet berhasil disinkronkan';
  static const String spreadsheetSyncFailedMessage = 'Sinkronisasi spreadsheet gagal';
  static const int pinLength = 6;
  static const int defaultStokMinimal = 5;
  static const String currencySymbol = 'Rp';
  static const String transactionPrefix = 'TRX';

  static const String dashboardTitle = 'Dashboard';
  static const String obatTitle = 'Data Obat';
  static const String stokTitle = 'Stok';
  static const String transaksiTitle = 'Input Transaksi';
  static const String pinSetupTitle = 'Set PIN';
  static const String pinVerifyTitle = 'PIN';
  static const String riwayatTitle = 'Riwayat Transaksi';
  static const String searchObatHint = 'Cari obat';
  static const String noObatData = 'Belum ada data obat';
  static const String noTransactionData = 'Belum ada transaksi';
  static const String pinStatusPrompt = 'Masukkan PIN';
  static const String pinWrongMessage = 'PIN salah';
  static const String pinLabel = 'PIN';
  static const String savePinButton = 'Simpan PIN';
  static const String verifyPinButton = 'Verifikasi PIN';
  static const String submitTransactionButton = 'Simpan Transaksi';
  static const String addToCartButton = 'Tambah';
  static const String closeButton = 'Tutup';
  static const String editButton = 'Edit';
  static const String cancelButton = 'Batal';
  static const String saveButton = 'Simpan';
}

```

### lib\utils\theme.dart

```dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF1E7A4B);
  static const Color secondary = Color(0xFF2E7D32);
  static const Color accent = Color(0xFF0D47A1);
  static const Color danger = Color(0xFFC62828);
  static const Color warning = Color(0xFFF9A825);
  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textSecondary,
        elevation: 8,
      ),
      cardTheme: const CardThemeData(
        color: surface,
        elevation: 4,
        shadowColor: primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          elevation: 3,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.8)),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, color: textPrimary),
        titleMedium: TextStyle(fontWeight: FontWeight.w600, color: textPrimary),
        bodyMedium: TextStyle(color: textPrimary),
        bodySmall: TextStyle(color: textSecondary),
      ),
    );
  }
}

class AppSpacing {
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

```

### lib\widgets\pin_gate.dart

```dart
import 'package:flutter/material.dart';
import '../services/pin_service.dart';
import '../utils/theme.dart';

class PinGate extends StatefulWidget {
  final Widget child;
  const PinGate({super.key, required this.child});

  @override
  State<PinGate> createState() => _PinGateState();
}

class _PinGateState extends State<PinGate> {
  final _pinService = PinService();
  final _controller = TextEditingController();
  bool _unlocked = false;
  String? _error;

  Future<void> _verify() async {
    final valid = await _pinService.verifyPin(_controller.text);
    if (!mounted) return;
    if (valid) {
      setState(() => _unlocked = true);
    } else {
      setState(() => _error = 'PIN salah');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked) return widget.child;

    return Scaffold(
      appBar: AppBar(title: const Text('Verifikasi PIN')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: AppSpacing.md),
            const Text('Halaman ini khusus owner, masukkan PIN'),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(labelText: 'PIN', errorText: _error),
              onSubmitted: (_) => _verify(),
            ),
            ElevatedButton(onPressed: _verify, child: const Text('Buka')),
          ],
        ),
      ),
    );
  }
}
```

### test\widget_test.dart

```dart
// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:firdan_farma/main.dart';

void main() {
  testWidgets('app launches with dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const FirdanFarmaApp());
    expect(find.text('Dashboard'), findsAtLeastNWidgets(1));
  });
}

```

### pubspec.yaml

```yaml
name: firdan_farma
description: "A new Flutter project."
# The following line prevents the package from being accidentally published to
# pub.dev using `flutter pub publish`. This is preferred for private packages.
publish_to: "none" # Remove this line if you wish to publish to pub.dev

# The following defines the version and build number for your application.
# A version number is three numbers separated by dots, like 1.2.43
# followed by an optional build number separated by a +.
# Both the version and the builder number may be overridden in flutter
# build by specifying --build-name and --build-number, respectively.
# In Android, build-name is used as versionName while build-number used as versionCode.
# Read more about Android versioning at https://developer.android.com/studio/publish/versioning
# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
# Read more about iOS versioning at
# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
# In Windows, build-name is used as the major, minor, and patch parts
# of the product and file versions while build-number is used as the build suffix.
version: 1.0.0+1

environment:
  sdk: ^3.11.1

# Dependencies specify other packages that your package needs in order to work.
# To automatically upgrade your package dependencies to the latest versions
# consider running `flutter pub upgrade --major-versions`. Alternatively,
# dependencies can be manually updated by changing the version numbers below to
# the latest version available on pub.dev. To see which dependencies have newer
# versions available, run `flutter pub outdated`.
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2+1
  path_provider: 2.1.6
  flutter_secure_storage: ^10.3.1
  provider: ^6.1.5+1
  share_plus: ^12.0.2
  intl: ^0.20.3
  path: ^1.9.1
  excel: ^2.1.0
  file_selector: ^1.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  # The "flutter_lints" package below contains a set of recommended lints to
  # encourage good coding practices. The lint set provided by the package is
  # activated in the `analysis_options.yaml` file located at the root of your
  # package. See that file for information about deactivating specific lint
  # rules and activating additional ones.
  flutter_lints: ^6.0.0

# For information on the generic Dart part of this file, see the
# following page: https://dart.dev/tools/pub/pubspec

# The following section is specific to Flutter packages.
flutter:
  # The following line ensures that the Material Icons font is
  # included with your application, so that you can use the icons in
  # the material Icons class.
  uses-material-design: true

  # To add assets to your application, add an assets section, like this:
  # assets:
  #   - images/a_dot_burr.jpeg
  #   - images/a_dot_ham.jpeg

  # An image asset can refer to one or more resolution-specific "variants", see
  # https://flutter.dev/to/resolution-aware-images

  # For details regarding adding assets from package dependencies, see
  # https://flutter.dev/to/asset-from-package

  # To add custom fonts to your application, add a fonts section here,
  # in this "flutter" section. Each entry in this list should have a
  # "family" key with the font family name, and a "fonts" key with a
  # list giving the asset and other descriptors for the font. For
  # example:
  # fonts:
  #   - family: Schyler
  #     fonts:
  #       - asset: fonts/Schyler-Regular.ttf
  #       - asset: fonts/Schyler-Italic.ttf
  #         style: italic
  #   - family: Trajan Pro
  #     fonts:
  #       - asset: fonts/TrajanPro.ttf
  #       - asset: fonts/TrajanPro_Bold.ttf
  #         weight: 700
  #
  # For details regarding fonts from package dependencies,
  # see https://flutter.dev/to/font-from-package
```
```

## test/widget_test.dart

```dart
// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:firdan_farma/main.dart';

void main() {
  testWidgets('app launches with dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const FirdanFarmaApp());
    expect(find.text('Dashboard'), findsAtLeastNWidgets(1));
  });
}
```

## web/index.html

```html
<!DOCTYPE html>
<html>
<head>
  <!--
    If you are serving your web app in a path other than the root, change the
    href value below to reflect the base path you are serving from.

    The path provided below has to start and end with a slash "/" in order for
    it to work correctly.

    For more details:
    * https://developer.mozilla.org/en-US/docs/Web/HTML/Element/base

    This is a placeholder for base href that will be replaced by the value of
    the `--base-href` argument provided to `flutter build`.
  -->
  <base href="$FLUTTER_BASE_HREF">

  <meta charset="UTF-8">
  <meta content="IE=Edge" http-equiv="X-UA-Compatible">
  <meta name="description" content="A new Flutter project.">

  <!-- iOS meta tags & icons -->
  <meta name="mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black">
  <meta name="apple-mobile-web-app-title" content="firdan_farma">
  <link rel="apple-touch-icon" href="icons/Icon-192.png">

  <!-- Favicon -->
  <link rel="icon" type="image/png" href="favicon.png"/>

  <title>firdan_farma</title>
  <link rel="manifest" href="manifest.json">
</head>
<body>
  <!--
    You can customize the "flutter_bootstrap.js" script.
    This is useful to provide a custom configuration to the Flutter loader
    or to give the user feedback during the initialization process.

    For more details:
    * https://docs.flutter.dev/platform-integration/web/initialization
  -->
  <script src="flutter_bootstrap.js" async></script>
</body>
</html>
```

## web/manifest.json

```json
{
    "name": "firdan_farma",
    "short_name": "firdan_farma",
    "start_url": ".",
    "display": "standalone",
    "background_color": "#0175C2",
    "theme_color": "#0175C2",
    "description": "A new Flutter project.",
    "orientation": "portrait-primary",
    "prefer_related_applications": false,
    "icons": [
        {
            "src": "icons/Icon-192.png",
            "sizes": "192x192",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-512.png",
            "sizes": "512x512",
            "type": "image/png"
        },
        {
            "src": "icons/Icon-maskable-192.png",
            "sizes": "192x192",
            "type": "image/png",
            "purpose": "maskable"
        },
        {
            "src": "icons/Icon-maskable-512.png",
            "sizes": "512x512",
            "type": "image/png",
            "purpose": "maskable"
        }
    ]
}
```
