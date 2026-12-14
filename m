Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70267.1797233314222243080
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gkhe7nxG;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2428328c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233314; x=1797838114; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Fhgj+4imHWUfIkeqUss+idat5GGSnt0v2svNDc1ViY=;
        b=gkhe7nxGVKrkQ9KSkGaJ83IrNcBsaxBKV7p2frBwKPdkdhjwGnwIaEkA3uNmJs2ujR
         O1gD8dqDf1NsnPYgY1LjFnHvtMb1JoNrWzhfp9y7wHES6E8iyilGf+FWbHPfgfP0PcHG
         SEHNXRMh3zC9mmDiRmGGbbmh/RGUc9DAoDQDWkJKezlNiV9/GDXT3VDiTRDlUlheS/8h
         KT4211XyyMsyPdnmqzqh3ZDUW/TSX36y9xGYxg5A6gNIRNi76SVzCg0BLENlKD75nnTx
         U6H/A3sm+6OPpdrE48AnaiUBioPYJP9e2vGIHESH1LCzqOO7C0BKn/HQWSQ7kYrRolla
         Y01Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233314; x=1797838114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Fhgj+4imHWUfIkeqUss+idat5GGSnt0v2svNDc1ViY=;
        b=F8tl6AA3Ppj5ww9HSOC9bP5sFnrT2Ng95Jsnaa5atNk0tAtRJKpCMpkwR/xMHp9rsz
         tojuEAJsveCm/yTeImYYCTuPZenokBIGChwnm23wpL7Lnz+/EhRjQ7Uo0gZq/XFSE1om
         SpaY5y94hU9rzreJw5TvONigK6DJaCuL3GmegxHu0vTsd1RBvqstA1WvSKF3X6q6/5T8
         FowT48nuDfIArwII2G0paz0V1OFna8H7FNDXpFkr78GUb5XVaLb+pGDg+dxtr82+EyQ2
         xctrDU3y7mUKNv9bdNoVWxi1q0M33tznam88G00xljlvaT9g9Hi00x0TPU1cyTS1N1LY
         5bUQ==
X-Gm-Message-State: APuU4Z84nskHUjUxPUFQvkJOzPNvPSfpAgaU4AlnSmWUfIpoJ0TLk1mY
	SY1zclP5bj8RnPRW9ep2MFejWrYL3UrBVDtHtMhqwsUhmVP8iVdoHWxg3bsHD1+7SL2QNxYj
X-Gm-Gg: AZFdTZcv85E6zu7SNDpAZc4Fz2hYuk95/9H1o4uXqvVpZh/ANkuchZSkiRJCojX49/Q
	GtmZPz4tr0c4Q3zfgc7yj8nqNEQJ0jHQ0oQpfIuHz+YQHmHYNxRuOOfFnqLVn1z4KtUsq24/VC8
	tpdu2/b5QglbyeLEWhGTi5SDnO78CDiqOFjjkagrquRYKQ1wRKuaydvRmxGqSzWqcPZhcz/87n1
	gTo4TwBTz4nxpj1a2i4AT3vgd+akVGiD9CnReuSW6U4Cz53FZ9ClZE+iGZbdw86vjfc90Zteb+t
	u0nKX1qysVQbT9OsjXTYd58YSZo/hXDckm79iQBWwzbKsVD74KLq4A4Ex9V5RBmAeKWyarGSQdb
	eE3E8fKgG8qRcjB0flMkXlf8zX76Wqq/5BGQAcFC8GM7xnrPDYtC6T/DBEI9KlYeqDFOxeRiDDx
	SvEePvcMbYhw2r6ylbCDaylbDBMae0Leb8eLKJwj8z4zMNbiUFoGuvzh/pwImTOzOnwNbizaT16
	sFdoS2xMW5DTc7HKu1Yz3kEG/ECbo50elF2bWFNdNiKj27YdnJ91azPakqomPJP8OevLd2chOJu
	oRHbyr3N1o19lmTXl+lyC2i5rYD19CJMW0BTABXZJIgLp4kifbzkZkCipYZnfLYU0UZmdl3UX59
	NyzMA2SQfE27cEzOe0hf3HhwYjvZQO3nSvpnXPXN8j7hMvx24YhsdZ+wBd9e/LkkJrJr7MKoSer
	AnDe4KR8DfKEKJVNZ1kdShxxWzmphRZ2uxvMNG9fsD1j3fo/5bhpcOZWHqeeoEOMzvXCRec/zZh
	eWu84xiKWe4xXtU8Zyt3z7IHE20B9Sy91LseYTfU+vPOnG7jY9UIbWmlNFd5+PoMAXpJdDeX1aR
	Ep1Nn15fARGUABE+PHTmM//Zxg==
X-Received: by 2002:a05:701a:ccc8:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b621b26b22mr4601411c88.14.1797233313519;
        Sun, 13 Dec 2026 23:28:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b770a2858bsm8215983c88.6.2026.12.13.23.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/2] weechat: Upgrade 4.10.5 -> 4.10.6
Date: Sun, 13 Dec 2026 23:28:29 -0800
Message-ID: <20261214072829.1844144-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072829.1844144-1-khem.raj@oss.qualcomm.com>
References: <20261214072829.1844144-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134412
Content-Type: text/plain; charset="utf-8"

Bug fix release: PHP 8.5/8.6 detection, several memory leaks (non-UTF-8
terminals, color rebuilds, /item, /repeat), /window scroll fixes
including big-endian scroll_unread, and /set diff with unchanged
options.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb b/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
index a0bdcd689d..a616c9ea67 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.5.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.6.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib libgcrypt gnutls curl aspell zstd cjson gettext-native"
 
 SRC_URI = "https://weechat.org/files/src/weechat-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "1ad22c0ede147d952cf9eaa35a61c2327b05fb3d90b295234392559cb2f866ad"
+SRC_URI[sha256sum] = "914263792e669252e0c0be0f4d671a182934efc2be4ab71576e5ad753cbc4a09"
 
 inherit cmake pkgconfig python3targetconfig
 
