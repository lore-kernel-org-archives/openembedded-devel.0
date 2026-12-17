Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17754.1797503740039464737
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VMB1dzFv;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so609084c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503739; x=1798108539; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhyPfBODv/NgvjkZtt8zE8g+bIvml9scUfNEOOK93Rs=;
        b=VMB1dzFvZiTDueLEod20H+phc+IwgaMDqwSmJPlQvyVG3MLFj+BZneRU+BBDJ4G4YR
         9ddgxLQWb4+u2uHNisZg7jTsAzAiWdFBiNBCG81RMrWirBURsxi2M6Cwz3qJj8w1flrA
         Vkc8aF86QEub46zY1sKweUyIKtclFyHMaCKhfn6ygJQ38up1hwxuoyQMflN8ysqOZ/Zd
         S1qWyRDjKwsDyEt2IA2Uv5ILcK52Adfix7MlWpbskPrilJp9RDj/3tGr2PcYhVX0/bSN
         9vMR34ZG0QB5uwMbBZF1N55GtaegpH/WFd/hWyXjJunwOd0tBP6Xr+HPlNGK3yQaK0Vk
         WgIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503739; x=1798108539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhyPfBODv/NgvjkZtt8zE8g+bIvml9scUfNEOOK93Rs=;
        b=wu+t6yu/7++neshfJEHeZo2fvibV/r7mWBfKepkWNMz3/+vxA0ZZbCPeWmmj60OMwZ
         nQZYAThsiixGZjrqhL+MkTVratqisaM60qVnMWdTsM7cj8xwZQDDU0WpwxYAyuxGQwgJ
         GUZ2cg8G/w48Ga6kWNHWMvBQDHi/EdjpC3IYBtLlJGqgKNw7ddHadttNnUhfDbR1mpR8
         tC0L4knWJwp50tdaHXqgbDsgCYBLEvC+KYQn7e4VdowVYJVHknd9bG1cd+Q9GDJM6w4I
         Rkyf7PyA7TxPkG3xlghqQCw6WGaQ09A//nutsvFsxkLcCzzr80bVHS/Vu5VQCdHiZPRL
         z7Kw==
X-Gm-Message-State: AB4q+uGyU2iYK2cOssXgpTQDyr4CPYCOqQb4fuKR54bVh2hUQ8Dmcof0
	ul3tDYDt1TRpFOJhqomDzKdVX8HuyQBMs7HFLu/NdPIAx643LIyVXmehHobKTGApCbg=
X-Gm-Gg: AZFdTZcDuex3wnCAsbe3WTap+D60u1K1irgxuHcupJfmGRzpeyjOtabv7iueJ6oOOfd
	Yt3/3wQYyzB/LDh2OI1rAIOQhEEGceRiJJzQP+iTpfyWwNqQat4+O4/kpsE4cs9TsbaYBqcUHyl
	pmL9a1k+cmqNvBB9yA0pO8rWo5LBs8UHoQPdaCnIxEk2dfhaSuy/jnWAVzm5aCop/SxXl5wSKqG
	h/iibnEqRIxmStjTGChSL0wbhsHakZBcPuKhak0PM10y6mKAjFVgsYhd4j1jlcv0qFPQaWnxKts
	Z62Thcq7YDi9rowW9rIpCH9oyCNU1h86M/90vY5jVQDpryHywTCzxQrRSeYitOJkaLVrZt7XBzh
	T3OVoTxkXLQ/CIo70BrtkNtPjJXK6P7YNdcKH9u3YD5nPxk+NLj2cTOAN5bH1aSAGThgWBB2alg
	ufqXoVhiuLhEIeFO9K2hdiueIuE6tRd5TYUUIpHicWONlH7cYyx/BSOvTsA14JZmEjmsAprFiXj
	rUc4OyBpmoDlnOPLAUmkC974so4P2crSjEz4GNrseYfuA8rohhHbf9Vpi+2hmVgIJNrI8Po/VL3
	8LPVITbAtEYCGm/pNaoiH656nECM2IqGD6+cQ/rvWfoRJiLSBPSprcNzbZAdc5dfDb/97UlBvVo
	ddF6q8JLazmuLS2pCqVVZnnE8YQdZXEM0ViOz1WLchDRA8IuNqap88pLoRAiLBoTV/P/RqsBIed
	2+bhk7tC67ZQmojWDScVOSS8diBOycF8y+3pPSnpxBQjkuoW8raWZxCA490j3Zt05jcD438CTbq
	EULX7a5LnWd97scq8eE2txb2q9STWeFWSu+R21n5omy9tvfsHafa1vaSDXtQMiwFB4FcoB7jtsT
	BoYjqfUJNDdLE/GrfoDgSNkuew==
X-Received: by 2002:a05:7300:8bac:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a7267c169mr1736935eec.32.1797503739219;
        Thu, 17 Dec 2026 02:35:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 5/5] sngrep: Upgrade 1.10.0 -> 1.10.1
Date: Thu, 17 Dec 2026 02:35:30 -0800
Message-ID: <20261217103530.603318-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
References: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134542
Content-Type: text/plain; charset="utf-8"

Fixes RTCP header length truncation, validates IPv4 headers in the
IP-in-IP walk, replaces sprintf with snprintf in the call flow buffers,
fixes key binding counts and supports gzip pcap files on systems with
funopen.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../sngrep/{sngrep_1.10.0.bb => sngrep_1.10.1.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/sngrep/{sngrep_1.10.0.bb => sngrep_1.10.1.bb} (96%)

diff --git a/meta-networking/recipes-support/sngrep/sngrep_1.10.0.bb b/meta-networking/recipes-support/sngrep/sngrep_1.10.1.bb
similarity index 96%
rename from meta-networking/recipes-support/sngrep/sngrep_1.10.0.bb
rename to meta-networking/recipes-support/sngrep/sngrep_1.10.1.bb
index cfa090ec56..fdcc2e8fc5 100644
--- a/meta-networking/recipes-support/sngrep/sngrep_1.10.0.bb
+++ b/meta-networking/recipes-support/sngrep/sngrep_1.10.1.bb
@@ -17,7 +17,7 @@ DEPENDS = "\
 
 SRC_URI = "git://github.com/irontec/sngrep.git;protocol=https;branch=master;tag=v${PV} \
 "
-SRCREV = "3b5a62b27b1851784a9bd8d358828164f46d1793"
+SRCREV = "c1a183ff555636358a827e2cec3595ad10eabe31"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
