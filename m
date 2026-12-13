Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49601.1797142132381830340
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Md48yMwM;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so2045456eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142132; x=1797746932; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSXeU+ISrdwtoAKqgdKqpHhn3ACCygOCpiFukNdF44o=;
        b=Md48yMwM6P/XVFhlXxHK5iEvlc8eXMnu2H/5Aa8bFSl67E6+hKpR02PozCdELMMWTP
         aYyZj/g3AQjPci2i70nwzaLgiW+z34255RzSroyxBCuAijiEWsbBaQjKsJiNAmuTxTRv
         7woT9zDhk0V6p3uwPXYSBlU6Sa5rwqoLpQwoghKMklGN5bSHdFfb7mWyQlmvXDj0DFYG
         pbXwnmJ0aMAdyx9Xj/KSBBbjSzZ2YH2v3ylnMoyHmwNALz11dDFllVkgtSGMhMnGrbOx
         MIRZGE+YuyVDK7RBRqbgNlsVDf5uLgCR4f9NrcBkq73xwfPHawvxipCZ5yOp9TkOSYrS
         ZJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142132; x=1797746932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSXeU+ISrdwtoAKqgdKqpHhn3ACCygOCpiFukNdF44o=;
        b=v04PKKn+yOWyCaZbnrgCkzFrQ+YONqED2NyfuGn/ZLwCfVEDspKKFOx0C3Qoq5NfD1
         W8fUn4sUeQPNsLPDwzC2vxoaatpBXj7DAwkdpZfzFINrt1DJ1o24qn0b7JAm3NWhimP4
         BVkwMK9TLO79676sJEV869/Wn9qgxcGWAPjLUenla1+cgJT8vam4BtDSsVgRf4cvyQEr
         vYwDGxnLdZCPuH7yGXSPsiYKndadH+/oOv3LmbGKmn3zwOtUGbbzQhpTonA9mInLa4Ct
         2rX9ksSdOFM3Sa9sJQm9HIJlwqrEe1MfPdn3bdWZpsj5mebPcUk2KbQhARymgFBYtifV
         +PXA==
X-Gm-Message-State: AB4q+uHoWqZg0t0X+m1/aCB/wPoXX2uoS8lnq9TNwfCOuM5rvfl/Lo5F
	eFVD410z0QOyFejIlDP03XS/aEaZ/nCC/kqbFQ1xwlttNPullBvUm3G2ZaQEC6ZJUxY=
X-Gm-Gg: AZFdTZcerRyrVVPAm8MGtMJowxCWwCqghnDiynFdljF8U6GnYkilTRrEJNWyDJPI8FS
	BIL4blmLBl+mjVMIpRTY1GvBKQ9KRX7DUxk4SnZXfPR1QdwyNEEv5igSsXS5Gg9SJ+uOT/x194P
	pzYKFOjMem31OG+2rOxb+F03EEI9F7TAOFfLhrNHKUzaED634iB80ep0EO4w2gjS9X7NKArMa4o
	WQNiNg98KQ43V9ZjkfF4JFkt1RgSGxUT9ZZXvAckct7mxqbXjpe48N6e6ta07sxTU945KZAoup6
	2cA5AjsDNuRtAclseTiG4opXCt3LLD0AbU2B4JFGA/GUB0WoQURdVXwubKQ3+t0QzIZVPan2KkV
	2kvfCAKlgb8wyoXrSz7+KfC4rsBsPraF1Bh9JSEGatPmrbrmzcNACuNXNqXd7DtmL5FPhJ2YJrQ
	Zvz/DQArpFzuPy9D9CG3zR7PfDLqGRpeQi8RKrjpb27K1+9o9pVz4E6xFmlYJVHWrW7wySD5f3L
	DT1KkE/NT4z9wJZbNh0Q60T2mnDMtAzUsXDe7uq6QgLTgW72pp9tY0NiIooNljRoiVl/2hAuK/g
	eYsmzjsLWK62PUlCJvPdQxJ/ZzkgKXj/NkAOwVBHf72iTBgN1meeMUG1ye+7+kzOgIeKHEWV5SF
	sGrE8l9vdo9YhzrLI9DcOl/vQULW+gYTZfI9VkfK9zbAjw/u8ITW7iRnJ56LN90w8gojVE+tj0N
	6kO2ohapjnDgoEwGTN/9GrZq97dcOQFJb6Iaa0NIvc0J8ZzsdUHYLnJSoTwKVOBk+ayDpf+nfYd
	pulmZl+dv1WnJTRBopSwUecVsFkCJ0ML7fF2a1Aga4dRT3T6FgTKcgyyRLH+6IpRrO3C6f12ZSe
	fDR2b7voi1NZZTLa2U4r5BpWQg==
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr4954657eec.4.1797142131653;
        Sat, 12 Dec 2026 22:08:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm15510674eec.1.2026.12.12.22.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 2/3] mpc: Upgrade 0.35 -> 0.36
Date: Sat, 12 Dec 2026 22:08:46 -0800
Message-ID: <20261213060847.1402888-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
References: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134393
Content-Type: text/plain; charset="utf-8"

New "tags", "addid" and "addtagid" commands, %lastloadedplaylist% in
"status", multiple tag values are concatenated and ambiguous long option
abbreviations are rejected. Fixes reading arguments from stdin with "-",
"delplaylist" with several positions, search commands with an odd number
of arguments, "update --wait" after update id wraparound, and error exit
status for "sticker" and "moveoutput".

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-multimedia/musicpd/{mpc_0.35.bb => mpc_0.36.bb}  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpc_0.35.bb => mpc_0.36.bb} (71%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpc_0.35.bb b/meta-multimedia/recipes-multimedia/musicpd/mpc_0.36.bb
similarity index 71%
rename from meta-multimedia/recipes-multimedia/musicpd/mpc_0.35.bb
rename to meta-multimedia/recipes-multimedia/musicpd/mpc_0.36.bb
index 6f337febb3..a338ee096d 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpc_0.35.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpc_0.36.bb
@@ -7,6 +7,7 @@ inherit meson pkgconfig
 
 DEPENDS += "libmpdclient"
 
-SRC_URI = "git://github.com/MusicPlayerDaemon/mpc;branch=master;protocol=https"
-SRCREV = "31c900b79b3a1cd7f2944e92f24223d12589fdaa"
+SRC_URI = "git://github.com/MusicPlayerDaemon/mpc;branch=master;protocol=https;tag=v${PV}"
+SRCREV = "dfe8a40095e576eae6bfc2bc81d4680ffb88fc6a"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
