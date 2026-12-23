Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2332.1797991267503058371
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=fmM/q+rL;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4186844516;
	Wed, 23 Dec 2026 02:01:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991267;
	b=xtE6jITpWnV92Th2SzRU79DZW1ZF576omU5bWNyAOnLcWBk6qziEfvO/6lyaxaVqHCPT
	 LZKR5fuzhopJTtqESXKD0vw01B+pDasCiBOdMZ113uKt1oEqtU5a5yHLGSYpYHW0/xPkC
	 fT4jSvUx1YXZByZTpJmVf2qqWVtxfhk8CpkzlvkNYHrgRskE3QrZKd5n2bLxEOXkgcl+n
	 ojLyXSE9PY5b8OrjACJQg0oRGcxo02ibxGrfJo/nvn3NHfebC253xiMk+veTS1CyF9qeX
	 ZQG0EdxuVSP3X9duX50vJXbQbvunuODSsOLC1++nUzZ9uhc9w58E5kL5zZVEE+U19fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=db/T2Q1QX9e26WcCDlZswZI8hDq4IzQ8yL4cdJdDcQM=;
	b=acHKNRGhSROL3l+cCb/guKfoiQHbd1hdNXntdOT1zUFN8sUXDZxStDiiPeomi1dViGp7
	 ejh67wEdktrHMbzXaA8n7Mhv3Fqz7sV04V9xAlmR5UGjPA9D0zBdfsNxPfIJsMYjy/doU
	 zxd8nfrz1VD2Mh8nPFDttSRh1+TP1hSQq3/V7PfS/XojTCDneDyIP+I6OeySKfGfGxX+T
	 eI7H+DzF8GngNqP6/E0DLLEOuyR4XjaU0fENfq33ZXZT7oMoM4swNvFo31UW1vYqsnvLx
	 4YfUBDDhzDWX3A8pN00JBN20UVvW+rza5UJqGVH+6tLm+lO26dCU6kQoltPcByptYAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A30841F000DC;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991267;
	bh=db/T2Q1QX9e26WcCDlZswZI8hDq4IzQ8yL4cdJdDcQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fmM/q+rL1INfx8z7J7v3FzlX7voLwyDPMU74bn7pYdTSP1R3Rv80ePgUqzTm2mjjt
	 eXrQvFa7dJVOtnpdPyKRrSm0eto8rQSiavn2j3Nrmr2dA3D8lu8mR71xr+FQ3IkBv7
	 u6xb7aFX8Lo9iq1gmYtnxSs+6zrqX+eck0HaN0SF8Y/QzCGD38xagRkq6vE/DiGq6F
	 SIDskEUbyFDNXD4ujr7rtsnDdurmJbiuL8kLj7B5nvOxKC+xLK0eSokJcvfMt1lh6A
	 RiAvOnoGbXlRgEzETe9N/eqgmjxG9buGV32D/wr1ODFzpUknuGK2xkzlaQQTKbM55Y
	 5+AkEzTV/LILA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30E2556CEC;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:10 +0100
Subject: [meta-python][PATCH v2 08/11] python3-pyzipper: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-8-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=8736;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=Y7T6+wiPQSHvTcP+zcshv12xDOd85NEalylCs3RitxA=;
 b=3LLfhH0MB5u3EZfF4yzO1eM9DjON8GVauKmIK5B3kqKOx0mDPjiQx2wXetLwVg6zx/MfZpzhr
 ZZby4TciYbZCckxO6Q1TVDBNB1xRXtfTcZchTLpTVYSDdS8OPUw8cBC
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134961

From: Thomas Roos <thomas@roosesweb.de>

A new dependency of xknxproject. pyzipper still imports the Cryptodome
namespace, which pycryptodome 4 no longer provides, so patch it to use
pycryptodome, as done for py7zr and pyjks.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../include/ptest-packagelists-meta-python.inc     |   1 +
 ...Use-pycryptodome-instead-of-pycryptodomex.patch | 106 +++++++++++++++++++++
 ...0002-pyproject.toml-only-package-pyzipper.patch |  28 ++++++
 .../python/python3-pyzipper/run-ptest              |   4 +
 .../python/python3-pyzipper_0.4.0.bb               |  29 ++++++
 5 files changed, 168 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 8bd6fd0f67..cace1f8329 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -95,6 +95,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-pytz \
     python3-pyyaml-include \
     python3-pydbus \
+    python3-pyzipper \
     python3-pyzmq \
     python3-rapidjson \
     python3-requests-file \
diff --git a/meta-python/recipes-devtools/python/python3-pyzipper/0001-Use-pycryptodome-instead-of-pycryptodomex.patch b/meta-python/recipes-devtools/python/python3-pyzipper/0001-Use-pycryptodome-instead-of-pycryptodomex.patch
new file mode 100644
index 0000000000..b3d6a1a520
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyzipper/0001-Use-pycryptodome-instead-of-pycryptodomex.patch
@@ -0,0 +1,106 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Roos <thomas@roosesweb.de>
+Date: Wed, 23 Dec 2026 02:36:35 +0100
+Subject: [PATCH] Use pycryptodome instead of pycryptodomex
+
+pycryptodome 4 is no longer released as pycryptodomex (the Cryptodome
+namespace). Import from the Crypto namespace of pycryptodome instead.
+
+pycryptodome 4 also deprecates calling PBKDF2 without a hash module, so
+pass SHA1, which the WinZip AES format requires, explicitly.
+
+Upstream-Status: Submitted [https://github.com/danifus/pyzipper/pull/48]
+Signed-off-by: Thomas Roos <thomas@roosesweb.de>
+---
+ pyproject.toml           |  2 +-
+ pyzipper/zipfile_aes.py  | 18 ++++++++++--------
+ requirements_dev.txt     |  4 ++--
+ test/test_zipfile_aes.py |  6 +++---
+ 4 files changed, 16 insertions(+), 14 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index d26a591..44be4e1 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -7,7 +7,7 @@ name = "pyzipper"
+ dynamic = ["version"]
+ requires-python = ">= 3.4"
+ dependencies = [
+-    'pycryptodomex',
++    'pycryptodome',
+ ]
+ authors = [
+   {name = "Daniel Hillier", email = "daniel.hillier@gmail.com"},
+diff --git a/pyzipper/zipfile_aes.py b/pyzipper/zipfile_aes.py
+index 138146d..fa45344 100644
+--- a/pyzipper/zipfile_aes.py
++++ b/pyzipper/zipfile_aes.py
+@@ -1,11 +1,11 @@
+ import struct
+ 
+-from Cryptodome.Protocol.KDF import PBKDF2
+-from Cryptodome.Cipher import AES
+-from Cryptodome.Hash import HMAC
+-from Cryptodome.Hash.SHA1 import SHA1Hash
+-from Cryptodome.Util import Counter
+-from Cryptodome import Random
++from Crypto.Protocol.KDF import PBKDF2
++from Crypto.Cipher import AES
++from Crypto.Hash import HMAC, SHA1
++from Crypto.Hash.SHA1 import SHA1Hash
++from Crypto.Util import Counter
++from Crypto import Random
+ 
+ from .zipfile import (
+     ZIP_BZIP2,
+@@ -54,7 +54,8 @@ class AESZipDecrypter(BaseZipDecrypter):
+         pwd_verify_length = 2
+         pwd_verify = encryption_header[salt_length:]
+         dkLen = 2*key_length + pwd_verify_length
+-        keymaterial = PBKDF2(pwd, salt, count=1000, dkLen=dkLen)
++        keymaterial = PBKDF2(pwd, salt, count=1000, dkLen=dkLen,
++                             hmac_hash_module=SHA1)
+ 
+         encpwdverify = keymaterial[2*key_length:]
+         if encpwdverify != pwd_verify:
+@@ -198,7 +199,8 @@ class AESZipEncrypter(BaseZipEncrypter):
+         self.salt = Random.new().read(self.salt_length)
+         pwd_verify_length = 2
+         dkLen = 2 * key_length + pwd_verify_length
+-        keymaterial = PBKDF2(pwd, self.salt, count=1000, dkLen=dkLen)
++        keymaterial = PBKDF2(pwd, self.salt, count=1000, dkLen=dkLen,
++                             hmac_hash_module=SHA1)
+ 
+         self.encpwdverify = keymaterial[2*key_length:]
+ 
+diff --git a/requirements_dev.txt b/requirements_dev.txt
+index 72c7aff..3725355 100644
+--- a/requirements_dev.txt
++++ b/requirements_dev.txt
+@@ -1,5 +1,5 @@
+-# fixed version of pycryptodomex so pyup bot can send PR's on updates
+-pycryptodomex==3.23.0
++# fixed version of pycryptodome so pyup bot can send PR's on updates
++pycryptodome==4.7.0
+ 
+ # testing dependencies
+ flake8==7.3.0
+diff --git a/test/test_zipfile_aes.py b/test/test_zipfile_aes.py
+index 3af7bdb..790c18d 100644
+--- a/test/test_zipfile_aes.py
++++ b/test/test_zipfile_aes.py
+@@ -18,11 +18,11 @@ FIXEDTEST_SIZE = 1000
+ 
+ 
+ try:
+-    import Cryptodome
++    import Crypto
+ except ImportError:
+-    Cryptodome = None
++    Crypto = None
+ 
+-requires_pycrypto = unittest.skipUnless(Cryptodome, 'requires pycryptodomex')
++requires_pycrypto = unittest.skipUnless(Crypto, 'requires pycryptodome')
+ 
+ 
+ @requires_pycrypto
diff --git a/meta-python/recipes-devtools/python/python3-pyzipper/0002-pyproject.toml-only-package-pyzipper.patch b/meta-python/recipes-devtools/python/python3-pyzipper/0002-pyproject.toml-only-package-pyzipper.patch
new file mode 100644
index 0000000000..bac5314f35
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyzipper/0002-pyproject.toml-only-package-pyzipper.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Roos <thomas@roosesweb.de>
+Date: Wed, 23 Dec 2026 02:38:33 +0100
+Subject: [PATCH] pyproject.toml: only package pyzipper
+
+Without an explicit list, setuptools refuses to build when the source tree
+has another directory that looks like a package, for example the patches
+directory of quilt.
+
+Upstream-Status: Submitted [https://github.com/danifus/pyzipper/pull/48]
+Signed-off-by: Thomas Roos <thomas@roosesweb.de>
+---
+ pyproject.toml | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 44be4e1..e548e14 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -43,5 +43,8 @@ classifiers = [
+ [project.urls]
+ Homepage = "https://github.com/danifus/pyzipper"
+ 
++[tool.setuptools]
++packages = ["pyzipper"]
++
+ [tool.setuptools.dynamic]
+ version = {attr = "pyzipper.__version__.__version__"}
diff --git a/meta-python/recipes-devtools/python/python3-pyzipper/run-ptest b/meta-python/recipes-devtools/python/python3-pyzipper/run-ptest
new file mode 100755
index 0000000000..02c1782c21
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyzipper/run-ptest
@@ -0,0 +1,4 @@
+#!/bin/sh
+# test_support.py tests a copy of the CPython test helpers, not pyzipper, and
+# test_zipfile64.py needs several GB of disk space.
+pytest --automake test/test_zipfile.py test/test_zipfile2.py test/test_zipfile_aes.py
diff --git a/meta-python/recipes-devtools/python/python3-pyzipper_0.4.0.bb b/meta-python/recipes-devtools/python/python3-pyzipper_0.4.0.bb
new file mode 100644
index 0000000000..b3c43cd613
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyzipper_0.4.0.bb
@@ -0,0 +1,29 @@
+SUMMARY = "Replacement for zipfile that reads and writes AES encrypted zip files"
+DESCRIPTION = "pyzipper is a fork of the zipfile module that can also read and write zip files with WinZip AES encryption."
+HOMEPAGE = "https://github.com/danifus/pyzipper"
+LICENSE = "MIT AND Python-2.0.1"
+LIC_FILES_CHKSUM = "\
+    file://LICENSE;md5=071d2ac98270ded0aaee727c1d18f679 \
+    file://LICENSE.python;md5=c30da0578af74ac67958624d4efc9ad3 \
+"
+
+# The PyPI sdist lacks the tests.
+SRC_URI = "\
+    git://github.com/danifus/pyzipper.git;protocol=https;branch=master;tag=v${PV} \
+    file://0001-Use-pycryptodome-instead-of-pycryptodomex.patch \
+    file://0002-pyproject.toml-only-package-pyzipper.patch \
+    file://run-ptest \
+"
+SRCREV = "a814388f5a8a7b172ee2e2ca668fc33c7516e6bc"
+
+inherit python_setuptools_build_meta ptest-python-pytest
+
+PTEST_PYTEST_DIR = "test"
+
+RDEPENDS:${PN} += "\
+    python3-compression \
+    python3-pycryptodome \
+    python3-shell \
+    python3-threading \
+"
+RDEPENDS:${PN}-ptest += "python3-modules"

-- 
2.56.1


