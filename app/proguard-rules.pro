# R8 rules for Melo's release build. Conservative on purpose: shrinking (removing unused code) is
# where the size saving is, so names are kept and only dead code goes.
-dontobfuscate
-keepattributes Signature,InnerClasses,EnclosingMethod,RuntimeVisibleAnnotations,AnnotationDefault,*Annotation*

# Stack traces keep file and line numbers.
-keepattributes SourceFile,LineNumberTable

# Stream extraction: NewPipe (a plain jar, so it brings no rules of its own), Rhino and nanojson.
-keep class org.schabi.newpipe.extractor.** { *; }
-keep class org.mozilla.javascript.** { *; }
-keep class org.mozilla.classfile.** { *; }
-keep class com.grack.nanojson.** { *; }
-dontwarn java.beans.**
-dontwarn javax.script.**
-dontwarn jdk.dynalink.**
-dontwarn org.mozilla.javascript.tools.**
-dontwarn org.mozilla.javascript.xml.impl.xmlbeans.**
-dontwarn javax.annotation.**
-dontwarn org.jspecify.annotations.**
-dontwarn com.google.errorprone.annotations.**

# QuickJS and ONNX Runtime call back into Java from native code by name.
-keep class com.dokar.quickjs.** { *; }
-keep class ai.onnxruntime.** { *; }

# InnerTubeX: serialisable models read by name.
-keep class com.metrolist.innertube.** { *; }
-keep class com.metrolist.innertubex.** { *; }

# Protobuf lite messages are read by field name.
-keep class * extends com.google.protobuf.GeneratedMessageLite { *; }

# Melo's own code is small next to its libraries and reaches native code and JSON by name.
-keepclasseswithmembernames,includedescriptorclasses class in.melo.** { native <methods>; }
-keep class in.melo.** { @kotlinx.serialization.Serializable *; }
-keepclassmembers class in.melo.** { *** Companion; }
