Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25855.1798440319117200624
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q1fv8F3f;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d1f92f073so2266250eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440318; x=1799045118; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vAnwIsbcuWTwMddTdISsNi2zyWuNVU2GA7NTh3Phcnc=;
        b=q1fv8F3fHW3EPFu5fOldgNYqmCdcuEikGg+3PA1G6HN+kw5GgOBUCTZKEUDnMpJTJb
         P2NM87+c1CvBU8uoZBW4hHfAPdUrbe1Ad/fIk9JbfY/1YqFJhXXUoP7J3idjvvxFCW2b
         1qjsKy41dRcQjAj61pxLxbbkJBwt3nD51QhvluIfPskJvjwa1SzAfl0IUDA+QpWVpxoX
         JBycsKYHWKzuetTTcT9VLIm+exvxHOXj5mdzXwO/n2TbpENcONzqEgdFbEj4ZiuFKZBc
         LVdgWJEo7yXcQC3KAdnxmDEgvvTUxGY9200Qz7MTwSz7QJwe6Y+CxX50xj3h8rs4R9t5
         6SIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440318; x=1799045118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vAnwIsbcuWTwMddTdISsNi2zyWuNVU2GA7NTh3Phcnc=;
        b=Z1OgdoYoOSDTJAMoJr9UQclAD6Co8vWTB21SOG4fue7jiynyTDvNZJO8W8rAmPtmOt
         wuFKKtSf+whkh3Jq9J+VV+yafPIyiuOlkm3YRllbKNbEAlSrssWBCad2OI94GD1vJ/TE
         SfIGDzHrcLo6yhm3zTmqMtPUZ6jQygjJj7HFzY9pVBcZU6FiExhjxLcwwEPVfMeHY9di
         HTUYJWzaIsNaF7XpFIrG0vGhX4x96R2d5G7BYWBsTjMTWqmIxPyc2/OXAEE5TQvbUcjA
         N1XFBgfhZ60QoEdwo9060tVcHPvt4HPIVzzXNijfLSVyxx2jxeFNUKzgd7qu210Movyw
         tZ0w==
X-Gm-Message-State: AB4q+uHBSVjWDx1fPwMMouo/cV0BpwN9n2pZQs4tWZQngQrQ9zXZC1T4
	JOq5IvVE4W9nU98lRZx4ruHdHwfX9L0ELj5vby3ioKgQGGW+oIhv/Onk0IXPgpzFD1I=
X-Gm-Gg: AZFdTZfdek9Ida0Hw71SWd+uXfZ4PFw0CeN+8RCSK2v07S1bBzHh6m14PgLA6UQ9wbP
	uoe0gl9SJSkV2tCl67x3Agaljc0qtz0UA3IoAtI7G8KrkDXxDAgg/OQ+jcpZP8nNVlTuugvn4sz
	FSDCIcjOXdkQZytgTbV9k8ifcIf71FBTUPbOmTue/n62UoSWEpmtDWf0OJmlqoaHOokt7IlfN9X
	bhgpmE+Mx5u1ula/1Z5FJ/n7Gltk/MrrQk/YONPJJQ9dyZw76+u6eZCTL6bubCjvVg07b803lno
	46rjvLpDkJTX6o3iMpXh7RpR37mJOf9nwI+uPJcUSy/MmkSxsk/BZZu6mP3CZ5U0NW9ktE1RhbG
	d8bh9j6HW8nyGnNJslAWnpt6xtM8PCYrYjrt86WIoB46t+TC4kANFjTf9V78bGMM3kRa3Ljlc/A
	2vpSq+ciPUunzod/rgJrOcIjZptRzj2/rD+g7oWD6IKA2L0lFn6EJza6QM4c5lMrWRUKuakJ7EQ
	mWUF2l8DzN7b99/qSEQloqREBdCd4aKgUcgXTPHzgFyTxGuefEywnWHuhvFJcljPXxvR7hXocB9
	kGv+sOhFM3xT26EFn07xnXbMNTTCXEu5jiRSJdpDNpNnQjcsZqdVl5u0HN0n51asaooqWjMTgwA
	y7zIvqcH6PJCrICxD0Pn6C72Iabn4iFOECjIKs8DPlCsQUK4sH6ZB+Cy+Q0t2Ci20Le0ojZrogw
	PzUXpa0lsOzSfNWmtaiyqZ8Bec6+PBsSmkSX+xCV2ERhCdrKgU8WlKpQqNVfSllkaWPnlxWS2mM
	xFGyGEg3imcOTZXhWJ6pznaEfna3eKQGyYOf1ZVaDhU+9ZXM+azwjKwuVAURJjMe5B+3LWJtM/G
	rdv6BsUymkioGVQDE5gUEYDLCg==
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr20549968eec.14.1798440318446;
        Sun, 27 Dec 2026 22:45:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 6/6] python3-scrypt: Fix intermittent ptest failure in test_pickparams_low_maxtime
Date: Sun, 27 Dec 2026 22:45:11 -0800
Message-ID: <20261228064511.1121146-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135118
Content-Type: text/plain; charset="utf-8"

The test compares the parameters from two pickparams() calls, and each
call measures the CPU speed on its own. On a loaded host the first
measurement can be far too low, and the test fails:

  FAIL: tests/test_params_functions.py:TestParamFunctions.test_pickparams_low_maxtime

Compare with the parameters picked without a time limit, which do not
depend on the CPU speed.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...pare-CPU-speed-estimates-in-the-low-.patch | 38 +++++++++++++++++++
 .../python/python3-scrypt_0.9.4.bb            |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch

diff --git a/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
new file mode 100644
index 0000000000..34c132d53f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
@@ -0,0 +1,38 @@
+From 0b9d68ad900bbb64c524f0ece0a78ad6f6f6ca12 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 27 Dec 2026 14:52:19 -0800
+Subject: [PATCH] tests: Do not compare CPU speed estimates in the low maxtime
+ test
+
+test_pickparams_low_maxtime picks parameters for maxtime=1.0 and for
+maxtime=0.1 and expects the second set to cost no more than the first.
+Each pickparams() call measures the CPU speed with scryptenc_cpuperf(),
+so when the process is stalled during the first measurement, the first
+estimate can be more than 10x too low and the test fails.
+
+Compare with maxtime=inf instead. The parameters are then limited by
+memory only, so they are an upper limit for any maxtime whatever the
+CPU speed estimate is.
+
+Upstream-Status: Pending
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ scrypt/tests/test_params_functions.py | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/scrypt/tests/test_params_functions.py b/scrypt/tests/test_params_functions.py
+index 55789ca..cc53a90 100644
+--- a/scrypt/tests/test_params_functions.py
++++ b/scrypt/tests/test_params_functions.py
+@@ -23,7 +23,9 @@ class TestParamFunctions(unittest.TestCase):
+ 
+     def test_pickparams_low_maxtime(self):
+         """Test pickparams with very low max time, should choose smaller parameters."""
+-        logN_normal, r_normal, p_normal = pickparams(maxtime=1.0)
++        # Each call measures CPU speed on its own and the estimate is noisy, so
++        # compare with the parameters picked without a time limit.
++        logN_normal, r_normal, p_normal = pickparams(maxtime=float("inf"))
+         logN_fast, r_fast, p_fast = pickparams(maxtime=0.1)
+ 
+         # Faster time should result in lower security parameters
diff --git a/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb b/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
index e597e2ad06..99d2f41507 100644
--- a/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
+++ b/meta-python/recipes-devtools/python/python3-scrypt_0.9.4.bb
@@ -5,6 +5,7 @@ HOMEPAGE = "https://github.com/holgern/py-scrypt"
 
 SRC_URI += "file://0001-py-scrypt-remove-the-hard-coded-include-paths.patch \
             file://0002-tests-Do-not-compare-CPU-speed-estimates-in-the-inte.patch \
+            file://0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch \
 "
 
 SRC_URI[sha256sum] = "0d212010ba8c2e55475ba6258f30cee4da0432017514d8f6e855b7f1f8c55c77"
