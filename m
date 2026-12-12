Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29865.1797057933208615495
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Yyk99Qui;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1111385a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057932; x=1797662732; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKuO8urB/9vaui+TZbHnFyFxf9Vt7GMuP9iJ+R/bRSM=;
        b=Yyk99QuiPWSg4B43cQ2xcb9C1mOf3wm1GkVw/ItTwL8EKZoHahrB43to8I7JDSgvVX
         jt0c/p8DvtnwQaaOXyqYDmNTtO31VqcLTZUq+6SOIbk4MxGrT+Z3isvwuCHmMXgIJeM2
         zxtz29hGFe2TIplAt/gs4RsAcVP9ZzmF8ChdIfduohWOpg/8NtuTyIVwA+gkIegXHot+
         fCF5vj3FrnwmB1nf6M0tN3Fn/19ZG3Ri+wghL0kCl/LYoVCByqKDKbk+K1tMSCJ21F/u
         V5yNgAX7lDtZ0cTTAKnL1JUnDbxAESxpxUbcoCnLZrTOxu5PyK24+qfic7F04YcjiizV
         PgkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057932; x=1797662732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKuO8urB/9vaui+TZbHnFyFxf9Vt7GMuP9iJ+R/bRSM=;
        b=YdfeOYztL7DTLfs0Vz608alX+Vzx4qSFMGRjcGtHzmsk+jKlD1AqrtpXHzTSg82V2w
         uzitF7HY/KPz1HbxfXEcG5zk9SrZvsK4gexRcZ672EDSTzj51Dw1xxn5sJT3TPvlUqGI
         ErhsIQcIF+zd6Rs56zr0qxRAqlfOrf8V7AVRxjhh9gyoXubynta1IutcuoAQaC1+Uin5
         HHenBVIWJ8iQ8LcV1RFKe7GkfIG1Fox8v6AS6kpu9/yKtDEYVHahLnZRvytQrlCBCNWe
         1hp3v1DvLBeAwkOl77RTQOdqi84H2dmZ1oMuUuKRSmM/hJ8CC3l+EFxAcsEQF9WSqFxg
         VlHg==
X-Gm-Message-State: AB4q+uGzeWv2UXmGmbc23xJG+FA6iOtIYMI2bFOSEJm3vTpOIXhWpXI2
	z1snrdeG1rNekO7QZMNpABGP1TvMiP0QUWd+/wbV23YbAjyNoNtIwfXy2+2gVA==
X-Gm-Gg: AZFdTZcpbAaJ/I8FMSRdsQVjIHngAXHyNpwqIEMg6D0x08deORWphaBfhN+ZBNfcWKH
	QKQnWIfvLViiMVkRWDnxOKFX5SLWdH1vOu9hMAulviTWijQr+EOwL3hUzzHDwG+t5J+xogswCGd
	4wxn+WQnXbs1/ZXtiNzHcpHwetM3AVbJfgLCWID1FTgqzBIRGhAk+CGr3e71R/s0qIIG3oiaB7w
	XHhE0NT09fRjcVTdBB6fTjpyaCTDg7wCJ4kX8w0mW3q48R8kBD7X76adkZON14miEoXOf0A7l5s
	I0FXgTJI+v1O2DF83a5+esvj/05JGDJjW6WCn3WSPwuCFh3PIyQhLY/sqM8Hb96BY56DLwoqjGI
	9OVBlH05uOF9n8ZqiggAojQBTdczZ3iikCFpvZPz7fy8c1EDNkfbtlFmKmsvsY+OfAAP/FBzh5Z
	ouHfA1GqtmcvDIkh8TwOBnJXoYvsr/ZYbvQldE8rXgBwNQFdwyctC/EzLbb7EQTV+1F2DZa9HoK
	FVNq7AaaZSdYl7347TkSNmMgZYOMAIB0fT7t6hnFTZ89MV5BpI4obcUo25vtO2TzgwLQeuIr/P+
	pgmiWMFoNFpZ4sG6l3qwI/oqAnHd3or9FdlF2N0NIFDEjDvqas/xpc7vJ0StodhCaaVZeRqHeVc
	0l64JLp87i0XYJnddh4MykCuaju7pKcYeyVC3NcPDXthodR61
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr22265a91.64.1797057932394;
        Fri, 11 Dec 2026 22:45:32 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:31 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 1/6] grpc: upgrade 1.85.4 -> 1.86.0
Date: Sat, 12 Dec 2026 19:45:14 +1300
Message-ID: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134350
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/grpc/grpc/releases/tag/v1.86.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...-for-X509_get_subject_name-to-handle.patch | 38 +++++++++++++++++++
 .../grpc/{grpc_1.85.4.bb => grpc_1.86.0.bb}   |  5 ++-
 2 files changed, 41 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-devtools/grpc/grpc/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
 rename meta-oe/recipes-devtools/grpc/{grpc_1.85.4.bb => grpc_1.86.0.bb} (95%)

diff --git a/meta-oe/recipes-devtools/grpc/grpc/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch b/meta-oe/recipes-devtools/grpc/grpc/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
new file mode 100644
index 0000000000..ad1205f1f2
--- /dev/null
+++ b/meta-oe/recipes-devtools/grpc/grpc/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
@@ -0,0 +1,38 @@
+From 8611a0d70a17d4f1e501fcbdd9bd168bc7eda766 Mon Sep 17 00:00:00 2001
+From: Aadi Kapur <aadik@google.com>
+Date: Thu, 10 Dec 2026 03:15:50 -0800
+Subject: [PATCH] [OpenSSL] use auto* for X509_get_subject_name to handle const
+ return type (#44201)
+
+Problem: In OpenSSL 4.0, X509_get_subject_name() returns const X509_NAME*, while older versions returned non-const X509_NAME. This causes a compilation failure when it is assigned to non-const X509_NAME*.
+
+Fix: Reuse the auto* pattern used elsewhere in ssl_transport_security.cc (#41932).
+
+Fixes #44051.
+Tested build on master with openssl 4.0.4, reproduced the failure, and tested that the build succeeds after the change.
+
+Closes #44201
+
+COPYBARA_INTEGRATE_REVIEW=https://github.com/grpc/grpc/pull/44201 from aadikapur:fix-openssl4 763c81c9d668179d7ff40df3d71c7ec0e66d94cc
+PiperOrigin-RevId: 1040921974
+
+(cherry picked from commit 0c12becd38643e18b5ff8a7032bea9ff0ec267d0)
+Upstream-Status: Backport [https://github.com/grpc/grpc/commit/0c12becd38643e18b5ff8a7032bea9ff0ec267d0]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/core/tsi/ssl_transport_security_utils.cc | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/core/tsi/ssl_transport_security_utils.cc b/src/core/tsi/ssl_transport_security_utils.cc
+index 2303d08278..64e7a55356 100644
+--- a/src/core/tsi/ssl_transport_security_utils.cc
++++ b/src/core/tsi/ssl_transport_security_utils.cc
+@@ -486,7 +486,7 @@ absl::StatusOr<std::string> X509SubjectRfc2253(X509* cert) {
+   if (cert == nullptr) {
+     return absl::InvalidArgumentError("cert is null");
+   }
+-  X509_NAME* subject_name = X509_get_subject_name(cert);
++  auto* subject_name = X509_get_subject_name(cert);
+   if (subject_name == nullptr) {
+     return absl::NotFoundError("Could not get subject name from certificate.");
+   }
diff --git a/meta-oe/recipes-devtools/grpc/grpc_1.85.4.bb b/meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb
similarity index 95%
rename from meta-oe/recipes-devtools/grpc/grpc_1.85.4.bb
rename to meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb
index 4ebb890406..fd6485c8d8 100644
--- a/meta-oe/recipes-devtools/grpc/grpc_1.85.4.bb
+++ b/meta-oe/recipes-devtools/grpc/grpc_1.86.0.bb
@@ -23,10 +23,11 @@ RDEPENDS:${PN}-dev:append:class-native = " ${PN}-compiler"
 # Both dependencies are mutually exclusive
 # RDEPENDS:${PN}-dev += "${PN}-compiler"
 
-SRCREV = "ee6c934222c4ad96bbec18845c4d8e8762983189"
-BRANCH = "v1.85.x"
+SRCREV = "a7de7690dfd1a3d94cf77d36399b18f35cf94052"
+BRANCH = "v1.86.x"
 SRC_URI = "gitsm://github.com/grpc/grpc.git;protocol=https;branch=${BRANCH};tag=v${PV} \
            file://0001-cmake-Link-with-libatomic-on-rv32-rv64.patch \
+           file://0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch \
            "
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
