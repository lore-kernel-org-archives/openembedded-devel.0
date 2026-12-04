Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2541.1796366304381784244
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:38:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xVxgfy9U;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-380c28f9e35so1723813eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 22:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366304; x=1796971104; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1WKb2M9dtCKxPJV4Sblr2nIDWEIdwGg/glwNLWGnxo=;
        b=xVxgfy9URAl7KuRwfBh3jQl/nlajYXH3tE9OB4c3NwLREAESki8rB95/Rz+7Nkj07f
         tLiAwweCVxOxfonLW7S2G13a2m1mzpzHcWn5ZwEcl6zqkYE6f7xzTApOOavgwuzYNPNG
         8FwvixFlCrnb0A11sypA/0AHD5OFsd0S5QC6B+UXm+dR6uJbcoa3DrXmE99ltitrDnw3
         AMkG0RshQS3Jpv7yphIPvt7u1nuEo88RkBWwO2173I4FlJEd0d1LodxmbYOrMgFL4BoZ
         0JFwoUF/i2yyYEXBxpkuUuGNHhhlPRu/PE38wdMPlg7Rx/V2GBOr+CEmEAMzjTdXBCr+
         1niQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366304; x=1796971104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1WKb2M9dtCKxPJV4Sblr2nIDWEIdwGg/glwNLWGnxo=;
        b=gSVh4hS+EcQ2jB1qYen7m2MlVL6y/Ke/s9oKYXram6KhgUpxqMU7i6lQW3/BzWLzGY
         XjJB9TL2g1sQcmsqjukjKVR6wN2wMBcOwaQ+ddPt+MAzQZDDjFhnJz1TGEaC5u3ATuD8
         qYqChkfgttpIbPIKp268DoQBwd3gXEuhWzkIv/gYEmI/Pasdoc856lrM3ZBF0ueUCscO
         ttljdBU/w9EmNOqFY3V/spEcrxNCTVyk6AYWoZCJUJLjCFiRuxA/ii0g96tXIf9GcsJu
         5Ih0dV2Vy0aOgr/5ziZhSEaZ/jfgl2ovbOGTTWAsYIgq6gRKK+CRE7ETCM0n91mGahFW
         kzzQ==
X-Gm-Message-State: APuU4Z880j+AGkeWWDTkuecP+7vs3nOu8d/se8oHto2VLiYZLBgen082
	aa+dVdd3X4ZFURj/Yagb0MWZGzV/4PcTdVoumKFTqoqQGsNEwTc42XyQ55y6YBv2
X-Gm-Gg: AZFdTZdvwpScFkwVo5EGGHTf2iOyBqWBI4RvJ3ItJVsps5/h73g2/U0PM0IOFppKJwU
	9FXR2yX38T2bbG2Lj/Aq4dlcdMUg6GPJs28Hena91mwvq9eb6jJG24+BjwoJS6ic128CO8iywP3
	r4xLUuq1l30+OGhfBX97i6N28+AC5qV5NHkB8Fl1cVNl4Cjldqpa54B0mLUM3ZK0xBXEJXQDX2J
	+HSNlDi4AHTE4cLDCNrpc4JeateLAAZmVHJiRdMlGF3IkBrj7teVDzQVTOSvdkj4qlKHk7PtQSg
	veRoFJdC7Z3pfjne4MPxGQpo4UT88hH5A5ZI2jvoW18QTjz0Cw0Uu0h84Fos/zkX6Q4i91PsL/K
	x6A9gs39E5Jc6Xe65UUGsg2w5xfEvAnpFt5pV3yrWTL8rMrZLZKVqyIxc/Yzj0+h3fIN/G0+q8q
	sgvUravYMPJbAhO+dhda7iNykCF5ylD4j+fwxlzNwBnY6LkiUdyLqPtyQdcMviIQIeilvRdKWbS
	oXrOh3YiaKc4NdC0qLkXgwm2ekbLhO0SDj1ni8H3m3woWqz1f8LajaC3CNP/dl8TsHjRzqB3b70
	0+vT/yGHCtEJo9Uxw3UBueN9sHh1qBtu/Y2GMo+JTFO5pMCa/3AU4LxOfMSsWne+AHp1Mj+gKAe
	rwo4g8OWq1yxCht+43jK4sq3qxalK0tUdfwbdDHer/F2QrnyhWdeGsGrJiPi7scYfO60HvGxwYM
	bvn06Iq/uN2Djh5DImZkACGWMMkyAPJJ/hvfxIaQv2vDMbgnZb4D+Pb6lzxwZNtOK7V5cm3JGOQ
	wwPfX8AfSK1WzVA9rcccAC0vx04rEoa7pqcxEfeciRxSP0J+a8FrbSOW7yVECxiWkcle/AjUe3q
	BoXO
X-Received: by 2002:a05:693c:42c1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-38742dea429mr4230804eec.25.1796366303500;
        Thu, 03 Dec 2026 22:38:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm4311158eec.20.2026.12.03.22.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/3] meta-oe: ptest and packaging fixes
Date: Thu,  3 Dec 2026 22:38:18 -0800
Message-ID: <20261204063821.2452951-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:38:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134003
Content-Type: text/plain; charset="utf-8"

Fixes for failures seen in Yoe CI:

- librelp: the ptest Python helper needs python3-datetime (musl image).
- libcanberra: with pulseaudio gone from oe-core's default
  DISTRO_FEATURES, libudev no longer reaches the sysroot, ${bindir} ends
  up empty and do_package fails with installed-vs-shipped. udev becomes
  an explicit PACKAGECONFIG.
- tbb: give each ctest test a timeout so one hung test no longer makes
  ptest-runner kill the whole suite.

Khem Raj (3):
  librelp: Add python3-datetime to the ptest dependencies
  libcanberra: Make udev support explicit and drop an empty bindir
  tbb: Give each ptest a timeout

 meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb         | 2 +-
 meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb | 5 +++++
 meta-oe/recipes-support/tbb/files/run-ptest                | 4 +++-
 3 files changed, 9 insertions(+), 2 deletions(-)

