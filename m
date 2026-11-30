Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28736.1796028448266817244
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fut6nnPx;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4781970b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028448; x=1796633248; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXlYPvN4LX/Rvz0V3cfZtVOfvtpbcKwmh1GSi/2eHMA=;
        b=fut6nnPxS7b73vCaNIoquw+GzQa9SXMbeq2cjNdrf2u3DzNjXgIquOYUgQfJoIMu/1
         uPB9gY8ViSr8OLxqWa2D4pyiJbDEzyMdiSsOGDgom3PlXcFmqiTdKpnH8Axm1atZoamj
         s6lYK0dEj43GrWKbGhYj/xVJtFaanFlueyBsQUzKIVy5ZgCiwwtgmq5puqSfGewQQ1aD
         OQqrog7/YfrOTjKAr+T21pWNECPTRbv5Ha2IQt0NFaphZmoUzGdI9iOt7IpS3SLiMRgg
         oM5A9wAYbDpKO+nO7Z3uYanoFtz5bfzKtf2ivmBm48B2t1V9dLWl6Rd5hmAWDLF5qn9s
         +0eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028448; x=1796633248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXlYPvN4LX/Rvz0V3cfZtVOfvtpbcKwmh1GSi/2eHMA=;
        b=iQYi8y2eEPLOSJVcM6SGOVrJHzdb6WlABFshuTikpBp6vcROkwYI/xTLGAsKIE2fKE
         mSusixKgUnSxBk+hmA8KVyl4hzY8BHF2OUZEssPWg77PPaurDFk14jZbr/FoAhGmIlGE
         3BRyraBxVD79CUXj8tEV/PYMmMmtfCihQaNsr+sXotsoMqu17t12rTTKOTUrgCnaFYYh
         emAS1TjPLSBVRbQvfLSDZPP3gg6Q3bXttMq/gFVQ9wFZFKfBKk9YDrQiVOaB6mHkhqvn
         FtzZc1lVC/gDVNVDy+LxJXALGdFxeIBmYcpPw/eRHNEfxAufPLETt/2EuiUoNB1seCeu
         1vZQ==
X-Gm-Message-State: APuU4Z8l1tRDanT8o+EkVddNDAkSIzFOLFrvbaanG8npDCgv88H0ZdWm
	dJFoneoszwZbRp0IO41Uug3SiwM83Xc3a/laLX8+bk7tHUtqLL2t2ntWgzzGUrJ6
X-Gm-Gg: AZFdTZegVByQInyhOkq/K+oRaKhkmQawnlQpRPvp4QMULw2vdHtredKy9xG2YKCcOu9
	ZrhO6fOAeqKsfiu3fzdV/IQ8ELNvfCpZCnS9qB++hYHf8nsUihwmwSDOqIVuyHYb0lIu+xaPiqK
	eVvsGYqYhLTcyWAIZtdGYLlOk108IyBJ968tgcZ6//2U0OQFRx/7hDehPKXcuJRFJ0He4AaIBXR
	VfMUlS9nX5jhK9m0rfSlgzQGf92/TOL09BKIIfm29yQ1UXNQLgY9O1tme9Bt7r4ibe7qXAJnE+6
	XCtcA35AjFCP1ow2kpHNDqiJyrMy9kf0CWzdWm11Fny/pZ8RYvnHL86GLwbORIq56JI7vlpOWgN
	LnQmYZyWctcxrbym7dadqd/FL8Lk04qE7NM8PoQfAILtvmOw3nQFLwBV87RRLNVLxuBzfla/8pF
	o8IN8jMySZvblPXJEbkkIZpFcXJ4jKkj2ZC4MT4ivosAplGhpLTN4Idm0u4dNqvarm+xi1hCQrK
	JjUHtM2eVJ0fDszwEZmEDXIJpu4cKXcczkGnaC7A1PI7LV4Je8R+NU6W0m8Sddiz+VLumtc6gJA
	3PPhEFTYm0mD3kdZc83iBM6NPIjcyyCp8zVv0gEnrJWFAd2O74yEjYXYgmkvBMSwGHEZHu1O/Ih
	TGAmqkZMbQzBFbv5pcLGrL44nA2TJQhtWUEP1BBjVp6kRsq74MA0M+53JCHZtyClzXuHiSh3uMY
	alJnj4iBbRLXXiAhcn0NASH6EIQAc/6gvi2YebjR0oLojBbIa4Qp10A8idV6tBAX4ywMGgvd0O2
	gP8wdtL9nIiUbt4j4Ll87yWkcXNgOUkRWQRPy9G8sJyIKpjCtmmXSQD7wb85sxKTuYULmoqegLx
	LvhVCrRrr8u/fZEOsSNUMSA2Wg==
X-Received: by 2002:a05:6a21:6191:b0:400:8048:b929 with SMTP id adf61e73a8af0-4014ce51698mr32993755637.59.1796028447568;
        Mon, 30 Nov 2026 00:47:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 40/72] s-suite: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:11 -0800
Message-ID: <20261130084643.1500716-41-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133477
Content-Type: text/plain; charset="utf-8"

Move SRCREV from f97f1ae321d1 (2019-10-25) to 27fa2b229ec6 (2021-01-08), 15=
 commits.

Fixes result directory removal on timeout and partition detection for
live systems and containers, adds automated tests and python3 shebangs
to the plot scripts.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-benchmark/s-suite/s-suite_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb b/meta-oe/rec=
ipes-benchmark/s-suite/s-suite_git.bb
index caefdb7b6b..d7aa1cf166 100644
--- a/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb
+++ b/meta-oe/recipes-benchmark/s-suite/s-suite_git.bb
@@ -2,7 +2,7 @@ SUMMARY =3D "Small collection of benchmarks for storage I/O"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db529aaa6a0c50f15d29f89609b5c22f=
3"
=20
-SRCREV =3D "f97f1ae321d1fb8111a2c638075702ed2512ff07"
+SRCREV =3D "27fa2b229ec60a323716327ecf423990a775b3dc"
 PV =3D "3.6"
 SRC_URI =3D "git://github.com/Algodev-github/S.git;protocol=3Dhttps;branch=
=3Dmaster"
=20
