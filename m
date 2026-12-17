Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17956.1797503777388208126
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JNVAPjOV;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso873559eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503777; x=1798108577; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0E8t/7JjPEqHeCCSY/n1DzB3eOhpBdM92NJVIsNzbY=;
        b=JNVAPjOVsWI2GCgQ/t/FnTBQ0u3ccKGu3VveRVqxcsHAKzsZhzUrJBM4RDDHGZ2m7y
         AnwgHgVCMeh5JIGNraLysOuXM7bN2LmsVMxCiX+UxeBd1dgnkzBsCITICWEqB5rBf0nG
         B2c3GfMH9wUit9s5/0dg5D5uTf0tXY6w3OJ+w0oWX5ThKY7RxtW27YM2knZ1FugsEgP9
         UXM6d0+gPRmW/EX9xEJNqOIJUkzCRsMYsjgo1MTJ6CVL5KcARTO2zArNGRNLqgBsNXvp
         961JhdqosL51SHC6RF6gVYlVTC2I+PSvMf8ElPxhyDpnF0AdrmJZweF91+vlCS4tgZIa
         VaiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503777; x=1798108577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0E8t/7JjPEqHeCCSY/n1DzB3eOhpBdM92NJVIsNzbY=;
        b=eDajxw5UAZxa9FJBaFNYJZ7zT15L4/7dIwnWh+eWhqJYDxrWf7Zrh+sBTzUxk/LZXo
         toJcldBSyl+Zr7nI8FYz8qE35y2DYE/t12DXWXipBkrLaSnyvvTcwqKXlNo4cMlvpZFO
         B5GL7pgmpHtF6jtumR0DQO3I50gYy8GQ1nr4o2mROkhTZD1qw7BIJzgp9z03Incb2ai7
         9XgMqUMK5w5r3cFX/BHL5hMqeEFTGp2Qrg1FK6LGI+WJCEEHR/XVMgmx3VPFwQa95xG7
         dHmtTYs4E6nWLmy/cZWs8zga3ok7h+0TLsePHeGBlacW6jeFK4RbyRTAsSUqqTwro2i6
         tIjg==
X-Gm-Message-State: AB4q+uEAIKJ1i8ng+WAs1fQFQGiEM5EPkLw5J6E43mWoBw7lkpwouGLD
	iN++EgJccgoopEPnJDpLDPXhlNLzhfWjD8fZVAzs15Mw8v1VqXJF7Ybs9pcmSrztxhE=
X-Gm-Gg: AZFdTZfGJziCT1NvPKclWpvw9WRu8I1ZVrk77OFpGA6IpMfWvWuP8RyJZCoLLV1nvqh
	xrfoXc64ODoZqFoypBLYDmBRC+cRej0Jul9OZEb6P42+E7Ut2ikYLfMjrzYICMRsWY6EKwHOzrQ
	YGcAomUudyR4EmJQMMjYMtJfRn0hqOVjtFaug/YQiNvTQNmeIkuRYAFsepUsuE9yByLMiE6cJWS
	OOYLT3YcjtqV86YO8ZXVzZ0TfAkDsrJFR+sOJHa3Q3IE5559SWpYAq94iHw0N6botTZxNmPD7MD
	uUt+XGX9UsZ9gbuiuxaTllHJyWGIwQWKY+/0SnmxVFqfgNhLsEiSVHk8PCHbj/uxMSKzNKpc4M8
	RkXs7o/FllV/knidYd29Sk2yoVMPq7ONZhITS3OZxWdk35vrFmMfNlBfLkfZzNk0UOgwXDV8U25
	/Jj3HDZxUj+F9d9AoC/7vT8l6iMQSQ8iEYhpAvVICUEO6FV+7vSeJaCROACAZupuWijV0+QIFHz
	CXcvx8fhsVK5a1m/AxgYXROjRcwcD8GX9iiXwAmsz5Q+GHBXfRHEg8Q0NZGZCZUtFRT73Mzwm/L
	RDLKikYIjTqgRpbyt8hq6qsIFA9r5ttE1wgfxYgU8UUlmeMkJ72Gr6//QRnYw47RORhzRIkC0Su
	WhlhTfvgvdUg9eDDRIVtihYOcO7p4hfh3pWkKja8+teBeZ0DNbmQlOJO1O5z7tHsT7KFwvbuNqD
	yVAj9SlSC0yMVCLFFCan1jP+Wza+RH0bHy2ZYhnsKqJI4B55a81WmMNjMVEOi1xrOEYGobb+CxB
	Dug/2od52u3eeDaYvnhC9vm/W3gX4AQRaRD7mvDt8y/ticxixJvN1/GDfeFdvyounWzPeTySHYH
	9aW/3dHLlsdaCavShUGPe6upbA==
X-Received: by 2002:a05:7301:9c83:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a7264f523mr1662244eec.28.1797503776659;
        Thu, 17 Dec 2026 02:36:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/30] python3-fastapi: Upgrade 0.168.0 -> 0.168.1
Date: Thu, 17 Dec 2026 02:35:44 -0800
Message-ID: <20261217103610.603544-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134570
Content-Type: text/plain; charset="utf-8"

Documentation only: an upgrade guide for the bundled FastAPI skill.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.168.0.bb => python3-fastapi_0.168.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.0.bb => python3-fastapi_0.168.1.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
index 1cdb1f1b1a..0b5326ef88 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "7f7f382445916c61eea70106ba4929099f661c17caf63f4e1d05e8013ec4e78d"
+SRC_URI[sha256sum] = "d1fb01eb0cd91bb28f9363dd7b5f836e51d38df9d03361fe936d968354cb3d28"
 
 SRC_URI += "file://run-ptest"
 
