Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25839.1798440300559745015
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FwcEfBMt;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3290599eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440300; x=1799045100; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t4Lc+x42UQzWl4wV1nUQelbi5jiCSl6wObZbR62fCY8=;
        b=FwcEfBMt5/NBrZqhvA0goy41JY3FmgopVCtUe24wu9XuptK7NLAuHJV6AGch2NTMOd
         zy5SceWpUmrKsK+aCXeXNCLA6/D9RUhfIKwyLyCEmDSIIql5cPicsKvFE5Dk0Ww+HI0X
         tVEQpMjbeXvKz/zZFuvYt3SQQf4PGKOBkRiXOEXt1k7aiVN1ZsRTwA1W0T6TJGAmqEMf
         l8srcdzTS2rgxb17WTCmLMPOVtxs3WlvHv9HciIGWbSNlZqEcMMTX1XFrscfraeaO8XY
         0YDw+SXWH+8jVuaKD+NoIdxMK7Rz+76bGte02oyL/tYiKnQpA2KaS07+3/sx0Bv14UqJ
         3z8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440300; x=1799045100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t4Lc+x42UQzWl4wV1nUQelbi5jiCSl6wObZbR62fCY8=;
        b=apJZ6zgTif0iUMGf3uEFG85bZLGSKo0eSzTW/sL7tqiM600+5BZpTEy+J3p6qWu19c
         TOarRNuoGufPmdAnUyzIr2Fat6xGeyHJm2kAgLI+aVHwQ4LwqLoh/1PfD5+OqzatLEAB
         5gvX+hAGYfX+tqp4Bx5bxwb2AM3RKZ6jSxl6ARfUwDQQGQSu0nC6pzIZgjvFs6ckes0N
         H+YILjXEJmVbG7SlNDHyUGI06pQTxd0jPvQxVQZviAnz0dincrVCEvrvOhYe3wtbABOD
         xHmoRSjT9A1vMOy6KH5m/JBqqYEKXK0NvDOy5CYjUt7zDjhY98py2DRjXFLjn2/nNBBW
         135Q==
X-Gm-Message-State: AB4q+uErApEbJ8GRujG8JCJ8KD+wUbtV+921gqrtmbFyEy9pZFSxTidE
	cIVD/kCgJOEfOXLdZWUd+HhmHaLHmSvNWLfQvvJRcIS2llYNIHZf7XNml0khJV/zUYM=
X-Gm-Gg: AZFdTZckDzMzCdXazIzyo2arHMAs9VxbqBZy+QGUVz9ZpYscRp+J8YD2kO3y54J67w3
	NOMydLg7MY942DFu5idJ06YKfHCwZ9eXpw5HaaGEM4ghqJCvUkqk7XruiCHlGl8z7kygFm9g5W7
	Bh4MXmJ/izAHcFj63e/F2zFXFK5EydapeJn+I6rLI8YRJYcxkoPWrlaOJPLFse+AI/oKokp7m88
	s8frWOPySNEZj3+PI7D/x/vo41hBKRwtISh5h+PkUtZcSI2BwqYv4NKm57VKn5NedZZrae2etas
	42wbtU/GxrkQg8nRVKaLh7eb6JlVOKRkFgriXS+esW2C/j7GmQRtE6aI1UBu2bLFEToZVT8DFet
	dvetTaVunuRWXgHJRszDW6gIFDjMgjDICBTppD8WEo41KUMjRU5K1M4E5uCvbq8Qj7A6esffHBY
	1782L/75xNoO8uVxwRnfX7hTLT+MgLnUZ4IAWa+FmHZbzlPEDm7R8HQ4q/MD+U3ZslFXb/7qG7a
	+/hbXN14DoKEjrw23HSG+Gxgm/g4eouc8rZLGNFVrjK8XCnV/IyrmQZBWIOG/81YTK+0pjQnWH7
	5ex9VBsKnQKK6ZuyEECrLTKqy4F1Yxpop2y8IACfiFvCmi+i8fslZKDT1IrGqeYXX8fTCG9R182
	Lf6+UmQGTMUgY23WkE2hLaHbPXDHPiziK72dCGqrTzkPzoHFLQtB01YrmbxFRlTe5vWFU20qJEs
	CzK0k2caaRbqv99rbWGUbegcfWeOa6rPqHzsdf5DZChjQRtvAkmMZLpasBNuD7v9puQ3Cl+a8qf
	b5aSkkRjnkDTq1Dy7x5DnO2guAZVhZawzBUogMI53CxHbeCsKdEvjRwQN1PmbE5r1zUCesjquP9
	tk2TlTLL82ptPoCp+JG7EU+Hiw==
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr32536881eec.14.1798440299846;
        Sun, 27 Dec 2026 22:44:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 10/19] xmlsec1: fix the ptest and enable it again
Date: Sun, 27 Dec 2026 22:44:39 -0800
Message-ID: <20261228064448.1120267-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135101
Content-Type: text/plain; charset="utf-8"

It was disabled in 23debff58a because it did not build with pkgconf. The
examples ask pkg-config for an installed xmlsec1, which does not exist
yet at this point. Point pkg-config to the .pc files in the build tree.

run-ptest still called the examples the way older releases expected.
Pass the key names as in upstream's "make check", and skip the
encryption tests when DES support is off, which is the default: all of
them use DES keys. Give the last three tests names of their own.

Add the ptest to the fast list.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../recipes-support/xmlsec1/xmlsec1/run-ptest | 38 +++++++++++++------
 .../recipes-support/xmlsec1/xmlsec1_1.3.13.bb |  6 +--
 3 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index c05ed0f8f2..ea6bfb995a 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -77,6 +77,7 @@ PTESTS_FAST_META_OE = "\
     utf8proc \
     uthash \
     xdg-dbus-proxy \
+    xmlsec1 \
     ${@bb.utils.contains('DISTRO_FEATURES', 'pam x11', 'xrdp', '', d)} \
     zeromq \
 "
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
index edb5f7a4b9..3c837db093 100755
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/run-ptest
@@ -10,17 +10,19 @@ check_return() {
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Signing a template file..."
-./sign1 sign1-tmpl.xml rsakey.pem > sign1-res.xml
+./sign1 sign1-tmpl.xml rsakey.pem test-key-name > sign1-res.xml
 check_return sign-tmpl
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Signing a template file with xmlsec1..."
-xmlsec1 sign --privkey:rsakey.pem rsakey.pem --output sign1-res-xmlsec1.xml sign1-tmpl.xml
+# xmlsec1 looks up the key by the name in the template, which is empty
+sed 's|<KeyName></KeyName>|<KeyName>test-key-name</KeyName>|' sign1-tmpl.xml > sign1-tmpl-xmlsec1.xml
+xmlsec1 sign --privkey:test-key-name rsakey.pem --output sign1-res-xmlsec1.xml sign1-tmpl-xmlsec1.xml
 check_return sign-tmpl-xmlsec1
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Signing a dynamicaly created template..."
-./sign2 sign2-doc.xml rsakey.pem > sign2-res.xml
+./sign2 sign2-doc.xml rsakey.pem test-key-name > sign2-res.xml
 check_return sign-dynamic-templ
 
 echo "-----------------------------------------------------------------------------------------------"
@@ -35,23 +37,23 @@ check_return sign-file-node-dynamic-templ-x509
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Verifying a signature with a single key..."
-./verify1 sign1-res.xml rsapub.pem
+./verify1 sign1-res.xml rsapub.pem test-key-name
 check_return verify-single-key-1
-./verify1 sign2-res.xml rsapub.pem
+./verify1 sign2-res.xml rsapub.pem test-key-name
 check_return verify-single-key-2
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Verifying a signature with keys manager..."
-./verify2 sign1-res.xml rsakey.pem
+./verify2 sign1-res.xml rsapub.pem test-key-name
 check_return verify-keys-1-manager
-./verify2 sign2-res.xml rsakey.pem
+./verify2 sign2-res.xml rsapub.pem test-key-name
 check_return verify-keys-2-manager
 
 echo "-----------------------------------------------------------------------------------------------"
 echo "Verifying a signature with xmlsec1..."
-xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign1-res-xmlsec1.xml
+xmlsec1 verify --pubkey:test-key-name rsapub.pem sign1-res-xmlsec1.xml
 check_return verify-keys-1-xmlsec1
-xmlsec1 verify --pubkey:rsakey.pem rsapub.pem sign2-res.xml
+xmlsec1 verify --pubkey:test-key-name rsapub.pem sign2-res.xml
 check_return verify-keys-2-xmlsec1
 
 echo "-----------------------------------------------------------------------------------------------"
@@ -84,6 +86,18 @@ echo "Verifying a simple SAML response using X509 certificate with xmlsec1..."
 xmlsec1 verify --trusted ca2cert.pem --trusted cacert.pem verify-saml-res.xml
 check_return verify-sampl-x509-xmlsec1
 
+# All of the encryption examples use DES keys, and DES is off by default
+if ! xmlsec1 list-key-data 2>/dev/null | grep -qw des; then
+    for t in encrypt-tmpl encrypt-tmpl-xmlsec1 encrypt-dynamic-tmpl \
+             encrypt-session-key decrypt-single-key-1 decrypt-single-key-2 \
+             decrypt-keys-1-manager decrypt-keys-2-manager \
+             decrypt-key-1-xmlsec1 decrypt-key-2-xmlsec1 decrypt-key-3-xmlsec1 \
+             decrypt-keys-1-custom decrypt-keys-2-custom decrypt-keys-3-custom; do
+        echo "SKIP: $t"
+    done
+    exit 0
+fi
+
 echo "-----------------------------------------------------------------------------------------------"
 echo "Encrypting data with a template file..."
 ./encrypt1 encrypt1-tmpl.xml deskey.bin > encrypt1-res.xml
@@ -130,8 +144,8 @@ check_return decrypt-key-3-xmlsec1
 echo "-----------------------------------------------------------------------------------------------"
 echo "Decrypting using custom keys manager..."
 ./decrypt3 encrypt1-res.xml
-check_return decrypt-keys-1-manager
+check_return decrypt-keys-1-custom
 ./decrypt3 encrypt2-res.xml
-check_return decrypt-keys-2-manager
+check_return decrypt-keys-2-custom
 ./decrypt3 encrypt3-res.xml
-check_return decrypt-keys-3-manager
+check_return decrypt-keys-3-custom
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
index 8f2758bf48..937da24cc1 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
@@ -51,12 +51,11 @@ FILES:${PN}-dbg += "${PTEST_PATH}/.debug/*"
 RDEPENDS:${PN}-ptest += "${PN}-dev"
 INSANE_SKIP:${PN}-ptest += "dev-deps"
 
-# The ptests are not buildable now that pkgconf is being used, disable until fixed.
-PTEST_ENABLED = False
-
 PTEST_EXTRA_ARGS = "top_srcdir=${S} top_builddir=${B}"
 
 do_compile_ptest () {
+    # The examples look for an installed xmlsec1, point them to the build tree
+    export PKG_CONFIG_PATH="${B}"
     oe_runmake -C ${S}/examples ${PTEST_EXTRA_ARGS} all
 }
 
@@ -71,6 +70,7 @@ do_install:append() {
 }
 
 do_install_ptest () {
+    export PKG_CONFIG_PATH="${B}"
     oe_runmake -C ${S}/examples DESTDIR=${D}${PTEST_PATH} ${PTEST_EXTRA_ARGS} install-ptest
 }
 
