Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70377.1797233321940915765
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DltcMLia;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so7040055eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233321; x=1797838121; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fJrvgVGFAayG92Rfuvl59QaJ57snH8DYHgFU776hgCQ=;
        b=DltcMLianUZHPf6r1hbICvr+GL6xhSS6S4aOmAKaeS2G5wmcQWXqQst/Of++E9u65u
         H/kw3ZX4ayelj1uwJndR3FYp2tSvfPZv8ZG1g/d/oJG3T+YkpYoO5Pmz0EKPWKgQJlsq
         qZz5UHyhduew2img9wRCM7m0Nbr4Y/FG6AsVSdoBqaXx963QvaxMQvatF0XbBP1WzKCP
         8Jf7dBUJ/lGb983tlswfSvFLYbCFMqGWlS5DU0hxhBcAg2v0dypvHXXJ9Xu92C3ppYiq
         hTclGtY9oFD6xJU5V/AZ9f0aEJD7XyaCI+5dU/BN0IR+KcPwA4X3mTDMO/tvmOQRue+h
         DDZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233321; x=1797838121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJrvgVGFAayG92Rfuvl59QaJ57snH8DYHgFU776hgCQ=;
        b=B8hFLRtjuTym2fh756hrmnw94qSJUXuxmUQj+PPmpI5Dg6xSUM8BWN5+AJWd9zXLDx
         0mV6awe/OmgxPfqOUvkI6AuzYpMZOxGTkt56PT6ko1dw/oYGapXSEIBeLBEDADy33/jQ
         2y4FVrgxLcVdLgZGdqpJOAh/86aTeV2P5K9QBrdK4P5sCEuNbxNh7RirBRRBSBZ+T58W
         xKRtK6lvZ4lPVo8GGnctDOalL0gzctWxRSx/we1OxR9vIv18Y1LCjDrF0OHraI31cu9a
         k9ygElVQh63KlKBQkyMoNmcOr5qY4wvvmuCM9DvWp/cNj3LGgwEVUqsaIG76IVq+IGmq
         RM3Q==
X-Gm-Message-State: AB4q+uGxV/yrKdT6syQbNz3ayhnYI3qoOVCAm/KS98kdoW8gjLEf6e3w
	g+l+XeyB2c+Kbqe0Kpv+pF4glnGNYBXvlBwWO6VKFmpvJ+JpHMxCv5RfHX0wCzdge6hnISAX
X-Gm-Gg: AZFdTZf3WEs9iFuFujV0x95ZLV1D/18BXtxBC+oAf8j0LR7s6MNnePllv3xoAu/1NsL
	4/nxGHecq9RgHrt10glDCZ2KtPYatkYnwGE5/gEmfptKLzGi+CQ7IjR9FKrWy+jk/uqTA24YIhs
	Dy0TbPXLLK/72VezPwMW+C3dq27Qpvsx+NKfkqfnULBlfyk/Ay557blB7gIp4uL91+rrS6jh3Bt
	Q2PFWagrYsUbzVDADVEJXPvJISNG1i69xB2vcC661LEzGFspMd9Tg9FzAVNpXxDlYvPCZp59aXu
	OWg1oOW5Pc4rynqhz2V+B/vhoeGT/fJUGGfe1lky7fl+hh/bpU9EGCDVJEBdEIkvNRZF1/dmYM/
	RdZwMW/8m+aP1KH4syUoWj5g4O961kdIW6NQR+XtXeechIGKMmsz/ySydn7dW6+rfD3Pm1sKGI7
	faBZloJ1cKaL9+UrxNsAEn6FHpqz1bu2C4CDgRMuMjckLjvFL/rdPYUxgOjhGV5YaHxtE2gug3o
	cYWCRPZrUvo80QGM5iKvbsl2m9bZ6NsMqLIoCbiVmtMujkmlw6+I0+pv9PvswjmvuwVmZeASwfC
	2HYc4gnMPiikLxpnZ4GoxA9+e9eRb8Gd5e89UHcdz4YbP0OTRcvE2377JjLFBejwyk7MHeMoG67
	tMVKJVjcAvzb2ML+kgoRGr5ECJ5Qtd6RrFKSOCffvD0zS2rN9LceClr5rcRIE5F0z5Oj58vkd14
	hhLLXUJ9swCYXqgd92qDZBITLPdRZlzCrYadiQFLygTSCrZud3zlrJlO/6xIF1PCztSRqvYwFlS
	Fiu4xN76lMmrPm27C1JqL6F0kVNwi1LlbVcukTwcpsOkKhQBRtMwUi9Rv3/4opZBmXRuIPjS+2d
	+KIaiDp3PqoCIwPR3powISaz/g==
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389fc983d47mr6995503eec.36.1797233321262;
        Sun, 13 Dec 2026 23:28:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/10] python3-icecream: Upgrade 2.3.0 -> 2.3.1
Date: Sun, 13 Dec 2026 23:28:29 -0800
Message-ID: <20261214072837.1844204-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134418
Content-Type: text/plain; charset="utf-8"

Fix an IndexError when prefix, context and output are all empty,
importlib.reload(icecream), and ic.timer rounding just under a unit
limit.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-icecream_2.3.0.bb => python3-icecream_2.3.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-icecream_2.3.0.bb => python3-icecream_2.3.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb b/meta-python/recipes-devtools/python/python3-icecream_2.3.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb
rename to meta-python/recipes-devtools/python/python3-icecream_2.3.1.bb
index 3a508ce229..153a2e1741 100644
--- a/meta-python/recipes-devtools/python/python3-icecream_2.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-icecream_2.3.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/gruns/icecream"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=eca5ce1610d64ed40920efdce85ff8d1"
 
-SRC_URI[sha256sum] = "5fc512b2c8b858e9b2daf32fada338f1f0c2615db8a2e39fd71c633a0dc6c907"
+SRC_URI[sha256sum] = "a727d0972775510b216da6cc314d100411690a85b73884fd13a66eaaa1ed690d"
 
 inherit pypi setuptools3
 
