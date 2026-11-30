Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28544.1796028432186836882
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bLbo5vpA;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a594d313a3so6657621b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028431; x=1796633231; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5RKSMWBROKw5ag/vgp+EyMrgG4mn+cWd0GeY7nSY9g=;
        b=bLbo5vpAyfYQt1A99PRmUvJSQ7AOSfM7Ou0DDyEcQ/jREUHkd7FR61Wf5D5APvqskk
         +MOT/El9myci8Ms2R6WnnCvmz08Iwzz3XAAsfl0gag70DvVxUyxuBSQwAW3vvdBIHydm
         zM10w2ry371cmngRgz1u2tMC+Nm94jowC1uRI2YWQHyV82iPOllpBvZxRIwbeKFQBvhF
         b7bQRRec2L7AVuaOFKBCDeh96A5HrQp63JlVFQc2UyPyzFa+WYemnVsLWfY9Z3+S6+W8
         wm+dKg9ZR0A7FHk1jKtgKjziwSJiV8HWDVShtPDA6ZMEt1Ch7RriGpWTtGTXDJMOskgL
         7xAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028431; x=1796633231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f5RKSMWBROKw5ag/vgp+EyMrgG4mn+cWd0GeY7nSY9g=;
        b=f54yRYa7R+WhIT2Bx2eRgUnjPqIm48/MoEo0Qaz7GF1Pvn/yD8Fk9rLITC2JO8K8Ej
         ozlpGaaBHW52GTelFIxkibdqf5Rh6dl+zsEuaR3ZmYlqGwKJ9ZRjt2u7UB48W5JlbKYH
         AkmyC37rVNXXEmB57dkbv5N7YxEPL21fuektphsNyJ667edTc4YYE//FiRqIs81NrTRT
         nyU2oOrTREU5ib5nW4Jfk/o2qT3DAbST3Lzi6a+rcHdCmqoogGJKVJMWfaWQUVy/i6Im
         Mt+pKest3dz1g4jnoQ7Yx3CL8YeKfKngqDDpbYwC6Eg3A2UgMNqX6O39EHxtdR/yqUZB
         iMnA==
X-Gm-Message-State: APuU4Z/eF5pw+cVFZtbzsuYAzIqiM66sexOPnvqTIhDhEzxYYEDwgLT5
	8cfImg1QFy2Dv32aod1Kw/nF29/yEJhg3m95YeaQ7lrDlYshjnXPPYqzTqWFM2qz
X-Gm-Gg: AZFdTZd5m8SRyHxVdirgyf8NW6MjSlOXuWWNoL/E/CYKzJfwf+Pq39Q8Le0/52cghwP
	2Th2lPN+PwfWP2IhHKrjhqRvC3KQNMfbInke8KsiLZlTRnrDCuPxJz8nDxp/wZKpIvxNAOHG5un
	nwZysmYXTOayDSIv7wfVxs3HHSeQ+9kXvBFiZ4KMsxGlPbspUQRusjDLLUtpKOuz4cAW9j54OX+
	sCq9tD+wE+ju6ipDxZ+KsLk8zKgy1vZDxNo5tQB4YMPKcHjcsbV2DOoNrR1ZuN6avoW2aIf/+Nv
	R9N80891V/DKBtk9oEgeAh6z2SRAuRe1J7UXr0BVNtRLAUEJ/IQGS5H8KKEPXiUALZ21W9PsAFX
	Y0OVXHBSGyij/r2yOwK7g68hgztR7Frk6fi66SKGNbxojeQLRWpLUOFkzkZG7vf9Mp7vUrhh5/O
	fhrefO0GJB4neFxODImKI7Z0Tlztef8m49HFnkFM4FIkfCj0ieaDnrXVTGwex4xm/p+xhBfqebh
	/zYwk5OL8XaSTBVsp1Hk8wf9dEPTa/l1JIbdsNzlgiB3XC5j87Ymu9g8V9QPdZ8FFwyytpkxl4K
	22/vGRdFfd7r3LqTRHh3CEfYu90iubOZRL3lAtXIql2C7K09qr2YkfXxlPVZ+UwWcqvofxB5fCm
	sBWmTp92MLplGNVaHP2APUv5KeZqZyAioMN2SoPFrAwE8uDjAo0UDbFgKc4VzLxTTdJyV1ATo7p
	f0/djaq8iZr67I+UMzDg0xbsiti3dUSCvlkhkFIMw3yWCBtuzHZEPYE0/vJJt8JjhAg5X7ZkYTJ
	k1t3/98Xp7/RkSd3FP4dZ69oh/9bgbZWrH9wM3YmqQiFVopMvgjXR5G0KT5GPpihGotKn0syIuG
	SeVd
X-Received: by 2002:a05:6a20:96d1:b0:3e1:9220:9d10 with SMTP id adf61e73a8af0-40283cbd00emr23388388637.35.1796028431538;
        Mon, 30 Nov 2026 00:47:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 25/72] cppgenerate: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:56 -0800
Message-ID: <20261130084643.1500716-26-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133462
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 930c5503f76c (2022-04-20) to c45f1c023144 (2026-10-03), 9 =
commits.

Adds an output directory argument to the generators, disables building
the tests (they did not cross-build) and sets the CMake minimum version
to 3.5. Drop 0001-allow-build-with-cmake-4.patch, which is now upstream.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0001-allow-build-with-cmake-4.patch       | 43 -------------------
 .../cppgenerate/cppgenerate_0.3.bb            |  5 +--
 2 files changed, 2 insertions(+), 46 deletions(-)
 delete mode 100644 meta-oe/recipes-devtools/cppgenerate/cppgenerate/0001-a=
llow-build-with-cmake-4.patch

diff --git a/meta-oe/recipes-devtools/cppgenerate/cppgenerate/0001-allow-bu=
ild-with-cmake-4.patch b/meta-oe/recipes-devtools/cppgenerate/cppgenerate/0=
001-allow-build-with-cmake-4.patch
deleted file mode 100644
index 419a9c0b5d..0000000000
--- a/meta-oe/recipes-devtools/cppgenerate/cppgenerate/0001-allow-build-wit=
h-cmake-4.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From c7df183e6c34171fc4ce316c049ce69e87ae38a1 Mon Sep 17 00:00:00 2001
-From: Alper Ak <alperyasinak1@gmail.com>
-Date: Wed, 9 Jul 2025 13:39:08 +0300
-Subject: [PATCH] cmake: Set minimum required version to 3.5 for CMake 4+
- compatibility
-
-Fix:
-
-| CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
-|   Compatibility with CMake < 3.5 has been removed from CMake.
-|
-|   Update the VERSION argument <min> value.  Or, use the <min>...<max> sy=
ntax
-|   to tell CMake that the project requires at least <min> but has been up=
dated
-|   to work with policies introduced by <max> or earlier.
-|
-|   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3D3.5 to try configuring anyway.
-|
-|
-| -- Configuring incomplete, errors occurred!
-
-Upstream-Status: Submitted [https://github.com/rm5248/libcppgenerate/pull/=
11]
-
-Signed-off-by: Alper Ak <alperyasinak1@gmail.com>
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index bec9d86..00b4abf 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -3,7 +3,7 @@
- #
- # Copyright 2018 Robert Middleton robert.middleton@rm5248.com
- #
--cmake_minimum_required( VERSION 3.1 )
-+cmake_minimum_required( VERSION 3.5 )
-=20
- project( libcppgenerate VERSION 0.3)
-=20
---=20
-2.43.0
-
diff --git a/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb b/meta=
-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
index 777fb2f0db..d64ddafc77 100644
--- a/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
+++ b/meta-oe/recipes-devtools/cppgenerate/cppgenerate_0.3.bb
@@ -4,10 +4,9 @@ SECTION =3D "libs"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dfa818a259cbed7ce8bc2a22d35a464f=
c"
=20
-SRC_URI =3D "git://github.com/rm5248/libcppgenerate.git;branch=3Dmaster;pr=
otocol=3Dhttps \
-        file://0001-allow-build-with-cmake-4.patch"
+SRC_URI =3D "git://github.com/rm5248/libcppgenerate.git;branch=3Dmaster;pr=
otocol=3Dhttps"
=20
-SRCREV =3D "930c5503f76c877b72b9ff8546353d6f422bd010"
+SRCREV =3D "c45f1c0231446f7634a6c521461a6585fa9959fe"
=20
 # Upstream stopped tagging after cppgenerate-0.2; PV 0.3 comes from the ve=
rsion
 # in master's CMakeLists.txt, so tags can only ever look like a downgrade.
