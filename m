Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33402.1798233552179298141
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jFcHiqxW;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7217487eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233552; x=1798838352; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3JJDQO3YMs8G0aMmlWR37sf4jzBsgiWzbWC8u9hsrzA=;
        b=jFcHiqxWfQQaxHCGRfcYWcgmLNqqrhGflYhBy77WYebZ2xh3K4gAXNxPIaFXdyGfp+
         T3M9ZYA3A+PkihTIzxjn+cx9ZUtHukO3071abVhySiU0AQg0KqpBxJzOE29Wtre7jXic
         fnNw1ZKM650FX8FiXuFpRkK9XrSf6uuYBxPqZrncEMQuc37LlwBaFUCXArhKwmWrQ7hy
         3QTBfZ4xO3AeRyvjH71IPhd9Ms8CKfEr0MJVdhkOvwWEYQQluqbi4jUbV4ZwJnIe2RtS
         YhPgqzL/xAFyOi8fwFfUsOR/QDnHZBjmQE3lVs4lsi4Cz/0AgRTH6v7sCxIr/IypcLWc
         fg6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233552; x=1798838352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3JJDQO3YMs8G0aMmlWR37sf4jzBsgiWzbWC8u9hsrzA=;
        b=t0JvFWsbtMbNPFlyAznZ4/JNqxVBh3LM4XAbJUqszIoE62Z6Bnvs9ezwOl4MtltZzz
         cz54tXz0qxlWFMwRkEoc9a/AW+1opPoU+Dk0l/wUv62TkWRGQWWPzZP/Bp+LFoKpaxF1
         Ml1dS7Mr/0EOLAidc1ZY0PrwkYoXIEbFMEzNfdNsViJ0QfAEfz7cnA7MJbsZX5l6sQ9k
         Gd1K8kTB2wBLEWbFMvfKZ3Lb+CALmTsuOo613cxkK170/7gJy4aZsUCrFM4ZSudTyoQk
         22sAWXhrnQ6dTnrwoTNt3RMQf3sQHlQG5Zj15xbfr6sR9Pv9AuDzla/JJeK5llHyVBBI
         xC0Q==
X-Gm-Message-State: AB4q+uFhtrs2X2LCpkTcHNTVR4kF2hJpssPKjazz/I9ZxLLqn5vURRx2
	859vgWVsOkwdepCnoZOKwGJLlZu2RzfBfywFfUbov2RAs9VgARikA40CDqDHxQ/jBxk=
X-Gm-Gg: AZFdTZfRScMw7d+TBXgAf6/XIFh+psLAyjY64aoOPlRFa1elrLKTa20ZfeyL6st4hhA
	rUUMcalU5dFj6ixD+BxF64j7HZr1X9/qZRI1jO8wvnnD4zOUNBmS6QcmEaNGZfQq+7mnsbabZua
	Ry1qpMpJSeDAAUompzpkykKvYyyNgl47w+KJc6kks9gH7kfBhhs5PTc0s7ipu6di+ogB0+Sq/Cz
	HJCRDfWplYiJGD7QICRcP7DEjh01gPzD6dkorscdkB2VMMnDle+SVVLeHIaTYyGm13bF7VQG64j
	liQdZU3ppSiZ7NzX9/+JYhnQyPpv7HLhFIQ2TBnD2HjVNiSsVHAMXp/nPsup3d/hkGbD+31Sr3a
	tBhilou3kHZLNKXK49EJ9VRx/GYFF7ZGM3gGDCogWNqsZvMy+klYgQh5xohw+szdOAlrejYvzhe
	ZMKrkLY6bD1QzZ52F8l1mqmO6ibqdsR8WKmOIlA51Rwc9MCotvKCflkbcjzl2dZeKkWgX+bG+Ra
	wSA5kOYddPqMwpOkekx2YsGLHEyY8i9gdC5+z4Drp3n5nYHu1RKuF308WJ+wxnZx9pXfoiElBiV
	7a1wm4DdDLmcM7H6PFTFTJZ4oulB1d3EEawmJ6eD35yDVRJ/Q1+c27V6ZaV799Zx2NLBxijg5HT
	4htZZDexgTwDAWWhgoBG264c04ZHp6RPo3NrfVV6WYdOm6Ql4RQMgluOe3GqF/CzmBri4mr2K+u
	RWrAG2/aIVewokPRU3m94IldqvEfYcKoh91rwDTBt98niKRv2sUJAzD0LhtJNjW9HvI/+NytEb8
	XZXKzXXJVI1k1dktc5w4zzNuCN1uTNEYmjQ5mk4ZIj0xetSicrrmFqmEoBYehwqF+Lb7C+R3iZ5
	SgZy9brgmUuJ8My/OJcMVyTpDzGVW0QQcTrKL50DgS3/+TU=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38b181e9f53mr18217331eec.1.1798233551458;
        Fri, 25 Dec 2026 13:19:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 6/9] psqlodbc: Upgrade 18.00.0009 -> 18.00.0010
Date: Fri, 25 Dec 2026 13:19:00 -0800
Message-ID: <20261225211904.3868210-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135042
Content-Type: text/plain; charset="utf-8"

Security release, fixes CVE-2026-159032 to CVE-2026-159039:
- SQLSetPos could update or delete the wrong row
- connections without TLS or to another host, and passwords in the debug
  log
- access to a large object other than the intended one
- buffer overflows and crashes with very large or unexpected input
- wrongly resolved MSDTC transactions
- buffer overflows with SQL_C_DEFAULT bindings (incomplete fix for
  CVE-2026-136512)
- memory corruption when threads share a connection
- out-of-bounds access, use after free and double free in keyset and
  scrollable cursors

It also changes some behaviour that applications can see and adds many
regression tests.

Fix the ptest setup, which the new tests depend on: our ptest patch
pointed the Unicode DSN at the ANSI driver, so the wide-character tests
ran through unixODBC's conversion instead of psqlodbcw.so and failed, and
desc-threads now crashed. Add postgresql-contrib to the ptest RDEPENDS for
the lo extension that lo-type-lookup needs.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../psqlodbc/files/psqlodbc-fix-for-ptest-support.patch       | 2 +-
 .../{psqlodbc_18.00.0009.bb => psqlodbc_18.00.0010.bb}        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0009.bb => psqlodbc_18.00.0010.bb} (94%)

diff --git a/meta-oe/recipes-dbs/psqlodbc/files/psqlodbc-fix-for-ptest-support.patch b/meta-oe/recipes-dbs/psqlodbc/files/psqlodbc-fix-for-ptest-support.patch
index 140342d5ef..b1be311eb0 100644
--- a/meta-oe/recipes-dbs/psqlodbc/files/psqlodbc-fix-for-ptest-support.patch
+++ b/meta-oe/recipes-dbs/psqlodbc/files/psqlodbc-fix-for-ptest-support.patch
@@ -45,7 +45,7 @@ diff --git a/test/odbcini-gen.sh b/test/odbcini-gen.sh
  outinstini=odbcinst.ini
  
 -drvr=../.libs/psqlodbcw
-+drvr=@LIBDIR@/psqlodbca
++drvr=@LIBDIR@/psqlodbcw
  driver=${drvr}.so
  if test ! -e $driver ; then
  	driver=${drvr}.dll
diff --git a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb
similarity index 94%
rename from meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb
rename to meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb
index 075a59e5f7..b873c473a2 100644
--- a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb
+++ b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0010.bb
@@ -26,7 +26,7 @@ SRC_URI = "git://github.com/postgresql-interfaces/psqlodbc.git;protocol=https;br
            file://run-ptest \
            "
 
-SRCREV = "cc1572048341f47224c5892101cf758e180f718a"
+SRCREV = "200118da20fb62e7143ead56b74302079dd017c7"
 PV_WITH_USCORE = "${@d.getVar('PV').replace('.', '_')}"
 UPSTREAM_CHECK_GITTAGREGEX = "^REL-(?P<pver>\d+(_\d+)+)$"
 
@@ -60,5 +60,5 @@ do_install_ptest() {
 FILES:${PN} += "${libdir}"
 
 # The tests need a local PostgreSQL server running
-RDEPENDS:${PN}-ptest += "psqlodbc postgresql diffutils"
+RDEPENDS:${PN}-ptest += "psqlodbc postgresql postgresql-contrib diffutils"
 RDEPENDS:${PN}-ptest:append:libc-glibc = " glibc-utils locale-base-en-us glibc-gconv glibc-charmaps"
