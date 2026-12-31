Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34391.1798721622223165822
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nXywduZu;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d6231bbce7so4720743c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721622; x=1799326422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b027pTYPCHCofuIH5Fak4BUNr/CxoLAS56qK2hBM+b8=;
        b=nXywduZuGrzmNlEJbUSjsMENYq3LkR4HlfF/gMDXR/O/ZrtJZ74MNykqLZ23yBOjLF
         LNzHEvWL+K19uVaKwG5zbDo9yUiAZ5R8AKmLoqeZNmQnc15V3MDZICHiXixPxgkpPMp4
         XyccgFgkK67D5CYqyUMC6vE0kpp6sQPIFMeVrufz7myvromLbSBVuHZ2G6H/duDnygDQ
         jxWyVc3/JCHl4j3xKj8BPAv26a67NlEx71JA4R68hjKFRBrhO62dIUVRV32wc/WpKr2n
         GW051glMD5XTMiNuyNH3ln0YqtEhT8wrzJD65ikD/dFX3b7tKHOFAWhUEkCPmmyc5b1A
         C64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721622; x=1799326422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b027pTYPCHCofuIH5Fak4BUNr/CxoLAS56qK2hBM+b8=;
        b=v4170eOBhzPVWg450+NictpH7t07yqhi+tigYArRId58067NEKUEZdEPtttUMH/KA7
         DMtH97EO9zE3BSLyRsp0frIqS67SkRqMaDaHGwnEFjsjzxo8ioUW5zCD7UxAHFxep9+H
         JuPbegtRblQtRdMgUYhFgtSwLpaKENCyVzY0jXPTKnHp1ls42Y/3c5cfk+5fsfnSUCso
         i63cRmbrKuXcUN4BU13V+X1adGjGTzmP1b7WQMLgEzqymYPP54HLCCrXEgBab/9snohk
         A2WrHPvNo8ifQWZodFSTuAuEDOOmDGFRl+BMxrg3uGGMCgSXzWzqfky/Qq2q0oPwZh7p
         5boA==
X-Gm-Message-State: AB4q+uHDjQTdxllbLxfFnZsJy9V9a1WJoTXXlHnJOkCaA62+n+mR9k8A
	/XDtdhLQOMqGLISjVXzCKP8wHsOn0urto06FbQBEW5NJaNcKPFeCVDUJPNasKdBiGVY=
X-Gm-Gg: AZFdTZefSYcI2CYBNEyrvzMCSLosEyf7iKIbIsaVTVlk7tYKy57gX/WJlfwNXmBC+7H
	beYCTnVbheZQiRKudmDAtMnDD40sLb64K9KWB+cm64ibRdoUXsJwn7BBG/GfHnaeknSXJPg8ipF
	7Z/wRqeYzHyDVNnviR8mr5/z6soPHvWQZ0ackX5t0YuXIb2gLh5inKyURTMXnqoBbUCiEOcOtl6
	jvYrkMONnQocTGtIiF0gZuILHnUScqfLShFiVju14Q+M0bdtcXAFE4nft9wzVOYRKqJC9r5olJm
	waU7F9mqQexFuA91uH6lQVy+hakAqUFw1iyrruQMiJVFj8xGXCBfHc3h0yFLdT1GmcacBUO28aV
	M4YidoRzIsvz9KbG/bGn/tgELxDC+wYeVwk5V+wBPHK3rT09LUlPt1HaMFB5CbnR5uLXJHOvr17
	6ekdcy0woDGK/vGFq4lbV2IUN0VLSO0tKzMcPnVFFKX6gwfZqTvjMi2vkRQ2dQK6YbqTVPGb5zc
	lF2c4v3U1en5YsbS72j3Hksf9JKuKkKEEgY0r42776GX9LaUDhFqKAFXe1o+mf+GQbk5kLTq8BW
	mXTknsm55l5w5sW51CVn52WH2VKgpiEwxWinAcvAkGhJYBNl9dPlTiaUMQ/ZFWFt39giG/fj+Kn
	lhvD/PnK7P4tMQk9sp8c2LvYELG279oCVD1qWNbmh30GzwhAZI7RMROLMDRrd1aexVxLXhw30RR
	RkpnZfOhy+dDQw3FaLI+guTPZfSJE8Bj22dHe0vryH55+imzzpssPJXEMyA1awj9nm+aOGQZOx/
	3R23cTdp1DK8jSv1DRaP16+Yce5YfjopjFdX8lKrnOcF0xuvHha9kRBVjMpI9VwC1afqQVR2mEK
	oqX/oRmGLiwWNBm0TqvNbMsTrA==
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr45235860eec.0.1798721621555;
        Thu, 31 Dec 2026 04:53:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 04/13] python3-invoke: Upgrade 3.0.3 -> 3.0.4
Date: Thu, 31 Dec 2026 04:53:27 -0800
Message-ID: <20261231125336.167904-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135225
Content-Type: text/plain; charset="utf-8"

Passes a buffer of the right size to fcntl.ioctl() when checking how many
bytes can be read from an input stream. This fixes crashes on Python 3.14
and newer.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-invoke_3.0.3.bb => python3-invoke_3.0.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-invoke_3.0.3.bb => python3-invoke_3.0.4.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-invoke_3.0.3.bb b/meta-python/recipes-devtools/python/python3-invoke_3.0.4.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-invoke_3.0.3.bb
rename to meta-python/recipes-devtools/python/python3-invoke_3.0.4.bb
index a5e6198ce8..d283abc22d 100644
--- a/meta-python/recipes-devtools/python/python3-invoke_3.0.3.bb
+++ b/meta-python/recipes-devtools/python/python3-invoke_3.0.4.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=a8815068973f31b78c328dc067e297ab"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "437b6a622223824380bfb4e64f612711a6b648c795f565efc8625af66fb57f0c"
+SRC_URI[sha256sum] = "069f7a26d84a1a269979158ed8af142bb57b2ac506e4c07ca9ee6b63bac40206"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
