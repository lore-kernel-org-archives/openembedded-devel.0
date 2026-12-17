Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17759.1797503748624327723
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pLGBe1Hz;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so716326eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503748; x=1798108548; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aYeka9h5zUSMoqXmyDU/Fkn4FvAvsFu5hIYaGR596c=;
        b=pLGBe1HzQ61u3KR5pdFS10W7YcJbbudL5aVkSJaLBcKorayhjWg9FGLB1Mbx+F9ai+
         +UvrfQLSutUuGULbqurUGfeghHMcw53FY+CbEV/lczyDMaFxVcplLzv/5fu2YSD0lk5I
         BilOa4QCPuhG53/Rg1vYJDdS58UfpZnOG+7sCC8BXTrWyRsTRNL2LmDzuBxTsUngrHDp
         iXD1TRCE7ERazChEQpkBazxLu/NNT5zhVUL/B/QK5wvq/WN0uw5YgX2FLuLXsEz0UbPT
         x9mJbDVaxnb5vvSI2W9l2E6FRTYijOZn6SPL5fV4rzO8Br6VBsGksrb6lZXdFqWApKpg
         HuVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503748; x=1798108548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7aYeka9h5zUSMoqXmyDU/Fkn4FvAvsFu5hIYaGR596c=;
        b=n7tWqk76ChJxKA7yjhsTjm06bwibEpWm+Dr4dzM35GS/im3GZIvrQVgyDXaBSpX9b4
         2Opm0nGNXYKB8Pab/hrtmf6E5xNwjEU6o3CxtC0cD/tdvYRHtwO4No0FdzBshIGJ7slS
         rlW04zmwQ3ZolAVuOB3ArvZGMFVkCMUT/wAxy+XEpeV7r/HHgiZ7XegcngHLcYCtgrvT
         YCsydRqA8/Pb19KlKz9QcIPFTQxgqul8JMSwqVkbQAIZZgUMO0ZZX9m4eo5LnqY4keZ9
         5qmmTtfYWW+1XxqmX+FZFRTiObf6gXNLZS0XssTnaK6+3aLDGyA04b+NLkYJ1aOMB5vD
         Ylvg==
X-Gm-Message-State: AB4q+uFhfDk2Rhy89Yquew0CLREW+3k2KI6VvZ1aVc1QwV7Mj604d6pr
	jlhSBngHSfk3Dz5zDtOtruyAPGstUornPCwBGBAFBnalm5XKvHlkx84TLLHBIQaLc/0=
X-Gm-Gg: AZFdTZcmJ5ln2mHlYJ8jf/mvhz2vYdyzFAwEFqD7hNJjDyEhUSrrn5K3ijOs+BTxk58
	COkjyp6SSn2EwzTvHHCNRjtYiqvSK/MABvMfIQ2eQ4Ij9OxajSKp97SOoWApzDVICHZiA0KwjbA
	E+FltcbA2svpYj1kjGzkxn7ZU1o9n/+ZdIOkOP6p3+41eSdRG/sgOkM06dDJTABk9XcmOi0wgHa
	89q0MwHFtiyFQXPCvVc1WnCKsb5nDTjyerMLUejX81M36rNOHB6Jq+ASrUlTse0vD5aQZ4KuBYH
	fDHqScibG4mA0noKCWaxu2jNTVjx1rlmHqqgxNA7XdZT5cVEQcsYuubFLMqMuK6qkG7KhlEN+xZ
	otzaKhkGXxwiuZsFp5Qx9Mvm1iPvuRf75R2cw/68kKBlrYEkjLV9siJMD6nzt4BR5f69TSVZXZ4
	o/y+hPALM7HqYd74aRUldPA1pe31eEM02s+X73G0RzKDH20eyAaK9Z4a10pU3QnVWHwiYatTjmT
	TDxOKT4Skls5LqP/N63RBRZ/5wE7r3xj149CUHCgDrzrgV2CPQ2NlyclIspASn8E/qgkPGipauK
	XHTkhyBs7uantmcqDuA1YdC5Xed5AIqaVXe8dyxJcH1v6d5U6gyLwtuvh5LVLYzvUQXhKaHEeeK
	PGogzToF19m9XhsV34IU68Csp9Agn8a5xbUS3AM++aRWxJrW2OnveqqzNiLoQoWJkvpq8FuAKza
	HQXu0riglqiuB+7p9ruz21zL7ZT4JolKb4969wwUq1YE6p5Iypcl2z/fB1K1YAHOFtUVnt1i7iW
	ffLbq9ncUfLOez5eteEyEa5gEg0XrgmhcXZ/HF64gkB9LLH4yC6ISWEROlmzGRTXp2+KBB6bX//
	wY6B9TT1NGCtRKxlhXdIufrYCQ==
X-Received: by 2002:a05:7301:4b15:b0:38a:5399:166e with SMTP id 5a478bee46e88-38a7261a679mr1652406eec.24.1797503747806;
        Thu, 17 Dec 2026 02:35:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 05/21] krb5: Upgrade 1.22.3 -> 1.22.4
Date: Thu, 17 Dec 2026 02:35:23 -0800
Message-ID: <20261217103539.603366-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134548
Content-Type: text/plain; charset="utf-8"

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

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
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
