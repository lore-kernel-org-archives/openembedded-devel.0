Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26163.1797734403535373052
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 18:40:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ra9yUKhN;
 spf=pass (domain: gmail.com, ip: 209.85.128.175, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e04eda5aso23583847b3.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 18:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734403; x=1798339203; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8JHIfrEFqNdhPtb8q/vmMnN0MBXyrVeu1JojbSCnlA=;
        b=Ra9yUKhNzlTVws92eZJ+RSZa+Umwyrkt6hSCNXd3dp8bkUKiOS78G+UZJ3VNabi4ek
         ljuq4czs+N0iQG4J/pXuCWfv5RvHelFoWbsI6cMFIkSPgCdZqA/s5dzGtj0ud/39UMpL
         ECcFzdDsJ0PiSQ5JQl3Rv75QVIaQYVz3K6CYiHaT32/4wRshPKFmdke1IHQ7DTtBB1Ph
         99YbkQyckSdLNuAjcBeSupIJyYowmOZmPN0rEhD+wGOpUr+h3foux/UEV9fbw2e9ZkSc
         LO2iI5JOwvBwmQ7LEe2vTpbV90PHhUdvJ9di1Tnu6N9JHpgOLb3PmPZSElBM/LbEzBKY
         V3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734403; x=1798339203;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8JHIfrEFqNdhPtb8q/vmMnN0MBXyrVeu1JojbSCnlA=;
        b=MRAGdnLOaMcSi5zrslFgyxrhfo+/5QN4R6RLIWzl+oEJeaFJQopoiX/Hato98r/NHq
         AInKdfuIdVqWapdjJPPes974bOa/JhpJb/4cpl2x/w7IcGlGLKyBPdb2z+a0IiAo/LCR
         QyKnXTUSdnbmC1gCjO6En4kjM73iHQR3tmBSl9WfM1Bfk0R0nBq89vmLRDFxMrKTk6Uz
         06MHmpGrrdjobw8vGvb0Va3UMOXK8D3f9MZhIHAoqOvGDYx2YcfKFeFK5lQOWOfbA052
         o6/efHdTAENWUtFXggNJlArUX0hoXg+eAu970Y+c7laKEtbUM6ve97o42B5pTn+nig1R
         3Rww==
X-Gm-Message-State: AB4q+uETZo/V+6OYUikzMANlLq9yZBfbFmf00VwSv1qgBmcjnAXfO8dO
	0U1zGIAcqChaSq++Nl9FJ8L5+Xe9pVqrO04WLDQqCZzCu0BpZETMm30YR3tMU1yD
X-Gm-Gg: AZFdTZfLT39+Ts/95PzkaBAwVTxjQtckVfTLSIaQPAW1EtM2Yjl3InIaMK5x2KY6vV1
	wJQ5WIn++5AQ7PjvJzLC3FRM+t/Sfqwz0qL7Kko0Q6osujknhCEkQXj/JkqGYmU37Q15svrB049
	kZlxUwabYMnYruSWgpPazUqIzBfzBIdVVvSQyf2VhKS1YRJ9AEElYzkE7QRtPA54BGOgAISv/Qp
	3mO3v51PgHsEHT5jBKIXqPM+TTLNJ070XYbqbLc1IbZ+5E+1nIDpwHzl/8Pt9x8KXwJhGmKxH70
	WkbfM+FcmFfKy7HLFEn07Hb8ALEqUNyKWCzbzHyYkayr7LsUF0B8mOxAjt14qsxOrHmS+8R2JwM
	TzGgCrmViof0XnBIhokx+t/WaA21vKm0AvNYNnCijNtgmBe0xVfgUmdEKRX/xFeG59hSXFA6A0Y
	1zS2KZd++yyi4inV4B2FhT9Qnq3Cm3ThO6op+AkBdVreZrKrUsg9u6T/ClfsFyIHNt1SkCADvw/
	LNOiss+2paH8ICHOo7H8/fNnsZJ8CZ4f44okWxPWJiCTIbdMsGA6tT89efrEKP9EvysR6umEV1i
	Z1e+SnkyWro50/o1cXX86wL4BaQ93fBRHKYC7Va8tkAudN+IpS8b3V6ZrSYgjLXDqlEUenCe46y
	2e3X8gKfRs3zVMZDVnar3pY97a1/1MEoNDIJlRXwxatG/eA92JVUqeKdjDNxN5/06KQKzAA0=
X-Received: by 2002:a05:690c:68c:b0:8b1:7054:a5b6 with SMTP id 00721157ae682-8b8e33a0e66mr15317767b3.27.1797734402393;
        Sat, 19 Dec 2026 18:40:02 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f67a8c76sm3719597b3.41.2026.12.19.18.39.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:40:01 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][PATCH] nodejs: upgrade 26.15.0 -> 26.15.1
Date: Sat, 19 Dec 2026 21:38:57 -0500
Message-ID: <20261220023925.2016639-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 20 Dec 2026 02:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134729
Content-Type: text/plain; charset="utf-8"

Patches updated with devtool.

License-Update: Update Unicode copyright date and Zlib version.
  https://github.com/nodejs/node/commit/6f59f9efbe

Changelog: https://github.com/nodejs/node/releases/tag/v26.15.1

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../0001-Do-not-use-glob-in-deps.patch        | 23 +++++++++++--------
 .../0002-v8-don-t-override-ARM-CFLAGS.patch   | 10 ++++----
 .../nodejs/nodejs-26/0003-system-c-ares.patch |  4 ++--
 ...-liftoff-Correct-function-signatures.patch | 10 ++++----
 ...ps-disable-io_uring-support-in-libuv.patch |  4 ++--
 .../nodejs-26/0007-positional-args.patch      |  4 ++--
 .../nodejs/nodejs-26/0008-custom-env.patch    |  4 ++--
 .../0009-Using-native-binaries.patch          | 22 +++++++++---------
 ...carded-constexpr-branches-for-gcc-12.patch |  2 +-
 .../{nodejs_26.15.0.bb => nodejs_26.15.1.bb}  |  4 ++--
 10 files changed, 45 insertions(+), 42 deletions(-)
 rename meta-oe/recipes-devtools/nodejs/{nodejs_26.15.0.bb => nodejs_26.15.1.bb} (98%)

diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0001-Do-not-use-glob-in-deps.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0001-Do-not-use-glob-in-deps.patch
index de65a01829..1fd10fef77 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0001-Do-not-use-glob-in-deps.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0001-Do-not-use-glob-in-deps.patch
@@ -1,13 +1,13 @@
+From 1998a4800da74390c24c4da9e8b663b93976fbba Mon Sep 17 00:00:00 2001
+From: Zuzana Svetlikova <zsvetlik@redhat.com>
+Date: Thu, 27 Apr 2017 14:25:42 +0200
+Subject: [PATCH] Disable running gyp on shared deps
+
 // Revert the patch found here https://github.com/nodejs/node/commit/fe1dd26398e1887b96b2dc51ab59371ad4d6bc20?diff=unified&w=0
 // so that the dependencies are still explicitly enumerated.  That way we
 // can pick and choose which pieces to build and which to use existing system
 // packages for.
 
-From 689e098cbde130ecde523ae39df3567456271fda Mon Sep 17 00:00:00 2001
-From: Zuzana Svetlikova <zsvetlik@redhat.com>
-Date: Thu, 27 Apr 2017 14:25:42 +0200
-Subject: [PATCH] Disable running gyp on shared deps
-
 Probably imported from:
 https://src.fedoraproject.org/rpms/nodejs/c/41af04f2a3c050fb44628e91ac65fd225b927acb?branch=22609d8c1bfeaa21fe0057645af20b3a2ccc7f53
 which is probably based on dont-run-gyp-files-for-bundled-deps.patch added in:
@@ -33,15 +33,18 @@ python prune_sources() {
 do_unpack[postfuncs] += "prune_sources"
 
 Upstream-Status: Inappropriate [embedded specific]
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/Makefile b/Makefile
-index 15de440..c6f95ca 100644
+index 8183655b..54e6f60a 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -181,7 +181,7 @@ with-code-cache test-code-cache:
- 	$(warning '$@' target is a noop)
- 
- out/Makefile: config.gypi common.gypi node.gyp \
+@@ -196,7 +196,7 @@ out/Makefile: config.gypi
+ # node_version.h is listed because the N-API version is taken from there
+ # and included in config.gypi
+ config.gypi: configure configure.py src/node_version.h common.gypi node.gyp \
 -	deps/*/*.gyp \
 +	deps/llhttp/llhttp.gyp deps/ada/ada.gyp deps/nbytes/nbytes.gyp \
  	tools/v8_gypfiles/toolchain.gypi \
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0002-v8-don-t-override-ARM-CFLAGS.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0002-v8-don-t-override-ARM-CFLAGS.patch
index 107103e452..96f018cdcf 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0002-v8-don-t-override-ARM-CFLAGS.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0002-v8-don-t-override-ARM-CFLAGS.patch
@@ -1,4 +1,4 @@
-From afc085af7b6b935a5e14fc3f40db47df02ca3af2 Mon Sep 17 00:00:00 2001
+From 3d262e6169e0f6e305af5d8a1ba38585e7d9636f Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Andr=C3=A9=20Draszik?= <git@andred.net>
 Date: Sat, 9 Nov 2019 14:45:30 +0000
 Subject: [PATCH] v8: don't override ARM CFLAGS
@@ -24,14 +24,14 @@ problems have been noted during compilation or runtime.
 Upstream-Status: Inappropriate [oe-specific]
 Signed-off-by: André Draszik <git@andred.net>
 ---
- tools/v8_gypfiles/toolchain.gypi | 52 ++--------------------------------------
+ tools/v8_gypfiles/toolchain.gypi | 52 ++------------------------------
  1 file changed, 2 insertions(+), 50 deletions(-)
 
 diff --git a/tools/v8_gypfiles/toolchain.gypi b/tools/v8_gypfiles/toolchain.gypi
-index 3676848..ac6fee0 100644
+index 54e8bfcd..b34ce485 100644
 --- a/tools/v8_gypfiles/toolchain.gypi
 +++ b/tools/v8_gypfiles/toolchain.gypi
-@@ -192,31 +192,7 @@
+@@ -199,31 +199,7 @@
          'target_conditions': [
            ['_toolset=="host"', {
              'conditions': [
@@ -64,7 +64,7 @@ index 3676848..ac6fee0 100644
                  # Host not built with an Arm CXX compiler (simulator build).
                  'conditions': [
                    [ 'arm_float_abi=="hard"', {
-@@ -235,31 +211,7 @@
+@@ -242,31 +218,7 @@
            }],  # _toolset=="host"
            ['_toolset=="target"', {
              'conditions': [
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0003-system-c-ares.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0003-system-c-ares.patch
index c8348a3985..5bbb714c4c 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0003-system-c-ares.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0003-system-c-ares.patch
@@ -1,4 +1,4 @@
-From ce931ad5f5aba60e8e77f39e0af43bce7d25d287 Mon Sep 17 00:00:00 2001
+From 68c8ba96ff11078058d1787d44331c39aa679c1d Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 4 Mar 2024 11:05:25 -0500
 Subject: [PATCH] keep nodejs compatible with c-ares 1.17.1
@@ -10,7 +10,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 9 insertions(+), 1 deletion(-)
 
 diff --git a/src/cares_wrap.h b/src/cares_wrap.h
-index fd66a67..e3720e5 100644
+index fd66a671..e3720e5a 100644
 --- a/src/cares_wrap.h
 +++ b/src/cares_wrap.h
 @@ -24,7 +24,15 @@
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0004-liftoff-Correct-function-signatures.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0004-liftoff-Correct-function-signatures.patch
index 31547fae7b..5f916a9043 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0004-liftoff-Correct-function-signatures.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0004-liftoff-Correct-function-signatures.patch
@@ -1,4 +1,4 @@
-From 33393507ba8209f0d6b85b391c525b4c70807275 Mon Sep 17 00:00:00 2001
+From d0a743e45e46f4c9c19c7cf0d7c6229a64dca5e7 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 3 Jul 2023 12:33:16 +0000
 Subject: [PATCH] Correct function signatures
@@ -12,12 +12,12 @@ Upstream-Status: Submitted [https://chromium-review.googlesource.com/c/v8/v8/+/3
 
 Signed-off-by: Archana Polampalli <archana.polampalli@windriver.com>
 ---
- deps/v8/src/wasm/baseline/liftoff-assembler.h                   | 6 +++---
- deps/v8/src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h | 2 +-
+ deps/v8/src/wasm/baseline/liftoff-assembler.h               | 6 +++---
+ .../src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h | 2 +-
  2 files changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/deps/v8/src/wasm/baseline/liftoff-assembler.h b/deps/v8/src/wasm/baseline/liftoff-assembler.h
-index 160ec7a..ea759a2 100644
+index 160ec7a0..ea759a23 100644
 --- a/deps/v8/src/wasm/baseline/liftoff-assembler.h
 +++ b/deps/v8/src/wasm/baseline/liftoff-assembler.h
 @@ -622,7 +622,7 @@ class LiftoffAssembler : public MacroAssembler {
@@ -41,7 +41,7 @@ index 160ec7a..ea759a2 100644
    inline void Spill(int offset, LiftoffRegister, ValueKind);
    inline void Spill(int offset, WasmValue);
 diff --git a/deps/v8/src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h b/deps/v8/src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h
-index a05d03b..b55d808 100644
+index a05d03b9..b55d808b 100644
 --- a/deps/v8/src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h
 +++ b/deps/v8/src/wasm/baseline/mips64/liftoff-assembler-mips64-inl.h
 @@ -684,7 +684,7 @@ void LiftoffAssembler::Store(Register dst_addr, Register offset_reg,
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0006-deps-disable-io_uring-support-in-libuv.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0006-deps-disable-io_uring-support-in-libuv.patch
index 743cf8e62d..37e532f8af 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0006-deps-disable-io_uring-support-in-libuv.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0006-deps-disable-io_uring-support-in-libuv.patch
@@ -1,4 +1,4 @@
-From 79af9bd6ac1040f1fe3c6cab26b2d040ad907870 Mon Sep 17 00:00:00 2001
+From 0c545533bbd42925cad67990191881b0c0a8905b Mon Sep 17 00:00:00 2001
 From: Changqing Li <changqing.li@windriver.com>
 Date: Fri, 1 Mar 2024 15:46:11 +0800
 Subject: [PATCH] deps: disable io_uring support in libuv
@@ -22,7 +22,7 @@ which uses libuv 1.51.0
  1 file changed, 1 insertion(+), 30 deletions(-)
 
 diff --git a/deps/uv/src/unix/linux.c b/deps/uv/src/unix/linux.c
-index 1109648..ca84eb5 100644
+index 11096488..ca84eb51 100644
 --- a/deps/uv/src/unix/linux.c
 +++ b/deps/uv/src/unix/linux.c
 @@ -462,36 +462,7 @@ static int uv__use_io_uring(uint32_t flags) {
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0007-positional-args.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0007-positional-args.patch
index d34cbe4814..04c1c6e0e6 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0007-positional-args.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0007-positional-args.patch
@@ -1,4 +1,4 @@
-From 07ee84863fa4a9e4d5f155632478587b0acbf71a Mon Sep 17 00:00:00 2001
+From d6c71ee4805c42c224c809892f782e061a5c696e Mon Sep 17 00:00:00 2001
 From: Jason Schonberg <schonm@gmail.com>
 Date: Tue, 30 Apr 2024 21:48:33 -0400
 Subject: [PATCH] Update to nodejs 22.0.0
@@ -9,7 +9,7 @@ Upstream-Status: Inappropriate [embedded specific]
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/test/fixtures/run-script/node_modules/.bin/positional-args b/test/fixtures/run-script/node_modules/.bin/positional-args
-index 18c7bfa..1739ce6 100755
+index 18c7bfa0..1739ce69 100755
 --- a/test/fixtures/run-script/node_modules/.bin/positional-args
 +++ b/test/fixtures/run-script/node_modules/.bin/positional-args
 @@ -1,3 +1,3 @@
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0008-custom-env.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0008-custom-env.patch
index 34f6b80348..8165a974ad 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0008-custom-env.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0008-custom-env.patch
@@ -1,4 +1,4 @@
-From 9c1a31afdcf368f794b9f5378cb3fe759570f905 Mon Sep 17 00:00:00 2001
+From dc19356477a7c58972528e9a646671edc78c47a4 Mon Sep 17 00:00:00 2001
 From: Jason Schonberg <schonm@gmail.com>
 Date: Tue, 30 Apr 2024 21:48:33 -0400
 Subject: [PATCH] Update to nodejs 22.0.0
@@ -9,7 +9,7 @@ Upstream-Status: Inappropriate [embedded specific]
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/test/fixtures/run-script/node_modules/.bin/custom-env b/test/fixtures/run-script/node_modules/.bin/custom-env
-index e6f291c..1430f2e 100755
+index e6f291c6..1430f2e9 100755
 --- a/test/fixtures/run-script/node_modules/.bin/custom-env
 +++ b/test/fixtures/run-script/node_modules/.bin/custom-env
 @@ -1,2 +1,2 @@
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0009-Using-native-binaries.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0009-Using-native-binaries.patch
index baf7114bf4..db2776e111 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0009-Using-native-binaries.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0009-Using-native-binaries.patch
@@ -1,4 +1,4 @@
-From 6c3ac20477a4bac643088f24df3c042e627fafa9 Mon Sep 17 00:00:00 2001
+From bc99ffaae993072f3774a36b1665a23bad1ab1e0 Mon Sep 17 00:00:00 2001
 From: Guillaume Burel <guillaume.burel@stormshield.eu>
 Date: Fri, 3 Jan 2020 11:25:54 +0100
 Subject: [PATCH] Using native binaries
@@ -22,10 +22,10 @@ Signed-off-by: Archana Polampalli <archana.polampalli@windriver.com>
  2 files changed, 8 insertions(+)
 
 diff --git a/node.gyp b/node.gyp
-index 5334b8a..d2b3ce6 100644
+index 77fd3a15..205edd7d 100644
 --- a/node.gyp
 +++ b/node.gyp
-@@ -1062,6 +1062,7 @@
+@@ -1074,6 +1074,7 @@
            'action_name': 'node_js2c',
            'process_outputs_as_sources': 1,
            'inputs': [
@@ -33,7 +33,7 @@ index 5334b8a..d2b3ce6 100644
              '<(node_js2c_exec)',
              '<@(library_files)',
              '<@(deps_files)',
-@@ -1082,6 +1083,7 @@
+@@ -1094,6 +1095,7 @@
            ],
            'action': [
              '<@(emulator)',
@@ -41,7 +41,7 @@ index 5334b8a..d2b3ce6 100644
              '<(node_js2c_exec)',
              '<@(_outputs)',
              'lib',
-@@ -1141,6 +1143,7 @@
+@@ -1153,6 +1155,7 @@
                    'action_name': 'node_mksnapshot',
                    'process_outputs_as_sources': 1,
                    'inputs': [
@@ -50,10 +50,10 @@ index 5334b8a..d2b3ce6 100644
                      '<(node_snapshot_main)',
                    ],
 diff --git a/tools/v8_gypfiles/v8.gyp b/tools/v8_gypfiles/v8.gyp
-index fd8394b..85dfc80 100644
+index 824e0b31..e0db3426 100644
 --- a/tools/v8_gypfiles/v8.gyp
 +++ b/tools/v8_gypfiles/v8.gyp
-@@ -121,6 +121,7 @@
+@@ -125,6 +125,7 @@
          {
            'action_name': 'run_torque_action',
            'inputs': [  # Order matters.
@@ -61,7 +61,7 @@ index fd8394b..85dfc80 100644
              '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
              '<@(torque_files)',
            ],
-@@ -153,6 +154,7 @@
+@@ -157,6 +158,7 @@
            ],
            'action': [
              '<@(emulator)',
@@ -69,7 +69,7 @@ index fd8394b..85dfc80 100644
              '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)torque<(EXECUTABLE_SUFFIX)',
              '-o', '<(SHARED_INTERMEDIATE_DIR)/torque-generated',
              '-v8-root', '<(V8_ROOT)',
-@@ -265,6 +267,7 @@
+@@ -269,6 +271,7 @@
          {
            'action_name': 'generate_bytecode_builtins_list_action',
            'inputs': [
@@ -77,7 +77,7 @@ index fd8394b..85dfc80 100644
              '<(PRODUCT_DIR)/<(EXECUTABLE_PREFIX)bytecode_builtins_list_generator<(EXECUTABLE_SUFFIX)',
            ],
            'outputs': [
-@@ -430,6 +433,7 @@
+@@ -434,6 +437,7 @@
              ],
            },
            'inputs': [
@@ -85,7 +85,7 @@ index fd8394b..85dfc80 100644
              '<(mksnapshot_exec)',
            ],
            'outputs': [
-@@ -2084,6 +2088,7 @@
+@@ -2088,6 +2092,7 @@
          {
            'action_name': 'run_gen-regexp-special-case_action',
            'inputs': [
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-26/0012-v8-Fix-static_assert-in-discarded-constexpr-branches-for-gcc-12.patch b/meta-oe/recipes-devtools/nodejs/nodejs-26/0012-v8-Fix-static_assert-in-discarded-constexpr-branches-for-gcc-12.patch
index f6fa856d3a..f1a40e8e14 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs-26/0012-v8-Fix-static_assert-in-discarded-constexpr-branches-for-gcc-12.patch
+++ b/meta-oe/recipes-devtools/nodejs/nodejs-26/0012-v8-Fix-static_assert-in-discarded-constexpr-branches-for-gcc-12.patch
@@ -1,4 +1,4 @@
-From f5ce52fd44c5f3f9bc6d9134fc1c14e4eabec2a4 Mon Sep 17 00:00:00 2001
+From 53876618cad7d228831465462fef7822b1ed9e37 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Thu, 26 Nov 2026 17:16:05 -0800
 Subject: [PATCH] v8: Fix static_assert in discarded constexpr branches for gcc
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb b/meta-oe/recipes-devtools/nodejs/nodejs_26.15.1.bb
similarity index 98%
rename from meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb
rename to meta-oe/recipes-devtools/nodejs/nodejs_26.15.1.bb
index b070557722..121f6d6d0c 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb
+++ b/meta-oe/recipes-devtools/nodejs/nodejs_26.15.1.bb
@@ -1,7 +1,7 @@
 DESCRIPTION = "nodeJS Evented I/O for V8 JavaScript"
 HOMEPAGE = "http://nodejs.org"
 LICENSE = "Apache-2.0 AND Artistic-2.0 AND BSD-2-Clause AND BSD-3-Clause AND BlueOak-1.0.0 AND ISC AND MIT"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=89253653f0ff2153f09502963f07bb42"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=20f8098e489e0b480d7d371fe7e326fc"
 FILESEXTRAPATHS:prepend := "${THISDIR}/nodejs-26:"
 
 CVE_PRODUCT = "nodejs node.js"
@@ -35,7 +35,7 @@ SRC_URI = "https://nodejs.org/dist/v${PV}/node-v${PV}.tar.xz \
 SRC_URI:append:class-target = " \
            file://0009-Using-native-binaries.patch \
            "
-SRC_URI[sha256sum] = "b41e7fba2d7ecb25d3a6155bb6a4308023ac1df783e05ae078d3e24340235f4b"
+SRC_URI[sha256sum] = "d8c56403ffefb6540335541eb03261a3bb107ada6f4f5798b39890f35556e1f7"
 
 # Even-numbered majors are the LTS lines
 UPSTREAM_CHECK_URI = "https://nodejs.org/dist/"
-- 
2.43.0

