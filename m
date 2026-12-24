Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4823.1798097488524562367
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=U7m0AH8v;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so4164819eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097488; x=1798702288; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1yU9lDM18j4MgGd5/R0JWd+89rxdEMgjRTOCRIzCcY=;
        b=U7m0AH8v4T8Z5j7ciCReV8105vAPF8bTC7Uv59DoOMMMAPvdXnP24DePwDY0wvcyZx
         gI69cgNBpmh8Ysxfn2QSza9tAwJDhqfhNfs5pTxQgG78GkzQKSD7i+IKOxzo8XlQgbh6
         hbvTon7U74nKwM47WVl5L6lQ8ZUjA6iJ5uwQcdaGh1704YHgjzurhObgRX1hc0pKxb3c
         6038Z6FNpWC/A+YrRr91iDWTM9shIrjMsH6mgS2lX/+dfmMkgbFQwp3405lLJEsCskyY
         fRMHWwFhhWJcEVwpnaTHyxeO3pGE41stbGdKFXXvXtVQVy0hoDJxcOBDKvHzZnfZ2IF5
         /MVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097488; x=1798702288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L1yU9lDM18j4MgGd5/R0JWd+89rxdEMgjRTOCRIzCcY=;
        b=droMMmz2MC/vGG3Na7lWs0RW5Wd1OCgn37NQBXohUV6T+tiPYRadxk3axJNFvT1srA
         LUvx56coDNUkID0PKFUI3c2ZLD1CcNk978uvvznT/MNATzsscCpX04gZGIFeasd07mkv
         QQTuh34WA5laoWXlmzUdtcqm6i5CYqWzQafFGNBxSCZSPO0k7pgCp/TfRRRgWoxljsQW
         HKGSPmnVSTtJbLUIg+RBYlPverg7YWsgBIXPYZsAnNWRe4wyhcGL/ycf6OImBKyVQqFw
         aK/xmlyT6eqygkBE/0+PooT/ZA4aGIrSf+pG2Xucdn+aGoK3JdJnaiKEly1Aq8hSOBPt
         3qZw==
X-Gm-Message-State: AB4q+uFBRbKr426KWMeNGIbWm9mHRxZF90vckplpj2CopmiEqwxCn/XM
	Sr/p7Dv3m4TCZEFewEuCW4YbA8p0dEaJva/34qcb1wzzeBqs+FOBT/r9CCUbm0JkZ5nsc5A2
X-Gm-Gg: AZFdTZdX/wq7GgXxoMqzJmpDC7u6bN2bo0qVs8ewJxn2p77XYgP187qkVel9D2rMx0n
	sEgt8njVKL2QhF3AsEPbW8HePDh+h2upG+ZMHbTOvFOWl0Qpa969DdfJN7ATZtAgXN/rUDEq4o1
	1kxbbLZHtfOh+Hkta4XL1MDpbAE4jzGuWebJ0ynP46Vk5Iw992jLLRJBxmEYvB9595qbKpuk9oK
	iHo4yFI7D/rsAkUCAzNEurgmJNCjlAoIydfQ1Zmko1lkfeCzl7Uinn2Nk/n/Bz31ldYVAfjiRvx
	N92rlP8S1hVH2QMHA0NQiW2bgJDcgr8CJasapTjXt0iJsDy34sRrXex4HSc++uCmfLgzVf6hevE
	l3l4bk4D44u6Ys2Sk2g+UDvGprnBH1alRxSq0c4qPLHdks9e2Gq4NRiZJfR6PCqcjflhCNqSgaN
	c/H32xUeDLvWiUGAc+VgwDN7S9Mjoq7oXchgVB99WfEJbEVY3mAW6VY5NEZHrx/LKn/CkdkfUkn
	eJx/WPjD56GNsFEDx0vkRqCyqXHI13dObJ6GIbVzo1Jwhaj5PL4q5d+9ohpZeyKYlZyybQzEAXu
	NxbLWEEPzlEC8k0J8VgNUzb3bKuhxeJNXGLB3d3YH4zwqtUOdXYwlG5B2VUf1jYNC2gQfxtxcmV
	qDvWYRAVz8NkftQa8+OvP1hy8HEc6weKs/0YWCgRmJBUuyf0sHuHNxYRvqPC2c+oa7XVw8fYZh7
	lRG3K01hDQfe3/P4bBXr+i9aN3K4imYJaiJXer8GD4zeZvtVxPf216eYKxeUci2+R5WIieir6Wc
	EvE/hxIrth4RpAyS146f6HkLgN/MZLVl5mcu6cYJJRNraXbAzNzcv3KTu+tnw1xQS75x2CZjXS6
	v2BllyJCtPrw6P64hMRoniwkS5rjhnGg7x9D1pe2Ynj328Y=
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr10377265eec.32.1798097487875;
        Wed, 23 Dec 2026 23:31:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm3097871eec.2.2026.12.23.23.31.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH] mpd: Upgrade 0.25.2 -> 0.25.3
Date: Wed, 23 Dec 2026 23:31:24 -0800
Message-ID: <20261224073124.706985-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134989
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- decoder: ffmpeg skips broken frames instead of stopping, fixes a data
  race and inaccurate Ogg/Matroska seeking; mad gapless and ReplayGain
  fixes; mpg123 fixes truncated song ends and stops after format
  changes; wavpack fixes playback inside archives
- player: fix spurious "Not seekable" errors and an ignored seek to the
  start while the decoder is starting
- output: fix a stall after "moveoutput" at the end of a song
- protocol: "sticker find" normalizes filter URIs

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-multimedia/musicpd/{mpd_0.25.2.bb => mpd_0.25.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.25.2.bb => mpd_0.25.3.bb} (98%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.3.bb
similarity index 98%
rename from meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb
rename to meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.3.bb
index 0f7e5afb28..c2cffe47d5 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.2.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.3.bb
@@ -21,7 +21,7 @@ DEPENDS += " \
 SRC_URI = "git://github.com/MusicPlayerDaemon/MPD;branch=master;protocol=https;tag=v${PV} \
            file://mpd.conf.in \
            "
-SRCREV = "16ed23c57bb85bc02db75caa3647793789001512"
+SRCREV = "80d00a739fc9403a24c3d62065836c8a0a540cb2"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
