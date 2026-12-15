Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6946.1797372291017934313
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=XgXiqJVx;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1056472f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372289; x=1797977089; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04A273Tk6kJL38bsmumn7l756sFgPxCZS3Rq88hsI4Y=;
        b=XgXiqJVxKnXswOe38L5cly7pXcsemetQemL9fif3HIE9yEQJsMxpDUMuBM9zXbQMvt
         JRDp6qB/mbcZOk8yoiW5bNXG9leG+rhvFwzdcQyW38/Vi63nX1S6J65GqrjqnzUBRTpI
         QB5wi/rUJqUrGRen4g3NoHYTFtpQl5Ln2JBbY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372289; x=1797977089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04A273Tk6kJL38bsmumn7l756sFgPxCZS3Rq88hsI4Y=;
        b=ZO9uun5JABYzvmD96U/laq3WfL3rBGJ0t/ON1s9cHsVokiPMnnroFodCHG+Axiag8z
         DxXMEegrviLruvsX37Wn5tfUsMYfLAPUVsRKRAvJ4ZtU5gS+uKcR7oX39Seth1ALwaDX
         urjJ0IXDjGLWC0oJx5mF8HagmQyMD4s5MDHcEZFuDY+TDUTaMrSAVtZnO9sL6Bpj6r/d
         x1T5lw07/wByGEkoPX2rrRuHX1dDHZWs+qxCxkuszLpkw3b1qXzPt5AKyz1sSVVP052t
         2LLdPI4z6WJWS8IVOdR8V5zN5+n6suLD9gTeaZTgJCfjdwjpO0vVCziAkb7NqTBDoElV
         uYTA==
X-Gm-Message-State: AB4q+uEfm8q8Z0OuTmkXLd0wSXQJP9VhMZxe+tZjtQWbum6O0ZJfRAx5
	dUi8a3JvZIiwvUUgqWxAYNv38ShULT1cy7/N75ohtwK/boBZCnHwddzc9hMXt5ssT092NjUHCZd
	U12D0
X-Gm-Gg: AZFdTZf8zplL950hznrC5BrLR5enkbXC8dgbg3MWfjPQbWE8aiAul5vxJa86tLXGEVU
	A74VdXQoVJp78BF/UzIr0uCgIBUyJMXbu9Rlc8RkwsyKeayfT31QDwN/ImYxT8yU9NMdJUQE9N0
	NFa9JuPF3CwolNK/pIuaK+QbhSpCW9/FrSoe48Qo2kQPVSz0qb80H1ZpDeJnRik9YcxodULEW3j
	OYD3FXs4MNTSgGV+3qvVxVVkmKpHxcpcFP/dMJARE4RzQZr/S861Ja6kmzb5vNkFv8KvW7BTpx2
	eBI80wMK1mbmdZIG2S02xhqkLeGI1rVzg9d1QroBpVBOLFC/Gheg4ce3v8BI2ZFV4oW0Y/HhxEK
	Cx6a9ui40pxvgxuI4kXAOJCLSvg/XIVqtXadWdL27i+97eCZONnlBNEOS1dPSk+w9cePveI1Viv
	JX1ryWfl4u48qK0EdW6IlQ/rRpQBKasWNm22TjguslFd75oA4sPFCZubTzFQZiVZSRlbc5s3dvd
	2eTI+NH8ORoyJQ5AQjvjdMQdQXwVGyQuKVndQCkHyy+FTMZ6aoY7+SB+RRjSqAMFXFDjBFIR+DK
	pBJA3HgeukVTmgdLtoMxdoO21ohr/B3V/RkIL/vaA7lrJJ5tIRjsCfMuhFF5WLDUkg3sih6VvCM
	clCbq/xul4UnWc/ihaG1K6N2uP3lFitclW5tYLOgp+COcLbjFOpIca2bTut3lpM6vRVvGX471pR
	k=
X-Received: by 2002:a05:6000:18a7:b0:4e9:542b:5f46 with SMTP id ffacd0b85a97d-4ea807b303amr351742f8f.52.1797372289610;
        Tue, 15 Dec 2026 14:04:49 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:49 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 09/21] python3-grpcio-tools: Upgrade 1.86.0 -> 1.86.1
Date: Wed, 16 Dec 2026 00:04:25 +0200
Message-ID: <20261215220437.827542-9-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134495
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.1:

Core

- [xds] Normalize HeaderMatcher names to ASCII lowercase; restrict
  DNS exact SAN matching to DNS SANs.
- [Security] Support Signature Algorithm Configuration.

C++

- Add ML-DSA to kDefaultSignatureAlgorithms.

Python

- [Python][AsyncIO] Clean up server callback references and string
  decoding.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...1-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch | 2 +-
 ...n3-grpcio-tools_1.86.0.bb => python3-grpcio-tools_1.86.1.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-tools_1.86.0.bb => python3-grpcio-tools_1.86.1.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch b/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
index 9a2868a17b..64ee125f2e 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio-tools/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
@@ -1,4 +1,4 @@
-From 4612086b090cb25bb6504dd6faad8c67b9803a93 Mon Sep 17 00:00:00 2001
+From f98c24ae54f57e4cd91c56cf0c5e95b9252922c1 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 24 Jun 2026 00:00:00 +0000
 Subject: [PATCH] abseil: raw_hash_set: include <immintrin.h> instead of
diff --git a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.1.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.1.bb
index 99bd69afbe..bda2e87f2b 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.1.bb
@@ -10,7 +10,7 @@ inherit pypi python_setuptools_build_meta cython
 DEPENDS += "python3-grpcio python3-wheel-native"
 
 SRC_URI += "file://0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch"
-SRC_URI[sha256sum] = "2f02a2256a659558f76dd04217a810669683d1565f4704d2694599a3a6a23464"
+SRC_URI[sha256sum] = "7f906d4faa0e2063a9e7fa08fc7d16c35b756a23474fd735fe14641d0332684f"
 
 RDEPENDS:${PN} = "python3-grpcio"
 
-- 
2.47.3

