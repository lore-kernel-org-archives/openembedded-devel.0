Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8703.1798599042398002298
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gxC8AOyQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso14976145eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599042; x=1799203842; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1FkeWU0hbVRxyXgZSSJl2SU7G7mJaTCivgb+P/gCwnY=;
        b=gxC8AOyQa36G+aaq04epcb/PSUAykOx9kkB816pDHeJerj+UVgdF/om41B8z7xfFkJ
         zsnQoxTs/DWDWd18XmV46nmDRFk0YnbSZkGWp93KtWhGXd+0xJ/WqKcZOlpCwWYHnK5o
         /lx+OCFhUgdqOBKpmRMmrY/ZeX5Sl11vg5iYy1IavWAMC6lwzICPtRKG7UUl9Rd98UBr
         Co8rIwct2Xf8fqMR7oTHisk/9k6ETi07MTVtv+oB+zw7VwLOyVdojgGOpTlqsH+/QsVV
         yG6f1B0CE4FSUwfjVwG+etpNFFnpTC0AXtgZPZ0704ljYG6/dRwViuBCZErjkqgTJDD9
         JvsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599042; x=1799203842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1FkeWU0hbVRxyXgZSSJl2SU7G7mJaTCivgb+P/gCwnY=;
        b=yLoP0I50y4oAL4OSImKM4dBCldgg5Z1w6IuSb1E69dktwIZOky8Sga5wLla3fgUg5k
         WwXL0RLAiYZhLLAD20vgXkvfJlgWiBihic61GR/PEbeDm6woCPC7e05HDAQwI7KvV7DJ
         6Il/wnxj1N0iFdxTjDsgPHND4pwKQKalXB06AEMtak1hMlD+vnfFU7cFqtMdIrfYzYUc
         MGSI/BkUNDc7aUaJx/1K3esatXly1hkh2dKsu+WEO8W12kUzPtDGfa3an4SWKVVcN6/+
         EeMr2+n7nXaIbae3Ibi/Ce1ZNWiClyHO15yf+IpijZpg04EfnYBLmMpVDQMcnMkeeY01
         Tngw==
X-Gm-Message-State: AB4q+uGVsNpGf1UjyPP9cpwoP1sxObHdehR9Dhr/1G36K/xkwzY3h2BN
	RkhiIPXxGWxu9+Jpoz7y62pnfkV0OqfbkWFUZdNdPIsVRxoNvHRdVh6UXCYC4eQAihE=
X-Gm-Gg: AZFdTZeDnApp7XPonEAzY1uonSAlCOOGTw8V4mGZ8dKfVIWbVlf+bfXxbvXfrja/Swz
	AdDT3FWzsFjYjMvd6Ft6zpwwU2JEyYrNbk4ZteKpZgvH1jAUICriUr1Li8/SZaymfXawnZCRqJu
	0Yz4iRjbpSHR9t4NV8QXAAVnK6N1f0bEUeJclUONKuxFfPje8GgCj5XSt40zjU+dYhPvLWlngBn
	h4+zfIMLhURgX6FkATO39DOiYLlVkGEc7l0TbPMpTYSuhEs1or0K6lm8Bks0eQdInScNck93LrQ
	j4MnY4rM1pGMDaJXmsK4qsxf3n8KYUHjmy8O/KGdJMkiWrQHNh4cUy81fLY4KPhTEMwxwaLsmWj
	haeA29MmRUuuG4UpmMRRSVSY165Nzt3D6x1TNNT1IN/4mjNdHX+MrqD1LTZZcj3DsUstj7ZspSt
	nlFtvJZJUetuywhjh7ev06AwBFOT3oWW0oB94LY6tsmUDqQjcBhUod9EAFd+/Ra/J7W13a7FboK
	vx7zkdu/f8xNXhnmy5p7fvsDaGfJmTI5+GhbR4Z1DJJB2Yrru1CWRQc/utpUEFUsfSPGsI4R37x
	gILTg0XmVyWoEGutQKxmQO/csTbDLML6RANsWstnJ1E3PD7iBlllfxdZlnSsspfRmPlPpcPIKHd
	H72jgXP4CioCoFmcOgcpXI8XvcvISWYUApSOqadB1tQ5YkLvE/slvkE5JrrEUje6y3bHyi5gq4C
	lXiNbT+uZM+PF7MvlAY8BiEU9Vk72AMX1Rt5HTo5ljJPhihbns2WwjBmodbcIKJpF+qEKTMa1AD
	+wPJ6hWlWIqg6ruwVMQR4GGOZ9dbd4CZspEvBRpUVg6BVKr12BfCSMci8bL5VBs4AQtthRlZzOr
	mFlLJ0WMi4apMdOImw==
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr36947565eec.1.1798599041606;
        Tue, 29 Dec 2026 18:50:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/5] python3-scrypt: Fix intermittent ptest failures that depend on CPU speed
Date: Tue, 29 Dec 2026 18:50:35 -0800
Message-ID: <20261230025035.67221-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
References: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135166
Content-Type: text/plain; charset="utf-8"

The tests still have cases which rely on the CPU speed that libscrypt
estimates from a single small scrypt. On a loaded qemuarm64 host the
estimate can be far too low, and the ptest fails:

  scrypt.scrypt.error: decrypting file would take too long
  FAIL: tests/test_params_functions.py:TestParamFunctions.test_checkparams_valid

Do not depend on the estimate in the remaining tests either. With stalls
of 30ms injected into the clock reads of libscrypt, 18 of 24 runs failed
before and none fail with the patch.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...pare-CPU-speed-estimates-in-the-low-.patch |   2 +-
 ...not-depend-on-the-CPU-speed-estimate.patch | 105 ++++++++++++++++++
 .../python/python3-scrypt_0.9.4.bb            |   1 +
 3 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch

diff --git a/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
index bb48ca7eba..f5759e366e 100644
--- a/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
+++ b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
@@ -14,7 +14,7 @@ Compare with maxtime=inf instead. The parameters are then limited by
 memory only, so they are an upper limit for any maxtime whatever the
 CPU speed estimate is.
 
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://github.com/holgern/py-scrypt/pull/26]
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  scrypt/tests/test_params_functions.py | 4 +++-
diff --git a/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch b/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
new file mode 100644
index 0000000000..64ec3d5746
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
@@ -0,0 +1,105 @@
+From d4fe24452c9d312e50de86ce0af6b9ea6edd88ed Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 29 Dec 2026 10:48:50 -0800
+Subject: [PATCH] tests: Do not depend on the CPU speed estimate
+
+Every checkparams(), encrypt() and decrypt() call measures the CPU speed
+with scryptenc_cpuperf(), which with a 1ns clock times a single small
+scrypt. When the process is stalled for a few milliseconds at that
+moment, the estimate is far too low, and on a loaded machine
+test_checkparams_valid fails with "decrypting file would take too long".
+
+Several encrypt() and decrypt() tests have the same problem, and
+test_decrypt_raises_error_on_too_little_time fails when the estimate of
+encrypt() is more than 10x lower than the one of decrypt().
+
+Remove or raise the time limit where the test is not about it, and use a
+ciphertext of known cost with an impossible limit for the error.
+
+Upstream-Status: Submitted [https://github.com/holgern/py-scrypt/pull/26]
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ scrypt/tests/test_params_functions.py |  5 +++--
+ scrypt/tests/test_scrypt.py           | 23 ++++++++++++++++-------
+ 2 files changed, 19 insertions(+), 9 deletions(-)
+
+diff --git a/scrypt/tests/test_params_functions.py b/scrypt/tests/test_params_functions.py
+index cc53a90..c747b6f 100644
+--- a/scrypt/tests/test_params_functions.py
++++ b/scrypt/tests/test_params_functions.py
+@@ -63,8 +63,9 @@ class TestParamFunctions(unittest.TestCase):
+         # Pick some reasonable parameters
+         logN, r, p = 14, 8, 1
+ 
+-        # Should not raise an exception
+-        result = checkparams(logN, r, p)
++        # Should not raise an exception. The CPU speed estimate is noisy, so do
++        # not depend on it here.
++        result = checkparams(logN, r, p, maxtime=float("inf"))
+         self.assertEqual(result, 0)
+ 
+     def test_checkparams_boundary_cases(self):
+diff --git a/scrypt/tests/test_scrypt.py b/scrypt/tests/test_scrypt.py
+index 14747c3..cf9412a 100644
+--- a/scrypt/tests/test_scrypt.py
++++ b/scrypt/tests/test_scrypt.py
+@@ -13,7 +13,8 @@ class TestScrypt(testm.TestCase):
+         self.password = "password"
+         self.longinput = str(urandom(100000))
+         self.five_minutes = 300.0
+-        self.five_seconds = 5.0
++        # Limits depend on a noisy CPU speed estimate
++        self.no_time_limit = float("inf")
+         self.one_byte = 1  # in Bytes
+         self.one_megabyte = 1024 * 1024  # in Bytes
+         self.ten_megabytes = 10 * self.one_megabyte
+@@ -41,7 +42,7 @@ class TestScrypt(testm.TestCase):
+     def test_encrypt_input_and_password_as_keywords(self):
+         """Test encrypt for input and password accepted as keywords."""
+         s = scrypt.encrypt(password=self.password, input=self.input)
+-        m = scrypt.decrypt(s, self.password)
++        m = scrypt.decrypt(s, self.password, self.no_time_limit)
+         self.assertEqual(m, self.input)
+ 
+     def test_encrypt_missing_input_keyword_argument(self):
+@@ -127,17 +128,21 @@ class TestScrypt(testm.TestCase):
+     def test_decrypt_from_csv_ciphertexts(self):
+         """Test decrypt function with precalculated combinations."""
+         for row in self.ciphertexts[1:]:
+-            h = scrypt.decrypt(a2b_hex(bytes(row[5].encode("ascii"))), row[1])
++            h = scrypt.decrypt(
++                a2b_hex(bytes(row[5].encode("ascii"))), row[1], self.no_time_limit
++            )
+             self.assertEqual(bytes(h.encode("ascii")), row[0].encode("ascii"))
+ 
+     def test_decrypt_maxtime_positional(self):
+         """Test decrypt function accepts third positional argument."""
+-        m = scrypt.decrypt(self.ciphertext, self.password, self.five_seconds)
++        m = scrypt.decrypt(self.ciphertext, self.password, self.five_minutes)
+         self.assertEqual(m, self.input)
+ 
+     def test_decrypt_maxtime_keyword_argument(self):
+         """Test decrypt function accepts maxtime keyword argument."""
+-        m = scrypt.decrypt(maxtime=1.0, input=self.ciphertext, password=self.password)
++        m = scrypt.decrypt(
++            maxtime=self.five_minutes, input=self.ciphertext, password=self.password
++        )
+         self.assertEqual(m, self.input)
+ 
+     def test_decrypt_maxmem_positional(self):
+@@ -171,8 +176,12 @@ class TestScrypt(testm.TestCase):
+     def test_decrypt_raises_error_on_too_little_time(self):
+         """Test decrypt function raises scrypt.error raised if insufficient time allowed
+         for ciphertext decryption."""
+-        s = scrypt.encrypt(self.input, self.password, 0.1)
+-        self.assertRaises(scrypt.error, lambda: scrypt.decrypt(s, self.password, 0.01))
++        # Use a ciphertext of known cost and a limit that no CPU can meet, as
++        # encrypt() and decrypt() each measure the CPU speed on their own.
++        self.assertRaises(
++            scrypt.error,
++            lambda: scrypt.decrypt(self.ciphertext, self.password, 0.000001),
++        )
+ 
+ 
+ class TestScryptHash(testm.TestCase):
diff --git a/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb b/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
index 99d2f41507..aa3450c103 100644
--- a/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
+++ b/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
@@ -6,6 +6,7 @@ HOMEPAGE = "https://github.com/holgern/py-scrypt"
 SRC_URI += "file://0001-py-scrypt-remove-the-hard-coded-include-paths.patch \
             file://0002-tests-Do-not-compare-CPU-speed-estimates-in-the-inte.patch \
             file://0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch \
+            file://0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch \
 "
 
 SRC_URI[sha256sum] = "0d212010ba8c2e55475ba6258f30cee4da0432017514d8f6e855b7f1f8c55c77"
