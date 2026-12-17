Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17783.1797503792177783078
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PxNWe609;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so1193502eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503792; x=1798108592; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPXWcLg12B4qdcmqMzer6K6mFQ15BFPsodi4LJFXS+A=;
        b=PxNWe609/oxo9m6YrolWJuwiaMVwFJE8nfx5Y/ZYNAPlr9onc7PK0UVv2IDfj01mz/
         lf4H6Lnhcsgf6J6xQ/0t0DBxoWVZlk4s8fAKsO9sud5G9QVMd+EW/lmMx65dmW4e2qo9
         Kl15A4NKCE9xNBpJ6jl1VilOhxU4SF4ddAR9HjCZlyhcYIhPhGLssjJvjbB7wYlOb1zx
         AeE1Etd9xqT2P5/xSSvMEP924u1zhskVtunYEGUId+Bq1Uq0O7lB0QrdcAtjPyVVHjNb
         9KSZk4jDtsHDXF1UOHWp3ICMRAEfFhwrhW565Hbki5u7niFlTVHaZZNV0JHoHU9nqarg
         47sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503792; x=1798108592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPXWcLg12B4qdcmqMzer6K6mFQ15BFPsodi4LJFXS+A=;
        b=HJ0izorf+SbBRTuYo7MHEEfImBNcly0Pz2yZcOaP+LnRJCPLSe5CsiLxRXr2lwxvUH
         3T9fH8DnxWyEo69d8j2TiyrDxEbJm7iyaPZlyBFy0kcpL/IYZdlHDTdU1jCydrkbAzz4
         m1zGF4LcJXkbyQQBoKgzzPXp7ky8DeAo+FsqZJD5VyNsfGR+WJ6SFpMSxEvQ4RiU8T4o
         J8o/M7sp/DCNEWNFl4S+dmu29XlZEouGHMcefkRZzhDHKkjmFbXoXbZES/L19RmH7kqh
         HCGMi34aQ01H7p/NCn17VxD8g/hkvh8PlgGeNe90qEZZ5dhrvnIme1pLMLTZ5NcWh0RR
         lB7g==
X-Gm-Message-State: AB4q+uEfUCtbeq64Msv8lVPtHRqKFZbu8J2CG/yBJUMusBa5zsBVzupV
	c3pP3bNs84GW27SbBKEWjx8cmUV5ZQBfm6i7siRIZL3Sb+ZVSutgoQ6mXd8rO5p24gE=
X-Gm-Gg: AZFdTZdQeUye5JiDogsOxmNZbtreKVzMVsSedQDgnS6ACVVCkzKp15TQpo5PTHgbykG
	34dAVL9gonHNFbs46BjfYU4K9ChRnm9sOR3gP/LPtZ89Kv4mGVihk+8N8j6alKJswCsZRCOT+LF
	xASaEYcrrkoEKyh1oGhP5aDQape7A/8DMJIrWWwSCX2sy/jmHUkC6mDW5IepUFWLSw0SFv2duVC
	aCXwDL9ZnKL7Q/Q/yJEFjKkf02TX7GsxSXH6yLMARzwJ5W+c0uEDW6ULCLIFDcsdWa/Kxx1tLZ/
	2R96esnjeqB98DuqoPhur9anEcPWvnnXlk/QKOOduy7oxUUDMIxAJ+aAV090NowQWgz7f4PC5jY
	7qrhLCetGM9lem8AwdW0hmelPDs8cY9J2UZ79DsB82sbW7fRDdUl2T1V1fk8dFXHQQhpDZFsP+2
	tNMvVtNg9/LQp4kB9ksQwnjoOZrDoSkwN5UTchhg+tW3E3fPajGoeUpkynL8JCt+a1xgsrJE+xJ
	Dm5RmTK86yLc2E/MJVkYC4tm+zzEsgnmgCp2LZIvXSNnN2Ga9sgLSdrD8+MJlBNkAJkyoC2txPx
	ub9CNY8QLHHn+9NKSrI1JLSeA9loHnp44UuWi95PTAPu1x5OZ+C5/x4QzhoZ76AzW2rnHOW0DJf
	l13U5TTwLhCnt7XyiiibZ0zoRB4cMHvW69cbeNKnrjssmDBBwu/Wp99zbWbfd5dEahs/W19p+EX
	7IjFkuGG0OP2zVAQZI9wgtworv7KJtXljoBKDfaTK8JIrVB4H84IEsRNCcbKbVWII67irNrBLrw
	76SCRRQSOmbWJHjkUmuQZrmUod93s5MquEoCQeFcCyhdbxXblH1CQ2ZLWN0ggOFYz+qp+dJ+5ay
	jWFpOdTnunqcjv4+M/0VuvBXKf0KyHF7P7hhFzBFV0qAgWxk
X-Received: by 2002:a05:7300:8c15:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a725b3181mr1965470eec.15.1797503791380;
        Thu, 17 Dec 2026 02:36:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 17/30] python3-portalocker: Upgrade 4.4.2 -> 4.5.0
Date: Thu, 17 Dec 2026 02:35:57 -0800
Message-ID: <20261217103610.603544-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134583
Content-Type: text/plain; charset="utf-8"

Security (GHSA-w39r-ch5m-2r69): BoundedSemaphore defaults to a private
per-user directory (portalocker-<uid>, mode 0700) instead of the shared
temporary directory, and PidFileLock writes its PID through a random,
exclusively created temporary file; read_pid reads only regular files.
Processes on 4.4.2 and 4.5.0 no longer share default semaphore slots.

ptest: three new redis test modules (test_redis_departure, test_redis_hardening,
test_redis_own_ping) import fakeredis unconditionally, like test_redis and
test_redis_random_sleep already did. fakeredis is not packaged, so remove them
too; otherwise pytest stops at collection and no test runs.
The new test_read_pyproject_version_reads_the_real_pyproject reads
pyproject.toml from the source tree, which is not installed; deselect it.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python3-portalocker/python3-portalocker/run-ptest       | 6 ++++--
 ...n3-portalocker_4.4.2.bb => python3-portalocker_4.5.0.bb} | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)
 rename meta-python/recipes-extended/python3-portalocker/{python3-portalocker_4.4.2.bb => python3-portalocker_4.5.0.bb} (79%)

diff --git a/meta-python/recipes-extended/python3-portalocker/python3-portalocker/run-ptest b/meta-python/recipes-extended/python3-portalocker/python3-portalocker/run-ptest
index dc3c910109..7fc900de91 100644
--- a/meta-python/recipes-extended/python3-portalocker/python3-portalocker/run-ptest
+++ b/meta-python/recipes-extended/python3-portalocker/python3-portalocker/run-ptest
@@ -1,4 +1,6 @@
 #!/bin/sh
 
-# reads portalocker/__init__.py from the source tree, which is not installed
-pytest --automake --deselect portalocker_tests/test_optional_redis.py::test_redislock_stub_import_and_raise_in_process
+# these read portalocker/__init__.py or pyproject.toml from the source tree, which is not installed
+pytest --automake \
+	--deselect portalocker_tests/test_optional_redis.py::test_redislock_stub_import_and_raise_in_process \
+	--deselect portalocker_tests/test_version.py::test_read_pyproject_version_reads_the_real_pyproject
diff --git a/meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.4.2.bb b/meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.5.0.bb
similarity index 79%
rename from meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.4.2.bb
rename to meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.5.0.bb
index e528ec1541..e82456a634 100644
--- a/meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.4.2.bb
+++ b/meta-python/recipes-extended/python3-portalocker/python3-portalocker_4.5.0.bb
@@ -4,7 +4,7 @@ LICENSE = "BSD-3-Clause"
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=152634da660a374ca18c0734ed07c63c"
 
-SRC_URI[sha256sum] = "7ac85bb2aa3c7873bf2ac72586fc6154afa4671ac786994a16617a6b7ccb3e5e"
+SRC_URI[sha256sum] = "80a98b111507da89685729816248e2d52e29fa78fd2523ae1b64b55817690fce"
 
 DEPENDS += "python3-setuptools-scm-native"
 
@@ -28,7 +28,9 @@ do_install_ptest() {
 	cp -rf ${S}/portalocker_tests/* ${D}${PTEST_PATH}/portalocker_tests/
 	rm -rf ${D}${PTEST_PATH}/portalocker_tests/test_combined.py
 	# the redis lock tests need fakeredis, which isn't packaged
-	rm -f ${D}${PTEST_PATH}/portalocker_tests/test_redis.py ${D}${PTEST_PATH}/portalocker_tests/test_redis_random_sleep.py
+	for t in test_redis test_redis_departure test_redis_hardening test_redis_own_ping test_redis_random_sleep; do
+		rm -f ${D}${PTEST_PATH}/portalocker_tests/$t.py
+	done
 	# test_readme.py runs the examples from README.md
 	install -m 0644 ${S}/README.md ${D}${PTEST_PATH}/
 }
