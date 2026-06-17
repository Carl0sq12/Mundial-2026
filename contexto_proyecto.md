# CONTEXTO COMPLETO DEL PROYECTO

Generado automáticamente por export_context_flutter.dart


# ANÁLISIS DE ARQUITECTURA

## ACIERTOS

✅ Feature "matches" contiene data/domain/presentation.

# ESTRUCTURA DEL PROYECTO

📄 .flutter-plugins-dependencies
📄 .gitignore
📄 .metadata
📄 README.md
📄 analysis_options.yaml
📁 android
    📄 .gitignore
    📁 app
        📄 build.gradle.kts
        📁 src
            📁 debug
                📄 AndroidManifest.xml
            📁 main
                📄 AndroidManifest.xml
                📁 java
                    📁 io
                        📁 flutter
                            📁 plugins
                                📄 GeneratedPluginRegistrant.java
                📁 kotlin
                    📁 com
                        📁 example
                            📁 mundial_2026_app
                                📄 MainActivity.kt
                📁 res
                    📁 drawable
                        📄 launch_background.xml
                    📁 drawable-hdpi
                        📄 ic_launcher_foreground.png
                    📁 drawable-mdpi
                        📄 ic_launcher_foreground.png
                    📁 drawable-v21
                        📄 launch_background.xml
                    📁 drawable-xhdpi
                        📄 ic_launcher_foreground.png
                    📁 drawable-xxhdpi
                        📄 ic_launcher_foreground.png
                    📁 drawable-xxxhdpi
                        📄 ic_launcher_foreground.png
                    📁 mipmap-anydpi-v26
                        📄 ic_launcher.xml
                    📁 mipmap-hdpi
                        📄 ic_launcher.png
                    📁 mipmap-mdpi
                        📄 ic_launcher.png
                    📁 mipmap-xhdpi
                        📄 ic_launcher.png
                    📁 mipmap-xxhdpi
                        📄 ic_launcher.png
                    📁 mipmap-xxxhdpi
                        📄 ic_launcher.png
                    📁 values
                        📄 colors.xml
                        📄 styles.xml
                    📁 values-night
                        📄 styles.xml
            📁 profile
                📄 AndroidManifest.xml
    📄 build.gradle.kts
    📁 gradle
        📁 wrapper
            📄 gradle-wrapper.jar
            📄 gradle-wrapper.properties
    📄 gradle.properties
    📄 gradlew
    📄 gradlew.bat
    📄 local.properties
    📄 mundial_2026_app_android.iml
    📄 settings.gradle.kts
📁 assets
    📁 icon
        📄 app_icon.png
    📁 images
        📄 stadium_la.png
        📄 stadium_miami.png
📁 ios
    📄 .gitignore
    📁 Flutter
        📄 AppFrameworkInfo.plist
        📄 Debug.xcconfig
        📄 Generated.xcconfig
        📄 Release.xcconfig
        📁 ephemeral
            📄 flutter_lldb_helper.py
            📄 flutter_lldbinit
        📄 flutter_export_environment.sh
    📁 Runner
        📄 AppDelegate.swift
        📁 Assets.xcassets
            📁 AppIcon.appiconset
                📄 Contents.json
                📄 Icon-App-1024x1024@1x.png
                📄 Icon-App-20x20@1x.png
                📄 Icon-App-20x20@2x.png
                📄 Icon-App-20x20@3x.png
                📄 Icon-App-29x29@1x.png
                📄 Icon-App-29x29@2x.png
                📄 Icon-App-29x29@3x.png
                📄 Icon-App-40x40@1x.png
                📄 Icon-App-40x40@2x.png
                📄 Icon-App-40x40@3x.png
                📄 Icon-App-60x60@2x.png
                📄 Icon-App-60x60@3x.png
                📄 Icon-App-76x76@1x.png
                📄 Icon-App-76x76@2x.png
                📄 Icon-App-83.5x83.5@2x.png
            📁 LaunchImage.imageset
                📄 Contents.json
                📄 LaunchImage.png
                📄 LaunchImage@2x.png
                📄 LaunchImage@3x.png
                📄 README.md
        📁 Base.lproj
            📄 LaunchScreen.storyboard
            📄 Main.storyboard
        📄 GeneratedPluginRegistrant.h
        📄 GeneratedPluginRegistrant.m
        📄 Info.plist
        📄 Runner-Bridging-Header.h
        📄 SceneDelegate.swift
    📁 Runner.xcodeproj
        📄 project.pbxproj
        📁 project.xcworkspace
            📄 contents.xcworkspacedata
            📁 xcshareddata
                📄 IDEWorkspaceChecks.plist
                📄 WorkspaceSettings.xcsettings
        📁 xcshareddata
            📁 xcschemes
                📄 Runner.xcscheme
    📁 Runner.xcworkspace
        📄 contents.xcworkspacedata
        📁 xcshareddata
            📄 IDEWorkspaceChecks.plist
            📄 WorkspaceSettings.xcsettings
    📁 RunnerTests
        📄 RunnerTests.swift
📁 lib
    📁 core
        📁 constants
            📄 api_constants.dart
        📁 errors
            📄 app_exception.dart
            📄 dio_error_mapper.dart
        📁 network
            📄 dio_client.dart
        📁 utils
            📄 country_utils.dart
            📄 date_formatter.dart
            📄 mock_data.dart
            📄 real_matches_cache.dart
    📁 features
        📁 matches
            📁 data
                📁 datasources
                    📄 matches_remote_datasource.dart
                📁 models
                    📄 match_model.dart
                📁 repositories
                    📄 matches_repository_impl.dart
            📁 domain
                📁 entities
                    📄 match_entity.dart
                    📄 match_stats_entity.dart
                📁 repositories
                    📄 matches_repository.dart
                📁 usecases
                    📄 get_match_by_id.dart
                    📄 get_match_stats.dart
                    📄 get_matches_by_date.dart
            📁 presentation
                📁 pages
                    📄 explore_page.dart
                    📄 home_page.dart
                    📄 main_navigation_page.dart
                    📄 match_detail_page.dart
                📁 widgets
                    📄 concentric_rings_stats.dart
                    📄 match_card.dart
    📄 main.dart
📄 mundial_2026_app.iml
📄 pubspec.yaml
📁 test
    📁 features
        📁 matches
            📄 match_model_test.dart
            📄 matches_pages_test.dart


# CONTENIDO DE LOS ARCHIVOS

          
================================================
📄 ARCHIVO: .flutter-plugins-dependencies
================================================

{"info":"This is a generated file; do not edit or check into version control.","plugins":{"ios":[{"name":"path_provider_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_foundation-2.6.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false}],"android":[{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"jni_flutter","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni_flutter-1.0.1\\\\","native_build":true,"dependencies":["jni"],"dev_dependency":false},{"name":"path_provider_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_android-2.3.1\\\\","native_build":false,"dependencies":["jni","jni_flutter"],"dev_dependency":false}],"macos":[{"name":"path_provider_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_foundation-2.6.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false}],"linux":[{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"path_provider_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_linux-2.2.1\\\\","native_build":false,"dependencies":[],"dev_dependency":false}],"windows":[{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"path_provider_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_windows-2.3.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false}],"web":[]},"dependencyGraph":[{"name":"jni","dependencies":[]},{"name":"jni_flutter","dependencies":["jni"]},{"name":"path_provider","dependencies":["path_provider_android","path_provider_foundation","path_provider_linux","path_provider_windows"]},{"name":"path_provider_android","dependencies":["jni","jni_flutter"]},{"name":"path_provider_foundation","dependencies":[]},{"name":"path_provider_linux","dependencies":[]},{"name":"path_provider_windows","dependencies":[]}],"date_created":"2026-06-16 23:14:18.476048","version":"3.44.0","swift_package_manager_enabled":{"ios":false,"macos":false}}

          
================================================
📄 ARCHIVO: .gitignore
================================================

# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.build/
.buildlog/
.history
.svn/
.swiftpm/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# The .vscode folder contains launch configuration and tasks you configure in
# VS Code which you may wish to be included in version control, so this line
# is commented out by default.
#.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins-dependencies
.pub-cache/
.pub/
/build/
/coverage/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release
# Credenciales y archivos locales de entorno
.env
.env.*
*.keystore
key.properties


          
================================================
📄 ARCHIVO: .metadata
================================================

# This file tracks properties of this Flutter project.
# Used by Flutter tool to assess capabilities and perform upgrades etc.
#
# This file should be version controlled and should not be manually edited.

version:
  revision: "00b0c91f06209d9e4a41f71b7a512d6eb3b9c694"
  channel: "stable"

project_type: app

# Tracks metadata for the flutter migrate command
migration:
  platforms:
    - platform: root
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: android
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: ios
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: linux
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: macos
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: web
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: windows
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694

  # User provided section

  # List of Local paths (relative to this file) that should be
  # ignored by the migrate tool.
  #
  # Files that are not part of the templates will be ignored by default.
  unmanaged_files:
    - 'lib/main.dart'
    - 'ios/Runner.xcodeproj/project.pbxproj'


          
================================================
📄 ARCHIVO: analysis_options.yaml
================================================

# This file configures the analyzer, which statically analyzes Dart code to
# check for errors, warnings, and lints.
#
# The issues identified by the analyzer are surfaced in the UI of Dart-enabled
# IDEs (https://dart.dev/tools#ides-and-editors). The analyzer can also be
# invoked from the command line by running `flutter analyze`.

# The following line activates a set of recommended lints for Flutter apps,
# packages, and plugins designed to encourage good coding practices.
include: package:flutter_lints/flutter.yaml

analyzer:
  exclude:
    - export_context_flutter.dart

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


          
================================================
📄 ARCHIVO: android\.gitignore
================================================

gradle-wrapper.jar
/.gradle
/captures/
/gradlew
/gradlew.bat
/local.properties
GeneratedPluginRegistrant.java
.cxx/

# Remember to never publicly share your keystore.
# See https://flutter.dev/to/reference-keystore
key.properties
**/*.keystore
**/*.jks


          
================================================
📄 ARCHIVO: ios\.gitignore
================================================

**/dgph
*.mode1v3
*.mode2v3
*.moved-aside
*.pbxuser
*.perspectivev3
**/*sync/
.sconsign.dblite
.tags*
**/.vagrant/
**/DerivedData/
Icon?
**/Pods/
**/.symlinks/
profile
xcuserdata
**/.generated/
Flutter/App.framework
Flutter/Flutter.framework
Flutter/Flutter.podspec
Flutter/Generated.xcconfig
Flutter/ephemeral/
Flutter/app.flx
Flutter/app.zip
Flutter/flutter_assets/
Flutter/flutter_export_environment.sh
ServiceDefinitions.json
Runner/GeneratedPluginRegistrant.*

# Exceptions to above rules.
!default.mode1v3
!default.mode2v3
!default.pbxuser
!default.perspectivev3


          
================================================
📄 ARCHIVO: ios\Flutter\Debug.xcconfig
================================================

#include "Generated.xcconfig"


          
================================================
📄 ARCHIVO: ios\Flutter\Generated.xcconfig
================================================

// This is a generated file; do not edit or check into version control.
FLUTTER_ROOT=C:\Users\andre\flutter
FLUTTER_APPLICATION_PATH=C:\Users\andre\mundial_2026_app
COCOAPODS_PARALLEL_CODE_SIGN=true
FLUTTER_TARGET=lib\main.dart
FLUTTER_BUILD_DIR=build
FLUTTER_BUILD_NAME=1.0.0
FLUTTER_BUILD_NUMBER=1
EXCLUDED_ARCHS[sdk=iphonesimulator*]=i386
EXCLUDED_ARCHS[sdk=iphoneos*]=armv7
DART_OBFUSCATION=false
TRACK_WIDGET_CREATION=true
TREE_SHAKE_ICONS=false
PACKAGE_CONFIG=.dart_tool/package_config.json


          
================================================
📄 ARCHIVO: ios\Flutter\Release.xcconfig
================================================

#include "Generated.xcconfig"


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\AppIcon.appiconset\Contents.json
================================================

{
  "images" : [
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "83.5x83.5",
      "idiom" : "ipad",
      "filename" : "Icon-App-83.5x83.5@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "1024x1024",
      "idiom" : "ios-marketing",
      "filename" : "Icon-App-1024x1024@1x.png",
      "scale" : "1x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\LaunchImage.imageset\Contents.json
================================================

{
  "images" : [
    {
      "idiom" : "universal",
      "filename" : "LaunchImage.png",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "filename" : "LaunchImage@2x.png",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "filename" : "LaunchImage@3x.png",
      "scale" : "3x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\LaunchImage.imageset\README.md
================================================

# Launch Screen Assets

You can customize the launch screen with your own desired assets by replacing the image files in this directory.

You can also do it by opening your Flutter project's Xcode project with `open ios/Runner.xcworkspace`, selecting `Runner/Assets.xcassets` in the Project Navigator and dropping in the desired images.

          
================================================
📄 ARCHIVO: lib\core\constants\api_constants.dart
================================================

class ApiConstants {
  static const baseUrl = 'https://apiv3.apifootball.com/';
  static const worldCupLeagueId = String.fromEnvironment(
    'FOOTBALL_LEAGUE_ID',
    defaultValue: '',
  );
  static const timezone = 'America/Guayaquil';

  static const apiKey = String.fromEnvironment('FOOTBALL_API_KEY');

  static String get maskedApiKey {
    if (apiKey.isEmpty) return 'NO CONFIGURADA';
    if (apiKey.length <= 8) return '***';
    return '${apiKey.substring(0, 4)}...${apiKey.substring(apiKey.length - 4)}';
  }
}


          
================================================
📄 ARCHIVO: lib\core\errors\app_exception.dart
================================================

class AppException implements Exception {
  final String message;

  const AppException(this.message);

  @override
  String toString() => message;
}


          
================================================
📄 ARCHIVO: lib\core\errors\dio_error_mapper.dart
================================================

import 'package:dio/dio.dart';

import 'app_exception.dart';

AppException mapDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const AppException('La petición superó el tiempo de espera');
    case DioExceptionType.connectionError:
      return const AppException('No existe conexión con el servidor');
    case DioExceptionType.badResponse:
      return AppException(
        'La API respondió con error ${error.response?.statusCode}',
      );
    default:
      return const AppException('Error inesperado al consultar los partidos');
  }
}


          
================================================
📄 ARCHIVO: lib\core\network\dio_client.dart
================================================

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_constants.dart';

class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept'] = 'application/json';
          debugPrint(
            'apifootball REQUEST ${options.method} ${options.uri} | key=${ApiConstants.maskedApiKey}',
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          final data = response.data;
          final count = data is List ? data.length : 'N/D';
          debugPrint(
            'apifootball RESPONSE ${response.statusCode} ${response.requestOptions.path} | items=$count',
          );
          return handler.next(response);
        },
        onError: (error, handler) {
          debugPrint(
            'apifootball ERROR ${error.response?.statusCode ?? error.type} ${error.requestOptions.path}: ${error.message}',
          );
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}


          
================================================
📄 ARCHIVO: lib\core\utils\country_utils.dart
================================================

import 'package:flutter/material.dart';

class CountryUtils {
  static const Map<String, String> _countryCodes = {
    'argentina': 'ar',
    'brasil': 'br',
    'brazil': 'br',
    'alemania': 'de',
    'germany': 'de',
    'usa': 'us',
    'united states': 'us',
    'united states of america': 'us',
    'estados unidos': 'us',
    'mexico': 'mx',
    'méxico': 'mx',
    'spain': 'es',
    'espana': 'es',
    'españa': 'es',
    'ecuador': 'ec',
    'japan': 'jp',
    'japon': 'jp',
    'japón': 'jp',
    'canada': 'ca',
    'canadá': 'ca',
    'france': 'fr',
    'francia': 'fr',
    'england': 'gb-eng',
    'inglaterra': 'gb-eng',
    'portugal': 'pt',
    'italy': 'it',
    'italia': 'it',
    'netherlands': 'nl',
    'paises bajos': 'nl',
    'países bajos': 'nl',
    'morocco': 'ma',
    'marruecos': 'ma',
    'croatia': 'hr',
    'croacia': 'hr',
    'uruguay': 'uy',
    'colombia': 'co',
    'belgium': 'be',
    'belgica': 'be',
    'bélgica': 'be',
    'senegal': 'sn',
    'saudi arabia': 'sa',
    'arabia saudita': 'sa',
    'south korea': 'kr',
    'korea republic': 'kr',
    'republic of korea': 'kr',
    'corea del sur': 'kr',
    'switzerland': 'ch',
    'suiza': 'ch',
    'ghana': 'gh',
    'cameroon': 'cm',
    'camerun': 'cm',
    'camerún': 'cm',
    'tunisia': 'tn',
    'tunez': 'tn',
    'túnez': 'tn',
    'poland': 'pl',
    'polonia': 'pl',
    'denmark': 'dk',
    'dinamarca': 'dk',
    'australia': 'au',
    'costa rica': 'cr',
    'wales': 'gb-wls',
    'gales': 'gb-wls',
    'iran': 'ir',
    'ir iran': 'ir',
    'iran ir': 'ir',
    'irán': 'ir',
    'islamic republic of iran': 'ir',
    'qatar': 'qa',
    'catar': 'qa',
    'ivory coast': 'ci',
    "cote d'ivoire": 'ci',
    "côte d'ivoire": 'ci',
    'cote divoire': 'ci',
    'costa de marfil': 'ci',
    'nigeria': 'ng',
    'new zealand': 'nz',
    'nueva zelanda': 'nz',
    'new zealand all whites': 'nz',
    'paraguay': 'py',
    'peru': 'pe',
    'perú': 'pe',
    'chile': 'cl',
    'venezuela': 've',
    'bolivia': 'bo',
    'albania': 'al',
    'austria': 'at',
    'czech republic': 'cz',
    'czechia': 'cz',
    'republica checa': 'cz',
    'hungary': 'hu',
    'hungria': 'hu',
    'romania': 'ro',
    'rumania': 'ro',
    'serbia': 'rs',
    'slovakia': 'sk',
    'eslovaquia': 'sk',
    'ukraine': 'ua',
    'ucrania': 'ua',
    'turkey': 'tr',
    'turkiye': 'tr',
    'turquia': 'tr',
    'egypt': 'eg',
    'egipto': 'eg',
    'algeria': 'dz',
    'argelia': 'dz',
    'mali': 'ml',
    'guinea': 'gn',
    'zambia': 'zm',
    'kenya': 'ke',
    'tanzania': 'tz',
    'indonesia': 'id',
    'thailand': 'th',
    'tailandia': 'th',
    'vietnam': 'vn',
    'china pr': 'cn',
    'china': 'cn',
    'china peoples republic': 'cn',
    "china people's republic": 'cn',
    'iraq': 'iq',
    'jordan': 'jo',
    'jordania': 'jo',
    'united arab emirates': 'ae',
    'emiratos arabes unidos': 'ae',
    'oman': 'om',
    'kuwait': 'kw',
    'northern ireland': 'gb-nir',
    'irlanda del norte': 'gb-nir',
    'scotland': 'gb-sct',
    'escocia': 'gb-sct',
    'greece': 'gr',
    'grecia': 'gr',
    'sweden': 'se',
    'suecia': 'se',
    'norway': 'no',
    'noruega': 'no',
    'finland': 'fi',
    'finlandia': 'fi',
    'russia': 'ru',
    'rusia': 'ru',
    'south africa': 'za',
    'sudafrica': 'za',
    'sudáfrica': 'za',
    // Additional FIFA/apifootball variants
    'república checa': 'cz',
    'turkïye': 'tr',
    'dr congo': 'cd',
    'congo dr': 'cd',
    'democratic republic of congo': 'cd',
    'congo': 'cg',
    'honduras': 'hn',
    'el salvador': 'sv',
    'panama': 'pa',
    'panamá': 'pa',
    'cuba': 'cu',
    'jamaica': 'jm',
    'trinidad and tobago': 'tt',
    'haiti': 'ht',
    'haití': 'ht',
    'guatemala': 'gt',
    'nicaragua': 'ni',
    'ireland': 'ie',
    'irlanda': 'ie',
    'luxembourg': 'lu',
    'iceland': 'is',
    'islandia': 'is',
    'israel': 'il',
    'lebanon': 'lb',
    'libano': 'lb',
    'syria': 'sy',
    'siria': 'sy',
    'bahrain': 'bh',
    'bahréin': 'bh',
    'myanmar': 'mm',
    'philippines': 'ph',
    'filipinas': 'ph',
    'malaysia': 'my',
    'malaisia': 'my',
    'singapore': 'sg',
    'singapur': 'sg',
    'india': 'in',
    'pakistan': 'pk',
    'bangladesh': 'bd',
    'nepal': 'np',
    'sri lanka': 'lk',
    'etiopía': 'et',
    'uganda': 'ug',
    'mozambique': 'mz',
    'zimbabwe': 'zw',
    'namibia': 'na',
    'botswana': 'bw',
    'angola': 'ao',
    'libya': 'ly',
    'libia': 'ly',
    'sudan': 'sd',
    'guinea bissau': 'gw',
    'sierra leone': 'sl',
    'liberia': 'lr',
    'burkina faso': 'bf',
    'benin': 'bj',
    'togo': 'tg',
    'gabon': 'ga',
    'equatorial guinea': 'gq',
    'guinea ecuatorial': 'gq',
    'comoros': 'km',
    'cape verde': 'cv',
    'cabo verde': 'cv',
    'mauritius': 'mu',
    'seychelles': 'sc',
    'madagascar': 'mg',
    'malawi': 'mw',
    'rwanda': 'rw',
    'burundi': 'bi',
    'eritrea': 'er',
    'djibouti': 'dj',
    'somalia': 'so',
    'south sudan': 'ss',
    'central african republic': 'cf',
    'chad': 'td',
    'niger': 'ne',
    'mauritania': 'mr',
    'gambia': 'gm',
    'lesotho': 'ls',
    'eswatini': 'sz',
    'swaziland': 'sz',
  };

  static const Map<String, String> _spanishNames = {
    'argentina': 'Argentina',
    'brasil': 'Brasil',
    'brazil': 'Brasil',
    'alemania': 'Alemania',
    'germany': 'Alemania',
    'usa': 'Estados Unidos',
    'united states': 'Estados Unidos',
    'united states of america': 'Estados Unidos',
    'estados unidos': 'Estados Unidos',
    'mexico': 'México',
    'méxico': 'México',
    'spain': 'España',
    'espana': 'España',
    'españa': 'España',
    'ecuador': 'Ecuador',
    'japan': 'Japón',
    'japon': 'Japón',
    'japón': 'Japón',
    'canada': 'Canadá',
    'canadá': 'Canadá',
    'france': 'Francia',
    'francia': 'Francia',
    'england': 'Inglaterra',
    'inglaterra': 'Inglaterra',
    'portugal': 'Portugal',
    'italy': 'Italia',
    'italia': 'Italia',
    'netherlands': 'Países Bajos',
    'paises bajos': 'Países Bajos',
    'países bajos': 'Países Bajos',
    'morocco': 'Marruecos',
    'marruecos': 'Marruecos',
    'croatia': 'Croacia',
    'croacia': 'Croacia',
    'uruguay': 'Uruguay',
    'colombia': 'Colombia',
    'belgium': 'Bélgica',
    'belgica': 'Bélgica',
    'bélgica': 'Bélgica',
    'senegal': 'Senegal',
    'saudi arabia': 'Arabia Saudita',
    'arabia saudita': 'Arabia Saudita',
    'south korea': 'Corea del Sur',
    'korea republic': 'Corea del Sur',
    'republic of korea': 'Corea del Sur',
    'corea del sur': 'Corea del Sur',
    'switzerland': 'Suiza',
    'suiza': 'Suiza',
    'ghana': 'Ghana',
    'cameroon': 'Camerún',
    'camerun': 'Camerún',
    'camerún': 'Camerún',
    'tunisia': 'Túnez',
    'tunez': 'Túnez',
    'túnez': 'Túnez',
    'poland': 'Polonia',
    'polonia': 'Polonia',
    'denmark': 'Dinamarca',
    'dinamarca': 'Dinamarca',
    'australia': 'Australia',
    'costa rica': 'Costa Rica',
    'wales': 'Gales',
    'gales': 'Gales',
    'iran': 'Irán',
    'ir iran': 'Irán',
    'iran ir': 'Irán',
    'islamic republic of iran': 'Irán',
    'irán': 'Irán',
    'qatar': 'Catar',
    'catar': 'Catar',
    'ivory coast': 'Costa de Marfil',
    "cote d'ivoire": 'Costa de Marfil',
    "côte d'ivoire": 'Costa de Marfil',
    'cote divoire': 'Costa de Marfil',
    'costa de marfil': 'Costa de Marfil',
    'nigeria': 'Nigeria',
    'new zealand': 'Nueva Zelanda',
    'nueva zelanda': 'Nueva Zelanda',
    'new zealand all whites': 'Nueva Zelanda',
    'paraguay': 'Paraguay',
    'peru': 'Perú',
    'perú': 'Perú',
    'chile': 'Chile',
    'venezuela': 'Venezuela',
    'bolivia': 'Bolivia',
    'albania': 'Albania',
    'austria': 'Austria',
    'czech republic': 'República Checa',
    'czechia': 'República Checa',
    'republica checa': 'República Checa',
    'republic of ireland': 'Irlanda',
    'ireland': 'Irlanda',
    'irlanda': 'Irlanda',
    'hungary': 'Hungría',
    'hungria': 'Hungría',
    'romania': 'Rumania',
    'rumania': 'Rumania',
    'serbia': 'Serbia',
    'slovakia': 'Eslovaquia',
    'eslovaquia': 'Eslovaquia',
    'ukraine': 'Ucrania',
    'ucrania': 'Ucrania',
    'turkey': 'Turquía',
    'turkiye': 'Turquía',
    'turquia': 'Turquía',
    'egypt': 'Egipto',
    'egipto': 'Egipto',
    'algeria': 'Argelia',
    'argelia': 'Argelia',
    'mali': 'Malí',
    'indonesia': 'Indonesia',
    'thailand': 'Tailandia',
    'tailandia': 'Tailandia',
    'china pr': 'China',
    'china': 'China',
    'china peoples republic': 'China',
    "china people's republic": 'China',
    'iraq': 'Irak',
    'jordan': 'Jordania',
    'jordania': 'Jordania',
    'united arab emirates': 'Emiratos Árabes Unidos',
    'emiratos arabes unidos': 'Emiratos Árabes Unidos',
    'scotland': 'Escocia',
    'escocia': 'Escocia',
    'northern ireland': 'Irlanda del Norte',
    'irlanda del norte': 'Irlanda del Norte',
    'greece': 'Grecia',
    'grecia': 'Grecia',
    'sweden': 'Suecia',
    'suecia': 'Suecia',
    'norway': 'Noruega',
    'noruega': 'Noruega',
    'south africa': 'Sudáfrica',
    'sudafrica': 'Sudáfrica',
    'honduras': 'Honduras',
    'el salvador': 'El Salvador',
    'panama': 'Panamá',
    'panamá': 'Panamá',
    'cuba': 'Cuba',
    'jamaica': 'Jamaica',
    'haiti': 'Haití',
    'haití': 'Haití',
    'guatemala': 'Guatemala',
    'iceland': 'Islandia',
    'islandia': 'Islandia',
    'israel': 'Israel',
    'india': 'India',
  };

  static String getSpanishName(String countryName) {
    if (countryName.isEmpty ||
        countryName.trim().toLowerCase() == 'por definir') {
      return 'Por definir';
    }
    final name = _normalize(countryName);

    if (_spanishNames.containsKey(name)) {
      return _spanishNames[name]!;
    }

    if (name.contains('usa') || name.contains('united states')) {
      return 'Estados Unidos';
    }
    if (name.contains('mexico')) return 'México';
    if (name.contains('korea') || name.contains('republic of korea')) {
      return 'Corea del Sur';
    }
    if (name.contains('ir iran') || name.contains('iran')) return 'Irán';
    if (name.contains('england')) return 'Inglaterra';
    if (name.contains('wales')) return 'Gales';
    if (name.contains('scotland')) return 'Escocia';
    if (name.contains('northern') && name.contains('ireland')) {
      return 'Irlanda del Norte';
    }
    if (name.contains('ireland')) return 'Irlanda';
    if (name.contains('ivoire') || name.contains('ivory')) {
      return 'Costa de Marfil';
    }
    if (name.contains('saudi')) return 'Arabia Saudita';
    if (name.contains('china')) return 'China';
    if (name.contains('turkey') || name.contains('turkiye')) return 'Turquía';
    if (name.contains('egypt')) return 'Egipto';
    if (name.contains('czech') || name.contains('czechia')) {
      return 'República Checa';
    }
    if (name.contains('emirates')) return 'Emiratos Árabes Unidos';
    if (name.contains('new zealand')) return 'Nueva Zelanda';
    if (name.contains('cameroon')) return 'Camerún';
    if (name.contains('brazil') || name.contains('brasil')) return 'Brasil';

    return countryName
        .split(' ')
        .map((str) {
          if (str.isEmpty) return '';
          return str[0].toUpperCase() + str.substring(1);
        })
        .join(' ');
  }

  static String getCountryCode(String countryName) {
    if (countryName.isEmpty ||
        countryName.trim().toLowerCase() == 'por definir') {
      return 'un';
    }
    final name = _normalize(countryName);

    if (_countryCodes.containsKey(name)) {
      return _countryCodes[name]!;
    }

    if (name.contains('usa') || name.contains('united states')) return 'us';
    if (name.contains('mexico')) return 'mx';
    if (name.contains('korea') || name.contains('republic of korea')) {
      return 'kr';
    }
    if (name.contains('ir iran') || name.contains('iran')) return 'ir';
    if (name.contains('england')) return 'gb-eng';
    if (name.contains('wales')) return 'gb-wls';
    if (name.contains('scotland')) return 'gb-sct';
    if (name.contains('northern') && name.contains('ireland')) return 'gb-nir';
    if (name.contains('ireland')) return 'ie';
    if (name.contains('ivoire') || name.contains('ivory')) return 'ci';
    if (name.contains('saudi')) return 'sa';
    if (name.contains('china')) return 'cn';
    if (name.contains('turkey') || name.contains('turkiye')) return 'tr';
    if (name.contains('egypt')) return 'eg';
    if (name.contains('czech') || name.contains('czechia')) return 'cz';
    if (name.contains('emirates')) return 'ae';
    if (name.contains('new zealand')) return 'nz';
    if (name.contains('cameroon')) return 'cm';
    if (name.contains('brazil') || name.contains('brasil')) return 'br';

    return 'un';
  }

  static String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u')
        .replaceAll('ñ', 'n')
        .replaceAll('ï', 'i')
        .replaceAll("'", '')
        .replaceAll('\u2019', '')
        .replaceAll('\u00f4', 'o')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  static String getFlagUrl(String countryName) {
    final code = getCountryCode(countryName);
    if (code == 'un') {
      return 'https://flagcdn.com/w160/un.png';
    }
    return 'https://flagcdn.com/w160/$code.png';
  }

  static Widget getFlagWidget(String countryName, {double size = 40}) {
    final url = getFlagUrl(countryName);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey[200],
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Icon(
                Icons.sports_soccer,
                size: size * 0.6,
                color: Colors.grey[600],
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: size * 0.5,
                height: size * 0.5,
                child: const CircularProgressIndicator(strokeWidth: 1.5),
              ),
            );
          },
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\core\utils\date_formatter.dart
================================================




          
================================================
📄 ARCHIVO: lib\core\utils\mock_data.dart
================================================

import '../../features/matches/domain/entities/match_entity.dart';
import '../../features/matches/domain/entities/match_stats_entity.dart';

class MockData {
  static final List<MatchEntity> allMatches = [
    MatchEntity(
      id: 2001,
      homeTeam: 'Estados Unidos',
      awayTeam: 'México',
      homeScore: 0,
      awayScore: 0,
      date: DateTime(2026, 6, 14, 18, 0),
      status: 'FINISHED',
      stage: 'GROUP_STAGE',
      group: 'Grupo A',
      venue: 'SoFi Stadium, Los Angeles',
    ),
    MatchEntity(
      id: 2002,
      homeTeam: 'Brasil',
      awayTeam: 'Alemania',
      homeScore: 2,
      awayScore: 1,
      date: DateTime(2026, 6, 14, 15, 0),
      status: 'FINISHED',
      stage: 'GROUP_STAGE',
      group: 'Grupo B',
      venue: 'Hard Rock Stadium, Miami',
    ),
    MatchEntity(
      id: 2003,
      homeTeam: 'España',
      awayTeam: 'Argentina',
      homeScore: 1,
      awayScore: 3,
      date: DateTime(2026, 6, 14, 20, 0),
      status: 'FINISHED',
      stage: 'GROUP_STAGE',
      group: 'Grupo C',
      venue: 'MetLife Stadium, New York',
    ),
    MatchEntity(
      id: 2004,
      homeTeam: 'Ecuador',
      awayTeam: 'Japón',
      homeScore: 2,
      awayScore: 2,
      date: DateTime(2026, 6, 15, 18, 0),
      status: 'FINISHED',
      stage: 'GROUP_STAGE',
      group: 'Grupo E',
      venue: 'Estadio Azteca, Ciudad de México',
    ),
    MatchEntity(
      id: 2005,
      homeTeam: 'Canadá',
      awayTeam: 'Francia',
      homeScore: 1,
      awayScore: 4,
      date: DateTime(2026, 6, 16, 17, 0),
      status: 'FINISHED',
      stage: 'GROUP_STAGE',
      group: 'Grupo A',
      venue: 'BC Place, Vancouver',
    ),
    MatchEntity(
      id: 2006,
      homeTeam: 'Portugal',
      awayTeam: 'Italia',
      homeScore: null,
      awayScore: null,
      date: DateTime(2026, 6, 16, 20, 0),
      status: 'SCHEDULED',
      stage: 'GROUP_STAGE',
      group: 'Grupo D',
      venue: 'AT&T Stadium, Dallas',
    ),
    MatchEntity(
      id: 2007,
      homeTeam: 'Marruecos',
      awayTeam: 'Colombia',
      homeScore: null,
      awayScore: null,
      date: DateTime(2026, 6, 17, 18, 0),
      status: 'SCHEDULED',
      stage: 'GROUP_STAGE',
      group: 'Grupo F',
      venue: 'Levi\'s Stadium, San Francisco',
    ),
    MatchEntity(
      id: 2008,
      homeTeam: 'Inglaterra',
      awayTeam: 'Países Bajos',
      homeScore: null,
      awayScore: null,
      date: DateTime(2026, 6, 17, 21, 0),
      status: 'SCHEDULED',
      stage: 'GROUP_STAGE',
      group: 'Grupo G',
      venue: 'Rose Bowl, Los Angeles',
    ),
  ];

  static List<MatchEntity> getMatchesByDate(DateTime date) {
    return allMatches.where((match) {
      return match.date.year == date.year &&
          match.date.month == date.month &&
          match.date.day == date.day;
    }).toList();
  }

  static MatchEntity getMatchById(int id) {
    return allMatches.firstWhere(
      (match) => match.id == id,
      orElse: () => MatchEntity(
        id: id,
        homeTeam: 'Local',
        awayTeam: 'Visitante',
        homeScore: null,
        awayScore: null,
        date: DateTime.now(),
        status: 'SCHEDULED',
        stage: 'GROUP_STAGE',
      ),
    );
  }

  static MatchDetailStats getStatsForMatch(int matchId) {
    final match = getMatchById(matchId);
    if (match.status == 'SCHEDULED') {
      return const MatchDetailStats(
        homePossession: 0.5,
        awayPossession: 0.5,
        homeShots: 0,
        awayShots: 0,
        homeFouls: 0,
        awayFouls: 0,
        homeLineup: [],
        awayLineup: [],
        timeline: [],
      );
    }

    if (matchId == 2001) {
      return const MatchDetailStats(
        homePossession: 0.52,
        awayPossession: 0.48,
        homeShots: 12,
        awayShots: 9,
        homeFouls: 14,
        awayFouls: 16,
        homeLineup: [
          'Matt Turner (GK)',
          'Sergiño Dest',
          'Walker Zimmerman',
          'Tim Ream',
          'Antonee Robinson',
          'Tyler Adams',
          'Weston McKennie',
          'Yunus Musah',
          'Christian Pulisic (C)',
          'Timothy Weah',
          'Folarin Balogun',
        ],
        awayLineup: [
          'Guillermo Ochoa (GK)',
          'Jorge Sánchez',
          'Johan Vásquez',
          'César Montes',
          'Jesús Gallardo',
          'Edson Álvarez (C)',
          'Luis Chávez',
          'Erick Sánchez',
          'Uriel Antuna',
          'Hirving Lozano',
          'Santiago Giménez',
        ],
        timeline: [
          TimelineEvent(
            minute: 0,
            type: 'info',
            player: '',
            team: '',
            description:
                '¡Silbatazo inicial! Inicia el partido en Los Angeles.',
          ),
          TimelineEvent(
            minute: 18,
            type: 'yellow_card',
            player: 'Edson Álvarez',
            team: 'México',
            description: 'Tarjeta amarilla por falta tardía sobre Pulisic.',
          ),
          TimelineEvent(
            minute: 34,
            type: 'substitution',
            player: 'Tyler Adams',
            team: 'Estados Unidos',
            description: 'Entra Johnny Cardoso, sale Tyler Adams (lesión).',
          ),
          TimelineEvent(
            minute: 45,
            type: 'info',
            player: '',
            team: '',
            description: 'Fin del primer tiempo. Estados Unidos 0 - 0 México.',
          ),
          TimelineEvent(
            minute: 62,
            type: 'yellow_card',
            player: 'Weston McKennie',
            team: 'Estados Unidos',
            description: 'Tarjeta amarilla por discutir con el árbitro.',
          ),
          TimelineEvent(
            minute: 75,
            type: 'substitution',
            player: 'Santiago Giménez',
            team: 'México',
            description: 'Entra Henry Martín, sale Santiago Giménez.',
          ),
          TimelineEvent(
            minute: 90,
            type: 'info',
            player: '',
            team: '',
            description: 'Fin del partido. Empate sin goles en un gran duelo.',
          ),
        ],
      );
    }

    if (matchId == 2002) {
      return const MatchDetailStats(
        homePossession: 0.55,
        awayPossession: 0.45,
        homeShots: 17,
        awayShots: 10,
        homeFouls: 11,
        awayFouls: 14,
        homeLineup: [
          'Alisson (GK)',
          'Danilo',
          'Marquinhos (C)',
          'Gabriel Magalhães',
          'Guilherme Arana',
          'Casemiro',
          'Bruno Guimarães',
          'Lucas Paquetá',
          'Rodrygo',
          'Vinícius Jr.',
          'Endrick',
        ],
        awayLineup: [
          'Manuel Neuer (GK)',
          'Joshua Kimmich',
          'Antonio Rüdiger',
          'Jonathan Tah',
          'Maximilian Mittelstädt',
          'Robert Andrich',
          'Granit Xhaka',
          'Jamal Musiala',
          'Florian Wirtz',
          'Leroy Sané',
          'Kai Havertz (C)',
        ],
        timeline: [
          TimelineEvent(
            minute: 0,
            type: 'info',
            player: '',
            team: '',
            description: '¡Arranca el duelo de gigantes en Miami!',
          ),
          TimelineEvent(
            minute: 23,
            type: 'goal',
            player: 'Vinícius Jr.',
            team: 'Brasil',
            description: '¡Gooool! Vinícius Jr. anota de zurda (1-0).',
          ),
          TimelineEvent(
            minute: 41,
            type: 'yellow_card',
            player: 'Granit Xhaka',
            team: 'Alemania',
            description: 'Tarjeta amarilla por entrada dura.',
          ),
          TimelineEvent(
            minute: 45,
            type: 'info',
            player: '',
            team: '',
            description: 'Medio tiempo. Brasil 1 - 0 Alemania.',
          ),
          TimelineEvent(
            minute: 58,
            type: 'goal',
            player: 'Rodrygo',
            team: 'Brasil',
            description: '¡Goool! Rodrygo al ángulo (2-0).',
          ),
          TimelineEvent(
            minute: 71,
            type: 'goal',
            player: 'Kai Havertz',
            team: 'Alemania',
            description: '¡Descuenta Alemania! Havertz de cabeza (2-1).',
          ),
          TimelineEvent(
            minute: 80,
            type: 'substitution',
            player: 'Endrick',
            team: 'Brasil',
            description: 'Entra Militão, sale Endrick.',
          ),
          TimelineEvent(
            minute: 90,
            type: 'info',
            player: '',
            team: '',
            description: 'Final. Brasil 2 - 1 Alemania.',
          ),
        ],
      );
    }

    if (matchId == 2003) {
      return const MatchDetailStats(
        homePossession: 0.48,
        awayPossession: 0.52,
        homeShots: 11,
        awayShots: 15,
        homeFouls: 13,
        awayFouls: 10,
        homeLineup: [
          'Unai Simón (GK)',
          'Dani Carvajal',
          'Pau Cubarsí',
          'Aymeric Laporte',
          'Alejandro Grimaldo',
          'Rodri (C)',
          'Pedri',
          'Gavi',
          'Lamine Yamal',
          'Álvaro Morata',
          'Nico Williams',
        ],
        awayLineup: [
          'Emiliano Martínez (GK)',
          'Nahuel Molina',
          'Cristian Romero',
          'Lisandro Martínez',
          'Nicolás Tagliafico',
          'Rodrigo De Paul',
          'Enzo Fernández',
          'Alexis Mac Allister',
          'Ángel Di María',
          'Lionel Messi (C)',
          'Julián Álvarez',
        ],
        timeline: [
          TimelineEvent(
            minute: 0,
            type: 'info',
            player: '',
            team: '',
            description: '¡Comienza el clásico en Nueva York!',
          ),
          TimelineEvent(
            minute: 15,
            type: 'goal',
            player: 'Lamine Yamal',
            team: 'España',
            description: '¡Goool! Lamine Yamal abre el marcador (1-0).',
          ),
          TimelineEvent(
            minute: 32,
            type: 'goal',
            player: 'Lionel Messi',
            team: 'Argentina',
            description: '¡Empata Argentina! Messi de falta directa (1-1).',
          ),
          TimelineEvent(
            minute: 45,
            type: 'info',
            player: '',
            team: '',
            description: 'Medio tiempo. España 1 - 1 Argentina.',
          ),
          TimelineEvent(
            minute: 54,
            type: 'yellow_card',
            player: 'Rodri',
            team: 'España',
            description: 'Tarjeta amarilla por protesta.',
          ),
          TimelineEvent(
            minute: 67,
            type: 'goal',
            player: 'Julián Álvarez',
            team: 'Argentina',
            description: '¡Argentina toma ventaja! Álvarez (1-2).',
          ),
          TimelineEvent(
            minute: 79,
            type: 'goal',
            player: 'Lionel Messi',
            team: 'Argentina',
            description: '¡Doblete de Messi! Definición perfecta (1-3).',
          ),
          TimelineEvent(
            minute: 90,
            type: 'info',
            player: '',
            team: '',
            description: 'Final. España 1 - 3 Argentina.',
          ),
        ],
      );
    }

    if (matchId == 2004) {
      return const MatchDetailStats(
        homePossession: 0.46,
        awayPossession: 0.54,
        homeShots: 9,
        awayShots: 13,
        homeFouls: 15,
        awayFouls: 9,
        homeLineup: [
          'Hernán Galíndez (GK)',
          'Angelo Preciado',
          'Félix Torres',
          'Piero Hincapié',
          'Pervis Estupiñán',
          'Carlos Gruezo',
          'Moisés Caicedo (C)',
          'Jeremy Sarmiento',
          'Gonzalo Plata',
          'Enner Valencia',
          'Michael Estrada',
        ],
        awayLineup: [
          'Zion Suzuki (GK)',
          'Hiroki Sakai',
          'Maya Yoshida (C)',
          'Ko Itakura',
          'Yuto Nagatomo',
          'Wataru Endo',
          'Gaku Shibasaki',
          'Junya Ito',
          'Ao Tanaka',
          'Kaoru Mitoma',
          'Ayase Ueda',
        ],
        timeline: [
          TimelineEvent(
            minute: 0,
            type: 'info',
            player: '',
            team: '',
            description: '¡Inicia el partido en el Estadio Azteca!',
          ),
          TimelineEvent(
            minute: 19,
            type: 'goal',
            player: 'Enner Valencia',
            team: 'Ecuador',
            description: '¡Goool! Valencia cabecea al fondo (1-0).',
          ),
          TimelineEvent(
            minute: 37,
            type: 'goal',
            player: 'Kaoru Mitoma',
            team: 'Japón',
            description: '¡Empata Japón! Mitoma desde el área (1-1).',
          ),
          TimelineEvent(
            minute: 45,
            type: 'info',
            player: '',
            team: '',
            description: 'Medio tiempo. Ecuador 1 - 1 Japón.',
          ),
          TimelineEvent(
            minute: 60,
            type: 'goal',
            player: 'Moisés Caicedo',
            team: 'Ecuador',
            description: '¡Caicedo marca de media distancia! (2-1).',
          ),
          TimelineEvent(
            minute: 83,
            type: 'goal',
            player: 'Ayase Ueda',
            team: 'Japón',
            description: '¡Empate Japón! Ueda al primer palo (2-2).',
          ),
          TimelineEvent(
            minute: 90,
            type: 'info',
            player: '',
            team: '',
            description: 'Final. Ecuador 2 - 2 Japón. Gran partido.',
          ),
        ],
      );
    }

    if (matchId == 2005) {
      return const MatchDetailStats(
        homePossession: 0.38,
        awayPossession: 0.62,
        homeShots: 6,
        awayShots: 19,
        homeFouls: 16,
        awayFouls: 8,
        homeLineup: [
          'Maxime Crépeau (GK)',
          'Richie Laryea',
          'Kamal Miller',
          'Steven Vitória',
          'Alphonso Davies (C)',
          'Stephen Eustáquio',
          'Atiba Hutchinson',
          'Jonathan Osorio',
          'Tajon Buchanan',
          'Jonathan David',
          'Cyle Larin',
        ],
        awayLineup: [
          'Mike Maignan (GK)',
          'Benjamin Pavard',
          'Dayot Upamecano',
          'William Saliba',
          'Theo Hernández',
          'Aurélien Tchouaméni',
          'Adrien Rabiot',
          'Antoine Griezmann (C)',
          'Ousmane Dembélé',
          'Kylian Mbappé',
          'Marcus Thuram',
        ],
        timeline: [
          TimelineEvent(
            minute: 0,
            type: 'info',
            player: '',
            team: '',
            description: '¡Comienza en Vancouver!',
          ),
          TimelineEvent(
            minute: 12,
            type: 'goal',
            player: 'Kylian Mbappé',
            team: 'Francia',
            description: '¡Mbappé abre el marcador! Gran arranque (0-1).',
          ),
          TimelineEvent(
            minute: 29,
            type: 'goal',
            player: 'Antoine Griezmann',
            team: 'Francia',
            description: '¡Goool de Griezmann! Francia domina (0-2).',
          ),
          TimelineEvent(
            minute: 38,
            type: 'yellow_card',
            player: 'Atiba Hutchinson',
            team: 'Canadá',
            description: 'Tarjeta amarilla.',
          ),
          TimelineEvent(
            minute: 45,
            type: 'info',
            player: '',
            team: '',
            description: 'Medio tiempo. Canadá 0 - 2 Francia.',
          ),
          TimelineEvent(
            minute: 55,
            type: 'goal',
            player: 'Jonathan David',
            team: 'Canadá',
            description:
                '¡Descuenta Canadá! David desde el punto de penal (1-2).',
          ),
          TimelineEvent(
            minute: 70,
            type: 'goal',
            player: 'Ousmane Dembélé',
            team: 'Francia',
            description: '¡Dembélé sella el partido! (1-3).',
          ),
          TimelineEvent(
            minute: 88,
            type: 'goal',
            player: 'Marcus Thuram',
            team: 'Francia',
            description: '¡4-1! Thuram cierra la goleada.',
          ),
          TimelineEvent(
            minute: 90,
            type: 'info',
            player: '',
            team: '',
            description: 'Final. Canadá 1 - 4 Francia.',
          ),
        ],
      );
    }

    return const MatchDetailStats(
      homePossession: 0.50,
      awayPossession: 0.50,
      homeShots: 8,
      awayShots: 8,
      homeFouls: 10,
      awayFouls: 10,
      homeLineup: [],
      awayLineup: [],
      timeline: [
        TimelineEvent(
          minute: 0,
          type: 'info',
          player: '',
          team: '',
          description: 'Comienza el partido.',
        ),
        TimelineEvent(
          minute: 90,
          type: 'info',
          player: '',
          team: '',
          description: 'Final del partido.',
        ),
      ],
    );
  }
}


          
================================================
📄 ARCHIVO: lib\core\utils\real_matches_cache.dart
================================================

import '../../features/matches/domain/entities/match_stats_entity.dart';

/// Cache local de estadísticas reales de partidos ya disputados del Mundial 2026.
///
/// CÓMO ACTUALIZAR:
/// Después de cada partido, agrega una entrada en [_statsByKey] con el formato:
///   'NombreLocal|NombreVisitante|YYYY-MM-DD'
/// Los nombres DEBEN coincidir con los que devuelve CountryUtils.getSpanishName()
///
/// Fuentes recomendadas para obtener los datos:
///   - sofascore.com  → estadísticas detalladas
///   - flashscore.es  → goles y tarjetas con minuto
///   - fifa.com       → alineaciones oficiales
class RealMatchesCache {
  // ─────────────────────────────────────────────────────────────
  // ÍNDICE POR "local|visitante|fecha"  (nombres en español,
  // igual que los retorna CountryUtils.getSpanishName)
  // ─────────────────────────────────────────────────────────────
  static const Map<String, MatchDetailStats> _statsByKey = {

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  11 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo A  —  Estadio Azteca, Ciudad de México
    'México|Sudáfrica|2026-06-11': MatchDetailStats(
      homePossession: 0.54,
      awayPossession: 0.46,
      homeShots: 15,
      awayShots: 6,
      homeFouls: 10,
      awayFouls: 14,
      homeLineup: [
        'Guillermo Ochoa (GK)', 'Jorge Sánchez (DEF)', 'César Montes (DEF)',
        'Johan Vásquez (DEF)', 'Jesús Gallardo (DEF)', 'Edson Álvarez (MID)',
        'Orbelín Pineda (MID)', 'Chucky Lozano (MID)', 'Alexis Vega (FWD)',
        'Julián Quiñones (FWD)', 'Raúl Jiménez (FWD)',
      ],
      awayLineup: [
        'Ronwen Williams (GK)', 'Siyanda Xulu (DEF)', 'Rushine De Reuck (DEF)',
        'Bongani Zungu (DEF)', 'Teboho Mokoena (MID)', 'Themba Zwane (MID)',
        'Percy Tau (MID)', 'Lyle Foster (FWD)', 'Keagan Dolly (FWD)',
        'Lebo Mothiba (FWD)', 'Evidence Makgopa (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Partido inaugural! México vs Sudáfrica en el Estadio Azteca.'),
        TimelineEvent(minute: 38, type: 'goal', player: 'Julián Quiñones', team: 'México', description: 'Quiñones abre el marcador para El Tri (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. México 1 - 0 Sudáfrica.'),
        TimelineEvent(minute: 72, type: 'goal', player: 'Raúl Jiménez', team: 'México', description: 'Jiménez sentencia el partido (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. México 2 - 0 Sudáfrica.'),
      ],
    ),

    // Grupo A  —  Estadio Akron, Guadalajara
    'Corea del Sur|República Checa|2026-06-11': MatchDetailStats(
      homePossession: 0.48,
      awayPossession: 0.52,
      homeShots: 12,
      awayShots: 11,
      homeFouls: 13,
      awayFouls: 11,
      homeLineup: [
        'Kim Seung-gyu (GK)', 'Kim Moon-hwan (DEF)', 'Kim Min-jae (DEF)',
        'Jung Seung-hyun (DEF)', 'Kim Jin-su (DEF)', 'Hwang In-beom (MID)',
        'Jung Woo-young (MID)', 'Lee Jae-sung (MID)', 'Son Heung-min (FWD)',
        'Hwang Hee-chan (FWD)', 'Cho Gue-sung (FWD)',
      ],
      awayLineup: [
        'Jiří Staněk (GK)', 'Vladimír Coufal (DEF)', 'Tomáš Holeš (DEF)',
        'Ondřej Čelůstka (DEF)', 'Jan Bořil (DEF)', 'Lukáš Provod (MID)',
        'Tomáš Souček (MID)', 'Alexej Bejda (MID)', 'Patrik Schick (FWD)',
        'Ondřej Lingr (FWD)', 'Mojmír Chytil (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Comienza Corea del Sur vs República Checa en Guadalajara!'),
        TimelineEvent(minute: 27, type: 'goal', player: 'Patrik Schick', team: 'República Checa', description: 'Schick adelanta a Chequia (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Corea del Sur 0 - 1 República Checa.'),
        TimelineEvent(minute: 61, type: 'goal', player: 'Son Heung-min', team: 'Corea del Sur', description: '¡Empate de Son! (1-1).'),
        TimelineEvent(minute: 78, type: 'goal', player: 'Hwang Hee-chan', team: 'Corea del Sur', description: 'Hwang da vuelta el marcador (2-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Corea del Sur 2 - 1 República Checa.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  12 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo B  —  BMO Field, Toronto
    'Canadá|Bosnia y Herzegovina|2026-06-12': MatchDetailStats(
      homePossession: 0.51,
      awayPossession: 0.49,
      homeShots: 10,
      awayShots: 9,
      homeFouls: 12,
      awayFouls: 13,
      homeLineup: [
        'Maxime Crépeau (GK)', 'Richie Laryea (DEF)', 'Kamal Miller (DEF)',
        'Steven Vitória (DEF)', 'Alphonso Davies (DEF)', 'Stephen Eustáquio (MID)',
        'Atiba Hutchinson (MID)', 'Jonathan Osorio (MID)', 'Tajon Buchanan (FWD)',
        'Jonathan David (FWD)', 'Cyle Larin (FWD)',
      ],
      awayLineup: [
        'Ibrahim Šehić (GK)', 'Sead Kolašinac (DEF)', 'Ermin Bičakčić (DEF)',
        'Anel Ahmedhodžić (DEF)', 'Haris Duljevic (MID)', 'Miralem Pjanić (MID)',
        'Sanjin Prcić (MID)', 'Amer Gojak (FWD)', 'Edin Džeko (FWD)',
        'Ermedin Demirović (FWD)', 'Anel Šabanadžović (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Canadá debuta en casa en el Mundial 2026!'),
        TimelineEvent(minute: 33, type: 'goal', player: 'Edin Džeko', team: 'Bosnia y Herzegovina', description: 'Džeko abre el marcador (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Canadá 0 - 1 Bosnia y Herzegovina.'),
        TimelineEvent(minute: 67, type: 'goal', player: 'Jonathan David', team: 'Canadá', description: '¡David empata desde el punto de penal! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Canadá 1 - 1 Bosnia y Herzegovina.'),
      ],
    ),

    // Grupo D  —  SoFi Stadium, Inglewood
    'Estados Unidos|Paraguay|2026-06-12': MatchDetailStats(
      homePossession: 0.58,
      awayPossession: 0.42,
      homeShots: 16,
      awayShots: 7,
      homeFouls: 9,
      awayFouls: 15,
      homeLineup: [
        'Matt Turner (GK)', 'Sergiño Dest (DEF)', 'Walker Zimmerman (DEF)',
        'Tim Ream (DEF)', 'Antonee Robinson (DEF)', 'Tyler Adams (MID)',
        'Weston McKennie (MID)', 'Yunus Musah (MID)', 'Christian Pulisic (FWD)',
        'Folarin Balogun (FWD)', 'Timothy Weah (FWD)',
      ],
      awayLineup: [
        'Antony Silva (GK)', 'Robert Rojas (DEF)', 'Gustavo Gómez (DEF)',
        'Fabián Balbuena (DEF)', 'Santiago Arzamendia (DEF)', 'Andrés Cubas (MID)',
        'Mathías Villasanti (MID)', 'Ángel Romero (MID)', 'Miguel Almirón (FWD)',
        'Julio Enciso (FWD)', 'Antonio Sanabria (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Inicia EEUU vs Paraguay en Los Ángeles!'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Folarin Balogun', team: 'Estados Unidos', description: 'Balogun abre el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Estados Unidos 1 - 0 Paraguay.'),
        TimelineEvent(minute: 55, type: 'goal', player: 'Folarin Balogun', team: 'Estados Unidos', description: '¡Doblete de Balogun! (2-0).'),
        TimelineEvent(minute: 83, type: 'yellow_card', player: 'Gustavo Gómez', team: 'Paraguay', description: 'Tarjeta amarilla para Gómez.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Estados Unidos 2 - 0 Paraguay.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  13 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo B  —  Levi's Stadium, Santa Clara
    'Catar|Suiza|2026-06-13': MatchDetailStats(
      homePossession: 0.38,
      awayPossession: 0.62,
      homeShots: 6,
      awayShots: 18,
      homeFouls: 16,
      awayFouls: 8,
      homeLineup: [
        'Meshaal Barsham (GK)', 'Pedro Miguel (DEF)', 'Tarek Salman (DEF)',
        'Boualem Khoukhi (DEF)', 'Homam Ahmed (DEF)', 'Karim Boudiaf (MID)',
        'Abdulaziz Hatem (MID)', 'Hassan Al-Haydos (MID)', 'Akram Afif (FWD)',
        'Almoez Ali (FWD)', 'Mohammed Muntari (FWD)',
      ],
      awayLineup: [
        'Yann Sommer (GK)', 'Silvan Widmer (DEF)', 'Manuel Akanji (DEF)',
        'Fabian Schär (DEF)', 'Ricardo Rodríguez (DEF)', 'Granit Xhaka (MID)',
        'Remo Freuler (MID)', 'Xherdan Shaqiri (MID)', 'Breel Embolo (FWD)',
        'Noah Okafor (FWD)', 'Haris Seferović (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Catar vs Suiza en Santa Clara!'),
        TimelineEvent(minute: 22, type: 'goal', player: 'Breel Embolo', team: 'Suiza', description: 'Embolo marca de cabeza (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Catar 0 - 1 Suiza.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Noah Okafor', team: 'Suiza', description: 'Okafor amplía la ventaja (0-2).'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Akram Afif', team: 'Catar', description: 'Descuenta Catar de penal (1-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Catar 1 - 2 Suiza.'),
      ],
    ),

    // Grupo C  —  MetLife Stadium, Nueva York/Nueva Jersey
    'Brasil|Marruecos|2026-06-13': MatchDetailStats(
      homePossession: 0.53,
      awayPossession: 0.47,
      homeShots: 14,
      awayShots: 10,
      homeFouls: 11,
      awayFouls: 12,
      homeLineup: [
        'Alisson (GK)', 'Danilo (DEF)', 'Marquinhos (DEF)',
        'Gabriel Magalhães (DEF)', 'Guilherme Arana (DEF)', 'Casemiro (MID)',
        'Bruno Guimarães (MID)', 'Lucas Paquetá (MID)', 'Rodrygo (FWD)',
        'Vinícius Jr. (FWD)', 'Endrick (FWD)',
      ],
      awayLineup: [
        'Yassine Bounou (GK)', 'Achraf Hakimi (DEF)', 'Romain Saïss (DEF)',
        'Nayef Aguerd (DEF)', 'Noussair Mazraoui (DEF)', 'Sofyan Amrabat (MID)',
        'Azzedine Ounahi (MID)', 'Ilias Chair (MID)', 'Hakim Ziyech (FWD)',
        'Youssef En-Nesyri (FWD)', 'Abdessamad Ezzalzouli (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Brasil vs Marruecos en Nueva York!'),
        TimelineEvent(minute: 31, type: 'goal', player: 'Vinícius Jr.', team: 'Brasil', description: 'Vini Jr. abre el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Brasil 1 - 0 Marruecos.'),
        TimelineEvent(minute: 74, type: 'goal', player: 'Hakim Ziyech', team: 'Marruecos', description: '¡Empata Marruecos con un golazo de Ziyech! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Brasil 1 - 1 Marruecos.'),
      ],
    ),

    // Grupo C  —  Gillette Stadium, Boston
    'Haití|Escocia|2026-06-13': MatchDetailStats(
      homePossession: 0.39,
      awayPossession: 0.61,
      homeShots: 5,
      awayShots: 14,
      homeFouls: 17,
      awayFouls: 9,
      homeLineup: [
        'Josué Duverger (GK)', 'Steeven Saba (DEF)', 'Mechack Jérôme (DEF)',
        'Nerlens Noel (DEF)', 'Andrew Jean-Baptiste (DEF)', 'Jean-Éudes Maurice (MID)',
        'Wilde-Donald Guerrier (MID)', 'Duckens Nazon (FWD)',
        'Frantzdy Pierrot (FWD)', 'Jeff Louis (FWD)', 'Ronaldo Damus (FWD)',
      ],
      awayLineup: [
        'Angus Gunn (GK)', 'Aaron Hickey (DEF)', 'Grant Hanley (DEF)',
        'Liam Cooper (DEF)', 'Greg Taylor (DEF)', 'John McGinn (MID)',
        'Scott McTominay (MID)', 'Ryan Christie (MID)', 'Ryan Fraser (FWD)',
        'Che Adams (FWD)', 'Lawrence Shankland (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Haití debuta ante Escocia en Boston!'),
        TimelineEvent(minute: 14, type: 'goal', player: 'Scott McTominay', team: 'Escocia', description: 'McTominay adelanta a Escocia (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Haití 0 - 1 Escocia.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Haití 0 - 1 Escocia.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  14 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo E  —  NRG Stadium, Houston
    'Alemania|Curazao|2026-06-14': MatchDetailStats(
      homePossession: 0.72,
      awayPossession: 0.28,
      homeShots: 28,
      awayShots: 3,
      homeFouls: 7,
      awayFouls: 18,
      homeLineup: [
        'Manuel Neuer (GK)', 'Joshua Kimmich (DEF)', 'Antonio Rüdiger (DEF)',
        'Jonathan Tah (DEF)', 'Maximilian Mittelstädt (DEF)', 'Granit Xhaka (MID)',
        'Robert Andrich (MID)', 'Jamal Musiala (MID)', 'Florian Wirtz (FWD)',
        'Leroy Sané (FWD)', 'Kai Havertz (FWD)',
      ],
      awayLineup: [
        'Eloy Room (GK)', 'Shaquille Pinas (DEF)', 'Jurickson Profar (DEF)',
        'Cuco Martina (DEF)', 'Furlong (DEF)', 'Leandro Bacuna (MID)',
        'Brandley Kuwas (MID)', 'Rubio Rubin (FWD)',
        'Jürgen Locadia (FWD)', 'Myron Boadu (FWD)', 'Gevero Markiet (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Alemania aplasta a Curazao en Houston!'),
        TimelineEvent(minute: 8, type: 'goal', player: 'Lukas Nmecha', team: 'Alemania', description: 'Nmecha abre (1-0).'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Nico Schlotterbeck', team: 'Alemania', description: 'Schlotterbeck de cabeza (2-0).'),
        TimelineEvent(minute: 31, type: 'goal', player: 'Kai Havertz', team: 'Alemania', description: 'Havertz (3-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Alemania 3 - 0 Curazao.'),
        TimelineEvent(minute: 52, type: 'goal', player: 'Jamal Musiala', team: 'Alemania', description: 'Musiala (4-0).'),
        TimelineEvent(minute: 63, type: 'goal', player: 'Kai Havertz', team: 'Alemania', description: 'Doblete de Havertz (5-0).'),
        TimelineEvent(minute: 74, type: 'goal', player: 'Nathaniel Brown', team: 'Alemania', description: 'Brown (6-0).'),
        TimelineEvent(minute: 85, type: 'goal', player: 'Deniz Undav', team: 'Alemania', description: 'Undav completa la goleada (7-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Alemania 7 - 0 Curazao.'),
      ],
    ),

    // Grupo E  —  Lincoln Financial Field, Filadelfia
    'Costa de Marfil|Ecuador|2026-06-14': MatchDetailStats(
      homePossession: 0.47,
      awayPossession: 0.53,
      homeShots: 10,
      awayShots: 13,
      homeFouls: 14,
      awayFouls: 11,
      homeLineup: [
        'Yahia Fofana (GK)', 'Serge Aurier (DEF)', 'Eric Bailly (DEF)',
        'Wilfried Singo (DEF)', 'Ghislain Konan (DEF)', 'Ibrahim Sangaré (MID)',
        'Franck Kessié (MID)', 'Jean Michaël Seri (MID)', 'Nicolas Pépé (FWD)',
        'Sébastien Haller (FWD)', 'Wilfried Zaha (FWD)',
      ],
      awayLineup: [
        'Hernán Galíndez (GK)', 'Angelo Preciado (DEF)', 'Félix Torres (DEF)',
        'Piero Hincapié (DEF)', 'Pervis Estupiñán (DEF)', 'Carlos Gruezo (MID)',
        'Moisés Caicedo (MID)', 'Jeremy Sarmiento (MID)', 'Gonzalo Plata (FWD)',
        'Enner Valencia (FWD)', 'Michael Estrada (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Ecuador debuta ante Costa de Marfil en Filadelfia!'),
        TimelineEvent(minute: 24, type: 'goal', player: 'Sébastien Haller', team: 'Costa de Marfil', description: 'Haller pone en ventaja a Marfil (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Costa de Marfil 1 - 0 Ecuador.'),
        TimelineEvent(minute: 59, type: 'goal', player: 'Enner Valencia', team: 'Ecuador', description: '¡Valencia empata para Ecuador! (1-1).'),
        TimelineEvent(minute: 71, type: 'yellow_card', player: 'Ibrahim Sangaré', team: 'Costa de Marfil', description: 'Tarjeta amarilla para Sangaré.'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Moisés Caicedo', team: 'Ecuador', description: '¡GOOOL DE CAICEDO! Ecuador toma ventaja (1-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Costa de Marfil 1 - 2 Ecuador. ¡Triunfazo de la Tri!'),
      ],
    ),

    // Grupo F  —  AT&T Stadium, Arlington (Dallas)
    'Países Bajos|Japón|2026-06-14': MatchDetailStats(
      homePossession: 0.55,
      awayPossession: 0.45,
      homeShots: 15,
      awayShots: 12,
      homeFouls: 12,
      awayFouls: 13,
      homeLineup: [
        'Bart Verbruggen (GK)', 'Denzel Dumfries (DEF)', 'Virgil van Dijk (DEF)',
        'Stefan de Vrij (DEF)', 'Nathan Aké (DEF)', 'Frenkie de Jong (MID)',
        'Tijjani Reijnders (MID)', 'Xavi Simons (MID)', 'Cody Gakpo (FWD)',
        'Memphis Depay (FWD)', 'Crysencio Summerville (FWD)',
      ],
      awayLineup: [
        'Zion Suzuki (GK)', 'Hiroki Sakai (DEF)', 'Maya Yoshida (DEF)',
        'Ko Itakura (DEF)', 'Yuto Nagatomo (DEF)', 'Wataru Endo (MID)',
        'Daichi Kamada (MID)', 'Junya Ito (MID)', 'Kaoru Mitoma (FWD)',
        'Daizen Maeda (FWD)', 'Takumi Minamino (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Países Bajos vs Japón en Dallas!'),
        TimelineEvent(minute: 22, type: 'goal', player: 'Daizen Maeda', team: 'Japón', description: 'Maeda sorprende (0-1).'),
        TimelineEvent(minute: 37, type: 'goal', player: 'Cody Gakpo', team: 'Países Bajos', description: 'Gakpo empata (1-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Países Bajos 1 - 1 Japón.'),
        TimelineEvent(minute: 64, type: 'goal', player: 'Memphis Depay', team: 'Países Bajos', description: 'Depay pone en ventaja a Holanda (2-1).'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Takumi Minamino', team: 'Japón', description: '¡Empata Japón en el último minuto! (2-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Países Bajos 2 - 2 Japón.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  15 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo G  —  Mercedes-Benz Stadium, Atlanta
    'España|Cabo Verde|2026-06-15': MatchDetailStats(
      homePossession: 0.68,
      awayPossession: 0.32,
      homeShots: 22,
      awayShots: 4,
      homeFouls: 8,
      awayFouls: 16,
      homeLineup: [
        'Unai Simón (GK)', 'Dani Carvajal (DEF)', 'Pau Cubarsí (DEF)',
        'Aymeric Laporte (DEF)', 'Alejandro Grimaldo (DEF)', 'Rodri (MID)',
        'Pedri (MID)', 'Gavi (MID)', 'Lamine Yamal (FWD)',
        'Álvaro Morata (FWD)', 'Nico Williams (FWD)',
      ],
      awayLineup: [
        'Vozinha (GK)', 'Zé Lopes (DEF)', 'Roberto Lopes (DEF)',
        'Dylan Tavares (DEF)', 'Jamiro Monteiro (MID)', 'Stopira (MID)',
        'Júlio Tavares (MID)', 'Ryan Mendes (FWD)',
        'Garry Rodrigues (FWD)', 'Jovane Cabral (FWD)', 'Bebé (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡España debuta ante Cabo Verde en Atlanta!'),
        TimelineEvent(minute: 18, type: 'goal', player: 'Lamine Yamal', team: 'España', description: 'Yamal estrena el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. España 1 - 0 Cabo Verde.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. España 0 - 0 Cabo Verde. Empate sorpresa.'),
      ],
    ),

    // Grupo H  —  State Farm Stadium, Glendale
    'Bélgica|Egipto|2026-06-15': MatchDetailStats(
      homePossession: 0.56,
      awayPossession: 0.44,
      homeShots: 16,
      awayShots: 9,
      homeFouls: 11,
      awayFouls: 13,
      homeLineup: [
        'Koen Casteels (GK)', 'Thomas Meunier (DEF)', 'Toby Alderweireld (DEF)',
        'Jan Vertonghen (DEF)', 'Yannick Carrasco (DEF)', 'Kevin De Bruyne (MID)',
        'Axel Witsel (MID)', 'Youri Tielemans (MID)', 'Eden Hazard (FWD)',
        'Romelu Lukaku (FWD)', 'Dries Mertens (FWD)',
      ],
      awayLineup: [
        'Mohamed El-Shenawy (GK)', 'Ahmed Hegazi (DEF)', 'Omar Kamal (DEF)',
        'Mahmoud Hamdy (DEF)', 'Akram Tawfik (DEF)', 'Tarek Hamed (MID)',
        'Emam Ashour (MID)', 'Amr El-Sulaya (MID)', 'Mohamed Salah (FWD)',
        'Mostafa Mohamed (FWD)', 'Omar Marmoush (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Bélgica vs Egipto en Arizona!'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Emam Ashour', team: 'Egipto', description: 'Ashour sorprende a Bélgica (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Bélgica 0 - 1 Egipto.'),
        TimelineEvent(minute: 65, type: 'goal', player: 'Mohamed Hany', team: 'Bélgica', description: 'Autogol de Hany empata el partido (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Bélgica 1 - 1 Egipto.'),
      ],
    ),

    // Grupo K  —  Estadio BBVA, Guadalupe
    'Arabia Saudita|Uruguay|2026-06-15': MatchDetailStats(
      homePossession: 0.43,
      awayPossession: 0.57,
      homeShots: 8,
      awayShots: 14,
      homeFouls: 15,
      awayFouls: 10,
      homeLineup: [
        'Mohammed Al-Owais (GK)', 'Saud Abdulhamid (DEF)', 'Ali Al-Bulayhi (DEF)',
        'Hassan Al-Tambakti (DEF)', 'Yasser Al-Shahrani (DEF)', 'Mohamed Kanno (MID)',
        'Ali Al-Hassan (MID)', 'Saleh Al-Shehri (MID)', 'Mohammed Al-Qasem (FWD)',
        'Firas Al-Buraikan (FWD)', 'Salem Al-Dawsari (FWD)',
      ],
      awayLineup: [
        'Sergio Rochet (GK)', 'Martín Cáceres (DEF)', 'José María Giménez (DEF)',
        'Ronald Araújo (DEF)', 'Mathías Olivera (DEF)', 'Rodrigo Bentancur (MID)',
        'Federico Valverde (MID)', 'Nicolás de la Cruz (MID)', 'Darwin Núñez (FWD)',
        'Luis Suárez (FWD)', 'Facundo Pellistri (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Arabia Saudita vs Uruguay en Guadalupe!'),
        TimelineEvent(minute: 28, type: 'goal', player: 'Salem Al-Dawsari', team: 'Arabia Saudita', description: 'Al-Dawsari pone en ventaja a los saudíes (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Arabia Saudita 1 - 0 Uruguay.'),
        TimelineEvent(minute: 71, type: 'goal', player: 'Darwin Núñez', team: 'Uruguay', description: '¡Núñez empata para la Celeste! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Arabia Saudita 1 - 1 Uruguay.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  16 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo I  —  MetLife Stadium, Nueva Jersey
    'Francia|Senegal|2026-06-16': MatchDetailStats(
      homePossession: 0.60,
      awayPossession: 0.40,
      homeShots: 19,
      awayShots: 7,
      homeFouls: 9,
      awayFouls: 14,
      homeLineup: [
        'Mike Maignan (GK)', 'Benjamin Pavard (DEF)', 'Dayot Upamecano (DEF)',
        'William Saliba (DEF)', 'Theo Hernández (DEF)', 'Aurélien Tchouaméni (MID)',
        'Adrien Rabiot (MID)', 'Antoine Griezmann (MID)', 'Ousmane Dembélé (FWD)',
        'Kylian Mbappé (FWD)', 'Marcus Thuram (FWD)',
      ],
      awayLineup: [
        'Edouard Mendy (GK)', 'Youssouf Sabaly (DEF)', 'Kalidou Koulibaly (DEF)',
        'Abdou Diallo (DEF)', 'Ismail Jakobs (DEF)', 'Cheikhou Kouyaté (MID)',
        'Idrissa Gueye (MID)', 'Nampalys Mendy (MID)', 'Sadio Mané (FWD)',
        'Ismaïla Sarr (FWD)', 'Boulaye Dia (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Francia vs Senegal en Nueva Jersey!'),
        TimelineEvent(minute: 17, type: 'goal', player: 'Kylian Mbappé', team: 'Francia', description: 'Mbappé marca el primero (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Francia 1 - 0 Senegal.'),
        TimelineEvent(minute: 62, type: 'goal', player: 'Marcus Thuram', team: 'Francia', description: 'Thuram amplía la ventaja (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Francia 2 - 0 Senegal.'),
      ],
    ),

    // Grupo I  —  Gillette Stadium, Boston
    'Irak|Noruega|2026-06-16': MatchDetailStats(
      homePossession: 0.36,
      awayPossession: 0.64,
      homeShots: 5,
      awayShots: 20,
      homeFouls: 18,
      awayFouls: 7,
      homeLineup: [
        'Jalal Hassan (GK)', 'Ali Adnan (DEF)', 'Rebin Sulaka (DEF)',
        'Hussein Ali (DEF)', 'Saad Abdul-Amir (DEF)', 'Amjad Attwan (MID)',
        'Bashar Resan (MID)', 'Ahmed Yasser (MID)', 'Amir Al-Ammari (FWD)',
        'Mohanad Ali (FWD)', 'Ayman Hussein (FWD)',
      ],
      awayLineup: [
        'Ørjan Nyland (GK)', 'Kristoffer Ajer (DEF)', 'Leo Skiri Østigård (DEF)',
        'Andreas Hanche-Olsen (DEF)', 'Birger Meling (DEF)', 'Martin Ødegaard (MID)',
        'Sander Berge (MID)', 'Stefan Johansen (MID)', 'Antonio Nusa (FWD)',
        'Alexander Sørloth (FWD)', 'Erling Haaland (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Irak vs Noruega en Boston!'),
        TimelineEvent(minute: 12, type: 'goal', player: 'Erling Haaland', team: 'Noruega', description: 'Haaland anota el primero (0-1).'),
        TimelineEvent(minute: 34, type: 'goal', player: 'Alexander Sørloth', team: 'Noruega', description: 'Sørloth amplía (0-2).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Irak 0 - 2 Noruega.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Erling Haaland', team: 'Noruega', description: 'Doblete de Haaland (0-3).'),
        TimelineEvent(minute: 78, type: 'goal', player: 'Martin Ødegaard', team: 'Noruega', description: 'Ødegaard pone el 4-0 (0-4).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Irak 0 - 4 Noruega.'),
      ],
    ),

    // Grupo J  —  Arrowhead Stadium, Kansas City
    'Argentina|Argelia|2026-06-16': MatchDetailStats(
      homePossession: 0.62,
      awayPossession: 0.38,
      homeShots: 20,
      awayShots: 5,
      homeFouls: 8,
      awayFouls: 16,
      homeLineup: [
        'Emiliano Martínez (GK)', 'Nahuel Molina (DEF)', 'Cristian Romero (DEF)',
        'Lisandro Martínez (DEF)', 'Nicolás Tagliafico (DEF)', 'Rodrigo De Paul (MID)',
        'Enzo Fernández (MID)', 'Alexis Mac Allister (MID)', 'Ángel Di María (FWD)',
        'Lionel Messi (FWD)', 'Lautaro Martínez (FWD)',
      ],
      awayLineup: [
        'Raïs M\'Bolhi (GK)', 'Ramy Bensebaini (DEF)', 'Djamel Benlamri (DEF)',
        'Aïssa Mandi (DEF)', 'Youcef Atal (DEF)', 'Ismaël Bennacer (MID)',
        'Adlène Guedioura (MID)', 'Sofiane Feghouli (MID)', 'Riyad Mahrez (FWD)',
        'Islam Slimani (FWD)', 'Baghdad Bounedjah (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Argentina debuta ante Argelia en Kansas City!'),
        TimelineEvent(minute: 23, type: 'goal', player: 'Lautaro Martínez', team: 'Argentina', description: 'Lautaro abre el marcador (1-0).'),
        TimelineEvent(minute: 41, type: 'yellow_card', player: 'Ismaël Bennacer', team: 'Argelia', description: 'Tarjeta amarilla para Bennacer.'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Argentina 1 - 0 Argelia.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Lionel Messi', team: 'Argentina', description: '¡Goool de Messi! (2-0).'),
        TimelineEvent(minute: 79, type: 'goal', player: 'Julián Álvarez', team: 'Argentina', description: 'Álvarez sella el partido (3-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Argentina 3 - 0 Argelia.'),
      ],
    ),

    // Grupo J  —  Bank of America Stadium, Charlotte
    'Austria|Jordania|2026-06-16': MatchDetailStats(
      homePossession: 0.59,
      awayPossession: 0.41,
      homeShots: 17,
      awayShots: 6,
      homeFouls: 10,
      awayFouls: 14,
      homeLineup: [
        'Patrick Pentz (GK)', 'Stefan Posch (DEF)', 'Maximilian Wöber (DEF)',
        'Philipp Lienhart (DEF)', 'Philipp Mwene (DEF)', 'Nicolas Seiwald (MID)',
        'Florian Grillitsch (MID)', 'Marcel Sabitzer (MID)', 'Christoph Baumgartner (FWD)',
        'Marko Arnautović (FWD)', 'Michael Gregoritsch (FWD)',
      ],
      awayLineup: [
        'Yazeed Abulaila (GK)', 'Ehsan Haddad (DEF)', 'Baha\' Faisal (DEF)',
        'Ahmad Saleh (DEF)', 'Mousa Suleiman (DEF)', 'Hamza Elias (MID)',
        'Nizar Khaleel (MID)', 'Mu\'tasem Kasasbeh (MID)', 'Ahmad Hayel (FWD)',
        'Musa Al-Taamari (FWD)', 'Yousef Al-Rawabdeh (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Austria vs Jordania en Charlotte!'),
        TimelineEvent(minute: 29, type: 'goal', player: 'Marko Arnautović', team: 'Austria', description: 'Arnautović abre para Austria (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Austria 1 - 0 Jordania.'),
        TimelineEvent(minute: 67, type: 'goal', player: 'Marcel Sabitzer', team: 'Austria', description: 'Sabitzer amplía la ventaja (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Austria 2 - 0 Jordania.'),
      ],
    ),
  };

  // ─────────────────────────────────────────────────────────────
  // API PÚBLICA
  // ─────────────────────────────────────────────────────────────

  /// Busca estadísticas por equipos (en español) y fecha (YYYY-MM-DD).
  /// Los nombres deben ser los que devuelve CountryUtils.getSpanishName().
  static MatchDetailStats? getByTeamsAndDate(
    String homeTeam,
    String awayTeam,
    DateTime date,
  ) {
    final dateStr = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final key = '$homeTeam|$awayTeam|$dateStr';
    return _statsByKey[key];
  }

  /// Devuelve todos los keys disponibles (útil para depuración).
  static List<String> get availableKeys => _statsByKey.keys.toList();
}

          
================================================
📄 ARCHIVO: lib\features\matches\data\datasources\matches_remote_datasource.dart
================================================

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/dio_error_mapper.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../models/match_model.dart';

class MatchesRemoteDataSource {
  final Dio dio;

  MatchesRemoteDataSource(this.dio);

  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    try {
      final formattedDate = date.toIso8601String().split('T').first;
      final response = await dio.get(
        '',
        queryParameters: _query('get_events', {
          'from': formattedDate,
          'to': formattedDate,
          'timezone': ApiConstants.timezone,
          if (ApiConstants.worldCupLeagueId.isNotEmpty)
            'league_id': ApiConstants.worldCupLeagueId,
        }),
      );

      final events = _filterWorldCupEvents(_readListResponse(response.data));
      return events.map(MatchModel.fromJson).toList();
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object {
      throw const AppException('La API devolvió una respuesta inválida');
    }
  }

  Future<MatchModel> getMatchById(int id) async {
    try {
      final response = await dio.get(
        '',
        queryParameters: _query('get_events', {
          'match_id': id,
          'timezone': ApiConstants.timezone,
        }),
      );

      final events = _readListResponse(response.data);
      if (events.isEmpty) {
        throw const AppException('La API devolvió una respuesta vacía');
      }

      return MatchModel.fromJson(events.first);
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object {
      throw const AppException('La API devolvió una respuesta inválida');
    }
  }

  Future<MatchDetailStats> getMatchStats(int id) async {
    try {
      final eventFuture = dio.get(
        '',
        queryParameters: _query('get_events', {
          'match_id': id,
          'timezone': ApiConstants.timezone,
          'withPlayerStats': 1,
        }),
      );

      final statisticsFuture = dio
          .get('', queryParameters: _query('get_statistics', {'match_id': id}))
          .catchError((error) {
            debugPrint(
              'Error loading statistics for match $id from apifootball: $error',
            );
            return Response<dynamic>(
              requestOptions: RequestOptions(path: ''),
              data: const <String, dynamic>{},
            );
          });

      final lineupsFuture = dio
          .get('', queryParameters: _query('get_lineups', {'match_id': id}))
          .catchError((error) {
            debugPrint(
              'Error loading lineups for match $id from apifootball: $error',
            );
            return Response<dynamic>(
              requestOptions: RequestOptions(path: ''),
              data: const <String, dynamic>{},
            );
          });

      final results = await Future.wait([
        eventFuture,
        statisticsFuture,
        lineupsFuture,
      ]);

      final events = _readListResponse(results[0].data);
      if (events.isEmpty) return _emptyStats();

      final event = events.first;
      final statistics = _readStatistics(event, results[1].data, id);
      final lineup = _readLineup(event, results[2].data, id);

      return MatchDetailStats(
        homePossession: _parsePercent(
          _statValue(statistics, const ['Ball Possession'], 'home'),
          fallback: 0.5,
        ),
        awayPossession: _parsePercent(
          _statValue(statistics, const ['Ball Possession'], 'away'),
          fallback: 0.5,
        ),
        homeShots: _firstStatInt(statistics, const [
          'Shots Total',
          'Shots On Goal',
          'On Target',
        ], 'home'),
        awayShots: _firstStatInt(statistics, const [
          'Shots Total',
          'Shots On Goal',
          'On Target',
        ], 'away'),
        homeFouls: _parseInt(_statValue(statistics, const ['Fouls'], 'home')),
        awayFouls: _parseInt(_statValue(statistics, const ['Fouls'], 'away')),
        timeline: _parseTimeline(event),
        homeLineup: _parseLineup(lineup, 'home'),
        awayLineup: _parseLineup(lineup, 'away'),
      );
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw AppException('Error al analizar estadísticas: $error');
    }
  }

  Map<String, Object?> _query(String action, Map<String, Object?> params) {
    return {'action': action, 'APIkey': ApiConstants.apiKey, ...params};
  }

  List<Map<String, dynamic>> _readListResponse(Object? data) {
    final error = _extractError(data);
    if (error != null) {
      if (_isEmptyEventsMessage(error)) return const [];
      throw AppException('La API respondió con error: $error');
    }

    if (data is! List) {
      throw const AppException('La API devolvió una respuesta inválida');
    }

    return data.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  List<Map<String, dynamic>> _filterWorldCupEvents(
    List<Map<String, dynamic>> events,
  ) {
    if (ApiConstants.worldCupLeagueId.isNotEmpty) return events;

    return events.where((event) {
      final leagueName = event['league_name']?.toString().toLowerCase() ?? '';
      return leagueName.contains('world cup') ||
          leagueName.contains('fifa world');
    }).toList();
  }

  String? _extractError(Object? data) {
    if (data is Map) {
      final error = data['error'] ?? data['message'];
      final text = error?.toString().trim();
      return text == null || text.isEmpty ? null : text;
    }

    if (data is List && data.length == 1 && data.first is Map) {
      final item = Map<String, dynamic>.from(data.first as Map);
      final error = item['error'] ?? item['message'];
      final text = error?.toString().trim();
      return text == null || text.isEmpty ? null : text;
    }

    return null;
  }

  bool _isEmptyEventsMessage(String error) {
    final normalized = error.toLowerCase();
    return normalized.contains('no event') ||
        normalized.contains('no match') ||
        normalized.contains('not found');
  }

  List<Map<String, dynamic>> _readStatistics(
    Map<String, dynamic> event,
    Object? statisticsData,
    int matchId,
  ) {
    final embeddedStatistics = event['statistics'];
    if (embeddedStatistics is List && embeddedStatistics.isNotEmpty) {
      return embeddedStatistics
          .whereType<Map>()
          .map(Map<String, dynamic>.from)
          .toList();
    }

    final keyed = _readKeyedResponse(statisticsData, matchId);
    final statistics = keyed['statistics'];
    if (statistics is! List) return const [];

    return statistics.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  Map<String, dynamic> _readLineup(
    Map<String, dynamic> event,
    Object? lineupsData,
    int matchId,
  ) {
    final embeddedLineup = event['lineup'];
    if (embeddedLineup is Map && embeddedLineup.isNotEmpty) {
      return Map<String, dynamic>.from(embeddedLineup);
    }

    final keyed = _readKeyedResponse(lineupsData, matchId);
    final lineup = keyed['lineup'];
    if (lineup is! Map) return const {};

    return Map<String, dynamic>.from(lineup);
  }

  Map<String, dynamic> _readKeyedResponse(Object? data, int matchId) {
    final error = _extractError(data);
    if (error != null) return const {};

    if (data is! Map) return const {};
    final body = Map<String, dynamic>.from(data);
    final byMatchId = body[matchId.toString()];
    if (byMatchId is Map) return Map<String, dynamic>.from(byMatchId);

    for (final value in body.values) {
      if (value is Map) return Map<String, dynamic>.from(value);
    }
    return const {};
  }

  Object? _statValue(
    List<Map<String, dynamic>> statistics,
    List<String> names,
    String side,
  ) {
    final normalizedNames = names.map(_normalizeStatName).toSet();

    for (final item in statistics) {
      final type = _normalizeStatName(item['type']?.toString() ?? '');
      if (normalizedNames.contains(type)) return item[side];
    }

    return null;
  }

  int _firstStatInt(
    List<Map<String, dynamic>> statistics,
    List<String> names,
    String side,
  ) {
    for (final name in names) {
      final value = _parseInt(_statValue(statistics, [name], side));
      if (value > 0) return value;
    }
    return 0;
  }

  String _normalizeStatName(String value) {
    return value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  List<String> _parseLineup(Map<String, dynamic> lineup, String side) {
    final teamLineup = lineup[side];
    if (teamLineup is! Map) return const [];

    final startingLineups = teamLineup['starting_lineups'];
    if (startingLineups is! List) return const [];

    return startingLineups
        .whereType<Map>()
        .map((entry) {
          final name = entry['lineup_player']?.toString().trim() ?? '';
          if (name.isEmpty) return '';

          final number = entry['lineup_number']?.toString().trim();
          final position = _positionLabel(
            entry['lineup_position']?.toString() ?? '',
          );
          final numberLabel = number == null || number.isEmpty
              ? ''
              : ' (#$number)';

          return '$name$position$numberLabel';
        })
        .where((player) => player.isNotEmpty)
        .toList();
  }

  List<TimelineEvent> _parseTimeline(Map<String, dynamic> event) {
    final timeline = <TimelineEvent>[
      ..._parseGoals(event),
      ..._parseCards(event),
      ..._parseSubstitutions(event, 'home'),
      ..._parseSubstitutions(event, 'away'),
    ];

    timeline.sort((a, b) => a.minute.compareTo(b.minute));
    return timeline;
  }

  List<TimelineEvent> _parseGoals(Map<String, dynamic> event) {
    final goals = event['goalscorer'];
    if (goals is! List) return const [];

    final homeTeam = event['match_hometeam_name']?.toString() ?? '';
    final awayTeam = event['match_awayteam_name']?.toString() ?? '';

    return goals.whereType<Map>().map((goal) {
      final homeScorer = goal['home_scorer']?.toString().trim() ?? '';
      final awayScorer = goal['away_scorer']?.toString().trim() ?? '';
      final homeAssist = goal['home_assist']?.toString().trim() ?? '';
      final awayAssist = goal['away_assist']?.toString().trim() ?? '';
      final isHomeGoal = homeScorer.isNotEmpty;
      final player = isHomeGoal ? homeScorer : awayScorer;
      final assist = isHomeGoal ? homeAssist : awayAssist;
      final score = goal['score']?.toString().trim() ?? '';

      return TimelineEvent(
        minute: _parseInt(goal['time']),
        type: 'goal',
        player: player,
        team: isHomeGoal ? homeTeam : awayTeam,
        description:
            'Gol de $player${assist.isNotEmpty ? ' asistido por $assist' : ''}${score.isNotEmpty ? ' ($score)' : ''}',
      );
    }).toList();
  }

  List<TimelineEvent> _parseCards(Map<String, dynamic> event) {
    final cards = event['cards'];
    if (cards is! List) return const [];

    final homeTeam = event['match_hometeam_name']?.toString() ?? '';
    final awayTeam = event['match_awayteam_name']?.toString() ?? '';

    return cards.whereType<Map>().map((card) {
      final homeFault = card['home_fault']?.toString().trim() ?? '';
      final awayFault = card['away_fault']?.toString().trim() ?? '';
      final cardText = card['card']?.toString().toLowerCase() ?? '';
      final isHomeCard = homeFault.isNotEmpty;
      final player = isHomeCard ? homeFault : awayFault;
      final isRed = cardText.contains('red');

      return TimelineEvent(
        minute: _parseInt(card['time']),
        type: isRed ? 'red_card' : 'yellow_card',
        player: player,
        team: isHomeCard ? homeTeam : awayTeam,
        description: isRed
            ? 'Tarjeta roja para $player'
            : 'Tarjeta amarilla para $player',
      );
    }).toList();
  }

  List<TimelineEvent> _parseSubstitutions(
    Map<String, dynamic> event,
    String side,
  ) {
    final substitutions = event['substitutions'];
    if (substitutions is! Map) return const [];

    final sideSubstitutions = substitutions[side];
    if (sideSubstitutions is! List) return const [];

    final team = side == 'home'
        ? event['match_hometeam_name']?.toString() ?? ''
        : event['match_awayteam_name']?.toString() ?? '';

    return sideSubstitutions.whereType<Map>().map((substitution) {
      final value = substitution['substitution']?.toString().trim() ?? '';

      return TimelineEvent(
        minute: _parseInt(substitution['time']),
        type: 'substitution',
        player: value,
        team: team,
        description: 'Cambio: $value',
      );
    }).toList();
  }

  int _parseInt(Object? value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString().replaceAll(RegExp(r'[^0-9\-]'), '')) ??
        0;
  }

  double _parsePercent(Object? value, {required double fallback}) {
    if (value == null) return fallback;
    final parsed = double.tryParse(value.toString().replaceAll('%', '').trim());
    if (parsed == null) return fallback;
    return parsed > 1 ? parsed / 100 : parsed;
  }

  String _positionLabel(String position) {
    final parsedPosition = int.tryParse(position);
    if (parsedPosition == null) return '';
    if (parsedPosition == 1) return ' (GK)';
    if (parsedPosition >= 2 && parsedPosition <= 5) return ' (DEF)';
    if (parsedPosition >= 6 && parsedPosition <= 8) return ' (MID)';
    if (parsedPosition >= 9 && parsedPosition <= 11) return ' (FWD)';
    return '';
  }

  MatchDetailStats _emptyStats() {
    return const MatchDetailStats(
      homePossession: 0.5,
      awayPossession: 0.5,
      homeShots: 0,
      awayShots: 0,
      homeFouls: 0,
      awayFouls: 0,
      homeLineup: [],
      awayLineup: [],
      timeline: [],
    );
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\data\models\match_model.dart
================================================

import '../../../../core/utils/country_utils.dart';
import '../../domain/entities/match_entity.dart';

class MatchModel extends MatchEntity {
  const MatchModel({
    required super.id,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeScore,
    required super.awayScore,
    required super.date,
    required super.status,
    required super.stage,
    super.group,
    super.venue,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    final stageName = json['stage_name']?.toString() ?? '';
    final round = json['match_round']?.toString() ?? '';

    return MatchModel(
      id: _toInt(json['match_id']),
      homeTeam: CountryUtils.getSpanishName(
        json['match_hometeam_name']?.toString() ?? '',
      ),
      awayTeam: CountryUtils.getSpanishName(
        json['match_awayteam_name']?.toString() ?? '',
      ),
      homeScore: _nullableInt(json['match_hometeam_score']),
      awayScore: _nullableInt(json['match_awayteam_score']),
      date: _parseDateTime(
        json['match_date']?.toString(),
        json['match_time']?.toString(),
      ),
      status: _mapStatus(json['match_status']?.toString()),
      stage: _mapStage(stageName, round),
      group: _parseGroup(stageName, round),
      venue: _emptyToNull(json['match_stadium']?.toString()),
    );
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static int? _nullableInt(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    final text = value.toString().trim();
    if (text.isEmpty || text == '-' || text.toLowerCase() == 'null') {
      return null;
    }
    return int.tryParse(text);
  }

  static DateTime _parseDateTime(String? date, String? time) {
    if (date == null || date.trim().isEmpty) return DateTime.now();

    final dateParts = date.split('-').map(int.tryParse).toList();
    if (dateParts.length != 3 || dateParts.any((part) => part == null)) {
      return DateTime.now();
    }

    final cleanTime = time?.trim();
    final timeParts = cleanTime == null || cleanTime.isEmpty
        ? const <int>[0, 0]
        : cleanTime.split(':').map((part) => int.tryParse(part) ?? 0).toList();

    return DateTime(
      dateParts[0]!,
      dateParts[1]!,
      dateParts[2]!,
      timeParts.isNotEmpty ? timeParts[0] : 0,
      timeParts.length > 1 ? timeParts[1] : 0,
    );
  }

  static String? _emptyToNull(String? value) {
    final cleanValue = value?.trim();
    return cleanValue == null || cleanValue.isEmpty ? null : cleanValue;
  }

  static String _mapStage(String stageName, String round) {
    final combined = '$stageName $round'.trim();
    final normalized = combined.toLowerCase();
    if (normalized.contains('group')) return 'GROUP_STAGE';
    if (normalized.contains('round of 16') ||
        normalized.contains('last 16') ||
        normalized.contains('1/8')) {
      return 'ROUND_OF_16';
    }
    if (normalized.contains('quarter') || normalized.contains('1/4')) {
      return 'QUARTER_FINALS';
    }
    if (normalized.contains('semi') || normalized.contains('1/2')) {
      return 'SEMI_FINALS';
    }
    if (normalized.contains('third')) return 'THIRD_PLACE';
    if (normalized.contains('final')) return 'FINAL';
    return combined.isEmpty ? 'GROUP_STAGE' : combined;
  }

  static String? _parseGroup(String stageName, String round) {
    final combined = '$stageName $round';
    final groupMatch = RegExp(
      r'\bgroup\s+([a-h])\b',
      caseSensitive: false,
    ).firstMatch(combined);
    if (groupMatch != null) {
      return 'GROUP_${groupMatch.group(1)!.toUpperCase()}';
    }
    return null;
  }

  static String _mapStatus(String? status) {
    final normalized = status?.trim().toLowerCase() ?? '';

    if (normalized.contains('finished') ||
        normalized.contains('after et') ||
        normalized.contains('after pen') ||
        normalized.contains('awarded')) {
      return 'FINISHED';
    }

    if (normalized.contains('half time') ||
        normalized.contains('live') ||
        RegExp(r"^\d+'$").hasMatch(normalized)) {
      return 'IN_PLAY';
    }

    return 'SCHEDULED';
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\data\repositories\matches_repository_impl.dart
================================================

import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/mock_data.dart';
import '../../../../core/utils/real_matches_cache.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_datasource.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  final MatchesRemoteDataSource remoteDataSource;

  MatchesRepositoryImpl(this.remoteDataSource);

  // ─────────────────────────────────────────────────────────────
  // Partidos por fecha
  // ─────────────────────────────────────────────────────────────

  @override
  Future<List<MatchEntity>> getMatchesByDate(DateTime date) async {
    if (ApiConstants.apiKey.isEmpty) {
      return MockData.getMatchesByDate(date);
    }
    return remoteDataSource.getMatchesByDate(date);
  }

  // ─────────────────────────────────────────────────────────────
  // Detalle de partido
  // ─────────────────────────────────────────────────────────────

  @override
  Future<MatchEntity> getMatchById(int id) async {
    if (ApiConstants.apiKey.isEmpty || id >= 2000) {
      return MockData.getMatchById(id);
    }
    return remoteDataSource.getMatchById(id);
  }

  // ─────────────────────────────────────────────────────────────
  // Estadísticas del partido
  // ─────────────────────────────────────────────────────────────

  @override
  Future<MatchDetailStats> getMatchStats(int id) async {
    // 1. Sin API key → usar mock data (modo demo)
    if (ApiConstants.apiKey.isEmpty || id >= 2000) {
      return MockData.getStatsForMatch(id);
    }

    // 2. Con API key → intentar obtener estadísticas reales
    MatchEntity match;
    try {
      match = await remoteDataSource.getMatchById(id);
    } catch (_) {
      return _emptyStats();
    }

    // 3. Si el partido aún no empezó, no hay stats
    if (match.status == 'SCHEDULED') {
      return _emptyStats();
    }

    // 4. Consultar la API
    try {
      final apiStats = await remoteDataSource.getMatchStats(id);

      // 5. La API devolvió estadísticas reales → usarlas directamente
      if (_hasRealStats(apiStats)) {
        return apiStats;
      }

      // 6. La API no devolvió stats (plan gratuito) →
      //    buscar en el cache local de partidos ya disputados
      final cached = RealMatchesCache.getByTeamsAndDate(
        match.homeTeam,
        match.awayTeam,
        match.date,
      );
      if (cached != null) return cached;

      // 7. No hay datos en ninguna fuente → devolver lo que vino de la API
      //    (puede tener timeline aunque no tenga posesión/tiros)
      return apiStats;
    } catch (_) {
      // 8. Error en la API → intentar cache local antes de rendirnos
      final cached = RealMatchesCache.getByTeamsAndDate(
        match.homeTeam,
        match.awayTeam,
        match.date,
      );
      return cached ?? _emptyStats();
    }
  }

  // ─────────────────────────────────────────────────────────────
  // Helpers privados
  // ─────────────────────────────────────────────────────────────

  /// Determina si la API devolvió datos reales (no valores vacíos/default).
  bool _hasRealStats(MatchDetailStats stats) {
    return stats.homeShots > 0 ||
        stats.awayShots > 0 ||
        stats.homeFouls > 0 ||
        stats.awayFouls > 0 ||
        stats.timeline.isNotEmpty ||
        stats.homeLineup.isNotEmpty;
  }

  MatchDetailStats _emptyStats() => const MatchDetailStats(
        homePossession: 0.5,
        awayPossession: 0.5,
        homeShots: 0,
        awayShots: 0,
        homeFouls: 0,
        awayFouls: 0,
        homeLineup: [],
        awayLineup: [],
        timeline: [],
      );
}

          
================================================
📄 ARCHIVO: lib\features\matches\domain\entities\match_entity.dart
================================================

class MatchEntity {
  final int id;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final DateTime date;
  final String status;
  final String stage;
  final String? group;
  final String? venue;

  const MatchEntity({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.date,
    required this.status,
    required this.stage,
    this.group,
    this.venue,
  });

  String get scoreText {
    if (homeScore == null || awayScore == null) {
      return 'vs';
    }

    return '$homeScore - $awayScore';
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\domain\entities\match_stats_entity.dart
================================================

class TimelineEvent {
  final int minute;
  final String
  type; // 'goal', 'yellow_card', 'red_card', 'substitution', 'info'
  final String player;
  final String team;
  final String description;

  const TimelineEvent({
    required this.minute,
    required this.type,
    required this.player,
    required this.team,
    required this.description,
  });
}

class MatchDetailStats {
  final double homePossession;
  final double awayPossession;
  final int homeShots;
  final int awayShots;
  final int homeFouls;
  final int awayFouls;
  final List<TimelineEvent> timeline;
  final List<String> homeLineup;
  final List<String> awayLineup;

  const MatchDetailStats({
    required this.homePossession,
    required this.awayPossession,
    required this.homeShots,
    required this.awayShots,
    required this.homeFouls,
    required this.awayFouls,
    required this.timeline,
    required this.homeLineup,
    required this.awayLineup,
  });
}


          
================================================
📄 ARCHIVO: lib\features\matches\domain\repositories\matches_repository.dart
================================================

import '../entities/match_entity.dart';
import '../entities/match_stats_entity.dart';

abstract class MatchesRepository {
  Future<List<MatchEntity>> getMatchesByDate(DateTime date);

  Future<MatchEntity> getMatchById(int id);

  Future<MatchDetailStats> getMatchStats(int id);
}


          
================================================
📄 ARCHIVO: lib\features\matches\domain\usecases\get_matches_by_date.dart
================================================

import '../entities/match_entity.dart';
import '../repositories/matches_repository.dart';

class GetMatchesByDate {
  final MatchesRepository repository;

  GetMatchesByDate(this.repository);

  Future<List<MatchEntity>> call(DateTime date) {
    return repository.getMatchesByDate(date);
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\domain\usecases\get_match_by_id.dart
================================================

import '../entities/match_entity.dart';
import '../repositories/matches_repository.dart';

class GetMatchById {
  final MatchesRepository repository;

  GetMatchById(this.repository);

  Future<MatchEntity> call(int id) {
    return repository.getMatchById(id);
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\domain\usecases\get_match_stats.dart
================================================

import '../entities/match_stats_entity.dart';
import '../repositories/matches_repository.dart';

class GetMatchStats {
  final MatchesRepository repository;

  GetMatchStats(this.repository);

  Future<MatchDetailStats> call(int id) {
    return repository.getMatchStats(id);
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\pages\explore_page.dart
================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/country_utils.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import 'match_detail_page.dart';
import '../../../../core/utils/mock_data.dart';

class ExplorePage extends StatelessWidget {
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const ExplorePage({
    super.key,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Explorar',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today's Features title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(
                "Today's Features",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E1E2C),
                ),
              ),
            ),

            // Horizontal Features Cards
            SizedBox(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: [
                  _buildFeatureCard(
                    context,
                    homeTeam: 'México',
                    awayTeam: 'Argentina',
                    title: 'Próximo\nGran Choque',
                    stadium: 'Stadium • Los Angeles',
                    bgColors: [
                      const Color(0xFFC85B42),
                      const Color(0xFF9E3E2A),
                    ],
                    matchId: 2003, // SPA vs ARG or any mock
                    imagePath: 'assets/images/stadium_la.png',
                  ),
                  _buildFeatureCard(
                    context,
                    homeTeam: 'Brasil',
                    awayTeam: 'Alemania',
                    title: 'La Batalla\nde Gigantes',
                    stadium: 'Hard Rock Stadium • Miami',
                    bgColors: [
                      const Color(0xFF536942),
                      const Color(0xFF384B2C),
                    ],
                    matchId: 2002, // BRA vs GER
                    imagePath: 'assets/images/stadium_miami.png',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Figura del Día
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF70734F), // Olive green
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF70734F).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Messi Avatar
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(color: Colors.white, width: 2.5),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkY76SwhVvC6yq_wZ1rQ8b4N1Wp3f5a2nCUA&s',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    // Text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Figura del Día:',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '"Lio" Messi',
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Listo para liderar a la Albiceleste en su debut de grupo.',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String homeTeam,
    required String awayTeam,
    required String title,
    required String stadium,
    required List<Color> bgColors,
    required int matchId,
    required String imagePath,
  }) {
    return Container(
      width: 200,
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            bgColors[0].withValues(alpha: 0.65),
            BlendMode.multiply,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: bgColors[0].withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: () {
            final mockMatch = MockData.getMatchById(matchId);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MatchDetailPage(
                  matchId: matchId,
                  match: mockMatch,
                  getMatchById: getMatchById,
                  getMatchStats: getMatchStats,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top match teams & flags
                Row(
                  children: [
                    Text(
                      homeTeam.substring(0, 3).toUpperCase(),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    CountryUtils.getFlagWidget(homeTeam, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      'vs',
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 6),
                    CountryUtils.getFlagWidget(awayTeam, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      awayTeam.substring(0, 3).toUpperCase(),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Main Bold title
                Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                // Stadium
                Text(
                  stadium,
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\pages\home_page.dart
================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/country_utils.dart';
import '../../../../core/utils/mock_data.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import '../widgets/match_card.dart';
import 'match_detail_page.dart';

class HomePage extends StatefulWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const HomePage({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static final DateTime firstDate = DateTime(2026, 6, 11);
  static final DateTime lastDate = DateTime(2026, 7, 19);

  late DateTime selectedDate;
  late Future<List<MatchEntity>> matchesFuture;

  @override
  void initState() {
    super.initState();
    selectedDate = _getValidInitialDate(DateTime.now());
    _loadMatches();
  }

  void _loadMatches() {
    matchesFuture = widget.getMatchesByDate(selectedDate);
  }

  DateTime _getValidInitialDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    if (normalizedDate.isBefore(firstDate)) {
      return firstDate;
    }
    if (normalizedDate.isAfter(lastDate)) {
      return lastDate;
    }
    return normalizedDate;
  }

  Future<void> _selectDate() async {
    final DateTime? newDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'Seleccionar fecha del Mundial',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1E1E2C),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E1E2C),
            ),
          ),
          child: child!,
        );
      },
    );

    if (newDate == null || newDate == selectedDate) {
      return;
    }

    setState(() {
      selectedDate = newDate;
      _loadMatches();
    });
  }

  String _formatSelectedDate() {
    final day = selectedDate.day.toString().padLeft(2, '0');
    final month = selectedDate.month.toString().padLeft(2, '0');
    return '$day/$month/${selectedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Mundial 2026',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
            fontSize: 16,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _selectDate,
            icon: const Icon(Icons.calendar_month, color: Color(0xFF1E1E2C)),
            tooltip: 'Seleccionar fecha',
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ajustes y configuración próximamente.'),
                ),
              );
            },
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF1E1E2C)),
            tooltip: 'Ajustes',
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Matches',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E1E2C),
                  ),
                ),
                InkWell(
                  onTap: _selectDate,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_calendar,
                          size: 12,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatSelectedDate(),
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (ApiConstants.apiKey.isEmpty) ...[
            const SizedBox(height: 10),
            _buildQuickAccessMatches(),
            const SizedBox(height: 18),
          ] else
            const SizedBox(height: 12),

          Expanded(
            child: FutureBuilder<List<MatchEntity>>(
              future: matchesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF1E1E2C)),
                  );
                }

                if (snapshot.hasError) {
                  return _buildErrorView(snapshot.error);
                }

                final matches = snapshot.data ?? [];
                if (matches.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.sports_soccer,
                            size: 48,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            ApiConstants.apiKey.isEmpty
                                ? 'No hay partidos programados para esta fecha.'
                                : 'La API no devolvió partidos reales para esta fecha.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return _buildMatchesList(matches);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchesList(List<MatchEntity> matches) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      itemCount: matches.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final match = matches[index];
        return MatchCard(
          match: match,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MatchDetailPage(
                  matchId: match.id,
                  match: match,
                  getMatchById: widget.getMatchById,
                  getMatchStats: widget.getMatchStats,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildQuickAccessMatches() {
    final quickMatchups = [
      {'home': 'Brasil', 'away': 'Alemania', 'label': 'BRA vs ALE', 'id': 2002},
      {
        'home': 'Estados Unidos',
        'away': 'México',
        'label': 'EE.UU. - MEX',
        'id': 2001,
      },
      {
        'home': 'España',
        'away': 'Argentina',
        'label': 'ESP vs ARG',
        'id': 2003,
      },
    ];

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: quickMatchups.length,
        itemBuilder: (context, index) {
          final matchup = quickMatchups[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {
                  final mockMatch = MockData.getMatchById(matchup['id'] as int);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatchDetailPage(
                        matchId: matchup['id'] as int,
                        match: mockMatch,
                        getMatchById: widget.getMatchById,
                        getMatchStats: widget.getMatchStats,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      CountryUtils.getFlagWidget(
                        matchup['home'] as String,
                        size: 24,
                      ),
                      const SizedBox(width: 4),
                      CountryUtils.getFlagWidget(
                        matchup['away'] as String,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        matchup['label'] as String,
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E1E2C),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorView(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(
              'Error al consultar partidos del servidor.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              ApiConstants.apiKey.isEmpty
                  ? '$error'
                  : 'No se usarán partidos simulados mientras haya una API key configurada.\n$error',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  _loadMatches();
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E2C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\pages\main_navigation_page.dart
================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import 'home_page.dart';
import 'explore_page.dart';

class MainNavigationPage extends StatefulWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MainNavigationPage({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 1;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      ExplorePage(
        getMatchById: widget.getMatchById,
        getMatchStats: widget.getMatchStats,
      ),
      HomePage(
        getMatchesByDate: widget.getMatchesByDate,
        getMatchById: widget.getMatchById,
        getMatchStats: widget.getMatchStats,
      ),
      const _PlaceholderPage(
        title: 'Teams',
        icon: Icons.groups_rounded,
        description: 'Equipos participantes, plantillas y estadísticas.',
      ),
      const _PlaceholderPage(
        title: 'News',
        icon: Icons.newspaper_rounded,
        description: 'Últimas noticias y novedades del Mundial 2026.',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: _buildNavItem(
                    0,
                    Icons.explore_outlined,
                    Icons.explore_rounded,
                    'Home',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    1,
                    Icons.scoreboard_outlined,
                    Icons.scoreboard_rounded,
                    'Matches',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    2,
                    Icons.groups_outlined,
                    Icons.groups_rounded,
                    'Teams',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    3,
                    Icons.newspaper_outlined,
                    Icons.newspaper_rounded,
                    'News',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData inactiveIcon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _currentIndex == index;

    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              isSelected ? activeIcon : inactiveIcon,
              color: isSelected ? Colors.white : Colors.grey[400],
              size: 22,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.grey[400],
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
        ],
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(icon, size: 64, color: const Color(0xFF1E1E2C)),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E1E2C),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\pages\match_detail_page.dart
================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/country_utils.dart';
import '../../../../core/utils/mock_data.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../widgets/concentric_rings_stats.dart';

class MatchDetailPage extends StatefulWidget {
  final int matchId;
  final MatchEntity? match;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MatchDetailPage({
    super.key,
    required this.matchId,
    this.match,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<MatchDetailPage> createState() => _MatchDetailPageState();
}

class _MatchDetailPageState extends State<MatchDetailPage> {
  late Future<MatchEntity> matchFuture;
  late Future<MatchDetailStats> statsFuture;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadMatchDetail();
  }

  void _loadMatchDetail() {
    if (widget.match != null) {
      matchFuture = Future.value(widget.match!);
    } else {
      matchFuture = widget.getMatchById(widget.matchId).catchError((error) {
        debugPrint('Error loading match details from API: $error');
        if (ApiConstants.apiKey.isEmpty || widget.matchId >= 2000) {
          return MockData.getMatchById(widget.matchId);
        }
        throw error;
      });
    }

    statsFuture = widget.getMatchStats(widget.matchId).catchError((error) {
      debugPrint('Error loading match stats from API: $error');
      if (ApiConstants.apiKey.isEmpty || widget.matchId >= 2000) {
        return MockData.getStatsForMatch(widget.matchId);
      }
      return const MatchDetailStats(
        homePossession: 0.5,
        awayPossession: 0.5,
        homeShots: 0,
        awayShots: 0,
        homeFouls: 0,
        awayFouls: 0,
        timeline: [],
        homeLineup: [],
        awayLineup: [],
      );
    });
  }

  String _formatMatchDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date.toLocal());
  }

  String _formatMatchTime(DateTime date) {
    return DateFormat('HH:mm').format(date.toLocal());
  }

  String _formatLocalDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm').format(date.toLocal());
  }

  String _formatStage(String stage) {
    switch (stage.toUpperCase()) {
      case 'GROUP_STAGE':
        return 'Fase de Grupos';
      case 'LAST_16':
      case 'ROUND_OF_16':
        return 'Octavos de Final';
      case 'QUARTER_FINALS':
        return 'Cuartos de Final';
      case 'SEMI_FINALS':
        return 'Semifinales';
      case 'THIRD_PLACE':
        return 'Tercer Puesto';
      case 'FINAL':
        return 'Final';
      default:
        return stage;
    }
  }

  String _formatGroup(String? group) {
    if (group == null) return '';
    if (group.toUpperCase().startsWith('GROUP_')) {
      return 'Grupo ${group.substring(6)}';
    }
    return group;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<MatchEntity>(
        future: matchFuture,
        builder: (context, matchSnapshot) {
          if (matchSnapshot.connectionState == ConnectionState.waiting) {
            return Container(
              color: const Color(0xFF131324),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            );
          }

          if (matchSnapshot.hasError) {
            if (ApiConstants.apiKey.isNotEmpty && widget.matchId < 2000) {
              return _buildFatalError(matchSnapshot.error);
            }
            final mockMatch = MockData.getMatchById(widget.matchId);
            return _buildStatsFutureWrapper(mockMatch);
          }

          final match = matchSnapshot.data;
          if (match == null) {
            return Container(
              color: const Color(0xFF131324),
              child: Center(
                child: Text(
                  'No se encontró información del partido',
                  style: GoogleFonts.outfit(color: Colors.white),
                ),
              ),
            );
          }

          return _buildStatsFutureWrapper(match);
        },
      ),
    );
  }

  Widget _buildStatsFutureWrapper(MatchEntity match) {
    return FutureBuilder<MatchDetailStats>(
      future: statsFuture,
      builder: (context, statsSnapshot) {
        if (statsSnapshot.connectionState == ConnectionState.waiting) {
          return Container(
            color: const Color(0xFF131324),
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );
        }

        final stats = statsSnapshot.data ?? MockData.getStatsForMatch(match.id);
        return _buildDetailContent(match, stats);
      },
    );
  }

  Widget _buildFatalError(Object? error) {
    return Container(
      color: const Color(0xFF131324),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.redAccent,
                  size: 44,
                ),
                const SizedBox(height: 16),
                Text(
                  'No se pudo cargar el detalle real del partido',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'La app no usará datos simulados mientras haya una API key configurada.\n$error',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Volver'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailContent(MatchEntity match, MatchDetailStats stats) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF12121E), Color(0xFF1A1A2E), Color(0xFF10101C)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  Text(
                    'Match Detail',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    if ((match.status == 'FINISHED' ||
                            match.status == 'IN_PLAY') &&
                        _hasNumericStats(stats)) ...[
                      ConcentricRingsStats(
                        homeTeam: match.homeTeam,
                        awayTeam: match.awayTeam,
                        possession: stats.homePossession,
                        shotsOnTarget: (stats.homeShots + stats.awayShots) > 0
                            ? stats.homeShots /
                                  (stats.homeShots + stats.awayShots)
                            : 0.5,
                        fouls: (stats.homeFouls + stats.awayFouls) > 0
                            ? stats.homeFouls /
                                  (stats.homeFouls + stats.awayFouls)
                            : 0.5,
                      ),
                      const SizedBox(height: 24),
                    ] else if (match.status == 'FINISHED' ||
                        match.status == 'IN_PLAY') ...[
                      _buildStatsUnavailableCard(
                        title: 'Estadísticas aún no disponibles',
                        description:
                            'La API no devolvió estadísticas oficiales para este partido. Se muestra el detalle del encuentro sin inventar datos.',
                        icon: Icons.bar_chart_rounded,
                      ),
                      const SizedBox(height: 24),
                    ] else ...[
                      _buildPreviewHeader(match),
                      const SizedBox(height: 24),
                    ],

                    // Teams, score and match info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Home
                        Column(
                          children: [
                            CountryUtils.getFlagWidget(
                              match.homeTeam,
                              size: 54,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              match.homeTeam,
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Local',
                              style: GoogleFonts.outfit(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),

                        // Center info
                        Column(
                          children: [
                            Text(
                              match.homeScore != null
                                  ? '${match.homeScore} - ${match.awayScore}'
                                  : 'vs',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildInfoChip(
                                  label: 'Fecha local',
                                  value: _formatMatchDate(match.date),
                                ),
                                const SizedBox(width: 8),
                                _buildInfoChip(
                                  label: 'Hora local',
                                  value: _formatMatchTime(match.date),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Away
                        Column(
                          children: [
                            CountryUtils.getFlagWidget(
                              match.awayTeam,
                              size: 54,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              match.awayTeam,
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Visitante',
                              style: GoogleFonts.outfit(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _buildMatchInfoCards(match),
                    const SizedBox(height: 32),

                    if (match.status == 'FINISHED' ||
                        match.status == 'IN_PLAY') ...[
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.05),
                          ),
                        ),
                        child: Row(
                          children: [
                            _buildTabItem(0, 'Timeline'),
                            _buildTabItem(1, 'Lineups'),
                            _buildTabItem(2, 'Stats'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildActiveTabContent(match, stats),
                    ] else ...[
                      _buildScheduledMatchLineupPreview(match),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip({required String label, required String value}) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.outfit(color: Colors.white38, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildMatchInfoCards(MatchEntity match) {
    final items = <Widget>[
      _buildDetailInfoCard(
        icon: Icons.stadium_outlined,
        label: 'Estadio',
        value: match.venue?.isNotEmpty == true ? match.venue! : 'No disponible',
      ),
      _buildDetailInfoCard(
        icon: Icons.emoji_events_outlined,
        label: 'Fase',
        value: _formatStage(match.stage),
      ),
      if (match.group != null && match.group!.isNotEmpty)
        _buildDetailInfoCard(
          icon: Icons.groups_outlined,
          label: 'Grupo',
          value: _formatGroup(match.group),
        ),
      _buildDetailInfoCard(
        icon: Icons.schedule_outlined,
        label: 'Fecha y hora local',
        value: _formatLocalDateTime(match.date),
      ),
    ];

    return Column(
      children: [
        for (final item in items) ...[item, const SizedBox(height: 10)],
      ],
    );
  }

  Widget _buildDetailInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.white60,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(MatchEntity match, MatchDetailStats stats) {
    final isFinishedOrLive =
        match.status == 'FINISHED' || match.status == 'IN_PLAY';
    if (!isFinishedOrLive) return _buildPreviewTabContent(match);

    switch (_selectedTabIndex) {
      case 0:
        return _buildTimelineTab(stats);
      case 1:
        return _buildLineupsTab(stats);
      case 2:
        return _buildStatsTab(match, stats);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPreviewTabContent(MatchEntity match) {
    String title = '';
    String description = '';
    IconData icon = Icons.info_outline;
    Color color = Colors.cyanAccent;

    switch (_selectedTabIndex) {
      case 0:
        title = 'Cronología no disponible';
        description =
            'El partido aún no ha comenzado. El minuto a minuto estará disponible en cuanto inicie el encuentro.';
        icon = Icons.history_toggle_off_rounded;
        color = Colors.amberAccent;
        break;
      case 1:
        title = 'Alineaciones sin confirmar';
        description =
            'Las alineaciones oficiales se confirmarán aproximadamente una hora antes del inicio del partido.';
        icon = Icons.people_outline_rounded;
        color = Colors.cyanAccent;
        break;
      case 2:
        title = 'Sin estadísticas todavía';
        description =
            'Las estadísticas se registrarán e irán actualizando en vivo durante el partido.';
        icon = Icons.bar_chart_rounded;
        color = Colors.pinkAccent;
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 36),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: GoogleFonts.outfit(
              color: Colors.white60,
              fontSize: 13,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewHeader(MatchEntity match) {
    return Container(
      width: double.infinity,
      height: 180,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1F2937).withValues(alpha: 0.4),
            const Color(0xFF111827).withValues(alpha: 0.6),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              Icons.stadium,
              size: 150,
              color: Colors.white.withValues(alpha: 0.03),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.cyanAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.cyanAccent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.upcoming,
                        color: Colors.cyanAccent,
                        size: 12,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'PARTIDO PROGRAMADO',
                        style: GoogleFonts.outfit(
                          color: Colors.cyanAccent,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Previa del Duelo',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Prepárate para el enfrentamiento entre ${match.homeTeam} y ${match.awayTeam}.',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduledMatchLineupPreview(MatchEntity match) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Alineaciones aún no disponibles',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Por confirmar',
                style: GoogleFonts.outfit(
                  color: Colors.white60,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: Colors.cyanAccent,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'El partido aún no ha comenzado. Las alineaciones oficiales se confirmarán aproximadamente una hora antes del pitazo inicial.',
                  style: GoogleFonts.outfit(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineTab(MatchDetailStats stats) {
    if (stats.timeline.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Text(
            'No hay eventos registrados en este partido',
            style: GoogleFonts.outfit(
              color: Colors.white38,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Timeline',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(
              Icons.history,
              color: Colors.white.withValues(alpha: 0.6),
              size: 18,
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.timeline.length,
          itemBuilder: (context, index) {
            final event = stats.timeline[index];
            final isLast = index == stats.timeline.length - 1;

            IconData eventIcon;
            Color eventColor;
            switch (event.type) {
              case 'goal':
                eventIcon = Icons.sports_soccer;
                eventColor = Colors.greenAccent;
                break;
              case 'yellow_card':
                eventIcon = Icons.square;
                eventColor = Colors.yellowAccent;
                break;
              case 'red_card':
                eventIcon = Icons.square;
                eventColor = Colors.redAccent;
                break;
              case 'substitution':
                eventIcon = Icons.swap_horiz;
                eventColor = Colors.cyanAccent;
                break;
              default:
                eventIcon = Icons.info_outline;
                eventColor = Colors.white54;
            }

            return IntrinsicHeight(
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: eventColor.withValues(alpha: 0.2),
                          border: Border.all(color: eventColor, width: 1.5),
                        ),
                        child: Center(
                          child: Icon(eventIcon, size: 10, color: eventColor),
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "${event.minute}'",
                                style: GoogleFonts.outfit(
                                  color: eventColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (event.player.isNotEmpty)
                                Text(
                                  event.player,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            event.description,
                            style: GoogleFonts.outfit(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLineupsTab(MatchDetailStats stats) {
    if (stats.homeLineup.isEmpty && stats.awayLineup.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Text(
            'Alineaciones aún no disponibles',
            style: GoogleFonts.outfit(
              color: Colors.white38,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alineación Local',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...stats.homeLineup.map(
                (player) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 14, color: Colors.cyan[200]),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          player,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alineación Visitante',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...stats.awayLineup.map(
                (player) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 14, color: Colors.pink[200]),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          player,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsTab(MatchEntity match, MatchDetailStats stats) {
    if (!_hasNumericStats(stats)) {
      return _buildStatsUnavailableCard(
        title: 'Estadísticas aún no disponibles',
        description:
            'Este partido no tiene posesión, tiros o faltas oficiales disponibles en la API todavía.',
        icon: Icons.query_stats_rounded,
      );
    }

    final totalShots = stats.homeShots + stats.awayShots;
    final homeShotsPercent = totalShots > 0
        ? stats.homeShots / totalShots
        : 0.5;
    final awayShotsPercent = totalShots > 0
        ? stats.awayShots / totalShots
        : 0.5;

    final totalFouls = stats.homeFouls + stats.awayFouls;
    final homeFoulsPercent = totalFouls > 0
        ? stats.homeFouls / totalFouls
        : 0.5;
    final awayFoulsPercent = totalFouls > 0
        ? stats.awayFouls / totalFouls
        : 0.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detalle de Estadísticas',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildStatRow(
          'Posesión',
          '${(stats.homePossession * 100).toInt()}%',
          _safePercent(stats.homePossession),
          '${(stats.awayPossession * 100).toInt()}%',
          _safePercent(stats.awayPossession),
        ),
        _buildStatRow(
          'Tiros Totales',
          '${stats.homeShots}',
          homeShotsPercent,
          '${stats.awayShots}',
          awayShotsPercent,
        ),
        _buildStatRow(
          'Faltas Cometidas',
          '${stats.homeFouls}',
          homeFoulsPercent,
          '${stats.awayFouls}',
          awayFoulsPercent,
        ),
      ],
    );
  }

  Widget _buildStatsUnavailableCard({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 34),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: Colors.white60,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  bool _hasNumericStats(MatchDetailStats stats) {
    return stats.homeShots > 0 ||
        stats.awayShots > 0 ||
        stats.homeFouls > 0 ||
        stats.awayFouls > 0 ||
        stats.homePossession != 0.5 ||
        stats.awayPossession != 0.5;
  }

  double _safePercent(double value) {
    if (value.isNaN || value.isInfinite) return 0.5;
    return value.clamp(0.0, 1.0);
  }

  Widget _buildStatRow(
    String label,
    String homeVal,
    double homePercent,
    String awayVal,
    double awayPercent,
  ) {
    final safeHomePercent = _safePercent(homePercent);
    final safeAwayPercent = _safePercent(awayPercent);
    final homeFlex = (safeHomePercent * 100).round().clamp(1, 100);
    final awayFlex = (safeAwayPercent * 100).round().clamp(1, 100);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                homeVal,
                style: GoogleFonts.outfit(
                  color: Colors.cyan[300],
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
              ),
              Text(
                awayVal,
                style: GoogleFonts.outfit(
                  color: Colors.pink[300],
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: homeFlex,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.cyan[300],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(3),
                      bottomLeft: Radius.circular(3),
                    ),
                  ),
                ),
              ),
              Container(width: 2, height: 6, color: Colors.white24),
              Expanded(
                flex: awayFlex,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.pink[300],
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(3),
                      bottomRight: Radius.circular(3),
                    ),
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


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\widgets\concentric_rings_stats.dart
================================================

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConcentricRingsStats extends StatefulWidget {
  final String homeTeam;
  final String awayTeam;
  final double possession; // home percentage (0.0 to 1.0)
  final double shotsOnTarget; // home percentage of total shots
  final double fouls; // home percentage of total fouls

  const ConcentricRingsStats({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    this.possession = 0.52,
    this.shotsOnTarget = 0.57,
    this.fouls = 0.47,
  });

  @override
  State<ConcentricRingsStats> createState() => _ConcentricRingsStatsState();
}

class _ConcentricRingsStatsState extends State<ConcentricRingsStats>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.cyan.withValues(alpha: 0.05),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(250, 250),
                painter: RingsPainter(
                  possessionProgress: widget.possession * _animation.value,
                  shotsProgress: widget.shotsOnTarget * _animation.value,
                  foulsProgress: widget.fouls * _animation.value,
                ),
              ),
              // Center text
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.homeTeam.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'vs',
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white60,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.awayTeam.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              // Curved/Circular labels positioning
              Positioned(
                top: 48,
                child: Text(
                  'Shots on Target',
                  style: GoogleFonts.outfit(
                    color: Colors.yellow[300]!.withValues(alpha: 0.8),
                    fontSize: 8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Positioned(
                left: 38,
                top: 110,
                child: RotationTransition(
                  turns: const AlwaysStoppedAnimation(-0.25),
                  child: Text(
                    'Possession',
                    style: GoogleFonts.outfit(
                      color: Colors.cyan[300]!.withValues(alpha: 0.8),
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 58,
                top: 110,
                child: RotationTransition(
                  turns: const AlwaysStoppedAnimation(0.25),
                  child: Text(
                    'Fouls',
                    style: GoogleFonts.outfit(
                      color: Colors.pink[300]!.withValues(alpha: 0.8),
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RingsPainter extends CustomPainter {
  final double possessionProgress;
  final double shotsProgress;
  final double foulsProgress;

  RingsPainter({
    required this.possessionProgress,
    required this.shotsProgress,
    required this.foulsProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final double strokeWidth = 10;
    final double gap = 18;

    // Rings radii
    final double outerRadius = (size.width / 2) - 10; // Yellow (Shots)
    final double middleRadius = outerRadius - gap; // Cyan (Possession)
    final double innerRadius = middleRadius - gap; // Pink (Fouls)

    // Paint options
    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Outer Ring (Yellow/Shots) - sweep from 150 to 390 degrees (240 deg active arc)
    final double startAngle = 140 * pi / 180;
    final double totalSweepAngle = 260 * pi / 180;

    // Draw backgrounds
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: middleRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );

    // Active Paints
    final yellowPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.yellow[300]!, Colors.amber[700]!],
      ).createShader(Rect.fromCircle(center: center, radius: outerRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final cyanPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.cyan[300]!, Colors.teal[600]!],
      ).createShader(Rect.fromCircle(center: center, radius: middleRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final pinkPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.pink[300]!, Colors.red[600]!],
      ).createShader(Rect.fromCircle(center: center, radius: innerRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw active arcs
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      startAngle,
      totalSweepAngle * shotsProgress,
      false,
      yellowPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: middleRadius),
      startAngle,
      totalSweepAngle * possessionProgress,
      false,
      cyanPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      startAngle,
      totalSweepAngle * foulsProgress,
      false,
      pinkPaint,
    );
  }

  @override
  bool shouldRepaint(covariant RingsPainter oldDelegate) {
    return oldDelegate.possessionProgress != possessionProgress ||
        oldDelegate.shotsProgress != shotsProgress ||
        oldDelegate.foulsProgress != foulsProgress;
  }
}


          
================================================
📄 ARCHIVO: lib\features\matches\presentation\widgets\match_card.dart
================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/country_utils.dart';
import '../../domain/entities/match_entity.dart';

class MatchCard extends StatelessWidget {
  final MatchEntity match;
  final VoidCallback onTap;

  const MatchCard({super.key, required this.match, required this.onTap});

  String _formatMatchTime(DateTime date) {
    return '${DateFormat('HH:mm').format(date.toLocal())} LT';
  }

  String _formatMatchDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final isFinished = match.status == 'FINISHED' || match.status == 'IN_PLAY';
    final homeCrest = CountryUtils.getFlagWidget(match.homeTeam, size: 36);
    final awayCrest = CountryUtils.getFlagWidget(match.awayTeam, size: 36);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Column(
              children: [
                Row(
                  children: [
                    // Home Team
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          homeCrest,
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              match.homeTeam,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: const Color(0xFF1E1E2C),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Score or Time
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isFinished) ...[
                            Text(
                              '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: const Color(0xFF1E1E2C),
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              match.status == 'IN_PLAY'
                                  ? 'En vivo'
                                  : 'Finalizado',
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: match.status == 'IN_PLAY'
                                    ? Colors.redAccent
                                    : Colors.grey[500],
                              ),
                            ),
                          ] else ...[
                            Text(
                              _formatMatchTime(match.date),
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: const Color(0xFF1E1E2C),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _formatMatchDate(match.date),
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: Colors.grey[500],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Away Team
                    Expanded(
                      flex: 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text(
                              match.awayTeam,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: const Color(0xFF1E1E2C),
                              ),
                              textAlign: TextAlign.end,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 10),
                          awayCrest,
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Color(0xFFF0F0F5)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.stadium_outlined,
                      size: 13,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        match.venue ?? match.stage,
                        style: GoogleFonts.outfit(
                          color: Colors.grey[500],
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\main.dart
================================================

import 'package:flutter/material.dart';

import 'core/constants/api_constants.dart';
import 'core/network/dio_client.dart';
import 'features/matches/data/datasources/matches_remote_datasource.dart';
import 'features/matches/data/repositories/matches_repository_impl.dart';
import 'features/matches/domain/usecases/get_match_by_id.dart';
import 'features/matches/domain/usecases/get_match_stats.dart';
import 'features/matches/domain/usecases/get_matches_by_date.dart';
import 'features/matches/presentation/pages/main_navigation_page.dart';

void main() {
  if (ApiConstants.apiKey.isEmpty) {
    debugPrint(
      'ADVERTENCIA: FOOTBALL_API_KEY no fue configurada. Se usarán datos de simulación locales.',
    );
  } else {
    debugPrint(
      'apifootball configurada. Key cargada: ${ApiConstants.maskedApiKey}',
    );
  }

  final dio = DioClient.create();
  final remoteDataSource = MatchesRemoteDataSource(dio);
  final repository = MatchesRepositoryImpl(remoteDataSource);

  runApp(
    MundialApp(
      getMatchesByDate: GetMatchesByDate(repository),
      getMatchById: GetMatchById(repository),
      getMatchStats: GetMatchStats(repository),
    ),
  );
}

class MundialApp extends StatelessWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MundialApp({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mundial 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E1E2C),
          primary: const Color(0xFF1E1E2C),
        ),
        useMaterial3: true,
      ),
      home: MainNavigationPage(
        getMatchesByDate: getMatchesByDate,
        getMatchById: getMatchById,
        getMatchStats: getMatchStats,
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: pubspec.yaml
================================================

name: mundial_2026_app
description: "Consulta partidos y detalles del Mundial 2026."
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: ^3.11.5

dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  dio: ^5.9.2
  intl: ^0.20.2
  google_fonts: ^6.2.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.14.4

flutter:
  uses-material-design: true
  assets:
    - assets/images/

flutter_launcher_icons:
  android: true
  ios: false
  image_path: assets/icon/app_icon.png
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: assets/icon/app_icon.png


          
================================================
📄 ARCHIVO: README.md
================================================

# Mundial 2026 App

Aplicación Flutter para consultar los partidos del Mundial 2026 por fecha y
ver el detalle de cada encuentro, incluyendo marcador, estadio, fase, grupo y
hora local.

## Tecnologías

- Flutter y Dart
- Dio para consumo HTTP
- `intl` para fechas
- apifootball.com API V3
- `flutter_launcher_icons` para generar el icono Android

## Arquitectura

El proyecto sigue Clean Architecture por funcionalidad:

- `domain`: entidades, contratos de repositorio y casos de uso.
- `data`: modelos, datasource remoto e implementación del repositorio.
- `presentation`: páginas y widgets.
- `core`: configuración de red, constantes, errores y utilidades compartidas.

## Historias de usuario

- Consultar los partidos del Mundial para una fecha dentro del torneo.
- Ver un estado descriptivo cuando no hay partidos o la API falla.
- Abrir el detalle de un partido sin perder la fecha seleccionada en el inicio.
- Consultar equipos, marcador, estadio, grupo, fase y fecha/hora local.

## Instalación

1. Instala Flutter y verifica el entorno con `flutter doctor`.
2. Ejecuta `flutter pub get`.
3. Genera los iconos con `dart run flutter_launcher_icons`.
4. Inicia la app pasando una API key de apifootball:

```bash
flutter run --dart-define=FOOTBALL_API_KEY=TU_API_KEY_DE_APIFOOTBALL
```

La clave se obtiene en tu cuenta de [apifootball](https://apifootball.com/).
La app usa `https://apiv3.apifootball.com/` y envía la clave como parámetro
`APIkey`, como indica la [documentación V3](https://apifootball.com/documentation/).

Si conoces el `league_id` exacto del Mundial 2026 en tu plan, puedes pasarlo
para que la API filtre desde el servidor:

```bash
flutter run --dart-define=FOOTBALL_API_KEY=TU_API_KEY_DE_APIFOOTBALL --dart-define=FOOTBALL_LEAGUE_ID=ID_DEL_MUNDIAL
```

Si `FOOTBALL_API_KEY` no fue configurada, la aplicación usa datos simulados
locales para que el flujo pueda demostrarse sin conexión a la API.

## Calidad

```bash
flutter analyze
flutter test
```

Las pruebas cubren parsing de JSON, datos opcionales, listas con y sin
partidos, errores HTTP, navegación al detalle y límites del selector de fecha.

## Capturas de pantalla

Agrega las capturas finales en `docs/screenshots/` y enlázalas aquí antes de
publicar el repositorio.

## APK y releases

Publica el APK firmado en la sección **Releases** del repositorio GitHub y
reemplaza esta sección con el enlace de descarga.


          
================================================
📄 ARCHIVO: test\features\matches\matches_pages_test.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mundial_2026_app/features/matches/domain/entities/match_entity.dart';
import 'package:mundial_2026_app/features/matches/domain/entities/match_stats_entity.dart';
import 'package:mundial_2026_app/features/matches/domain/repositories/matches_repository.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_match_by_id.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_match_stats.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_matches_by_date.dart';
import 'package:mundial_2026_app/features/matches/presentation/pages/home_page.dart';

void main() {
  testWidgets('muestra una lista de partidos', (tester) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();

    expect(find.text('Ecuador'), findsOneWidget);
    expect(find.text('Japón'), findsOneWidget);
    expect(find.text('2 - 1'), findsOneWidget);
    expect(find.text('Estadio Central'), findsOneWidget);
  });

  testWidgets('muestra el estado de lista vacía', (tester) async {
    await tester.pumpWidget(_testApp(matches: const []));
    await tester.pumpAndSettle();

    expect(
      find.text('No hay partidos programados para esta fecha.'),
      findsOneWidget,
    );
  });

  testWidgets('navega desde una tarjeta al detalle', (tester) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    expect(find.text('Match Detail'), findsOneWidget);
    expect(find.text('Fase'), findsOneWidget);
    expect(find.text('Fase de Grupos'), findsOneWidget);
    expect(find.text('Estadio'), findsOneWidget);
    expect(find.text('Estadio Central'), findsOneWidget);
    expect(find.text('Grupo'), findsOneWidget);
    expect(find.text('Grupo E'), findsOneWidget);
    expect(find.text('Fecha y hora local'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('Ecuador'), findsOneWidget);
    expect(find.text('15 Jun 2026'), findsNothing);
  });

  testWidgets('no muestra grupo cuando el partido no lo tiene', (tester) async {
    final matchWithoutGroup = MatchEntity(
      id: 102,
      homeTeam: 'Ecuador',
      awayTeam: 'Japón',
      homeScore: null,
      awayScore: null,
      date: DateTime.utc(2026, 7, 10, 18),
      status: 'SCHEDULED',
      stage: 'SEMI_FINALS',
      venue: 'Estadio Central',
    );

    await tester.pumpWidget(_testApp(matches: [matchWithoutGroup]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Grupo'), findsNothing);
    expect(find.text('Semifinales'), findsOneWidget);
  });

  testWidgets('partido programado oculta alineaciones ficticias', (
    tester,
  ) async {
    final scheduledMatch = MatchEntity(
      id: 103,
      homeTeam: 'Portugal',
      awayTeam: 'Italia',
      homeScore: null,
      awayScore: null,
      date: DateTime.utc(2026, 6, 17, 19),
      status: 'SCHEDULED',
      stage: 'GROUP_STAGE',
      group: 'GROUP_D',
      venue: 'AT&T Stadium',
    );

    await tester.pumpWidget(_testApp(matches: [scheduledMatch]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Portugal'));
    await tester.pumpAndSettle();

    expect(find.text('Alineaciones aún no disponibles'), findsOneWidget);
    expect(find.textContaining('Portero'), findsNothing);
  });

  testWidgets('estadísticas vacías no inventan porcentajes ni barras', (
    tester,
  ) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Stats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    expect(find.text('Estadísticas aún no disponibles'), findsWidgets);
    expect(find.text('Tiros Totales'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('estadísticas disponibles se muestran con valores reales', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        matches: [_match],
        stats: const MatchDetailStats(
          homePossession: 0.62,
          awayPossession: 0.38,
          homeShots: 14,
          awayShots: 8,
          homeFouls: 9,
          awayFouls: 13,
          timeline: [],
          homeLineup: [],
          awayLineup: [],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Stats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    expect(find.text('Posesión'), findsOneWidget);
    expect(find.text('62%'), findsOneWidget);
    expect(find.text('38%'), findsOneWidget);
    expect(find.text('Tiros Totales'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('Faltas Cometidas'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('13'), findsOneWidget);
  });

  testWidgets('DatePicker usa únicamente el rango del Mundial', (tester) async {
    await tester.pumpWidget(_testApp(matches: const []));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Seleccionar fecha'));
    await tester.pumpAndSettle();

    final picker = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(picker.firstDate, DateTime(2026, 6, 11));
    expect(picker.lastDate, DateTime(2026, 7, 19));
  });
}

Widget _testApp({
  required List<MatchEntity> matches,
  MatchDetailStats stats = const MatchDetailStats(
    homePossession: 0.50,
    awayPossession: 0.50,
    homeShots: 0,
    awayShots: 0,
    homeFouls: 0,
    awayFouls: 0,
    timeline: [],
    homeLineup: [],
    awayLineup: [],
  ),
}) {
  final repository = _FakeMatchesRepository(matches, stats);

  return MaterialApp(
    home: HomePage(
      getMatchesByDate: GetMatchesByDate(repository),
      getMatchById: GetMatchById(repository),
      getMatchStats: GetMatchStats(repository),
    ),
  );
}

class _FakeMatchesRepository implements MatchesRepository {
  final List<MatchEntity> matches;
  final MatchDetailStats stats;

  _FakeMatchesRepository(this.matches, this.stats);

  @override
  Future<MatchEntity> getMatchById(int id) async {
    return matches.firstWhere((match) => match.id == id);
  }

  @override
  Future<List<MatchEntity>> getMatchesByDate(DateTime date) async => matches;

  @override
  Future<MatchDetailStats> getMatchStats(int id) async {
    return stats;
  }
}

final _match = MatchEntity(
  id: 101,
  homeTeam: 'Ecuador',
  awayTeam: 'Japón',
  homeScore: 2,
  awayScore: 1,
  date: DateTime.utc(2026, 6, 15, 18),
  status: 'FINISHED',
  stage: 'GROUP_STAGE',
  group: 'GROUP_E',
  venue: 'Estadio Central',
);


          
================================================
📄 ARCHIVO: test\features\matches\match_model_test.dart
================================================

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mundial_2026_app/core/utils/country_utils.dart';
import 'package:mundial_2026_app/features/matches/data/datasources/matches_remote_datasource.dart';
import 'package:mundial_2026_app/features/matches/data/models/match_model.dart';

void main() {
  group('MatchModel.fromJson', () {
    test('parsea un JSON completo de apifootball', () {
      final match = MatchModel.fromJson(_eventJson());

      expect(match.id, 101);
      expect(match.homeTeam, 'Ecuador');
      expect(match.awayTeam, 'Japón');
      expect(match.homeScore, 2);
      expect(match.awayScore, 1);
      expect(match.group, 'GROUP_E');
      expect(match.stage, 'GROUP_STAGE');
      expect(match.venue, 'Estadio Central, Quito');
      expect(match.status, 'FINISHED');
      expect(match.scoreText, '2 - 1');
    });

    test('acepta un grupo nulo', () {
      final match = MatchModel.fromJson(
        _eventJson(stageName: 'Semi-finals', round: ''),
      );

      expect(match.group, isNull);
      expect(match.stage, 'SEMI_FINALS');
    });

    test('muestra vs cuando el JSON no tiene marcador', () {
      final json = _eventJson(status: '', homeScore: '', awayScore: '');
      final match = MatchModel.fromJson(json);

      expect(match.homeScore, isNull);
      expect(match.awayScore, isNull);
      expect(match.status, 'SCHEDULED');
      expect(match.scoreText, 'vs');
    });
  });

  test('convierte un error HTTP en un mensaje descriptivo', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response(requestOptions: options, statusCode: 503),
              type: DioExceptionType.badResponse,
            ),
          );
        },
      ),
    );

    final dataSource = MatchesRemoteDataSource(dio);

    await expectLater(
      dataSource.getMatchById(101),
      throwsA(
        predicate(
          (error) => error.toString() == 'La API respondió con error 503',
        ),
      ),
    );
  });

  test('convierte una respuesta inválida en un mensaje descriptivo', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(Response(requestOptions: options, data: 'inválido'));
        },
      ),
    );

    final dataSource = MatchesRemoteDataSource(dio);

    await expectLater(
      dataSource.getMatchesByDate(DateTime(2026, 6, 12)),
      throwsA(
        predicate(
          (error) =>
              error.toString() == 'La API devolvió una respuesta inválida',
        ),
      ),
    );
  });

  test('traduce nombres y resuelve banderas para variantes comunes', () {
    expect(CountryUtils.getSpanishName('Korea Republic'), 'Corea del Sur');
    expect(CountryUtils.getCountryCode('Korea Republic'), 'kr');
    expect(CountryUtils.getSpanishName('IR Iran'), 'Irán');
    expect(CountryUtils.getCountryCode('IR Iran'), 'ir');
    expect(CountryUtils.getSpanishName('USA'), 'Estados Unidos');
    expect(CountryUtils.getCountryCode('Estados Unidos'), 'us');
    expect(CountryUtils.getCountryCode('Brasil'), 'br');
  });

  test('parsea lista de partidos de apifootball', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response(requestOptions: options, data: [_eventJson()]),
          );
        },
      ),
    );

    final matches = await MatchesRemoteDataSource(
      dio,
    ).getMatchesByDate(DateTime(2026, 6, 15));

    expect(matches, hasLength(1));
    expect(matches.first.homeTeam, 'Ecuador');
  });

  test(
    'parsea estadísticas, alineaciones y cronología de apifootball',
    () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final action = options.queryParameters['action'];

            if (action == 'get_statistics') {
              handler.resolve(
                Response(
                  requestOptions: options,
                  data: {
                    '101': {
                      'statistics': [
                        {
                          'type': 'Ball Possession',
                          'home': '60%',
                          'away': '40%',
                        },
                        {'type': 'Shots Total', 'home': '12', 'away': '7'},
                        {'type': 'Fouls', 'home': '10', 'away': '15'},
                      ],
                    },
                  },
                ),
              );
              return;
            }

            if (action == 'get_lineups') {
              handler.resolve(
                Response(
                  requestOptions: options,
                  data: {
                    '101': {
                      'lineup': {
                        'home': {
                          'starting_lineups': [
                            {
                              'lineup_player': 'Arquero Local',
                              'lineup_number': '1',
                              'lineup_position': '1',
                            },
                          ],
                        },
                        'away': {
                          'starting_lineups': [
                            {
                              'lineup_player': 'Arquero Visitante',
                              'lineup_number': '12',
                              'lineup_position': '1',
                            },
                          ],
                        },
                      },
                    },
                  },
                ),
              );
              return;
            }

            handler.resolve(
              Response(requestOptions: options, data: [_eventJson()]),
            );
          },
        ),
      );

      final stats = await MatchesRemoteDataSource(dio).getMatchStats(101);

      expect(stats.homePossession, 0.6);
      expect(stats.awayPossession, 0.4);
      expect(stats.homeShots, 12);
      expect(stats.awayShots, 7);
      expect(stats.homeFouls, 10);
      expect(stats.awayFouls, 15);
      expect(stats.homeLineup, ['Arquero Local (GK) (#1)']);
      expect(stats.awayLineup, ['Arquero Visitante (GK) (#12)']);
      expect(stats.timeline.map((event) => event.type), [
        'goal',
        'yellow_card',
        'substitution',
      ]);
    },
  );
}

Map<String, dynamic> _eventJson({
  String stageName = 'Group E',
  String round = '1',
  String status = 'Finished',
  String homeScore = '2',
  String awayScore = '1',
}) {
  return {
    'match_id': '101',
    'country_name': 'World',
    'league_id': '999',
    'league_name': 'FIFA World Cup',
    'match_date': '2026-06-15',
    'match_status': status,
    'match_time': '18:00',
    'match_hometeam_name': 'Ecuador',
    'match_hometeam_score': homeScore,
    'match_awayteam_name': 'Japan',
    'match_awayteam_score': awayScore,
    'match_round': round,
    'match_stadium': 'Estadio Central, Quito',
    'stage_name': stageName,
    'goalscorer': [
      {
        'time': '20',
        'home_scorer': 'Delantero Local',
        'home_assist': 'Volante Local',
        'score': '1 - 0',
        'away_scorer': '',
        'away_assist': '',
      },
    ],
    'cards': [
      {
        'time': '35',
        'home_fault': '',
        'away_fault': 'Defensa Visitante',
        'card': 'yellow card',
      },
    ],
    'substitutions': {
      'home': [
        {'time': '70', 'substitution': 'Jugador A | Jugador B'},
      ],
      'away': [],
    },
    'statistics': [],
    'lineup': {},
  };
}


