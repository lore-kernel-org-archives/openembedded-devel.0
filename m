Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32580.1797073481698955945
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DpnWmCPU;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so2445235c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073481; x=1797678281; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVqYw9aievxeSB2wCR1FensuAcHw932vHH6g4ztBUJE=;
        b=DpnWmCPU/+yecvPfP36/6LNKfx9TuM5NJ6Bq7oUy7HoDxqyWVakb5NgAh266UWhJXI
         f89nm89zXf6cvP8Q3qp542bjYvdk67l3z9ctpie+i8iboZo0NgTG53f7J7bixEjVK4Np
         /jH6i8E1bCT4o08hwOn27jt53TsjUVE2A9sQnnyR93FZayCEWSxJJixTg0PNKPXlgjxV
         sMe/ilfS9Oq3AkMcxwLS+f6KZxJ+A4IwgSW6AU8EdfN9t5WpaP47TYZfuVPeTvOgMfOx
         T8RZCwZ/CkH5rRDwQYXCufUbofhAjNE4neti6O+BAN3UEsFBY3VHyRSDriJCFY+ecnLR
         fhRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073481; x=1797678281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVqYw9aievxeSB2wCR1FensuAcHw932vHH6g4ztBUJE=;
        b=OvDfeNSPYU5yx3kK6Cp0SIe8ior0cKNTa26ZrJ7rAsJcRJpC1BOeo6t7FI+YA1aCPC
         hDIomQw1olWAcMNI+y0tBeNQVn5LDHRaYvEvnxUezTmdtGf5PcpB10Z9Wqt7wqy2mmh4
         rjPjejXlzg92qNwgxIpVemyjTEfxdmDxoD/GH7EPEFREYhrwnmO8rM5wpxBw1ZCj4cXn
         LRxmXGrR8mhWOYH/VWWW5JKbu2Ikyz2S6v1a6qTNDgal+C12nz6gBr5Dwg6Omu9H6wl2
         youkcrnnG6BJ006RJeTM292NB60AUh7KjHxI8RidbGn4sn1+p6u3+Qa8ZVlYi0kO+sfN
         UXFA==
X-Gm-Message-State: AB4q+uFyWcVR4F4o8pE2T9N2vK827Uu3rK5NlV48vMjQOlcOrw0n1/j7
	umN368dElA/i535hDWVgg2VS6shHGU0APwrERWzpswrUUDs7P4K9RGupTYHHWvZ/vs0=
X-Gm-Gg: AZFdTZdKdWgYgktEszSUwcfaBIz6z334ITB00/97MoyFzDRp+rRElOjq13k1Fgp4oXL
	Tsd693AT5jmkcNSeF+X/DytYX7yv8ktHSatyAsOFZGVSDOV85GffcqYeBLqZuB9p5bml3anX6A8
	4wEKeDLyXmNbm0U0xbYlAxigvXGReJaXCA9jrlaKbhQ5CGCz1LGNHJXxqKRD80kU4IWLmYNfzd2
	GGn4KntIikFDrhGkoj65uEhMh2hWCgG2NQTlldgCX8+Hx4Cotrm26tnL+EmzldG5ZSRi1WPTZeV
	EauIn6anhzrfBK2Mr1Vwqc4pHXwKEzmWtytJShx8THNqzOyvEEYjiBp4miUWTQLPjRYVgy8bWnF
	1T+nn+v7IXByo+97Y4/msPzfokFVrEP7ZiIAUR4VKJZMY1Xw14mr6dMaFGyxtyuDLMetud9F9Uw
	gKLioVgH5TCJx0YoHPR77AvEBz/513wJ8Pn2L25Yp74JoJVCQbHe+QCriMWnFitMKgaCuPukoVI
	jCJdKTCYL51sgjuA5I8zIrk3z+UKGA69CK3JK9XowLobrcNZ9t8NOFpdq5oANXOIxqxaOAs/JT3
	I9etzsLbNS6HgAeD0R7TTzLPfPzQouKJbCWFG3BaKAAv9zcZNEzC8tfUjHpVcJGashfwTanIork
	2Wb/jUU+nKS+u+jTVQKjKOGdCaHLufv0dQMnK+xez4aBn28bQHhXH/3grvsdgGdhBm0NAd00sp8
	UEWHFHuWurFsT8uKndrzc5vEd3adpGdzKi98i9DXrX0cNkJKJVmQIXeYrnXZbZmF/w6eUXqo6N4
	h/wUw7TNbUXFquNQTNcMKnlOq0hxOGUw0P3pxFX+HIdbycEZp3LgNb/AePAtTie4Q1BJNRJY7k3
	Vpdwfy+mNuM+aDjsAuztZGN9LA==
X-Received: by 2002:a05:7300:7f9f:b0:386:ac97:f661 with SMTP id 5a478bee46e88-389fc9245dfmr599255eec.9.1797073481018;
        Sat, 12 Dec 2026 03:04:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/16] python3-langtable: Upgrade 0.0.71 -> 0.0.72
Date: Sat, 12 Dec 2026 03:04:24 -0800
Message-ID: <20261212110431.3650968-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134374
Content-Type: text/plain; charset="utf-8"

- add hrx_BR and bua_RU.UTF-8, remove ber_{DZ,MA}.UTF-8
- more translations from CLDR

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-langtable_0.0.71.bb => python3-langtable_0.0.72.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-langtable_0.0.71.bb => python3-langtable_0.0.72.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-langtable_0.0.71.bb b/meta-python/recipes-devtools/python/python3-langtable_0.0.72.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-langtable_0.0.71.bb
rename to meta-python/recipes-devtools/python/python3-langtable_0.0.72.bb
index 0335366445..4c10e8177d 100644
--- a/meta-python/recipes-devtools/python/python3-langtable_0.0.71.bb
+++ b/meta-python/recipes-devtools/python/python3-langtable_0.0.72.bb
@@ -6,7 +6,7 @@ SECTION = "devel/python"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
-SRC_URI[sha256sum] = "f9d39c06d5182ea14eb4576bf1da8875af1d44efb166e55d6865b3b59b8ac617"
+SRC_URI[sha256sum] = "c6ab718ed8d0d04cc49c0c87e56d07ce95ff08080c38f502a9fe278701287761"
 
 inherit pypi setuptools3 python3native
 
