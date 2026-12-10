Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13821.1796875481856912250
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JRRn6+dH;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso3354870eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875481; x=1797480281; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6w7cqf19rwvf1QZrFbEqBeNBCfpfQBqaPrkOiL9MvDc=;
        b=JRRn6+dHdrPVdqZHHqGOrVBcUBZaN7lF7ipWxC6Gr8Fr66wSb4tkzlvGkenSC24Mr+
         ipwSO4w3RAPmATNdBOeeZnGb8q3vNpHxpI+PU7TzTyyuyYdT2w5UydAqkh8NG1VSiOpk
         hOg0MGp95R6dSvzgEPPALBQ8q29KzuRYlf3rl1MbavSGFslgAn3Rom/k57dvlXs65cYU
         T/p8rLi6K/ir+DXuIfy3+CasU8Td58wk5Pju7owqVjo69yju9uFWp5O2SjFVYtIAPKIY
         0QDSyWeO4Qi2p85R3+6Ge4NXg+8xhFrv6oaOxYtHJ4RSctM7k+93fy+xPwPWLlX6iVjr
         d5kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875481; x=1797480281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6w7cqf19rwvf1QZrFbEqBeNBCfpfQBqaPrkOiL9MvDc=;
        b=0LI3oxNzUO82jzQ+Y6h7Fzj4G2E0YfPz64DmyTFCxWiukOTET+byZcHFRgGtc7Gwba
         9gEUMX8ciELS5krRgKKKyBS53W5jXOGH/gZxc9VRD3ZmA/xfy2LYCteXWxIvnaay0jWX
         0s/zRTpwXYgi+tV9UnIRoYlslpOwbQr5bPyS5Tg6UA8j04ABOpaAgF+R4jIDzxf/ldrr
         s2bWkm5NsBVFx4FWa99E+wxW49dKIog+uxnu8akp1c725K0yLfIxKc0X5HzkBPficmRW
         qzT86k1vZGUaDUOjcX6Xy/A2z4zVFPtCZ5xP3KFaJSw1uKKuI9kHnQzO4JYw4rPSJrQa
         PjkA==
X-Gm-Message-State: AB4q+uFIDjNKm3CyxATy3cxLgNETOBe5+E1ifHuZguBKVy2MtOfTZYdJ
	J+iI355Fr7aNqqiAG0jApDoGICSkpUtObLppxnyfoxjKKfy2V2+wywfgeSKTGkJUyf4fCg==
X-Gm-Gg: AZFdTZdnDbJsTe9S/o+ZxtK+HtL/+5tVpsN2gaNQKgbMH0HW7MpmLuhSOaxmIKOe54Z
	7cWa4A6IalY82vQz8c0tkOejjU/0nsKhRi2T5b6b7GHPwp52OweN1u0LnISMxso1JLKXcHhM674
	EB2pnICTxOqy17ICeS9JnKIdyUCNmgZtienD4JyKTsPVuSkuJ27+1piOyhEF+IU/9nMNS3S63ct
	+QDqVCYBk83gcld4HKv93uDogTUh1LG8Lb3LEuef7NyK5imu3NTofKrI36e2vo+iy3xDFMwWjHt
	lqwClRAUkxMrlvuNuZJv3TJ10wSifuUe4EBrcZUuwxVOVJyJiXzfv+aLDRRb14uTLesHEgi5PPk
	XaZPzxDUgtZIvP/PdyCz4TyaUnMKive5/TLaYD0z1fDO/fC0mU8C5ITIMYZhpbcq0ccZVYckFXY
	Gi5+KZHs8qKXdLaNko6STDQpvjfVMLehKFiJGVh10cHWi1ANSV8Q7fetiCuLBmY4VjqRBcSRo7M
	gzvPYa7v2B75bvv9FS/lFHBqGSit8mWDosDwBLebaT5nQ7JgrOsAN89L/sSvXfeqiVaytk9eD1V
	hL1m94gRf483x3K+BTJGdPNP6m8FM8RZ0hPITOkXTFBHyZFsVoWd/PP/FuuvWiN19DvXYTdUe/A
	kbj/x+DRo1QWdQ+grx1MCGQMC56zDUSf3Ix2RkaK/4wQZxLqnFYVi07sqszxTxFkuy20Y+izws3
	a/w5NMe/R3luabxwTtWD7Xd/awZIOvcsWVDf8uXHS9TEsF7w2PQQ1+p9gklCIqmZReiTilGsx9Z
	H1wRSVY0PdahFjq1gXwn4zNItGiiWCo29nMDB/E0pHP/E1FWl6JS16e4P6/Os8egRLJ/aoknkZ5
	sMVl
X-Received: by 2002:a05:7300:ea0a:b0:387:3f07:4869 with SMTP id 5a478bee46e88-389bc604388mr4262025eec.37.1796875481228;
        Wed, 09 Dec 2026 20:04:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/9] libspiro: Upgrade 20240903 -> 20261208
Date: Wed,  9 Dec 2026 20:04:29 -0800
Message-ID: <20261210040434.1701628-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134275
Content-Type: text/plain; charset="utf-8"

- fix a bug reported in PR #33
- return NULL consistently from the user-facing functions on failure

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fontforge/{libspiro_20240903.bb => libspiro_20261208.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20240903.bb => libspiro_20261208.bb} (87%)

diff --git a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
similarity index 87%
rename from meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
rename to meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
index 7e07906e17..d7fcc6da59 100644
--- a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
+++ b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
@@ -7,7 +7,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 SRC_URI = "https://github.com/fontforge/libspiro/releases/download/${PV}/libspiro-dist-${PV}.tar.gz"
-SRC_URI[sha256sum] = "1412a21b943c6e1db834ee2d74145aad20b3f62b12152d475613b8241d9cde10"
+SRC_URI[sha256sum] = "26173531494e2da8661f59fde227449bbe447c1b5f88f78b416643be185d100b"
 
 UPSTREAM_CHECK_URI = "https://github.com/fontforge/libspiro/releases"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+)"
