Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25854.1798440318016963049
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IOtMf4M/;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8814758eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440317; x=1799045117; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/Mx6r9F8n7X6dQxOunl0X7wBbi3s/efZIli2mAKHPAI=;
        b=IOtMf4M/X8UKi8z96c5cfaPYMPeu1NWaLZDLR8PWN1k2MkyTPefTc9RYuj6i4i0CJV
         44rJDRYkTyE9PpWCyQCPPzXGkPX6wE4Ckwf+5X//wZtHLSfLyW2YvizWmWxU5xDt+Lzg
         xKMvOH6xiTQFf5qyywnxHwF2Jl33YDtbh/H5mL8pB5YXaXmIwqCrUufLLiYRefwd+9H/
         0W1RsdUdInVrlDp8IvJJ6+Isj3rgS5jrJnA/LxlH4LOnY8sbW+1bD0zbKt5Ih599e+9V
         Dqqn4o2q4avHnGqTNcx0VPSsMtkNcPbX+PTmpvH0FXH1U8P/LNtestZE4JH0atfFAqwc
         ySEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440317; x=1799045117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/Mx6r9F8n7X6dQxOunl0X7wBbi3s/efZIli2mAKHPAI=;
        b=DOgQPGCRmH4KZU1vOLb3IJN5wMPMlt9DryKI0X+RqoBhkn8FTQqpNUT0ZL5cWNMhws
         5DohGLjpRiyakkyZWpnvShj/yX5TirDzfmOn0DSxT6WOMtr+jv2ntdOG04xWZ0yaeGMA
         dGp+Q9ZIDwNI/f7sTnYhDXd5qHJ8GLFIRQtUSxY9TLXLcETZTmeMrJpdtW2ze/NvTfpb
         pB39JqbcAZ4pF7Ad5CGuZu+nD3CZ6GGSK7eQbl+GgDGzPO+YVzOtcGThDGrIHlPu8hNX
         57QtJu9NEXQ0giaQuxpDKlJCc4drtc7ZRbXyEk6xTwaLrAeMf4pZsiNBhzFMBayQW0kp
         LNAA==
X-Gm-Message-State: AB4q+uHZy38qidKvqV+1DUIHloEUAmc/+6khQ/mIA1YDCo6b04g1zOrK
	koQoN/Mh954l+JrorBb5vFDtzkm6qbANDnW0yJFJCHROU3wC47z/zaPVyW3MtvV0aE4=
X-Gm-Gg: AZFdTZc+WPpKaat6Ph6bjPAT3HE3a+TCXvCKaOIDxyTU3DQOmRj04sVTZAXJz7rVLRn
	ZGUG7YD0OBiwFHq+UkbMrUscGMvINwG6vps9nMNvr4iCPzojxLjjueL7gEtzeWciez3tEbeEZND
	pgKlDtOmmjkSiNuKowv/9SOb4jCNo4zBR45Zvkjg3j446EegzOie/GCkM99sVAMvdLepIrwwU/Z
	RMKJWTmGtwt35LUFNk6LJP03f/C+6AhmQ6WTougcK+doudOxW4Gag2LoSqKGr3i6zQ+2lZI6nGP
	qxrrErV1/5vkuWtOiPPU8p8Xp8Hxot96lk+BckVPhh/bwh0JJZoqsTN2aqJl0Ny+IfIiHO79Gdu
	Vy4l3+G5CRFxBvkEPiHxpiQOjm6VDoIaPXBDc57ditdY7bPEZdPeQ79vT4/X3yXz7GhzQVU814s
	pJomT3R9h1UoN0D5MdY4Q/D7/pWfIuTI6mnjQZZuWhVBBnu1th3BWqnUWvGjfZtBmvwLjleX0IS
	K+FvLqbakA+xUsSswoMWJCibhuNRtbzWKkyIB1Jzz9l0r8tY6FfpVn4b+LBBu1PeDPrkrC21T4u
	wkcv6kMVSZwBHo4bkNc9AlpGNgjiSZX2jg6S36jaXu/P9zR1yg96SPGQkW13cG+GxZMQUVqi7m8
	lAwwcq8aiBGNULZtYwKK9csShoUOfxV6VgJH9nFm+u62WgPC6foZShqjeQh2BWn90dmbujgKZ8Q
	AXktx4jQcn63me8/6CVHAVC9DQ7ahd77qwhIgIAd01hH8iw8wqALI7xtM1p0Ypk8lWTeJKEP55P
	uo5fflEY1pmn0LCr9KNDu9z0HM3+MDuc2zcEKV056t1eVewvSuzUxAjY2qdtKJKupurfTBLCT/m
	+YG6a8d1OQSldK64L9tCxhx3Asknz8voLNyS2iQ1Dspcs9I=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr30468462eec.14.1798440317306;
        Sun, 27 Dec 2026 22:45:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 5/6] python3-coverage: Upgrade 7.18.0 -> 7.18.1
Date: Sun, 27 Dec 2026 22:45:10 -0800
Message-ID: <20261228064511.1121146-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135117
Content-Type: text/plain; charset="utf-8"

Bug fixes: the sysmon core no longer deadlocks when a signal handler
runs while measurement starts or stops, no longer reports the line after
a failed assert as executed, and needs much less memory with branch
coverage. --fail-under handles empty files in all report formats, and
the HTML report shows continuation lines and f-strings correctly.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-coverage_7.18.0.bb => python3-coverage_7.18.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-coverage_7.18.0.bb => python3-coverage_7.18.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb b/meta-python/recipes-devtools/python/python3-coverage_7.18.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb
rename to meta-python/recipes-devtools/python/python3-coverage_7.18.1.bb
index 522428b6ac..a102c88d8c 100644
--- a/meta-python/recipes-devtools/python/python3-coverage_7.18.0.bb
+++ b/meta-python/recipes-devtools/python/python3-coverage_7.18.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://coverage.readthedocs.io"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=2ee41112a44fe7014dce33e26468ba93"
 
-SRC_URI[sha256sum] = "dd7258fab7dbc3bedcc94d6e9d4431408e390f080687b3463dbee3147715867f"
+SRC_URI[sha256sum] = "27d352937b4b1de611490c8f40576798ca006c8838a7e322d6dd3c03519f6139"
 
 inherit pypi python_setuptools_build_meta
 
