Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36159.1796056385401695727
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:33:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yx47lSWP;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso764742c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056385; x=1796661185; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aru0a7AFZoN2HK1DOhMlaIxpY2jbk/rAJLT2m/2kGxk=;
        b=yx47lSWP4Yhg0DfUvF58jvWA3PHGOmsHLGHzFZwz7WAB1T7c1GgGPcd3SCCGEqSD55
         mOpLxAV6JFyfBBwhOQlvX/Y02IE9wBC/5UPN69aQRqrOQQQhIugZqwmOF5QdJML74muX
         lHYX4FDj4b1tQSB+697N5RsiOIzvcH72rONBTane/jRldBvWy8qX57g+U4sKYg5NUW9P
         QTIBYBb6CTrgx5IQJz3/NWN50j2mD3hdeEBC3QsP0g18c8qR54kG1LMu41iOqaf8h8E+
         kLO1yz4MwlYVgiZTl06mDbaFa3pHCeqD45iwADm0vq1A0s2dxVoAvN5otDtw+/FX1Jam
         8M5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056385; x=1796661185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aru0a7AFZoN2HK1DOhMlaIxpY2jbk/rAJLT2m/2kGxk=;
        b=mCwyMuB3ZG5vUFE4kQj0I5Z22xpba4jkqPLgVubIvaLVsWuKNoz331oLFP2Jcoo9rF
         cIzwlagg0ttg6i6ATHhrV/8t2U/ahx3tlwiaFm6IfMIirCvuReOtS8ZxIq0WqwywZryz
         p+8q0IWRI3J5sYEslMTet14tsqn7r7+GfZroA2EeFC1TYpr2hG5gCcdQknVi1o90qlGz
         XY52kTljU6+OMvvHqxWyjj/14jt7Ze1yrWcBgyB/RnL3W0qhHM07Xocp5NTw75H2M+WO
         /k9IOY8w9dxsbfTncFCHE4n7QMEuYPDtKv/3rHX59TlGANZIJPM7zbs41XBVPp4cmg4E
         1YfA==
X-Gm-Message-State: APuU4Z9iqf3pEeJf+LW6adxnBHF0WaeAOPnrvKPLVKQAeDOFkmp8/RvL
	wbBkpGdAjHj/uCo3qq0Mhu/tQMDx7AeZpalf2wY14v2i/eWF/HJMB86BhSAweqHP
X-Gm-Gg: AZFdTZdvyvIV5/aGAjOSHQw8qIswA/483gSPCdBYnmcPX4INHdJe6tvw9IFDmS58lAG
	7Qv9Ho3rInkrJQtGo6oRoR5ILZDkRro/lJQ0ZIG6g3tkay949cmrYlCI0Xwnlr0FjrE6S823jET
	tyyjv+qiYd4OkHowG+2AEzjQm7/xrBqpZ+2st6e1uuQpx/PTFEMgjCDpuK9PogFWJqFo5k1MvU0
	Cn6sDx4py74OtG1sgvT7sFXd0YMWGXuMMbbdtXA/EEMjX+q8q4lbPCXyVPLE1BvM9m86MUXYNpQ
	OXy53QXE+SR+2WJv/CJVj8BlFOS37+upC/YSRPs7VJGqH77ZKSFKorE/RxR2EVFr1dPd90Xiwp9
	kv0iWN4IJJ4l/8M+a9ls37bxp3j4nX4Wcx+4mzJX98Sr8QOSfJGSbP9FNUdboxTJx0al05kCtTI
	DXORFUKAkqOxAJLB8KybiYllJnzLVz/klZhUYm7mCBKOjdmxlyhYUnt9x0Zbo392zeqTjcYuitc
	7DPXIruFzuq8jdb1mGFDYhVxYSebBVnZKSDsH33w05XRUpUieiyrlNk7vkChx2J20fMRyrOJL1r
	6JNZaznbgE/yRD2bXd2XI+T5iV9TiupdOltWUI/RIzHY2v/6Og8WF+KnYuhQtHe7djeMnjyk4JZ
	VM4tBCULDie0OIIPtxQLOjw3kBiKbe3nklmWQEISFoWovdZyQQeAnidGOwjXRppXiFnt5wUqLhE
	tSh2EKMPQy+c7X1RKq28Y+ZiXE9btud6WTsBqkikBkkM0QmO3qGeXPAFCM9kwNVsNv7U5Lzk+6a
	yLu6Bcj8e496Fi6YQ1ItguNrfdALwCuJm66YVUvpgfcmbiPCTST7ftCz5LjTJVjfpyZ0gOWKAUT
	3c5L
X-Received: by 2002:a05:7022:7f18:b0:1b3:9b4d:85f3 with SMTP id a92af1059eb24-1b5568a28a5mr38767775c88.19.1796056384707;
        Mon, 30 Nov 2026 08:33:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm73850769c88.0.2026.11.30.08.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 1/4] xdebug: Mark the upstream version as unknown until 3.6.0 is released
Date: Mon, 30 Nov 2026 08:32:58 -0800
Message-ID: <20261130163301.1629894-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
References: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133571
Content-Type: text/plain; charset="utf-8"

xdebug is at 3.6.0alpha1. The check only matches final release tags,
so it finds 3.5.3, older than PV, and check-upgrade-status reports
UNKNOWN_BROKEN. Set UPSTREAM_VERSION_UNKNOWN; once 3.6.0 is released
the check reports KNOWN_BROKEN, which shows that the recipe can move to
it.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb b/meta=
-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
index e7c996662d..8650e84e67 100644
--- a/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
+++ b/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
@@ -17,6 +17,8 @@ S =3D "${UNPACKDIR}/xdebug-${XDEBUG_VERSION}"
=20
 UPSTREAM_CHECK_URI =3D "https://github.com/xdebug/xdebug/releases"
 UPSTREAM_CHECK_REGEX =3D "releases/tag/(?P<pver>\d+(\.\d+)+)$"
+# The check skips pre-release tags and there is no 3.6.0 release yet
+UPSTREAM_VERSION_UNKNOWN =3D "1"
=20
 inherit autotools
=20
