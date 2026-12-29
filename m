Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.642.1798569909341427491
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GhV2makW;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so10861765eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569909; x=1799174709; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/3MY0GhqeO1t+YHzV+cc6s6WHO97GZw8x4bUkd0xNuk=;
        b=GhV2makWrknUOsUpPJp6PBlXG/usKfXB/g6ITA3TF3zHdjzESjY/fei7Udxohr5i9w
         Yx0CoGV7BAr94t47z6KdSnMHJWH5KCXuGSJHv9H1STz8V2GrWn6uFT3v2NnhLVCB1/yg
         1NSMMlZSr6HImXBJV/BTzkXGu324rR2MvwvRbaGXOwLftrpbutxkI4oJKJc90bx4Mfjl
         L8pYBUECv7I4Bew8V+GuONsAv4UONd1YTRaTAoNLW5aRUoRWEQmy1upHGIhnarYqtBBn
         M5UtNJGI7I05jBFmHx3mPsxzqlf9mix9mwqCBhIU+56VykeE8fxlzhbq9ihycmnE5+NY
         GIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569909; x=1799174709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/3MY0GhqeO1t+YHzV+cc6s6WHO97GZw8x4bUkd0xNuk=;
        b=MZQXd5ZZjEZMUQ7UDmxk57bi7TKKI/Kc2+XumT0BlFmfYEgGU+HPTaVJFgOes7g1iU
         cLYS3105oQqR5STMwipQrwdd5m+JvI+/4yvdsPuuk4yRipBTgmSAniuj1nzTENI/IHf8
         1a35LOAaOegKlC6GccnY6Gq6B7vOAtXyBdpykX7mFNUrN85K9bPJ1Z3xxgqIKG1Fi0xv
         LTM274jecgkAoFxcUfEgU0zkV+CMNQu9UGZVo3UNZ9hpanuSGn2x0Addw2enfA+fCB9n
         oXybgtoXjCJmjyNAKpMLLVazEIsfAE0X5hIUZAeG+OoBEp+ANKHfQO5vvg0nRldYSMt/
         cH+A==
X-Gm-Message-State: AB4q+uFzzjpnAd4bEMX/4YHa8UHk5qoTXQ++IxIZudTRYVdBBw1Cj1F3
	473i41BdEQr1VbxWGtwF40/+42oN285s+tmT8YWrcJhLEqWI1v8JC8IWg7oh4oJsDOU=
X-Gm-Gg: AZFdTZfnaxYhspNxjykWoBbypkdGQWzGLIJ3mxZpHgDsseeSD4iHz51N81vCvn2FpSQ
	klrTrJCNOzkPbkwOrk2+enGSb8S+WuhF1jLxBoiORE/0MM34F8I6OoMkg3FwF7jj9uXrqQPPi4z
	AVO6qmtdQGm4ZlB31htjCWAdQbflSZwTD1noWEWIHagEIHyDHjpVJTw58JR/eI5Tk/EIkyUd/oX
	szx2JIVfeUICiSzjycC+HGsOXRgcnfB1bn31yZUJUhjfxBgeNvEwVfXJoBbEs0H6xV9rnJfCXbV
	dKpXjGAiAzr7hh4raWL5uNdAdjgL46KRzgrUEJRLJk6l+Re+oaC7AeZVOKPBpsHpcymJA7+fsyy
	Xp3DadDO2thw4OIHuniYCbSgJhFJmMitd/HzW23uydvtIPc+erNZUkzZS5RIL1UfwlgMdhMR/Bx
	F88lkJRLVHGQni8mqV6rDOrUSBgsDWBXyW5oERdbtqj9BzRJDasl/CHjc93x8+sVr5WDUxOCEEx
	6at4Ve84b21rvQiXU2uAebKs0/zij5iQcF93u7pBAkw7e98A2RyFI4RbLwaLpMR/cio3ViRjf1q
	+DK6H5DgZiHbYfCtEwskaebNAMc26QMIbEzyhLWOk5zXBTPW83BdQ6cLCaFv43kXOYjmIw/vfie
	Q58t3UP7d7YTfWABx2ghjW1xRLMi5eWi+WT6Ic/V5ZaCZGgHnG73sQ2RCLI2AbLMs3X6SqyNoIp
	RcNeuBs9fzMynUf5I7tRNuTUOk3oov4P9ZEUUJ+7igY50FvUzS0LNiiTu0oSL6mSViUzlBKcVka
	FjFipZJaSA5lVCfV2+W/Jmy3th22svDiDEdFWLQiwBxJoLBk3KY9j/DwuDfQm9ccuxba/fm+aoX
	MOubQaEF49gmmnj5/Q==
X-Received: by 2002:a05:7301:2c89:b0:38d:7823:3aaa with SMTP id 5a478bee46e88-38d78233cdbmr627059eec.26.1798569908472;
        Tue, 29 Dec 2026 10:45:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 11/11] xmlsec1: Upgrade 1.3.13 -> 1.3.14
Date: Tue, 29 Dec 2026 10:44:56 -0800
Message-ID: <20261229184456.3644234-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135140
Content-Type: text/plain; charset="utf-8"

Large hardening release: stricter CRL and certificate chain checks, input
validation and overflow fixes in the core and in all crypto backends.
Changes that can break users, per upstream:
- Digest and signature transforms reject empty input by default.
- At most 10 KeyInfo and X509Data children, transforms and references
  are processed by default, and XPath operations are limited.
- ML-KEM, ML-DSA and SLH-DSA are enabled by default.
- DES is off by default at build time, so PACKAGECONFIG[des] now passes
  --enable-des. The recipe already disabled it.

The oss-fuzz patches are upstream. The encryption examples use AES keys
now, so the ptest runs them instead of skipping them.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...kip-the-DES-key-when-DES-is-disabled.patch | 40 ------------
 ...ass-crypto-cflags-to-fuzzer-programs.patch | 64 -------------------
 .../recipes-support/xmlsec1/xmlsec1/run-ptest | 30 +++------
 .../{xmlsec1_1.3.13.bb => xmlsec1_1.3.14.bb}  |  6 +-
 4 files changed, 11 insertions(+), 129 deletions(-)
 delete mode 100644 meta-oe/recipes-support/xmlsec1/xmlsec1/0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch
 delete mode 100644 meta-oe/recipes-support/xmlsec1/xmlsec1/0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch
 rename meta-oe/recipes-support/xmlsec1/{xmlsec1_1.3.13.bb => xmlsec1_1.3.14.bb} (89%)

diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch b/meta-oe/recipes-support/xmlsec1/xmlsec1/0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch
deleted file mode 100644
index 7be1bc922e..0000000000
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1/0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Thu, 12 Nov 2026 00:00:00 -0800
-Subject: [PATCH] oss-fuzz: enc: Skip the DES key when DES is disabled
-
-The encryption fuzzer refers to xmlSecOpenSSLKeyDataDesId
-unconditionally, so it fails to build with --disable-des:
-
-  oss-fuzz/xmlsec_enc_target.c:108:13: error: use of undeclared identifier 'xmlSecOpenSSLKeyDataDesId'
-
-Guard it with XMLSEC_NO_DES like the rest of the apps.
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
---- a/apps/oss-fuzz/xmlsec_enc_target.c
-+++ b/apps/oss-fuzz/xmlsec_enc_target.c
-@@ -104,10 +104,20 @@
-     int i;
- 
-     for (i = 0; i < G_SYM_NKEYS; ++i) {
--        xmlSecKeyDataId id = g_sym_keys[i].is_des ?
-+        xmlSecKeyDataId id;
-+        xmlSecKeyPtr key;
-+
-+#ifndef XMLSEC_NO_DES
-+        id = g_sym_keys[i].is_des ?
-             xmlSecOpenSSLKeyDataDesId :
-             xmlSecOpenSSLKeyDataAesId;
--        xmlSecKeyPtr key = xmlSecKeyReadMemory(id,
-+#else /* XMLSEC_NO_DES */
-+        if (g_sym_keys[i].is_des) {
-+            continue;
-+        }
-+        id = xmlSecOpenSSLKeyDataAesId;
-+#endif /* XMLSEC_NO_DES */
-+        key = xmlSecKeyReadMemory(id,
-             (const xmlSecByte*)g_sym_keys[i].material,
-             g_sym_keys[i].size);
- 
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch b/meta-oe/recipes-support/xmlsec1/xmlsec1/0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch
deleted file mode 100644
index 89b280f086..0000000000
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1/0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch
+++ /dev/null
@@ -1,64 +0,0 @@
-From cf60007b5b35ba81d148f20bebd8a0f1d847f5ed Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Alexis=20Lothor=C3=A9?= <alexis.lothore@gmail.com>
-Date: Mon, 2 Nov 2026 15:50:24 +0100
-Subject: [PATCH] (xmlsec-build) correctly pass crypto cflags to fuzzer
- programs (#1443)
-
-Upstream-Status: Backport [https://github.com/lsh123/xmlsec/commit/cf60007b5b35ba81d148f20bebd8a0f1d847f5ed]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- apps/Makefile.am | 13 +++++++++----
- 1 file changed, 9 insertions(+), 4 deletions(-)
-
-diff --git a/apps/Makefile.am b/apps/Makefile.am
-index 8b3fda22f..a3f3086ae 100644
---- a/apps/Makefile.am
-+++ b/apps/Makefile.am
-@@ -140,6 +140,7 @@ xmlsec_fuzzer_CFLAGS = \
- 	-I../include \
- 	-I$(top_srcdir)/include \
- 	$(XMLSEC_DEFINES) \
-+	$(XMLSEC_CRYPTO_CFLAGS) \
- 	$(LIBXML_CFLAGS) \
- 	$(NULL)
- 
-@@ -205,7 +206,8 @@ xmlsec_dsig_verify_fuzzer_CFLAGS = \
- 	-I../include \
- 	-I$(top_srcdir)/include \
- 	$(XMLSEC_DEFINES) \
--	$(XMLSEC_OPENSSL_CFLAGS) \
-+	$(XMLSEC_CRYPTO_CFLAGS) \
-+	$(CRYPTO_INCLUDES) \
- 	$(LIBXML_CFLAGS) \
- 	$(NULL)
- 
-@@ -240,7 +242,8 @@ xmlsec_keyinfo_fuzzer_CFLAGS = \
- 	-I../include \
- 	-I$(top_srcdir)/include \
- 	$(XMLSEC_DEFINES) \
--	$(XMLSEC_OPENSSL_CFLAGS) \
-+	$(XMLSEC_CRYPTO_CFLAGS) \
-+	$(CRYPTO_INCLUDES) \
- 	$(LIBXML_CFLAGS) \
- 	$(NULL)
- 
-@@ -275,7 +278,8 @@ xmlsec_keyload_fuzzer_CFLAGS = \
- 	-I../include \
- 	-I$(top_srcdir)/include \
- 	$(XMLSEC_DEFINES) \
--	$(XMLSEC_OPENSSL_CFLAGS) \
-+	$(XMLSEC_CRYPTO_CFLAGS) \
-+	$(CRYPTO_INCLUDES) \
- 	$(LIBXML_CFLAGS) \
- 	$(NULL)
- 
-@@ -310,7 +314,8 @@ xmlsec_enc_fuzzer_CFLAGS = \
- 	-I../include \
- 	-I$(top_srcdir)/include \
- 	$(XMLSEC_DEFINES) \
--	$(XMLSEC_OPENSSL_CFLAGS) \
-+	$(XMLSEC_CRYPTO_CFLAGS) \
-+	$(CRYPTO_INCLUDES) \
- 	$(LIBXML_CFLAGS) \
- 	$(NULL)
- 
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
index 3c837db093..0ba6cd49f8 100755
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
@@ -86,31 +86,19 @@ echo "Verifying a simple SAML response using X509 certificate with xmlsec1..."
 xmlsec1 verify --trusted ca2cert.pem --trusted cacert.pem verify-saml-res.xml
 check_return verify-sampl-x509-xmlsec1
 
-# All of the encryption examples use DES keys, and DES is off by default
-if ! xmlsec1 list-key-data 2>/dev/null | grep -qw des; then
-    for t in encrypt-tmpl encrypt-tmpl-xmlsec1 encrypt-dynamic-tmpl \
-             encrypt-session-key decrypt-single-key-1 decrypt-single-key-2 \
-             decrypt-keys-1-manager decrypt-keys-2-manager \
-             decrypt-key-1-xmlsec1 decrypt-key-2-xmlsec1 decrypt-key-3-xmlsec1 \
-             decrypt-keys-1-custom decrypt-keys-2-custom decrypt-keys-3-custom; do
-        echo "SKIP: $t"
-    done
-    exit 0
-fi
-
 echo "-----------------------------------------------------------------------------------------------"
 echo "Encrypting data with a template file..."
-./encrypt1 encrypt1-tmpl.xml deskey.bin > encrypt1-res.xml
+./encrypt1 encrypt1-tmpl.xml aeskey.bin > encrypt1-res.xml
 check_return encrypt-tmpl
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Encrypting data with a template file with xmlsec1..."
-xmlsec1 encrypt --deskey:deskey.bin deskey.bin  --binary-data binary.dat --output encrypt1-res-xmlsec1.xml encrypt1-tmpl.xml
+xmlsec1 encrypt --aes-key:aeskey.bin aeskey.bin --binary-data binary.dat --output encrypt1-res-xmlsec1.xml encrypt1-tmpl.xml
 check_return encrypt-tmpl-xmlsec1
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Encrypting data with a dynamicaly created template..."
-./encrypt2 encrypt2-doc.xml deskey.bin > encrypt2-res.xml
+./encrypt2 encrypt2-doc.xml aeskey.bin > encrypt2-res.xml
 check_return encrypt-dynamic-tmpl
 
 echo "-----------------------------------------------------------------------------------------------"
@@ -120,23 +108,23 @@ check_return encrypt-session-key
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Decrypting data with a single key..."
-./decrypt1 encrypt1-res.xml deskey.bin
+./decrypt1 encrypt1-res.xml aeskey.bin
 check_return decrypt-single-key-1
-./decrypt1 encrypt2-res.xml deskey.bin
+./decrypt1 encrypt2-res.xml aeskey.bin
 check_return decrypt-single-key-2
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Decrypting data with keys manager..."
-./decrypt2 encrypt1-res.xml deskey.bin
+./decrypt2 encrypt1-res.xml aeskey.bin
 check_return decrypt-keys-1-manager
-./decrypt2 encrypt2-res.xml deskey.bin
+./decrypt2 encrypt2-res.xml aeskey.bin
 check_return decrypt-keys-2-manager
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Decrypting data with xmlsec1..."
-xmlsec1 decrypt --deskey:deskey.bin deskey.bin encrypt1-res-xmlsec1.xml
+xmlsec1 decrypt --aes-key:aeskey.bin aeskey.bin encrypt1-res-xmlsec1.xml
 check_return decrypt-key-1-xmlsec1
-xmlsec1 decrypt --deskey:deskey.bin deskey.bin encrypt2-res.xml
+xmlsec1 decrypt --aes-key:aeskey.bin aeskey.bin encrypt2-res.xml
 check_return decrypt-key-2-xmlsec1
 xmlsec1 decrypt --privkey:rsakey.pem rsakey.pem encrypt3-res.xml
 check_return decrypt-key-3-xmlsec1
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
similarity index 89%
rename from meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
rename to meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
index 937da24cc1..1c2b58b8c1 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
@@ -18,12 +18,10 @@ SRC_URI = "https://github.com/lsh123/xmlsec/releases/download/${PV}/${BP}.tar.gz
            file://0003-xmlsec1-add-new-recipe.patch \
            file://0005-nss-nspr-fix-for-multilib.patch \
            file://0006-xmlsec1-Fix-configure-QA-error-caused-by-host-lookup.patch \
-           file://0009-oss-fuzz-enc-Skip-the-DES-key-when-DES-is-disabled.patch \
-           file://0010-xmlsec-build-correctly-pass-crypto-cflags-to-fuzzer-programs.patch \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "7e500061eed734c55d74c786998e7562e55b1aaa72a2dff8ce3130b4c5b832d5"
+SRC_URI[sha256sum] = "ba4c9c1271ba746582a5b823bdaca31d423a4200489fc452acfd52f3d5073612"
 
 UPSTREAM_CHECK_URI = "https://github.com/lsh123/xmlsec/releases"
 UPSTREAM_CHECK_REGEX = 'releases/tag/(?P<pver>\d+(\.\d+)+)"'
@@ -38,7 +36,7 @@ PACKAGECONFIG[gnutls] = ",,gnutls"
 PACKAGECONFIG[libgcrypt] = ",,libgcrypt"
 PACKAGECONFIG[nss] = "--with-nss=${STAGING_DIR_HOST} --with-nspr=${STAGING_DIR_HOST},--with-nss=no --with-nspr=no,nss nspr"
 PACKAGECONFIG[openssl] = ",,openssl"
-PACKAGECONFIG[des] = ",--disable-des,,"
+PACKAGECONFIG[des] = "--enable-des,--disable-des"
 
 # these can be dynamically loaded with xmlSecCryptoDLLoadLibrary()
 FILES_SOLIBSDEV = "${libdir}/libxmlsec1.so"
