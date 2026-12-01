Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21196.1796157119612792363
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:31:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=KC84yJm0;
 spf=pass (domain: konsulko.com, ip: 209.85.128.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso62076135e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157118; x=1796761918; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ogwXbdpolVLG0CQsHz0zi7NZjt6G1jL36A2YNBR7vg=;
        b=KC84yJm0JnZsiN7Xj8JF3mNOQ2N9BC7q1WSjifw0fOos9QlaVI21t7XGxgpElM0dt7
         ENhElQuCQBtECvgP9+I6bGA40/4lN6GwcELOrE8axyySVJjl3aTAXR/p9GDUVz59US4Z
         ofxqWDMozYofIPiU/K8dIy79q9jlROxbM8g+A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157118; x=1796761918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ogwXbdpolVLG0CQsHz0zi7NZjt6G1jL36A2YNBR7vg=;
        b=B4HSGsykEGVLOQnatOwYm3Gf4Om6TwFA5hIOBCPpUwkfydhUqN0Fk4szNS4Ew/X/zr
         BePjRrtf6kVzFd5GAJCDRzYm+oAaUpCwcR25JIoh8s+StGfzPoFAkizDfU+tfjSwK2Wg
         L14NhtmPx/mW+ugywijJoT+g1NJCCaMyj0HFNPTJsSHnrtgmrsappoSvHfYbmjFnu4Yl
         uojf4Nar+VpzRKukwyCX96IiHHVjx3tNrFAO08QOpxYnwu9UhQj7GLAPMBs+P3A9dqvH
         Kb+URFmTXzb2UQYv4GUf4PMSqe4LxgUyn8RbGuu1P7DLV+afInMHYvcgJs9qrkzd3xwI
         /7Kg==
X-Gm-Message-State: APuU4Z+0gOrts+xG2MBhoP4v44mBqU8Yx7i/P8prAVh1po7gUrRDRDrw
	ZVxHJSMaBuhqW+ReNZS/j7Y7qFuWVGl1M26imqfR9ftbcbJ2NA73iRNCcXrzs9Ko+p5YRfJqWJv
	95eLl
X-Gm-Gg: AZFdTZdsjK0zKZmfdUVRS4LsyTBM2IQFG6Qas8LIs0kKKb7D01yCladiakZdNO6Lnu8
	/2Z50E9wUUA5XWbXP+Gj/LV56P8Jv/omicFUXQBFpIhwdX/6CX3P1hYjIsPuXk9p5A1d7QMAbat
	BRTJStWlQzoVAraW3cGTnaKzKvVeWlHVJtMgOY9P2afqKKwFSjZwhT85Jqoq9D4ltHLsu/hwJzs
	tjNQpypStPAdFfuf+TkUYtgzBwS/TJ/EGK1TLquC2fyRvjzWpUjav4vWbgdZJ6isUS7SBzfTGpu
	3GayWLF3m0OQEEiHBjzMSRZu18rjPbwYIZ7bmM7AGinzEOWJ1wYcv/cj2xVKVz+MBz4rqBnrSJC
	CGTuHu2Qst09gBI/nSycvl566gS154eChtFhE7+WM7TbE9NV5b5JgRmrnopEVWoCP2J3XqfEUAi
	dQ7nGYYnoRkhsCMOT4cpWMygGE28kjsYDu9CB2xkfV+XSI/BzdctCn4AGBDjQECtq1bdbCPUqls
	6k3HxuMZKPsr6WcyPKuSE7UKXlDLcr+4V+ElxXwEaS3X+lgf1Jqidsj7tzoyCjx/F6yj5JOaciU
	sc+ZwY1I3zrFKWiYFnd1f74EK4Y7tYLZ2MN3I5Ru4ws6wrWhYEOqwyctID/twD4Ru9d/vRnJyid
	VM4fpdks1rYC2baU+Q4ynzreYejRs6baALwJ9maUL/shI4EndPJFXSA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr728425675e9.9.1796157117824;
        Tue, 01 Dec 2026 12:31:57 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:31:57 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 07/18] python3-grpcio-tools: Upgrade 1.85.4 -> 1.86.0
Date: Tue,  1 Dec 2026 22:31:34 +0200
Message-ID: <20261201203145.3954930-7-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133770
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.0 with the following Python changes:

- Fix GIL deadlocks: Release GIL during
  grpc_channel_destroy/grpc_shutdown in Channel close.
- Fix ARM64 Windows compiler patching wit- setuptools 84.
- Fix the ordering of status and details in
  _NON_OK_CALL_REPRESENTATION.
- Raise ValueError instead of crashing when credential factories
  receive None.
- Added Python API to retrieve library version of grpcio-status.
- grpcio-tools , grpcio-observability: drop setuptools from
  install_requires.
- AIO Part 6 - Type Hints fixes and add Pyright for all aio files.
- AIO Part 5 - Type Hints fixes and add Pyright for all aio files.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...1-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch | 2 +-
 ...n3-grpcio-tools_1.85.4.bb => python3-grpcio-tools_1.86.0.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-tools_1.85.4.bb => python3-grpcio-tools_1.86.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch b/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
index 9a2868a17b..5c126bd7e0 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
@@ -1,4 +1,4 @@
-From 4612086b090cb25bb6504dd6faad8c67b9803a93 Mon Sep 17 00:00:00 2001
+From c4b069715b81f8705015211be3bca5092bf61627 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 24 Jun 2026 00:00:00 +0000
 Subject: [PATCH] abseil: raw_hash_set: include <immintrin.h> instead of
diff --git a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
index 7d96e3a11c..99bd69afbe 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
@@ -10,7 +10,7 @@ inherit pypi python_setuptools_build_meta cython
 DEPENDS += "python3-grpcio python3-wheel-native"
 
 SRC_URI += "file://0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch"
-SRC_URI[sha256sum] = "85a46eb8b59c208138c36a936a7407b27d466130053ed35957b39f13a939f24b"
+SRC_URI[sha256sum] = "2f02a2256a659558f76dd04217a810669683d1565f4704d2694599a3a6a23464"
 
 RDEPENDS:${PN} = "python3-grpcio"
 
-- 
2.47.3

