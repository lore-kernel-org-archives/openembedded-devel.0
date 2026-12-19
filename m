Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10289.1797657119042921400
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hNFWHcV2;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4554322eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657118; x=1798261918; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UF1EAqM4kim4wGM0/SH/qr8bpK4dFmSGIzeIjyheZnM=;
        b=hNFWHcV2JB3M5pTpcKBKxVsSlyis5MiiZ+4H5SrWlYWB4V9dtoiUIbRU1s0EqyGfdl
         wloadYECJHUTfV3uIv5yX13JFXimdoveizUs6D65P5MD1fbW0OgKs2WIF8SaYNyuVKq/
         bk3m/bUdL/11vyadhHJPWtVY83OOJfNaaEQzKqfjxE9WpvIEf8/6bqAEO/pL3EqXkfHW
         5tg2uUxZlnxLK7j/uUBqv+mj5e+GGOCthjiQueHIRLIKe5B5Vvjm9CN1HrQU4fiKEuyK
         iWyU3VfF/9dnSHE+etnUIjoNxfARWrn0Bm/3Kl7F8arblzEh4UWbT8m0l0JL/IbsYb9D
         KPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657118; x=1798261918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UF1EAqM4kim4wGM0/SH/qr8bpK4dFmSGIzeIjyheZnM=;
        b=W4YGcTnF4ZAK0CELBPrPyj6LBA0QmWooV1ZesFGjO0SbyYdUk+fgZfyljiAaNjYgis
         RQTrKOgzwfm+GIx6MpGtIKWf1oNrQto+gvH7aKHdLdQFey3ytApGoQ9JsB9+vEUgioAf
         mBKjWesb0cEoz0nbzKgM8wYaXsOED93MG3gcy2w9fuxanbB1WqCy239ZwVMDN8VPeNRt
         IUCCmZHKsDhL8WayXh32+1BlDVnEoXEel8Ez57AOA8NyJvl59g1Fglg86Jcx2XUvzrvU
         vxcvqevGE1781ApAnNN6b3mEgMOaA7KMe9Y2kFvIDTD8iVPbLgQjE8TXHXBGzg2qJ2Wr
         EVSQ==
X-Gm-Message-State: AB4q+uEuGF231tVoHcKeicFFtmMaQwE9tQatJhv9SPrrWtcPqHr0plEQ
	vIcVfQM9ouZabXJ99jgAT+Uci5YMsku3aVkHg0HR/Chqn9EZ7jB/t3jdme5zOrEpRQ0=
X-Gm-Gg: AZFdTZd4RKVMPVt8/XklwPueZ8ThnoDLeCu7tybbWtHpb6XLkWzipL8nSzGH4Xgfj1v
	wlughqOg5raV1nvFTihYYvD/KEi3Ye1rawcn+t7jN3WZj/5+Ah5feoa4aR8oM63XN5puS2vTNO+
	/ZFNnpoz2R5FrweX2GU02VhT3yyAFgF5l7eQXnKJFZJHnFc05/p0TJjg78jJ+dV97wMkPLshLHz
	EJCKZV7q4MRdBqL4qCsv+N9cTuA494XW9+MI5TxAwu6Raqc/wBi9khi/8bAZNBKzM+VQJPjZtG9
	oAG+0/A6ghchVeIKy0/hI7eR6RepaGTjL+FkenrtSSMJgIl7Mo5qFUJUC1GaRg1LccE0S2b92Bt
	75oDKOuQtk9W6lov+Kx4Awwz6AelvPA5oFd58aVCrEnvuHqGFlynrKDwYEW81Pd/3qyje2alXc+
	CGEPoJ5M01S8eI1lsn5zeNSDBuzSgmwgf8fpvlybX1MrOU/pT6B+R1wuQ1WPknjXGJ25a8Aj+u7
	kZKowz2LBvyxmjgHUAwYqPXZaFrq8r2nzMxvAEA0y7qNOnyIAw9CIyOlPXLekmQLmWHBvoXvivt
	3QLhb1EnX+m5FlWcqsoNZJ0IcSueRDFrHlz+r7VmWLQUEMYp4AUitEz3XJE7qJaw6UsfOMUkQ7M
	PIEzqw2fcWVm2ImmEVGSNAzLUa2qtlvjMYycBowq10WpXt1dOkp/WUuhHXctfgeGqu3xWxyw3QW
	DQINjMggUr6IgUyytdl7B1ZYpVskGWJjRkT7bvKOPTg1oL3x2xzwIqn9rFFBkoH/mYN+VOyFUlK
	PyDBtxp8ZgJqN9p7jKm2I6HCmhFSZsBSkGaV01MZq4d6N/dwW7bH3rU4C0Iostw+eqSwVlyAQrf
	s4g5hm8jN5zcs9TKNYUsCmOU3Q==
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr1143155eec.10.1797657118355;
        Fri, 18 Dec 2026 21:11:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/32] python3-qrcode: Upgrade 8.3 -> 8.3.1
Date: Fri, 18 Dec 2026 21:11:24 -0800
Message-ID: <20261219051144.75146-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134679
Content-Type: text/plain; charset="utf-8"

- Changing mask_pattern after make() no longer keeps the old code.
- The qr tool honours --factory-drawer when writing to --output.
- Gradient color masks no longer crash with a transparent background.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-qrcode_8.3.bb => python3-qrcode_8.3.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-qrcode_8.3.bb => python3-qrcode_8.3.1.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-qrcode_8.3.bb b/meta-python/recipes-devtools/python/python3-qrcode_8.3.1.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-qrcode_8.3.bb
rename to meta-python/recipes-devtools/python/python3-qrcode_8.3.1.bb
index 80134cb8f5..a6355e9630 100644
--- a/meta-python/recipes-devtools/python/python3-qrcode_8.3.bb
+++ b/meta-python/recipes-devtools/python/python3-qrcode_8.3.1.bb
@@ -3,7 +3,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4b802d2a65df4626623c79757f486af9"
 
-SRC_URI[sha256sum] = "9af5188109df722bd6b629bc66753d863f4c14023f4bf6086720b4e0d0a15155"
+SRC_URI[sha256sum] = "1cfeaea9b4412af65ed8a9975473e892d00e6e2fee81fa1ba2d4c6e75a103760"
 
 inherit pypi python_poetry_core
 
