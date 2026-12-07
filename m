Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12781.1796634889638379038
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Au0KPcvZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so3239994eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634889; x=1797239689; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwNnAJH8tgV+2fMCxJfHSjFOBIQHWlrq0tCnz/cUnXs=;
        b=Au0KPcvZJRo3rAcX70qIDHUQc503N0w6JAnbL7QtGqANbb2qwUCPUEV3Yy9S9V6cMH
         3qMYyHual42yfMq/h59BPFUyKXHLI3uYHk7kzB7zU8EdEiZ9T5DT5ZNQB26QO5U4gqDU
         AJqFf73ErxIGM8BmXaNnhlOTSREKkLdJ5grYYLDQHn+3BaXvNZLe2SLgnuOc/uoDvw1a
         xeQ5bWJK5/qWpImmlN143uVhlzUWjw1xu/ugZe+P0raBzZA27EaCNcQwb+to4wkL08Mp
         yNX6yKpjpwYcpS/BjVCRY+XNO3Dcb8uNlq1Wgf/3nVAex8/cFz5a2Mj16n3YxVm3gh/O
         vvrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634889; x=1797239689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwNnAJH8tgV+2fMCxJfHSjFOBIQHWlrq0tCnz/cUnXs=;
        b=P2IS3nz2GaOms9XwoTo83McjSwrocWYb4glOR31BYcg/lqNZGzz+KDSvmYQE75uouD
         1MacHm3xvIrtys+zH+O5UV37XwoZ/CuFEJlAlOHBBgyBYb57k86RMcAog36cFLBHl3qN
         4aAr7ue91rjbL/GMBXxR5z3/gxABaxkYms/t8LbLTkKqsda2PdoNXWXLLvy5TocNDqa0
         R0RQ/Lg7GdgqBlJ73xPmw6ECIaKc2CcdIApE0jQ5rMvLmmw+Y6P6/+HIFVRpO6JqLWsa
         bxrAPa/+jlymR9uhvumSgQIljKJ8ddSU/Uu9p+iq+CpANXxFm4zwZAQ/cxV5XlplXUKS
         45hQ==
X-Gm-Message-State: AB4q+uGtDYSLViCH3NExi2sChuZfEfI5bRQpHmWmlHqrQL+sy81zrw1C
	op2xVKWACZEZfMh+qrTUY+SLzGe6TqnrER9p/FEQQknvwbIeq8qM5OGrZzb3b6gmEF4=
X-Gm-Gg: AZFdTZee95XEwSpE4oHV1p3NeHvqULdf4gUjrS9/jW9Kh83UhaNg6Ag9fbiO/P+Ngyp
	KxZ7HByEfU9gcSK6yA0RfzXHKkghdrBMbtgu+WHk4LDK1y3eV8xM6o7SgR9Vu10hD+nqaZNyoZG
	aM6QDiO4du/9S1JHOveig9z5Ms+tJXlatuCmmDWptLCEZFQTs4UXCYC4tCh8Jvdkih18Txyni7S
	ljY0pUpz7VdITtW5hABpv37Pji4ul9DypzbyPWLx2MsSAK/ukyFhYfiTocvbZhmjRi/n+dBNTpu
	RyxVbel2ezcdiF5r+rn3x3nPqQp8Og7EWSKDsHuPLsf5gZsxHDFtCMxS3iULMBiH9Qs7g6BE95n
	9LrFFGO6jXZkJ2H/LyjYJM9kP172L5L6BS+7nEe8PQ3Uyhxvo0nZf0PTcqXeOeurM6DeSupvg4k
	LzIbCYSnCw0yMejlGTdjr2yeQd7BBpNMJoEJAgf+1UYOVCohPWMydtv/pfL6x38C+ey92PTY8di
	kSLHageFw5Co3mLvhjPHe2CM46IL4MC2uWF3xQQuHo0Np3rQPjESwzQPZ9pljOJokWKhz+njUYc
	Dfz7gotye8DuY0ZqA/x19rif9LruZ/m6rvDIx3I6g8F3/4dC6a5PwabhW7bTaM+sZJWE8Gorg3l
	eHHSQMIRGxmseRHj3JdI4plfChqcb1/h/wlpaIZV8VNy2IwwgrfLuMDYnzUTIpYVhGyX9XvZG8+
	ohf+idMrG/4THQFF/p1i0b/ntcMIQvTKNpxDCsch/Epsa6U3SMtoqUlMg003o2aRDvaX/gsn7Fj
	C4Xw893NzqJ2rvBh6FpmCkCuzNDgoYrUpwhLxZXY2hpSgAN1200gDQ7ra5uc4VJLUTEkHl5xDDF
	4HjiAw==
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id 5a478bee46e88-387521653b8mr9837259eec.27.1796634888800;
        Mon, 07 Dec 2026 01:14:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/5] ctags: Upgrade 6.2.20261129.0 -> 6.2.20261206.0
Date: Mon,  7 Dec 2026 01:14:41 -0800
Message-ID: <20261207091444.3768187-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
References: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134179
Content-Type: text/plain; charset="utf-8"

- Python: read f-strings with multi-line replacement fields; Cython
  keywords are soft keywords now, so they can be used as names
- main: reject an unterminated %{...} field name in --_xformat and exit
  on fatal option errors before the interactive loop

Add UPSTREAM_CHECK_GITTAGREGEX for the p<version> tags so the old
v6.x and versioing-base tags are ignored.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ctags/{ctags_6.2.20261129.0.bb => ctags_6.2.20261206.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261129.0.bb => ctags_6.2.20261206.0.bb} (92%)

diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
similarity index 92%
rename from meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb
rename to meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
index 6ad6cf9dfc..3f934e70ef 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261206.0.bb
@@ -14,8 +14,9 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
 inherit autotools-brokensep pkgconfig manpages
 
-SRCREV = "cebc2f6adda1d51f085d03e53a4e837e872e68c4"
+SRCREV = "1b84475240138d3d5ab869742551657e6920fee4"
 SRC_URI = "git://github.com/universal-ctags/ctags;branch=master;protocol=https;tag=p${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^p(?P<pver>\d+(\.\d+)+)$"
 
 
 PACKAGECONFIG ??= " \
