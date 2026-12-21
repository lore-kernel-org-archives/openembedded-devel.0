Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47404.1797848297336479663
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h95Yd+p6;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1671751a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848297; x=1798453097; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Ot98gu1khocq5H//HaHcJwpEwg/U3KLmE5AHywDx8w=;
        b=h95Yd+p6FbRtMsAgGowk4qGWknMgVYSXU39NyEELEQQVXyTGjfAdhq+SisoFGI1gOi
         UMvvbcjcbCuUf2GSr0URAt4agBoR212LlGceEK93YMTZs8JvA3TdtUqYm28WpvRZdnND
         0wE3r9WkCbqvKWTXzXE7uQt7f9Aa9+D/+zv7nDdkRrRFzNxiYnguBKp0+64hexQu7hRt
         8GA5lAZC+s/8SAgB+pmJpfof6pdKj92XdssiUZlGnSzxJ19GLPcYHKn/ZSjWqRJ9+2V5
         jGFf/QzhRfaRCwY/XxAC0DLnVZuZrZXdsSzdYZmWaHGotBFx+iNQZgQuHeigbywASAVC
         m9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848297; x=1798453097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Ot98gu1khocq5H//HaHcJwpEwg/U3KLmE5AHywDx8w=;
        b=w2XehDWfGZC3TatGz2KHlYZlWJCxHoANMlZi4/SAytnN5QDIMiH5M7mEz0RuUPN0Rk
         9KKDCfwBufR5n7NkJWeWeNG25oTOfhYqtuWF02fv+i3KMz3t5n8QrCrcb4tuJv+TaIEs
         VUQYaiRkpYr1QXLMVtj3zvykRLHvnwbnHVvaDD7yMEml/uK/qSaRRdlwCrdMmlEATqur
         knImdn/owv95mHtEgN2AbHtzLGvY0ig0jgJxJ/2YfBkCgilwFYLjcj6ihDs8dSfzdzBo
         0R+NzXEp+xEK2yh/I1KlrP50woh8LgfGvy2Y2R35pPAbKVppPyeTMfbUSeH614ksEvFR
         g+OQ==
X-Gm-Message-State: AB4q+uG04mqly9nmgeeU2xh+NkpLRip0DaZhhAhIHs8h/A9Khjth55lU
	F68cKnZGqpywUHU24k2lTWPyb2VloxD4Nidy6eEkBs1FJSMFWEQCY5akZpibXA==
X-Gm-Gg: AZFdTZelaeOx6c6F6URF5WqJc16k7Oeh0S5KrPd4zq6PRP5n4NcmExZJkRWn566nreT
	6b/IYFGm5o1YhUc8GV5BtypSfvuU6NDmqfkvRUFfwUhvE39THr0Sd/XgRKap9KPrnpMKiuuDpEL
	NcbGAGewISIlgVPbae6BgpNNj8Ph5SkRE6ztKbS6nArXWrT6X3ycm39M1ed8c5o60tye2FcGrYE
	Phv6NOT3ovmOXriXZEOWbUvUoQ/McSF3aJiYG3YoYppHWGi5Ci16YBd5KPiTAvIPb+PHOd/VLqn
	9ZXkXFLW4aHFK9JL56qBkin7AuWL8vxwDE/n+3ZdxAAd5Ycxg1ErRO7n1r8Wu/8NEYT9PpVR9Cl
	o0+VhWuxnrf+Xu5oZwXMI3IL9szbH+sR9cgTGcRM8vITHzU9QfO2RDav97k+TwPaRB8pvO/rseH
	LNZDvE9npsGj4C54Pd405tO20ak9wJT5WVrRfujB2GMR11AuWsgUU3U91lL7b96lqKwWgXY1h0D
	i7+o97i9aOjcNxOxHemFXSKk+I6beLOgrHaj0yYNTsorhfqhjo/pJLZiKg1TV4L0yCY3POVZoI6
	lwACELnQNUIip/P7J14j6Zfywp99QuEqfXDrR3v/uw08YnEtDXGjeToLU2xRrh6SoP/2ScdeGrt
	FBKvuZmYjFZT77w0hCcQtcE5i9w5i+IeadVnjNTewYjK1
X-Received: by 2002:a05:6a20:a111:b0:42e:8aa:470b with SMTP id adf61e73a8af0-42e08aa49e6mr2970536637.90.1797848296750;
        Mon, 21 Dec 2026 02:18:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:16 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 12/25] krb5: Upgrade 1.22.3 -> 1.22.4
Date: Mon, 21 Dec 2026 23:17:22 +1300
Message-ID: <20261221101736.2032361-12-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134743
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release: account lockout bypass (CVE-2026-138338), TGS
checksum bypass in the KDC (CVE-2026-131918), unauthorized access to
kadmind incremental propagation (CVE-2026-144716), auth_to_local
impersonation by a rogue cross-realm KDC (CVE-2026-144713), and denial
of service in kadmind and the KDC (CVE-2026-131917, CVE-2026-137717,
CVE-2026-144714). Self-service password changes using alias names are
rejected.

Drop 0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch:
1.22.4 casts the X509_get_ext() and X509_get_subject_name() results
itself, which is what the patch handled.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c3296e73a708030e17bfb2093d7c6de090c06295)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...ing-const-qualifiers-for-OpenSSL-4.0.patch | 40 -------------------
 .../krb5/{krb5_1.22.3.bb => krb5_1.22.4.bb}   |  3 +-
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.3.bb => krb5_1.22.4.bb} (97%)

diff --git a/meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch b/meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch
deleted file mode 100644
index 557827cb5e..0000000000
--- a/meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 29a6ab9be8a5af0a683eb0e89ce9b094b74ae8cf Mon Sep 17 00:00:00 2001
-From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-Date: Wed, 26 Aug 2026 11:30:58 +0000
-Subject: [PATCH] k5tls: fix remaining const qualifiers for OpenSSL 4.0
-
-OpenSSL 4.0 returns const pointers from X509_get_subject_name(),
-X509_get_ext(), and X509_STORE_CTX_get_current_cert(). Update
-function signatures and local variables to accept const pointers.
-
-Upstream-Status: Inappropriate [functions removed on trunk, fix only needed for 1.22.x]
-
-Note: Upstream fixed this by removing OpenSSL 1.0 support entirely
-(commit f8a47bf037af), but 1.22.2 still has code paths that need
-these additional const qualifiers.
-
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-
-Rebased to 1.22.3, which already constifies the function parameters.
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
---- a/src/plugins/tls/k5tls/openssl.c
-+++ b/src/plugins/tls/k5tls/openssl.c
-@@ -162,7 +162,7 @@
- get_cert_sans(const X509 *x)
- {
-     int ext;
--    X509_EXTENSION *san_ext;
-+    const X509_EXTENSION *san_ext;
- 
-     ext = X509_get_ext_by_NID(x, NID_subject_alt_name, -1);
-     if (ext < 0)
-@@ -178,7 +178,7 @@
- static int
- get_cert_cn(const X509 *x, char *buf, size_t bufsize)
- {
--    X509_NAME *name;
-+    const X509_NAME *name;
- 
-     name = X509_get_subject_name(x);
-     if (name == NULL)
diff --git a/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb b/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
similarity index 97%
rename from meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb
rename to meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
index bbd57714c9..f23a7a1194 100644
--- a/meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb
+++ b/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
@@ -23,7 +23,6 @@ SRC_URI = "https://web.mit.edu/kerberos/dist/${BPN}/${SHRT_VER}/${BP}.tar.gz \
            file://debian-suppress-usr-lib-in-krb5-config.patch;striplevel=2 \
            file://crosscompile_nm.patch \
            file://0001-configure.ac-replace-K5_AC_INIT-with-explicit-AC_INI.patch;striplevel=2 \
-           file://0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch;striplevel=2 \
            file://etc/init.d/krb5-kdc \
            file://etc/init.d/krb5-admin-server \
            file://etc/default/krb5-kdc \
@@ -32,7 +31,7 @@ SRC_URI = "https://web.mit.edu/kerberos/dist/${BPN}/${SHRT_VER}/${BP}.tar.gz \
            file://krb5-admin-server.service \
 "
 
-SRC_URI[sha256sum] = "fe90af8441ad9fa9b064b8e53077cefb782a96f8a68276b031dc54af1789ff0b"
+SRC_URI[sha256sum] = "f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d"
 
 CVE_PRODUCT = "kerberos"
 CVE_VERSION = "5-${PV}"
