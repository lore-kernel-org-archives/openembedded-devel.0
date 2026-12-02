Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30591.1796191570615493677
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q405Bcgp;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so6174537c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191570; x=1796796370; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fuaU5tJTNTnOx3HdCkrgjxVT6PIVJ3P2oXz/Q8hJupI=;
        b=Q405BcgpDeazQp2sqDdYsbjMnrOLbsMvyJXiBVfmX+Td1hWjVb151R9zXxXubvrGPU
         mDLVMlbbbz6U3J3wJfS+v4vCkvyxC20nLZ9nwCH/Vr89VSlJH7NqlB1btX6MrH0EVIsT
         Dp8Rx/paSFevi3TGx+chNktjz33EuxVPJn0dkDywAvnJiOv5Lne+l2yqbqhweYQqt/eM
         Ocwi/LAhNYfUHB2etUAPiFgFznM62dVYcHK8zQM6S2LLP3ES7oHaKTRNvjl6pWP5vu9U
         8/VSmnE4MZsVGjpjJ7fSclVctz8aKVuyT+zg7lMlJ3H1JekyuZeiS7/kzleMXdrB2ERO
         n4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191570; x=1796796370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fuaU5tJTNTnOx3HdCkrgjxVT6PIVJ3P2oXz/Q8hJupI=;
        b=rAwnuCOVi1O7q92cTWD/N9F1r6gzduQDWaJPKgP1d0JWbXTZIKxGyZVStUec6CuMSt
         Q0nfQwxnjlOGtNIesa91YvA5CCEBbfg+I1XYoO4nHYmjSt3y+OB+XemN90tZqrnx9MCZ
         8V5fd0kxEf4Qne+P2fTjpGo7S5C6BXXEnb+/kfYFlu+PLA1BzIIxrb0bMXVpRbl2Wnpw
         TaSdBv4u7dCF8f3nuIVdtIhib2A9DulW1hiPeiT1Dm6TQNYcUZ8nz9LA1F7noDQYNxqw
         jUfrorjmisufiEDSyEoIJSGrWytVd3+2RCFY/xrPG8vStunWbwD0LqeXVaJqT4IW/g//
         j+Bw==
X-Gm-Message-State: APuU4Z+IYSA+T+DSCeEwTrZH/GI8GktovRf52MHMS/x14O55tm5HVAOF
	kLkKdUnJaXHFvjJHC6Zw6eL8sraQ6UzagjgYuY/jTvvdP3t2ezVOUQIBf8IkX6nD
X-Gm-Gg: AZFdTZc/pkV1fxZw3PWT6rT/7IRuwWTD3XF09vQNBpfa4BAGkgqVjBAXewtBDpEbaFx
	6uFqAn0pCWKEKf+TM2uFphkZUS0iDa1qhwWaA8iygjjpzgOQw12D2VN6sZv5vK8IlYSMEdkGP4D
	66onXKKKC9pD24qy7paMVzEIjZlTRSJCv6dgBGtL0a5Wi1IwkagO1mkzFT5WLhUWFh7Ropdkq2Y
	iS9v8owy5TJmu9bpFBMa6Zw9+HeIJCSfRyxgj1XfVWZ+m63IWlOWaKZOofRQALZjGFCx1W9NNuC
	I1G7ooOezqwUvZFo15ct2kXNTRwGQt8qb2L5MCdslinttOopRuTZnzSsn3sawpP57QP+fj+OrxE
	26IT40Oc0CWn05gvHW6BKXi9bsLufigkEE2DHfH21GWTRD8Emv/IbpfFf1olby9oJUwn5909WUa
	/Luq1gy1vgaGdKrkBA0Ssbl0A1Mdt3aCICvwYBhGyMbCouRmwJPj1dI6sTlOBp+gOTVR1VXrj6I
	ASSIYUgHdHV4+kKbzAYXeEm5mzPsOCp3MngYp+Mnozjc4hXD0kADudFdkfMK1/dVo2M9nCEgJbO
	60UjYPS5ihPYmNS0/lBOHAGics3jSIfGGxqMyNu/o/UunktdGEIaN+m0ne+SFh+TIG+AHaQIAox
	G2hgtLe2hvhtW+4zLStfNplcMhQiyurKGL2FNRppBSXbE1VfUDyP9k/Wpo+my9bzdlCMr4tyZ9Z
	ws3APVXXrgqd0x6n3pWZCMEDa745b2TeHfdPKuivC5IUx9aSVY+0hO1uPp6+4EITbN28H7VZIr2
	ZZgB3j+41ne/v8hhYq7Rwl88bivxF4IL49fnbAhFdUNDkBEaIlx5BtwXIn1o61zoOD5ppgFT1wX
	ogtK
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr27685503c88.7.1796191569957;
        Tue, 01 Dec 2026 22:06:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 3/5] radiusclient-ng: Fix the upstream version check
Date: Tue,  1 Dec 2026 22:06:03 -0800
Message-ID: <20261202060605.3378483-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
References: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133807
Content-Type: text/plain; charset="utf-8"

The check fell back to the archive.ubuntu.com pool directory of
SRC_URI, which now returns 403, so the status was UNKNOWN_BROKEN. The
project (formerly on BerliOS) is archived on SourceForge; check its
file listing instead. Latest is 0.5.6.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../radiusclient-ng/radiusclient-ng_0.5.6.bb                  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta-networking/recipes-protocols/radiusclient-ng/radiusclient-ng_0.5.6.bb b/meta-networking/recipes-protocols/radiusclient-ng/radiusclient-ng_0.5.6.bb
index 5fbf7d9853..8f6a85b57e 100644
--- a/meta-networking/recipes-protocols/radiusclient-ng/radiusclient-ng_0.5.6.bb
+++ b/meta-networking/recipes-protocols/radiusclient-ng/radiusclient-ng_0.5.6.bb
@@ -9,6 +9,10 @@ SRC_URI = "http://archive.ubuntu.com/ubuntu/pool/universe/r/${BPN}/${BPN}_${PV}.
    file://Modify-configure.in-and-etc-Makefile.am.patch \
    file://config-site.radiusclient-ng-${PV}"
 
+# archive.ubuntu.com pool listings return 403; the project (ex-BerliOS) is archived on SourceForge
+UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/radiusclient-ng.berlios/files/"
+UPSTREAM_CHECK_REGEX = "radiusclient-ng-(?P<pver>\d+(\.\d+)+)\.tar"
+
 SRC_URI[sha256sum] = "282a9f1355f190efbb06c0d7c4e062eaa652caf342ed3ad361ac595f72f09f14"
 
 LICENSE = "BSD-2-Clause AND BSD-3-Clause AND HPND"
