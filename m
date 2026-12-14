Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88520.1797289563191750663
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=BmI7Q2Zb;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so92267f8f.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289562; x=1797894362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=opuzvMKn6w03kbxBZc8wWNrGHzRBR6nPB9enfKz8e0I=;
        b=BmI7Q2ZbP7+MVLEkMOZivCgcewzaKvQ29FXZimdDaaHuUEGvtpch4Us4JYgvGyRr3T
         Sulf11jk8ZvR/EHf1LYy5rDcADYblFPQp2uos2yi0RGm1b0O5J3aNYs/ApxXNVss/p1V
         +nnpm1WuKg/15Kup+vwwZ7AixNJjp17kRcloQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289562; x=1797894362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=opuzvMKn6w03kbxBZc8wWNrGHzRBR6nPB9enfKz8e0I=;
        b=G2nZYa3UuSo8MR30I3cgDQzfOtYAplj/oVQg0w4LuAEcvEC0y0sX/EasCuA8D2qc8L
         3N/MKBNrPZsJjuEPXB1She0IwcE/FoRHx8qBUnAFKB04Vzv0RwTLRtkoXKvuy5cT/UD7
         JTB7cc3zaCrWe9ZJyIHWcc0nGDbdySrEn8Yk1BuLF+wROB6zYomv2e5Bx8JuwBeSTx+G
         5tcLTaEGg1GBPSyMzhu8PVNYG1tUajlLJXXFg8c8/Qb/ViiRF//Sz1YWKw7Mn6ZD4gdO
         2qrA7qTnf5xHcH1TjcYKWBMURyIkQBtjKDV43GBClJ32jXn8LcYER7CLw5cG2jfcRVCi
         GiZQ==
X-Gm-Message-State: AB4q+uFnKoogTv6kUhCY58MwPnM/Hkb9dVcpHE+U3Q//JieK8FQpUV/c
	NpPcgaW50AvxMOTcEP9JF3PeHrXK2i+mmOsr3DY1M76Dy4e39D7pspJfVDTtkIu1VdPEF0x0VwP
	Z+/zLWJM=
X-Gm-Gg: AZFdTZefwW9rsBkyXJGBHXs0hPezf/5GIbAZ8jB9PUYUBoDQBttZovhfP/+hf8u1Lr2
	mxS3ByTjY/ULhDGWSAyR2KaK9T2KPxJkH2nrq/3idLq1i8ZEuy2PEXVjDNvctJlZYzeHJc4kc5W
	J1MreVqTbeVRkmxeFYZTxQGDyR7P7kPhW5WK8NAmcP/NBu9fgocE4VzrL4L89CineRiAABZ2sQF
	eaFH1E3HTZoZo/MIyMM6dlzqkF84znNfHjNajJ5WiH/yAMfTlVSeaLQTnKY7nRCVMuETdoiCiFG
	G0q1492Mp/F3iKfgFAkf3gLdsKFLOGlcg0CraJ7og17/Js488m3QX9L2gzI8rhaBGWsAHrEtbrS
	i3Ju9wsqjLsr8B4dQssKplI5vVlZy9wLoVl80kCpn4r+Hw0SsQK7EI0jA2016xjd9LEG7Qkr88e
	2aAVMXCVE8iHSMIdBXszP7C8sXtKCkreZMJtsY0UBLSh5uzCDIAn31LtYrjVF6YEzxmwk0eDE7b
	k5jRLKna21eyEOpW6vcTG7AfM1SBvg7ZxTcvNWeHHRVuSF2c/Ok+xOeM+/GChb8OA2RwAjVF+Fs
	/m5Zre/Uv0xDAt4sKw5xluTqLleUYCJvgQxWZy6o0soPtaZKKdHxmwiF4mua10034Ts+WWjj6WG
	usOfo
X-Received: by 2002:a5d:5f06:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e55b16f68fmr13451955f8f.57.1797289561770;
        Mon, 14 Dec 2026 15:06:01 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:59 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 11/21] meta-networking: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:30 +0000
Message-ID: <20261214230540.44986-11-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134445
Content-Type: text/plain; charset="utf-8"

Set PTEST_EXPECT_FAILURE with an unquoted boolean to match how OE-Core
now handles it. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-core/images/meta-networking-image-ptest.bb          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-core/images/meta-networking-image-ptest.bb b/meta-networking/recipes-core/images/meta-networking-image-ptest.bb
index 0149cb69c6..4e4c8bd5bd 100644
--- a/meta-networking/recipes-core/images/meta-networking-image-ptest.bb
+++ b/meta-networking/recipes-core/images/meta-networking-image-ptest.bb
@@ -33,7 +33,7 @@ QB_MEM:virtclass-mcextend-nftables = "-m 2048"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
