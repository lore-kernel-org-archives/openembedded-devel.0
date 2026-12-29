Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.655.1798569918761161706
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Xn4YMAf2;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so5110054c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569918; x=1799174718; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yVj6mBaw5NoqFAA1q6scE2X35qliCwPP9y7IB0dWw6Q=;
        b=Xn4YMAf2d8+dEhi5xR90CvtkLGfeW2qDVVkMnk9WL8U4yxzT3aqM42j3WORew1MpIV
         FEeq+f8aNtujQPbNSfrmK1cT3d0sYSygj20Kjxtz4voVkMb60SliVTXxlOA04sDb2/kh
         7ooN4FfuNlXgyjTyu09BxTAiSNTsKRUJzgaVyn8DLqp14r5STUkd5twiyevAwkz2940l
         Al08ds2FEeAHd+lFHC7WLHoJSeVoI+dLfqVcUihDmXGpxC2tV4ALXhn1dW23hasfB8/K
         n7SrUmA2qirO5fSMn19lYPdqnT5odu0LRHsDgfcnMlvc+lhfrZluLermAzabzcnYYhxI
         6uBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569918; x=1799174718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yVj6mBaw5NoqFAA1q6scE2X35qliCwPP9y7IB0dWw6Q=;
        b=jjD5GLvs4nPQCiR/3C4+AuDHVWavo5F8LtdXa92QxT8iV0WnRONg24uH3GSmHRv4yC
         2x/zpJGADf7cKr3WJhmY1FkK+B0snXtlBWE4GmcwwoFclqgc/69h5j8r1as19opUgu3/
         SxT7P76+8XJmy6oCNKjalSy9Y2eWWRQ5YHm3Dz2cQaKqZuM7i8AbAbkWVWfRDOc0tKIf
         4mMxCPSLKklutqPscgFh1VbQdTHcU6JruX03yUXEQUbJTirNvjclmYKBtQpMIs8zZV5U
         qhRCASmByPmUHdn8zNkp+L9GTm0TE2xEMTfGbz2dPhcddKQIbfaFQWc21u8Ytdlw+hHg
         mbTw==
X-Gm-Message-State: AB4q+uEJVHUeLkSOOuGA0kBvlw+R42D8CzpZM/HqV7MLUkHPXflO9kCw
	Yxmv3o9x6XTRIriBNCR12biuuahhZyrUH6qJsOmTxiwXyH8jGDzn9B3fMGuyX4ZbpQE=
X-Gm-Gg: AZFdTZdW3bq9dct1eqY1PQ7XNtBqWdmc5iaYlVBNKXCK2ppbECN13DKjW7YLys2sAyg
	FrjLqSxFV6yBtA41KOIKYj3LqSvdpwf4LPBET69t0rB19mcEpjASdfA5A/srkZv2U3mX6UYJFK9
	y83QrjQLVWVdNIh0f+sLJ9u0BxfgSJLXUZgN4b4cxdgC31WIcRHdXAqqdt9gxYnSZ+fV1Y1WGYR
	1eM/igGm7gDy4hD/37rHfDS7LPo061ydqAoBJo0VULecu50lhMPaRhUcChCnc4FaEp4clrTz85R
	41kyIw6mtY6wbBcgqaHOXOlyFGRs2//3K9Rh6oihoYZ9IoSRSqar4unCr8fTL2ZVjvEJCh/oiP/
	0EVqMPO1c1fz/kpQnUy2ESyPZfX71o1v5hpD0EWyYoBGUlqHPzQnjAOUGXnAJLu/1N1/+JWTTHT
	+KDp6sHK52E5gnMUqFCAiuutBU+hhmcKUfUSAJURjAQ5dFE4k1PuXvcctm0Xrmx89XMmoXAxkLF
	xFiE9BDG/5fKv2XaCaqw0kIsmAiLmW9yfnV3GfspagjOOB/Dee37K3+u4g94bCLrXOqbAHeRJTT
	sOXzU5+A8fF4lUaWeSYRiOSvq6iv930zSbXCaVWTop/as4oOVC3LhGAvh/ASM4ZS3wETNpxdrAZ
	LIX5JwjEttgqhLYLK8BL0Xw5mKyqUnq8WFrOfMenyki+HyCUbBdCIs7ziH1GJ9gYppfVuAhHyZS
	V+fG2PvpAZ58dyd+hsVyEstVh7sJfZ4y5vL6NYw9SUfPtrkyKpDa1xDfkHUdh/ykFYe2LUwgSRa
	CPULQOmqBBim8aPwsVokkUo0ghG/0G5QO5cGWCdvye5Fo1/VJy9n+lx04zjaWh7bUL1wv3m4lIi
	cTxZs9AzAXjIJL+4VNd+H8tHHbT7Ipzmdp0UpFQ=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr36185240c88.25.1798569918118;
        Tue, 29 Dec 2026 10:45:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 6/9] python3-regex: Upgrade 2026.12.28 -> 2026.12.31
Date: Tue, 29 Dec 2026 10:45:07 -0800
Message-ID: <20261229184510.3644310-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135148
Content-Type: text/plain; charset="utf-8"

Fixes missed matches with backreferences to groups in nested repeats, a
crash in Match.detach_string() when threads share a match on the
free-threaded build and an EncodingWarning.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-regex_2026.12.28.bb => python3-regex_2026.12.31.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.28.bb => python3-regex_2026.12.31.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb
index efe2d9c1d0..0f550195b7 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "41f106140bdecc9b7bda70c0cfd6ea45e3295ce283e45ca1e4b80788836841cf"
+SRC_URI[sha256sum] = "b6ff5c559a38a51b30680c00c267e80c79ab358ab81efb012ed6f58d4ae6e8a4"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
