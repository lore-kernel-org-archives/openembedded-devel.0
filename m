Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3758.1796409182035014142
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:33:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a50x/UN0;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so1901880c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409181; x=1797013981; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDOkzGnSZQfp5GZZBwflVyRGoUM9jkFAxWzNkVYSo+U=;
        b=a50x/UN09dqVo89k+swm6gyeTz21HWj+OOiuHkgZtZz2/Pe7DZjrzZbNT7v4Q/TRHu
         RgnbFWvAeGNgFE9KDl9PfFeEJtVqrkybBlt5tWA3UgnQQ8BUlDVqNSDzFLIWNn4bQTMY
         XjwWWcB7gcizWnw7HInigU+iAGU/TiDPe25wNyS3S05v3kVGdKok64MV/GkNlQVEHyx7
         oq+o+b8Cg5d8Rrq/bIHmCDRZotv3o4nPkh8au3rtJgCwv2jpqCU9mS/hajAL0ao4lyd+
         toPN6fv2Ut9iGPaz++bFJFzzMNEOKDYGfJ2VdTZr7NTYCDHsXZJxsBzLM031lOAF8yP1
         t9yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409181; x=1797013981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDOkzGnSZQfp5GZZBwflVyRGoUM9jkFAxWzNkVYSo+U=;
        b=xKl8ybmDjoCyDF1gAKp9Ql2UzAL7J47BYzytILyKVEIWrrwaoMCBLGRw3olOyXlsgP
         wmmKwOQJ0HQznQRhtg2CY/D08uDjCX4JVcFUhROODrpW7AKk7azIuWFa/+Wy2iTkcddO
         pRJiUntH36cdhXGi2sQinCNlP9njXl7ag6jt/7WFrPr8X0wUiCRNWSFo97ve1uCimlsH
         gda9C2PWwUSeJZ7BqxVJH+LjfhmTLY8CzwUdQSKdxYzN2y8q4khpwhCVRnlHDur3ZfHQ
         v7pNwIZOy+cwyKXzuL+/rpIVLiy79BTC7voI+cF1T9IxGCuHI91GhLC63xzcgSY7/ccQ
         4SAA==
X-Gm-Message-State: APuU4Z8FFm82QiG45GGHMbjcNXsUHKJng1D9bvTXwxuLKtk7HUAdSPEv
	tJwd1uUeC97mKTronssyP2bf2JGY8RspaC5EK7GJwRrep37nAol9sslzT1wWCtV8
X-Gm-Gg: AZFdTZcjsgggIVz6yqkBXlY2NKLhn5M7yB3KFhtM1RwccIXa2PDCAJdgWwBJ/HXc4bg
	UHoCh89FyPoNWkzGGW1xjaM1YI2i89kAdZQYwZ3nwYAIkCI7B6TFGZH9As0OvGmBuBp/ZEyYjBN
	jD3EvDaHmSzMDiS9bvXf5Dq66GOcpEC4c2buwJLCM3rVGx/bDQ8MCtJqWuHSdz385jSXP1VGb7Y
	QnpGcY5HxizSvDUn0LxV3a7nCgeaojugkBDpC3ACXCBzhKxL1rwzHTXU3yOwBLNtKVIhwjiclsK
	lc/I6CQMRbmIVt8qTrM3RWRZcy7Ko+CIl/1LaGBJHsBtoLcn51LRKZWKC/zHHyPxWrOhBTYMrrz
	9uQShTgbDgnZtiBqkYhHeYJm+oCxhinz3AsXZ/G6uicN6/uFJUK7EUZYNobRwiEhAx2Gwbli11z
	uSGrxWq29XgjIvTmN4cD3rS4/e9jJpwDQIzrvVqMQ475Mp6DupZEXYXENcs9cTxyiEOpCFf4yNA
	Ts+5N1AUxza5Pk71z27RRjVCOxq5/FdLONVoRwxZIRkjX46z2/n/faQP7218kj6p9AjFiION5Ij
	zKnvjOodFB32PnyoWYW3BYXtifyxO6AEHkP3j3EOWJF/mIACc9zGyq0Lfww7wcWxhKQE07z+3wb
	RTki8mx0v2t8gifCunMRa+HaWS+AJtk0K/8kJ6GWoeddC3+sO1RMLn3gRcRq29xyXl+uVmQezxn
	Aj85JNPrHk6yY11OYFgWXn+BWB6CsmRzmeQLxKoPFOvvAHYKuzdttzgl5h7HY5XMiuBilg2kxIO
	ZCRmRPKgvPYjOZbo0rMVrlxTY/IEoA1mxB90CI8nc33cd8wIdIGLSiWgK0fqSRt1OvIYL1WobQK
	Rogp
X-Received: by 2002:a05:701b:290b:b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1b5d7103a4fmr2460547c88.13.1796409181351;
        Fri, 04 Dec 2026 10:33:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:33:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 16/18] python3-socketio: Upgrade 5.18.1 -> 5.19.0
Date: Fri,  4 Dec 2026 10:32:44 -0800
Message-ID: <20261204183246.546189-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134082
Content-Type: text/plain; charset="utf-8"

Handle disconnects while the connect handler is running and reject
duplicate connections.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-socketio_5.18.1.bb => python3-socketio_5.19.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.18.1.bb => python3-socketio_5.19.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-socketio_5.18.1.bb b/meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-socketio_5.18.1.bb
rename to meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb
index 653760cd17..c5f36f11cc 100644
--- a/meta-python/recipes-devtools/python/python3-socketio_5.18.1.bb
+++ b/meta-python/recipes-devtools/python/python3-socketio_5.19.0.bb
@@ -9,7 +9,7 @@ inherit pypi python_setuptools_build_meta
 
 PYPI_PACKAGE = "python-socketio"
 
-SRC_URI[sha256sum] = "07ab0e7c94a52833a67af1dc05958ad6fb0de69adc87de9198a61b22588c40d4"
+SRC_URI[sha256sum] = "86a7119eb8c96ce647c12270bae3e7c6d7738cdfcd59715be1a4c18d1f57f8a5"
 
 PACKAGECONFIG ?= "asyncio_client client"
 PACKAGECONFIG[asyncio_client] = ",,,python3-aiohttp python3-websockets"
