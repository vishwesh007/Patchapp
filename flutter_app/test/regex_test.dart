/// Comprehensive Regex Tests
/// Tests regex functionality in variable context, interpolation, and executor
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:patch_parser/engine/variable_context.dart';

void main() {
  group('Regex in VariableContext', () {
    test('captures single group from regex match', () {
      final context = VariableContext();
      final content = 'package="com.example.app"';
      final regex = RegExp(r'package="([^"]+)"');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), 'com.example.app');
    });

    test('captures multiple groups from regex match', () {
      final context = VariableContext();
      final content = 'android:name="com.example.MainActivity" android:label="My App"';
      final regex = RegExp(r'android:name="([^"]+)".*android:label="([^"]+)"');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), 'com.example.MainActivity');
      expect(context.getCaptureGroup('GROUP2'), 'My App');
    });

    test('handles smali method signature regex', () {
      final context = VariableContext();
      final content = '.method public onCreate(Landroid/os/Bundle;)V';
      final regex = RegExp(r'\.method\s+(\w+)\s+(\w+)\(');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), 'public');
      expect(context.getCaptureGroup('GROUP2'), 'onCreate');
    });

    test('handles nested capture groups', () {
      final context = VariableContext();
      final content = 'invoke-virtual {p0}, Lcom/example/Test;->init()V';
      final regex = RegExp(r'L([^;]+);->(\w+)\(');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), 'com/example/Test');
      expect(context.getCaptureGroup('GROUP2'), 'init');
    });

    test('handles optional capture groups', () {
      final context = VariableContext();
      final content = '.field private mValue:I';
      final regex = RegExp(r'\.field\s+(\w+)\s+(\w+):(\w)');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), 'private');
      expect(context.getCaptureGroup('GROUP2'), 'mValue');
      expect(context.getCaptureGroup('GROUP3'), 'I');
    });
  });

  group('Regex Interpolation', () {
    test('interpolates single GROUP variable', () {
      final context = VariableContext();
      final regex = RegExp(r'package="([^"]+)"');
      final match = regex.firstMatch('package="com.test.app"');
      context.setCaptureGroups(match);

      final result = interpolate(r'L${GROUP1};', context);
      expect(result, 'Lcom.test.app;');
    });

    test('interpolates multiple GROUP variables', () {
      final context = VariableContext();
      final regex = RegExp(r'(\w+)\.(\w+)\.(\w+)');
      final match = regex.firstMatch('com.example.myapp');
      context.setCaptureGroups(match);

      final result = interpolate(r'Package: ${GROUP1}/${GROUP2}/${GROUP3}', context);
      expect(result, 'Package: com/example/myapp');
    });

    test('interpolates GROUP with package name', () {
      final context = VariableContext();
      final regex = RegExp(r'name="([^"]+)"');
      final match = regex.firstMatch('name="MainActivity"');
      context.setCaptureGroups(match);

      final result = interpolate(r'%PACKAGE_NAME%.${GROUP1}', context, packageName: 'com.test');
      expect(result, 'com.test.MainActivity');
    });

    test('preserves unmatched GROUP references', () {
      final context = VariableContext();
      // No capture groups set
      final result = interpolate(r'${GROUP1} and ${GROUP5}', context);
      expect(result, r'${GROUP1} and ${GROUP5}');
    });

    test('handles complex smali replacement pattern', () {
      final context = VariableContext();
      final smaliMethod = '.method public onCreate(Landroid/os/Bundle;)V';
      final regex = RegExp(r'\.method\s+(\w+)\s+(\w+)\(([^)]+)\)(\w+)');
      final match = regex.firstMatch(smaliMethod);
      context.setCaptureGroups(match);

      final result = interpolate(
        r'.method ${GROUP1} ${GROUP2}_hooked(${GROUP3})${GROUP4}',
        context,
      );
      expect(result, '.method public onCreate_hooked(Landroid/os/Bundle;)V');
    });

    test('handles regex special characters in variable values', () {
      final context = VariableContext();
      context.setVariable('pattern', r'http.*://.*analytics.*');
      
      final result = interpolate(r'Pattern is: ${pattern}', context);
      expect(result, r'Pattern is: http.*://.*analytics.*');
    });
  });

  group('Regex Pattern Matching', () {
    test('matches simple pattern', () {
      final regex = RegExp(r'http://');
      expect(regex.hasMatch('http://example.com'), true);
      expect(regex.hasMatch('https://example.com'), false);
    });

    test('matches URL pattern with wildcards', () {
      // This is how the patch format's regex would work
      final regex = RegExp(r'http.*://.*analytics.*');
      expect(regex.hasMatch('http://google-analytics.com'), true);
      expect(regex.hasMatch('https://firebase.analytics.google.com'), true);
      expect(regex.hasMatch('https://example.com'), false);
    });

    test('matches smali invoke pattern', () {
      final content = '''
    invoke-virtual {p0}, Lcom/facebook/ads/Ad;->loadAd()V
    invoke-static {v0}, Lcom/google/analytics/Tracker;->send(Ljava/util/Map;)V
''';
      final regex = RegExp(r'invoke-\w+\s+\{[^}]+\},\s+L[^;]+;->(\w+)\([^)]*\)V');
      final matches = regex.allMatches(content);
      
      expect(matches.length, 2);
      final methods = matches.map((m) => m.group(1)).toList();
      expect(methods, ['loadAd', 'send']);
    });

    test('matches and captures package from manifest', () {
      const manifest = '''<?xml version="1.0"?>
<manifest package="com.example.myapp" platformBuildVersionCode="30">
    <application android:name=".App">
    </application>
</manifest>''';
      
      final regex = RegExp(r'package="([^"]+)"');
      final match = regex.firstMatch(manifest);
      
      expect(match, isNotNull);
      expect(match!.group(1), 'com.example.myapp');
    });

    test('matches launcher activity in manifest', () {
      const manifest = '''
<activity android:name=".MainActivity" android:exported="true">
    <intent-filter>
        <action android:name="android.intent.action.MAIN"/>
        <category android:name="android.intent.category.LAUNCHER"/>
    </intent-filter>
</activity>''';
      
      final regex = RegExp(r'<activity[^>]+android:name="([^"]+)"[^>]*>[\s\S]*?<category[^>]+android\.intent\.category\.LAUNCHER');
      final match = regex.firstMatch(manifest);
      
      expect(match, isNotNull);
      expect(match!.group(1), '.MainActivity');
    });

    test('replaces all occurrences with regex', () {
      final content = '''
const-string v0, "http://ads.google.com"
const-string v1, "http://analytics.facebook.com"
const-string v2, "https://api.example.com"
''';
      
      final regex = RegExp(r'https?://[^\s"]*(?:ads|analytics)[^\s"]*');
      final result = content.replaceAllMapped(regex, (m) => 'http://localhost');
      
      expect(result.contains('http://localhost'), true);
      expect(result.contains('api.example.com'), true); // Should NOT be replaced
      // The original URLs should be replaced with localhost
      expect(result.contains('ads.google.com'), false);
      expect(result.contains('analytics.facebook.com'), false);
    });

    test('captures multiline regex in smali', () {
      final smaliCode = '''
.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    
    return-void
.end method
''';
      
      final regex = RegExp(r'\.method\s+(\w+)\s+onCreate\([^)]+\)V([\s\S]*?)\.end method');
      final match = regex.firstMatch(smaliCode);
      
      expect(match, isNotNull);
      expect(match!.group(1), 'public');
      expect(match.group(2)!.contains('invoke-super'), true);
    });
  });

  group('Edge cases', () {
    test('handles empty capture groups', () {
      final context = VariableContext();
      final regex = RegExp(r'name="(.*?)"');
      final match = regex.firstMatch('name=""'); // Empty value
      context.setCaptureGroups(match);
      
      expect(context.getCaptureGroup('GROUP1'), '');
    });

    test('handles regex with non-ascii characters', () {
      final regex = RegExp(r'label="([^"]+)"');
      final content = 'android:label="我的应用"';
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      expect(match!.group(1), '我的应用');
    });

    test('handles regex with backslash escapes', () {
      final content = r'Lcom/example/R$id;';
      final regex = RegExp(r'L([^;]+)\$(\w+);');
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      expect(match!.group(1), 'com/example/R');
      expect(match.group(2), 'id');
    });

    test('handles multiline flag', () {
      final content = '''
line1
line2
line3
''';
      final regex = RegExp(r'^line\d$', multiLine: true);
      final matches = regex.allMatches(content);
      
      expect(matches.length, 3);
    });

    test('handles case insensitive flag', () {
      final content = 'PACKAGE="COM.EXAMPLE.APP"';
      final regex = RegExp(r'package="([^"]+)"', caseSensitive: false);
      final match = regex.firstMatch(content);
      
      expect(match, isNotNull);
      expect(match!.group(1), 'COM.EXAMPLE.APP');
    });
  });

  group('Real-world patch patterns', () {
    test('AppClone package extraction', () {
      final context = VariableContext();
      const manifest = 'package="com.spotify.music"';
      final regex = RegExp(r'package="([^"]+)"');
      final match = regex.firstMatch(manifest);
      context.setCaptureGroups(match);
      
      // Assignment: package=${GROUP1}
      final value = interpolate(r'${GROUP1}', context);
      context.setVariable('package', value);
      
      expect(context.getVariable('package'), 'com.spotify.music');
      
      // Now use in replacement
      final replacement = interpolate(r'L${package};', context);
      expect(replacement, 'Lcom.spotify.music;');
    });

    test('AntiAnalytics URL removal', () {
      final smaliCode = '''
const-string v0, "https://graph.facebook.com/analytics"
const-string v1, "http://google-analytics.com/collect"
const-string v2, "https://api.spotify.com/v1/me"
''';
      
      final regex = RegExp(r'https?://[^\s"]*(?:analytics|facebook\.com/analytics)[^\s"]*');
      final result = smaliCode.replaceAll(regex, 'http://');
      
      expect(result.contains('http://'), true);
      expect(result.contains('api.spotify.com'), true);
      expect(result.contains('facebook.com/analytics'), false);
    });

    test('AutoCloseApp onCreate injection', () {
      final method = '.method public onCreate(Landroid/os/Bundle;)V';
      final regex = RegExp(r'\.method\s+(\w+)\s+onCreate');
      final match = regex.firstMatch(method);
      
      final context = VariableContext();
      context.setCaptureGroups(match);
      
      final replacement = interpolate(
        r'.method ${GROUP1} onCreate\n    invoke-static {p0}, LAutoClose;->start(Landroid/content/Context;)V',
        context,
      );
      
      expect(replacement, contains('.method public onCreate'));
      expect(replacement, contains('invoke-static'));
    });

    test('PasswordProtect launcher detection', () {
      const manifest = '''
<activity android:name="com.app.LauncherActivity">
    <intent-filter>
        <action android:name="android.intent.action.MAIN"/>
        <category android:name="android.intent.category.LAUNCHER"/>
    </intent-filter>
</activity>
''';
      
      // Pattern: package="(.+?)".*LAUNCHER (with multiline)
      final regex = RegExp(r'android:name="([^"]+)"[^>]*>[\s\S]*?LAUNCHER');
      final match = regex.firstMatch(manifest);
      
      expect(match, isNotNull);
      expect(match!.group(1), 'com.app.LauncherActivity');
    });
  });
}
