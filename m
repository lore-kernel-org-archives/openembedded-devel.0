Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38708.1798270097875740283
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IzbzzqGZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so2044764eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270097; x=1798874897; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8RX0orTIIh6zee1H/zpiULnPeJxefqFrQxiaMJH9ODg=;
        b=IzbzzqGZ/D3bJYiRumWzNRkCjKLbAn57yu6Fymj7LR8k3DkglKR8CSUfryIIRV9Eyl
         4FptfpqLmxZLzGcFChhNcPqweBEGztIch7zd3o1YYWc/dyPoefo4yk4B1Ncumd1wBez6
         i+z8U6tFiQNwtrg2angm+Ai88xn9CRiguW8pG1r4JZ7R4ef3jvbivJLxr2d4m0yPFFNr
         Lt1+upbsRnRVSfh+E3kceFE50Dj06938imorbX3+J59uS1MmBCLKrjG1j8hA/ukgtJd7
         kl/H20qcsBDvBS4v0hpW3h7n+6sfXsoPQXiox6Cet4aGzSAlp+uP6lhIKmHbW6k9+0n/
         k0AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270097; x=1798874897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8RX0orTIIh6zee1H/zpiULnPeJxefqFrQxiaMJH9ODg=;
        b=btW+8OFPAXQ7hxx+YnbisDa2GzgsVG18bdco2yuOtKrqzC/sEKw3qXfTGKtc2ACyZB
         SS8siTwgKQ9z1levUey7BKRKhFUgowmJwP19L+foOSnBQCugyvo1fkAmhbmKRgPBOBdu
         1wvbznnrZAGyF4Lni7sTD98xY0bXQiEYXX/iYPN28dFtBf4/EhccvjutbE6EPAoTHLIL
         uRb9dK2LINDGlSK36Y+xW/4xPV+Aj3UPRy7DM2bnb9+O8X0T4WTpIeuYf6e10SpucLLa
         pOsWgrzdosq/5BYYp+6gqfpGR6ch5gCj/BEf3FjnsNWnFR4E+94wzOJookH5ldnse4PT
         p2Ag==
X-Gm-Message-State: AB4q+uHaVMk0pvmGMBBCIP3JghdDm+vixv/BxhK1Qx96WywFv1HUQH/F
	e8HaKWvkuKyTWe4yBv+LiYx6um1yYkKQwEZr7fMDKl6tVUG0v5/EZf7gzXeI4rh/8N4=
X-Gm-Gg: AZFdTZek3j+YIujKXtFQyHNwA7cW51c9ECokN611w5HEiC6xC0tYgpfQMTHET1OPEEF
	NiH/fADAla/ToXTEFElG09KkzfrVUZGVm7fj1YqjRotkzRUTqu5kUBNGhTvrOwiafOJVO2I4W5u
	8x8+xWAjkTy/KVTBsUJkBIhyHiFeGa4M4HK0c+j8QXk7hShbVGCgNULIyfrGd1XREhsvhewfMSL
	77hAoBzegJVGwsmLdylBlwyq31W5wSeaX2edxj9/rQwUoLDYi3oaGkPD3djjuejp8/R1wLa3fAb
	FfOMpT6PZYTWkMt9BI3vb/Iw+2iArm/h775JNmQuShHA1NsqvBVcca/miwJyMuFmWuHDkELoVLW
	c765KBPVZfUqR8i71pJXXPAzTYLPhhiFWft2agyFsHi7Dp13vsGtVReXtU874X9jX7vmTAW2pRY
	2g38mSECEoosehhXCykKqy2bkTLrAVnoxFOBMT66zA7f7vONha0anBb+dgezaTBZOhk2cqlNvHg
	Nc8UVXDfuOHcxw62AaoGkR/O7fAxaCRqm4NUp6DIsAkQfXltc1G5yAgHq+nG39RnoSkTlAecAI3
	jHZHUXhCXtXATbhctluzJ/10WgNxyUwITW3634IZfTWJ7zEZMAIKKtguo6T5ApYkkQYELrYoS1O
	XLJp9y82szn41mFN3x4lNdgQ1Pyb+Eaj9E3m5R9GJbKVUS3KuvIyNuobJBNczejkoY6bYSx2vIP
	v9Hgna69CAzQIcxDVYBk7k8S/DtdhmBW0ajH9KpHh5EN3hKR7011/HsuYug7tCoTM0b1VeBk9lY
	ymMQ9BKk0zcNRu2xhKWtctz3HyeoXEGSPTZ4XYPiYcz8pxuKnXvn1Zuf3VmsqlGqqiN/20u0sj8
	cxT3FZVb4HdGDsjIrGZRbs9Gtw==
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr20429959eec.8.1798270097033;
        Fri, 25 Dec 2026 23:28:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 16/22] python3-pyppmd: Fix the ptests
Date: Fri, 25 Dec 2026 23:27:53 -0800
Message-ID: <20261226072759.648047-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135073
Content-Type: text/plain; charset="utf-8"

Install the helper script and the resource module the tests need. Skip the
fuzzer, which allocates up to 2 GB and has a deadline of 300 ms per example.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-pyppmd/run-ptest | 3 ++-
 meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb  | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-pyppmd/run-ptest b/meta-python/recipes-devtools/python/python3-pyppmd/run-ptest
index 8d2017d39c..fdc96a5bcb 100644
--- a/meta-python/recipes-devtools/python/python3-pyppmd/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-pyppmd/run-ptest
@@ -1,3 +1,4 @@
 #!/bin/sh
 
-pytest --automake
+# the fuzzer allocates up to 2 GB and has a deadline of 300 ms per example
+pytest --automake --ignore tests/test_fuzzer.py
diff --git a/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb b/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
index 459ce59202..25d74694e5 100644
--- a/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
+++ b/meta-python/recipes-devtools/python/python3-pyppmd_1.3.3.bb
@@ -32,9 +32,11 @@ RDEPENDS:${PN}-ptest += " \
     python3-hypothesis \
     python3-unittest \
     python3-unittest-automake-output \
+    python3-resource \
 "
 
 do_install_ptest() {
     install -d ${D}${PTEST_PATH}/tests
     cp -rf ${S}/tests/* ${D}${PTEST_PATH}/tests/
+    install -D -m 0644 ${S}/utils/run_isolated_tests.py ${D}${PTEST_PATH}/utils/run_isolated_tests.py
 }
