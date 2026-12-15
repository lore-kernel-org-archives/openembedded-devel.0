Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6943.1797372288336851525
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=X428tFU6;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so995478f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372287; x=1797977087; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FkXuKDtK14WSXP0oHCOr31qr1mV9oBAcz1xlNe6se4=;
        b=X428tFU6CDRAqbxWVm26NvS2UkSDjV5huzK9WlM5RIdlfR6OzPQ4d3y+NgA3FOT+to
         aTmPROghOxCUJuZ3sDUb4r6/GKEQ3C0nP9yjpd1xa9AEmVW5QXLGUAUw11oMKL7H6OeU
         PQH5CXhMR03PnsgWBPy7OrWb+3XkHepZPiNDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372287; x=1797977087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FkXuKDtK14WSXP0oHCOr31qr1mV9oBAcz1xlNe6se4=;
        b=C9EKEP8x6xfXlh48drwF8mt6iG3h5ZcBxBkceneWlmof+CoAQ++40EWtYcqkY/8+dx
         5He4oyjrAOMpLo2+e+1U808Vu4DiOzlf3wxJqspj3bLJhthXPefc3l7WV2M69UeDeE1y
         sZKVZHmkUEtCGM84o2RrxybxYrzpMR3N/ecWkQvaIQQNW20xIVJU43zJ+4UCCwCIOzBM
         FG8J6NKBlpjfuRBSS9zevO4sgXHRwaQaAZnbIECnjCdDEzXCe6IdyMzvvwo+BWcAsYNs
         WV/5Hk7+JZJr1vOfamdidHMgXvN5lIwNyBhbUfBCzR4jc+MflAtw395wwYPZB74Yry9E
         Ij7w==
X-Gm-Message-State: AB4q+uFq0ms4rC9vn4OZmwiDwMNMH1wENGyj6hogqwS6tpsCjMRCOqYp
	RHW57i1WzXFBVjabEx90utHmTmPsraLUPWR76gFi4A2xlVXwOa1EVrLzTkJNXVWLTLrljVp/pDq
	4Y3St
X-Gm-Gg: AZFdTZeoOl/w/wu0iZK046WxPb2nWWtq0SXV5q0WQpD9ZdZNaayf3JdIA4LRdFnzRlw
	GcD4zF+6Q8VVAj9uarfd11E4pvMHY6NWe+Ogk53FLQdtYc9IYaHx061DrJN/rRxREKCNlsfs/72
	GoUfUdlVoay3nH8NiJEOR35stNNA8CErx2AE+917YiSpS54SQR03MyVBe8nGVgbD4BlOOnvls3g
	dNRF73UxQydssSVTuIw+HcXN1pcTpwg1brWVUXCQqibvsQf3uAXtyLUc+MZKrbH2OkFaiFaLYso
	H+hsOR9D1uXCXl/MCCQ2fAZVMawFWI8MnBToqKTVce75k2cHcLLUnp7LdjFmqHcrb1KXtUZcWcE
	O87Yy5QEtydP9Ylj7Nvup2or/lDTUWWfXYoI2BxDtT0q/uQHLdNCLoPBqmQOkjHHC5/8fXkbQBm
	5c/XVp08CVrfdslTrFgNQ6meNhv0XTDZmJHA8HtfZXJnFri9dtFowYmm6IxdTBwOKJn3ZYmyJRX
	fkKdk1IVHdhCCIegsmPkRyq2DOhLXY58obQiuNMmi03ZIzk9h+CTjLEGYbbJ2YYLlPrPvBwt1Q3
	jXcyR3LfCaymkUZxFG9MAkZteBKC9tEboKlWL61kcKxPXy6uP3kWWoM1Rp0nU0bHdGyncDd7Osg
	lHoW88C63aobM+P/62wdyI0CjdyQYqMONYGSXMWb6xDIGyDR4I4FBmc7v5U0Las+s76NggUcb0X
	KD
X-Received: by 2002:a05:6000:4519:10b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ea7f2948ebmr274431f8f.42.1797372286790;
        Tue, 15 Dec 2026 14:04:46 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:46 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 06/21] python3-grpcio: Upgrade 1.86.0 -> 1.86.1
Date: Wed, 16 Dec 2026 00:04:22 +0200
Message-ID: <20261215220437.827542-6-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134492
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.1:

This is release 1.86.1 (gannet) of gRPC Core.

For gRPC documentation, see grpc.io. For previous releases, see
Releases.

This release contains refinements, improvements, and bug fixes, with
highlights listed below.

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
 ...-use-auto-for-X509_get_subject_name-to-handle.patch | 10 +++++-----
 ...raw_hash_set-include-immintrin.h-instead-of-b.patch |  2 +-
 ...001-python-enable-unbundled-cross-compilation.patch |  6 +++---
 .../python/python3-grpcio/abseil-ppc-fixes.patch       |  2 +-
 ...thon3-grpcio_1.86.0.bb => python3-grpcio_1.86.1.bb} |  2 +-
 5 files changed, 11 insertions(+), 11 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio_1.86.0.bb => python3-grpcio_1.86.1.bb} (96%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch b/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
index ad1205f1f2..1df5a18ad9 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
@@ -1,8 +1,8 @@
-From 8611a0d70a17d4f1e501fcbdd9bd168bc7eda766 Mon Sep 17 00:00:00 2001
+From 9a3a527427b8a07754b4a65e39ca4bebeb419902 Mon Sep 17 00:00:00 2001
 From: Aadi Kapur <aadik@google.com>
 Date: Thu, 10 Dec 2026 03:15:50 -0800
-Subject: [PATCH] [OpenSSL] use auto* for X509_get_subject_name to handle const
- return type (#44201)
+Subject: [PATCH] use auto* for X509_get_subject_name to handle const return
+ type (#44201)
 
 Problem: In OpenSSL 4.0, X509_get_subject_name() returns const X509_NAME*, while older versions returned non-const X509_NAME. This causes a compilation failure when it is assigned to non-const X509_NAME*.
 
@@ -24,10 +24,10 @@ Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/src/core/tsi/ssl_transport_security_utils.cc b/src/core/tsi/ssl_transport_security_utils.cc
-index 2303d08278..64e7a55356 100644
+index ecdf915..0f143ab 100644
 --- a/src/core/tsi/ssl_transport_security_utils.cc
 +++ b/src/core/tsi/ssl_transport_security_utils.cc
-@@ -486,7 +486,7 @@ absl::StatusOr<std::string> X509SubjectRfc2253(X509* cert) {
+@@ -509,7 +509,7 @@ absl::StatusOr<std::string> X509SubjectRfc2253(X509* cert) {
    if (cert == nullptr) {
      return absl::InvalidArgumentError("cert is null");
    }
diff --git a/meta-python/recipes-devtools/python/python3-grpcio/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch b/meta-python/recipes-devtools/python/python3-grpcio/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
index c554a297f6..3c99235da6 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio/0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch
@@ -1,4 +1,4 @@
-From 4b5c47f16a89c16cac1b6f5ee6259ea4ca428409 Mon Sep 17 00:00:00 2001
+From c99561142f8459a324063569dee9c82cfa614a32 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 24 Jun 2026 00:00:00 +0000
 Subject: [PATCH] abseil: raw_hash_set: include <immintrin.h> instead of
diff --git a/meta-python/recipes-devtools/python/python3-grpcio/0001-python-enable-unbundled-cross-compilation.patch b/meta-python/recipes-devtools/python/python3-grpcio/0001-python-enable-unbundled-cross-compilation.patch
index 048b6f2c05..b044837891 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio/0001-python-enable-unbundled-cross-compilation.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio/0001-python-enable-unbundled-cross-compilation.patch
@@ -1,4 +1,4 @@
-From cec28bc7abdd9fcb123f4403b9ffa2071c9b2516 Mon Sep 17 00:00:00 2001
+From 40b6f8b4e5c4b13caa5dca218838e7f7a794319d Mon Sep 17 00:00:00 2001
 From: Peter Marko <peter.marko@siemens.com>
 Date: Wed, 5 Feb 2025 21:06:50 +0100
 Subject: [PATCH] python: enable unbundled cross compilation
@@ -13,10 +13,10 @@ Signed-off-by: Peter Marko <peter.marko@siemens.com>
  1 file changed, 5 insertions(+), 5 deletions(-)
 
 diff --git a/setup.py b/setup.py
-index 0a811c9..21577ef 100644
+index d5f3134..13a3b63 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -345,25 +345,25 @@ if BUILD_WITH_SYSTEM_OPENSSL:
+@@ -375,25 +375,25 @@ if BUILD_WITH_SYSTEM_OPENSSL:
      CORE_C_FILES = filter(
          lambda x: "third_party/boringssl" not in x, CORE_C_FILES
      )
diff --git a/meta-python/recipes-devtools/python/python3-grpcio/abseil-ppc-fixes.patch b/meta-python/recipes-devtools/python/python3-grpcio/abseil-ppc-fixes.patch
index 8afaf9b4b3..759e024cb1 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio/abseil-ppc-fixes.patch
+++ b/meta-python/recipes-devtools/python/python3-grpcio/abseil-ppc-fixes.patch
@@ -1,4 +1,4 @@
-From 1aa6db269ca0293cb0ad0ecdcea0085a4487ed6a Mon Sep 17 00:00:00 2001
+From 0a888a595909590979f52d5f19e2166902b48aba Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 13 Mar 2021 10:26:25 -0800
 Subject: [PATCH] An all-in-one patch that fixes several issues:
diff --git a/meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb b/meta-python/recipes-devtools/python/python3-grpcio_1.86.1.bb
similarity index 96%
rename from meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb
rename to meta-python/recipes-devtools/python/python3-grpcio_1.86.1.bb
index b82767005a..0919038b69 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio_1.86.1.bb
@@ -15,7 +15,7 @@ SRC_URI += "file://0001-python-enable-unbundled-cross-compilation.patch \
            file://0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch \
            file://0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch \
            "
-SRC_URI[sha256sum] = "2abff0d9fc4ddf18b9cc5ad9c6464065eadd8166dbf752ca8321f69932173975"
+SRC_URI[sha256sum] = "46458eb6eb1e12552f14fd6ef2d69cab1829828072553d41feb0ba4ec0128ce8"
 
 RDEPENDS:${PN} = "python3-protobuf python3-typing-extensions"
 
-- 
2.47.3

