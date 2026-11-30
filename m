Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28554.1796028447202657754
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PVzGnnjf;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a9f9473029so7649958b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028446; x=1796633246; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJlyBZb/6e1btt90fEHHpjpBILpRNnQqMWp606ptQgk=;
        b=PVzGnnjfTkU8cF/Pd5+WSfg4U7cg3pUZe7aptB4ky1YMmd7viXbuamuHQ+KB33GMTd
         yqLiMy9tfYkEup31Dhr/F5p7+pwXq6MO/cHew9wE4SDHibZNXDAFoa8ojUqWwCSXxtbL
         ejIlwLbr3dHCjNDkYTEuZCt4llF+Obvoa+H5CxvIAWpMWo/ICnBwIrHMxm//QucpHh1w
         QBwx/aeokwu0Or/ZrpkXKt8sVwLuGv4JsFP8TaYsSIvOmcCvJEXvHp/lwoeAhrLw3CXi
         xEFPWH1ARinmYDqzJPCB8b2aFqQmE+82mQkMZJFOzvOeFTUcB/tcPqA+QNb0OSfbT2tJ
         aWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028446; x=1796633246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJlyBZb/6e1btt90fEHHpjpBILpRNnQqMWp606ptQgk=;
        b=KyXM5I0SRsAVTsZdMse+315pNibsFGXpqkWH6z0mHD6TYwCTFZwPD//hZ0aDmqMFQe
         Ds+EIEOkuLAa7ecy4bM+nRTk3wmrOBGVhTmajuOsuLne4AxQldf4YlCpM8QZffWbLDEc
         h+nI5Bk25OnUAIoBM00E4SQ4Op0Xs615KJ8bDqgaybefmyAhv6nZGdNtikyISMjRq7bn
         kBWg15VzsmKPIz+RBJ4+UNvFSkUUVyLeKcm/IYLzSdF+N+BKo3T1sh7WJRA4QlfO3Fy9
         TzzNMgwM78bbsqksf3ZEBmopRFAYY0SGPz9WBC90wj0qtbyd6hFh14T9/qzhcZ01s56E
         yF8g==
X-Gm-Message-State: APuU4Z88do9UO1XbvoW/kJZS82Edn+vQJDzvEP6OHZebZKyFsKQF5Ig6
	X45rT0EQDPNgAGN4Ae4gDHm3xi4A7F2zIVXfbcZSdpzkgtJb2F0YBuhpWnqlmUGB
X-Gm-Gg: AZFdTZc4YzUpD7ivqGzYhzSC2W6zgwnRBv6o3x+MB8U/i/zSqIrfBX0NMQAHJYc1ogf
	3tVmsZmX9CiF/LL17JTBLeaoO+n+ggwkDyhMXF+dAU72U3423byQaq6d52dOR/7L8Db8fqcHirI
	4EtiVZaiztzLGpdIA+m0Dw9xy3jdnNcwSwGdm7aV2FSYKDFVv2gfWSgacPDTf9/qep1qQTEMfeX
	yTW8Mj9AvsQW0RBM2aIY42D9XX9LJiluUMBjGgd/tdD0LTw1qb83f/AJvF+zVkQ85bLCCSSejS2
	8N0PxINshpV9cdFqQ7TlLmfbktY8xTI4CTxqt2vL2kmGNY7jMMWMCHTAY2rV6JQ1voNBoBU7eOw
	6PCMAfgXbmQCRPn92rNpuBiR8Z4hE9kRqEyBEtsH/3+gvxRGuPJ/qOsZ55+1azAtj7zhD+pStL6
	+tmVJEQyTdGipe++9TApECh9pflxJ4poODI25mMbKpNnhqpn4lasH6Jgd11hWkr+scxeBIrUK2B
	ADIa5AIjETv/S/3na32JV/iGVGmldktN9r9WifvsKlRBGYT60SC+c4mbo0HIcsJiQ1lRXtKreT9
	hwrzpl5gY+wBgZE0XCXCmj0dxDinhc++fc1h39eekbH4iLuRbCx//4c8Ljkm2OtlaOowZvUwxtw
	caW7Ozqaso1AKt06LKd7VWWWfgmsdp8XTVhVBlOu0P5QUEZzPgU/mSPIzZTKLsmZ5+v4UwfsZaW
	567jxp9MYIgvCw4/9Cpc3Jl6QP4599GRFLIhkXcPgLsZ8+LJTw72VSCvbPSV+Dt5q5RVKzWmkLc
	bHc1+sQVj7whNy/OAwjGuT8QMUJflnqFpPZxudsb0gVkRXIODYOMHR6uwqlyZhFTDRWYgucsvQv
	KbxP/BH1PYHwqM0ycPGw1Ke93A==
X-Received: by 2002:a05:6a00:39a6:b0:89e:f8e9:205f with SMTP id d2e1a72fcca58-8c87c76a3d2mr32971825b3a.32.1796028446620;
        Mon, 30 Nov 2026 00:47:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 39/72] ssd1306: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:10 -0800
Message-ID: <20261130084643.1500716-40-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133476
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 19128ed4b610 (2024-10-11) to 7ea348e41acc (2026-01-26), 2 =
commits.

Fixes the row and column checks in the OLED config.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb b/meta-oe/reci=
pes-devtools/ssd1306/ssd1306_git.bb
index eec22439fe..c8d90fca5b 100644
--- a/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb
+++ b/meta-oe/recipes-devtools/ssd1306/ssd1306_git.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D7b694e603a996c3b=
fdc6093ed1f70c8f"
 SRC_URI =3D " \
     git://github.com/armlabs/ssd1306_linux.git;protocol=3Dhttps;branch=3Dm=
aster \
 "
-SRCREV =3D "19128ed4b6108408fea05b9d0551236b6d638dbc"
+SRCREV =3D "7ea348e41accda62c9d5febb74812ac90e5e44cf"
 # Upstream repo has no tags/releases; track commits.
 UPSTREAM_CHECK_COMMITS =3D "1"
=20
