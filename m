Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29921.1797057935815593496
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g6MxbqFe;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0918f9e6cso8248535ad.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057935; x=1797662735; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRkWIkMEMfHUvUWzkcklcodnSBrLvPmAWs0RzK2B7bw=;
        b=g6MxbqFeIEMBXUseakeiST7p2/WD1wh0ZJyDA68UxJiwzjN0u28Yhrw4TRqiGgZvpt
         VDnhfCTkSVXKqo9c5DYczs9ox1zgEf1fT31SHLmjCVMqQKSckFNhfHoJfj6ZgOJ5cCRw
         6XNz1Af4Q8PWr34jJB9CPsNEMuv17lkLpgE0tN2NpTQF2pWGG09BKQxNyraFpa/TPl1C
         2EMdXGaAGBOTi7vhVHdMD2hfAONdt8U+1xqT44bRrPTxZdpv4ErdI9IR6bwMy1VCPkas
         2JVLVC0EdOsEM5Hv5Tk7I3ayN3EjhEAFiP4iy0pu9TuhVOJn7Q+ZSdzfneub+L9j5aW2
         mnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057935; x=1797662735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lRkWIkMEMfHUvUWzkcklcodnSBrLvPmAWs0RzK2B7bw=;
        b=UXc2vVv8FlBUKsEc3f/DGtRuZBYhOPslsTKYxHUOvIsEq1fFL6QuG8YlYuoNWDjg8d
         F1Mjby24vYn54kfEGDkYTFG48PXJqN3SHcBjuTYVPA1oiVt1ra5haIWf9ibboIiurINJ
         YRwJojLkXwF6fompMRTYLuQsicZC2dXm28QyiQ0qAk7yv6BmVBEe70jfS0DjcbAcD74+
         PaFack/SegEjGPUANmW8Ck1A/5TesA4PaFdUvs7NwBElW+bskBoxnT2JLiM4vQtWFFrL
         w1B7x5HpKG9F2lEtSk4aX9Y+GldDLmZEcUFv/I+ZKb2IAniHKCXuwlkOEFzZZWHw9rUO
         tfCw==
X-Gm-Message-State: AB4q+uEi0dKtseXlJJoaqvDkUi/kP1g7h5DkXewHBSp4Oq4Q6Nek4nEq
	9jlQHEH2NbYzSjAJ64GFHWzlEAfPyWCFVdnOeSjDlddZ+JCEX+GciaJcs5Z57Q==
X-Gm-Gg: AZFdTZcA8eYGGeMEiOhAwpnHLFo2hSOd2U7woLaG7CurA0Puk1G5g+622mAZcBMsRFX
	Qg//kDONpNL0O5JMSubTutDpMRh1PDBzi64dG+ib4XRYa4Ds0fJdSwYz3BkLq0PXOgACE8zgKPL
	NZ6UDHPW8AwvswTrKVXEimwpz167ZFHILFMZj2vxHTvKb++swolESjqHXgE6+KGPfBZZ517e66r
	jofBzwc8wnySG5rnfM9Rw+6Dkms5KsPAFTYqcmerw/c/QVFXAAVndegZmQdKxc/rihnRj2waC72
	XT1Hl+VnqJIMj2CjfLOpPxGjebehjreODd0aFrtc6KLDccGOydxSPcXUkomvsnJ+vvcN5LXsXQi
	aZ5doTB7T7l5L7ZxJW6IVtey92Qoccy1s3plgZBuIPc/zdDcKPQlixaYSHVM53fd5T1yFAkUukW
	GjiN0t5S9MhvXInXRrI/QfMXbGOVn+ThRltgsDeOpe33ioZK1y+wFxcJFLVj95ItTXUjPDZJZDB
	y1O4gFi9/ttqUlaC7VKfo58eJsRLoL7igc6RdkItcdrA6acW8IG3a3GW2Et/KfqIpZoiGY5yWHp
	LbyE4c58qmiXkI1xI1no+0Cix8DLvRS0G2fh7Q6A+02jLKvhva2azp1vmIBAhuyPBjpwIDGiNKx
	TSloR/AIKCKcAc5M18xvUtApd
X-Received: by 2002:a17:90b:2ec4:b0:3b8:dd8c:1e4c with SMTP id 98e67ed59e1d1-3b8e06b2c13mr565704a91.33.1797057934823;
        Fri, 11 Dec 2026 22:45:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:34 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][PATCH 2/6] python3-grpcio: upgrade 1.85.4 -> 1.86.0
Date: Sat, 12 Dec 2026 19:45:15 +1300
Message-ID: <20261212064519.2037385-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
References: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134351
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...-for-X509_get_subject_name-to-handle.patch | 38 +++++++++++++++++++
 ...cio_1.85.4.bb => python3-grpcio_1.86.0.bb} |  3 +-
 2 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
 rename meta-python/recipes-devtools/python/{python3-grpcio_1.85.4.bb => python3-grpcio_1.86.0.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch b/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
new file mode 100644
index 0000000000..ad1205f1f2
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-grpcio/0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch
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
diff --git a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb
index 5e9f637fd4..0314b72d69 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio_1.86.0.bb
@@ -13,8 +13,9 @@ DEPENDS += "c-ares openssl python3-protobuf re2 zlib"
 SRC_URI += "file://0001-python-enable-unbundled-cross-compilation.patch \
            file://abseil-ppc-fixes.patch \
            file://0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch \
+           file://0001-OpenSSL-use-auto-for-X509_get_subject_name-to-handle.patch \
            "
-SRC_URI[sha256sum] = "45c4efd77dbfbb92cfebe493518c7e2a97ef3f4da2673508f81214b7493d7cca"
+SRC_URI[sha256sum] = "2abff0d9fc4ddf18b9cc5ad9c6464065eadd8166dbf752ca8321f69932173975"
 
 RDEPENDS:${PN} = "python3-protobuf python3-typing-extensions"
 
