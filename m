Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.639.1798569906334383419
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XuXcCteX;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso14319402eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569906; x=1799174706; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ub03BwFf6Umu0Hdw/uv34MWOSpiQoruLiGxU7pDSD5w=;
        b=XuXcCteXkbA+F9dOwyb83F6BHmXkfwM+eSzmaTa6tL+g5OTDpWLw0a5sDPzmot/tcv
         3EkFsdcSAxUOZIq6PAi7FL3E2rSy5OLnhYw+2T1stEuhOqEbrMsTGzH10TDlI+O+eoFN
         Ad4Ee1t7yQ5MZetV5yR0BYXbWqlm5lZxsa4FRl10ul3ZVtIlTAkVD6cJuIV4g635h4FC
         ckK0SF2WzUfRahGn6Q3BfC2dFIBXzwDgTQGTDiiZcUtMW8OPUo2kzFXqpmJmccVVVaIZ
         amFWsyDhx86jMBTqL+vOkEoRTZXyHBIx4rHaR7m3qB7/rRuwXm3Qu+mIP748Xl0HIrhn
         nlPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569906; x=1799174706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ub03BwFf6Umu0Hdw/uv34MWOSpiQoruLiGxU7pDSD5w=;
        b=YqGnN+2dS5e+UxVdB5c1f7MNJUjrFFVR1ujZtnhpZ1VEXm7Osc92W2F96M4WRqAQ4U
         Sp4GHL8pynucKHhQ61AtZerQSGtKYdo9pA6qM+HnDGQ816ODzoun0dCQor+LSpeE5icN
         KpZ/qGUZJw2hknPG4bXxdKoo79E4AMoLccRIgqvHbv+LNhW/2ddbECM02h6KLtCd/2pb
         Cd8/inuE6if+WhFMZWd1KlgsQvjtONF6Qa8zxhhdUqnzje4vqAQxvYoX7jZvlQ6yxqBf
         1088Z+pvN2iZpTDNov/bstjvTGeqnfPXualsGfaSSV7EG+lq7dT5CBwXYawkyXBV7Lsz
         1cMQ==
X-Gm-Message-State: AB4q+uFtzzTmN8/D+4ENul3o5pVMveVrRaZcEezhtV4wuSZAFtfgNwWe
	wV6hCc9vYRPBzmqztxC8Ls9MIsyYtSxwHper+x5g7Bj84nO+Exkv/vppbzoXnoz4PmQ=
X-Gm-Gg: AZFdTZcF2Qy5W+ohl7i7Zjftz3G7qpxjgo7kqFFY7JIA/i4Kym0bJqkTlVrHePUdjCz
	seqE8hczsqCcd2MS40i6nJA4NiVEhQVhzsM56BuLqvJPQGpP57wBMaBX2HyclecP0GlCdLxi3WI
	DohdXLSEafAdDAsOE8HZPbj59IOBfRbJW15btrJndBT9ovJsRcSGnbQOhsq3Dl1EgzqYwRt3x37
	Hq14RSeqpqmZ3ZWH2rXypnfdslm6JnlyOPQ/OwE2iR8CIjRUOqaNWoWdDr9y4IlGp0BEU1YQv5g
	um4wO52E1bvvIj/fUGRiblVHZtSjGV5uDWt7h+xK1e9qdRhuzeO1jjxwjrXeZCWnxWBE4GTtnfJ
	sgVLEjM1aemiPyNICpCvVPYqIp08MsrazynF0/D8dePyMe+vNxWTzu1ZzRHLlsTuXP26erKswY7
	JONMknPK1y7b0EnKE9yjRKyXuHDOI54f5ycoOeFs64CS8l6wXmildbQ5zop6RPtzXWzeUo1ILyY
	s3p8w/7s/SH6G3ZfNbwZzwuDYjZNfOpwK01/4J77wK2scFUwaRFa6p41i26Fn1ZoPaCmYFnIn8p
	I8TA2I9VfBU5if9sPyYFPYX89OC2miNRodsXv262rFEotSviRFHpzSMPsHE7+gdYRdYQ+T3bUF1
	5mob43MCm1HeEnfw9fXImi2uuIzvwcopcV6zVvbiMzyCK7TPeBuDzGi7F9vs83vQSwRNmNB5Hb7
	ZIyeefVhyoEGR+zK3YvGyRyIaxMZKG87ebejo+cvGDi15yh27uv2nWgWlSuMEYnbt4F9M2Kjd/U
	U/L6+EswMoCu+rWmU0uR573lEts/lG15iGmU/UrS4BC4/aK4ewjkaeW6SiH4XyJnfuJ+mi8Ifmm
	DTRSXHslORHsksZOnvw=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr35587533eec.25.1798569905542;
        Tue, 29 Dec 2026 10:45:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 08/11] mbpoll: Upgrade 1.5.4 -> 1.5.6
Date: Tue, 29 Dec 2026 10:44:53 -0800
Message-ID: <20261229184456.3644234-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135137
Content-Type: text/plain; charset="utf-8"

Includes limits.h for INT_MAX and INT_MIN and uses __func__ instead of
__FUNCTION__. The other changes are for the upstream packages and CI.

Add a tag regex for the upstream version check.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../mbpoll/{mbpoll_1.5.4.bb => mbpoll_1.5.6.bb}               | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mbpoll/{mbpoll_1.5.4.bb => mbpoll_1.5.6.bb} (85%)

diff --git a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.4.bb b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb
similarity index 85%
rename from meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.4.bb
rename to meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb
index 18d5b4ad20..094d26fe2b 100644
--- a/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.4.bb
+++ b/meta-oe/recipes-devtools/mbpoll/mbpoll_1.5.6.bb
@@ -9,6 +9,8 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=1ebbd3e34237af26da5dc08a4e440464"
 DEPENDS = "libmodbus (>=3.1.4)"
 
 SRC_URI = "git://github.com/epsilonrt/mbpoll;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "d541211d0e2451888de11c82fb1604c3d6285b1a"
+SRCREV = "4e0b78ea69645e97612f0115bf2e307116628305"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit pkgconfig cmake
