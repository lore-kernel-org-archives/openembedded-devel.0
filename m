Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70272.1797233326481858237
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h+IeJ7DD;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2dca7d39so6168eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233326; x=1797838126; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8t6JGbYWNrrsmrPE1GohzCq9tchVziZIVFLpS4nYfs0=;
        b=h+IeJ7DDtJeY9/7wtaTBCm8gaZnAcKAYDUBWwqpHg1OVM6hPtAk7nMt75ExB6q5G+j
         g79tDJwSJSj4d7yau8pt6amltjQFSCNVBtuur+9jQQuqo7si4jSvqjsA4SxfIQVB95d2
         cyZ1oFHfeBwaDfNgCcuDD3RsVQZuc+OkPWAoI2w9QVJ64Zhzej1JxxcNAsjzjw7irZsX
         gCYUUmVsWUNsja3+I3XStiiiAEiWWDb/lDqcelDEsUZyVf8j1TzCdur4Ldbnd4qdWG0K
         /v5T+DovQpQRmCsSIFNze3kOhnUe8S9+BSlYZrtjiynse4vbsXIj46Zx5bgABpmtoQRW
         fiTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233326; x=1797838126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8t6JGbYWNrrsmrPE1GohzCq9tchVziZIVFLpS4nYfs0=;
        b=b1Ve7uWI9wr5l661IazlWOxew2ZDahJqNaeyoS0ojYD/RjhdLPBfAPyt4YexV8mF4e
         r05B5tN15tVggKh6IwuNUUghlv9sBx090EqrlpR05oKp4M+cRKASHk37lxqUDoUr9JtM
         TwX76E2Yem4XiusMKWdPGCsEl3DCi5WyZTye9dZw9uSjz1uNQ8AnFLQjWGXS134o+oF2
         Ogt3MM3TZfcw2VKkV5DjZHZWTmi6kVfK29dc6z0SWgkzOP9+04dz1ZJrv1a/SWVhex7p
         uRFdA3G3zYU+7Y9luIWHI1zkJ7vUj0Ih/uaDoBBTfQGBUarAbGYrZbWBlNGcP+mN4YgT
         tNjA==
X-Gm-Message-State: AB4q+uF9y8c8++JZYiUDuWkVmcBAXyIaSLYRqDsav5uMcaTAOTejXUOV
	Isg6dwfpm1YbEaP+SpwgGgvzWBp3s6qc6DOBw8bVbJy8bSPs/W2+owLsDkKKpekiSbt5CfR7
X-Gm-Gg: AZFdTZe1YBHQTpmnS0aeXEST0rMEz4bgttbsC0dD09yAgdTnyEEIMJN343gMPIN8kPm
	qzCmx9R2MBA+pWazoe+HI9ZeNzWrweM2TVLTkinjATgZR+eJUOEXOh6Zdy27my3qSYhF5Dv8EmI
	bwMzA+MmYWTn0kJwMXk5VAp6+IJiQ4YkXygkD8g33FLxxxpRaIzP5WO+xL950fyQmcwrHsEKT8E
	JFeixSJSCpa8oKBUoEjCinmbbsAFjDwDUtVH5rYOrht5fM9CpO55wuVe/yE8KaZep8NQDsrvSun
	6eZG3S2rAzX5a3Kts8AtOHtc2VDQLZRFYpWwrw5nU81kp5O5GJUGCaVPF9Q4kh3peK0JnNUuq6p
	Luib2l9jIY+RZLezXP2Rvlguzc7I/eBrVwtb8dnPAGMuv2f1wGEpN9YBs0hWUMLCk6yfLskE84W
	c8jzrxDbFVRRpBWp0vmrSKv/9FPz6LtnI1F++t2gibg968Dge9aZw+eA8zKrkJ5vL8ja8fA1Y3o
	zJHvExDSZbEp7AHEWgPkP5g5PAgpvjHMNl1rWWD6AD0Uh0nWix4Ks5XFZJawxV1PRk2q5hDtse1
	m3umabm2Bl5YEOnVRyPrJhxSYBtaxYscRlb988inGmR/bszAqXEAdCXKNgkGEV2jq901hDEnmQZ
	/2UUmpM0rnQkE+KSnmss6F+x6D1hzY20Xd9lG7ce/B/vXPuqxVLG4RJ85fhyIhaEOtWRx/EzfaC
	NbrlrOi5hldvb2Q33ZaB17zHj7Dcpazgu+1SVt/dlGStWYhm7lVCXzwzL6lNofD+hc8/+lDjY8A
	lryTKTO40/WVJc8xvNB9dN4fXp99ORW+JhXO1MZCWlE7SUkzZUfTfnVoYwO+YOBCDnXtAqxz9E6
	7k3JDmYY2Gv69ZalCKKtkSYrbg==
X-Received: by 2002:a05:7300:f10a:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-389fc803ae9mr6026409eec.1.1797233325710;
        Sun, 13 Dec 2026 23:28:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/10] python3-socketio: Upgrade 5.19.0 -> 5.19.1
Date: Sun, 13 Dec 2026 23:28:34 -0800
Message-ID: <20261214072837.1844204-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134423
Content-Type: text/plain; charset="utf-8"

Do not send broadcasts to clients before their connect handler has
accepted them.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-socketio_5.19.0.bb => python3-socketio_5.19.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.19.0.bb => python3-socketio_5.19.1.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb b/meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb
rename to meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb
index c5f36f11cc..32e5638de9 100644
--- a/meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb
+++ b/meta-python/recipes-devtools/python/python3-socketio_5.19.1.bb
@@ -9,7 +9,7 @@ inherit pypi python_setuptools_build_meta
 
 PYPI_PACKAGE = "python-socketio"
 
-SRC_URI[sha256sum] = "86a7119eb8c96ce647c12270bae3e7c6d7738cdfcd59715be1a4c18d1f57f8a5"
+SRC_URI[sha256sum] = "e89c43430d3e01d3705b773aed9b83fc2beca939d2e81ff0c5cd5bb50cf1a7b3"
 
 PACKAGECONFIG ?= "asyncio_client client"
 PACKAGECONFIG[asyncio_client] = ",,,python3-aiohttp python3-websockets"
