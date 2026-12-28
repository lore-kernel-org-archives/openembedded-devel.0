Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25863.1798440329836296273
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f8/zCoXp;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8815016eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440329; x=1799045129; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HVhOJShwiprRzt+pjcIy/GWnCFBCrd6Ru1qKAfhlkfQ=;
        b=f8/zCoXpEIXLmIARqDnu6qDQfOZnCFrF8C6djkidQ8tBYmk57G6WojhtgDqXGC/1ML
         NQDsBIx/w4qK7yatecCGOERpslrlrpT2WSodfvRO+do6pGjdhfmwZGRhtm2gPF+Vz1ci
         kPAYDebL3s3H3hZ9Yulb+NRGVlGmcEk7txt6FPWpw/K5KJLRTieuJn8wVD3Oyq/ln8+X
         o2ZEZshr2nkjcpnJtonPkfo15ECH4Hil/UeSYsLnWgsRi+03P3zRIR4Wbeo0PSLsSq56
         WX8X7NZHt/aSanscnycNmZRhW/PY6u3LZyPqF4Sb9/1C6vO+i/bW+KEl2POlsLOSjRJ8
         LJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440329; x=1799045129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HVhOJShwiprRzt+pjcIy/GWnCFBCrd6Ru1qKAfhlkfQ=;
        b=cIayopgeCYz9e8Prb9SWPQXI7Icen5d17/lKgepHAZzwfd6ndmjhN8WfA8PWJN3fOC
         gV1TssAJIhebxKjF9Qr+mnz1XJ//o5Dy9pDZZDljThbJ2zIdcOun1vJeNGipExqIBxhD
         w1KDl9lg22xb7s6swjRVUy+ZHgdyIOGZmTASuk33YxzT6zDuqTlSSmHPoiqU1DeeGB9G
         IhdtaB6Ujpc2OGrj1zYZkMj1PdL2V638/rqPc+1o7R078/p6+hsvlUefsfIBZ6YNDrn0
         sP2T1scmsttm5Dn6DGUFO39ruIu7kYEcMztGQHuumov8Ju5SaaMzun8lEwDcMWH85t3M
         P2dA==
X-Gm-Message-State: AB4q+uEBHPlbLdH9xVbEntbmhxjrTiCZN3cTUAbJjSNrLCp+G0EjQ/R1
	v+DBu+NRHFaKW3N3bGTTG/WCRLJzQp4vPzbUk9IDdC88MtOTjax+x+WZYmBaxs/UM7Q=
X-Gm-Gg: AZFdTZdk7Nt2MJ3xCDpkk5ps9wb7wmUjsvxBh9ILEOfQlRJVnnvZDHqaqRgzYxOEjXu
	Xi0alUV2k62hXuL6Wd75MpCElTJSGyoVsRn3n3mlsqYnPn2x9S5ndC0ffAL4PnDqcoWT1iKosG7
	bO/EEEFTqNfN0ds2MlxdQXuBlQufK941L7AiEOeI/tGrtHItsSRhC2pJXvHVx/iQEPsQa4+pnj2
	2Aftdl+vM+dN2XLaGb6X3lO7YDADCZdMHkYG/Ea2rNnvy/0aTBlqXHNf6QpZpHCsc1MND5TNCQ2
	V6V/fsPsJP4OINZ3/mcLiLZNnnwLWQi+oGmFhVqfJgpZgVyfIo6t/aJuqQcoea9DsYVR7clighh
	IqYFj0g1NbZMmflk9GDQJOWdzAbVA3auNQRiXtR7MPi/6LHF0XzGqndXi4it3XXJsf9akdAQ1pD
	j/70xTF+Q223b+D8J385B0tQyIl8LfNSRWqkuHf24C16/yrp7rAgl/XtEVkCDCENnvOeUt2BoPu
	HmVXZpiYDrSwsw/VPqsEZ++k0ElrXxc69UJr+CI4vtrOlGdBgVnduVCvQ8E0rjDInWBEkgeWj8V
	RL2nmmabinQeLueJstfse/feZ6+k0VPuWvyKiygaVldOOswQ33hvqiR1RlB/TWUkBVnClQ4wSCR
	1LBasG00iOK9LJv2+GKVtyVi1Nbn7yNCdLvykYkg1JZ41J12k+e78RjHeKH1JKNrcHGgwSq1MSB
	3T02zcVC3FAEcqM0FM7F4djUxSmWvoIHRdd7YSJPqY7ACHcJxEKYeoohGMz8z21edIrR0N7iKlT
	kyuks+ypggIhWRTcKsK0BjULMnya4DsAamL+w4okG/VbDm5+RJr3NPHYSaS/r35TH07nnVLGqyx
	S1O5BTMWWUJUBV5IVZqKWLc+aQ==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr28192388eec.25.1798440329106;
        Sun, 27 Dec 2026 22:45:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/5] python3-striprtf: Upgrade 0.0.29 -> 0.0.35
Date: Sun, 27 Dec 2026 22:45:22 -0800
Message-ID: <20261228064522.1121585-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
References: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135127
Content-Type: text/plain; charset="utf-8"

Restores the active font when a group closes, no longer applies the slow
font table regex to the whole document, and adds py.typed. Data after
the closing brace of the document is now discarded, so only the first of
several concatenated documents is converted.

Add UPSTREAM_CHECK_GITTAGREGEX: the old "0.1" tag was reported as the
newest version and hid the v0.0.x releases.

Add a patch to drop the upper limit on hatchling, OE-Core has a newer one.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ml-Drop-the-upper-limit-on-hatchling.patch | 28 +++++++++++++++++++
 ...f_0.0.29.bb => python3-striprtf_0.0.35.bb} |  8 ++++--
 2 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-striprtf/0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch
 rename meta-python/recipes-devtools/python/{python3-striprtf_0.0.29.bb => python3-striprtf_0.0.35.bb} (63%)

diff --git a/meta-python/recipes-devtools/python/python3-striprtf/0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch b/meta-python/recipes-devtools/python/python3-striprtf/0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch
new file mode 100644
index 0000000000..c91248c20f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-striprtf/0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 27 Dec 2026 07:08:03 -0800
+Subject: [PATCH] pyproject.toml: Drop the upper limit on hatchling
+
+Upstream limits hatchling to versions before 1.32, because PyPI does not
+accept uploads with the metadata version that newer ones write. Building
+and installing the wheel works, and OE-Core has a newer hatchling.
+
+Upstream-Status: Inappropriate [oe-core specific]
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ pyproject.toml | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 8859de4..015996b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,6 +1,5 @@
+ [build-system]
+-# hatchling 1.32+ emits Metadata-Version 2.5, which twine/PyPI reject (2.4 is the max accepted)
+-requires = ["hatchling>=1.21.0,<1.32"]
++requires = ["hatchling>=1.21.0"]
+ build-backend = "hatchling.build"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb b/meta-python/recipes-devtools/python/python3-striprtf_0.0.35.bb
similarity index 63%
rename from meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
rename to meta-python/recipes-devtools/python/python3-striprtf_0.0.35.bb
index b0529b3a1d..8710973079 100644
--- a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
+++ b/meta-python/recipes-devtools/python/python3-striprtf_0.0.35.bb
@@ -5,8 +5,12 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7f34550ca55dff99b9d50c5b28f4c266"
 
 # The PyPI sdist lacks the tests.
-SRC_URI = "git://github.com/joshy/striprtf.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "6365066867a5d94dff6d2d534e01138d34550d45"
+SRC_URI = "git://github.com/joshy/striprtf.git;protocol=https;branch=master;tag=v${PV} \
+           file://0001-pyproject.toml-Drop-the-upper-limit-on-hatchling.patch \
+           "
+SRCREV = "3bf7d94328f54381b68ca38fe8a296e496d27232"
+# Skips the stray "0.1" tag from before the v0.0.x releases.
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit python_hatchling ptest-python-pytest
 
