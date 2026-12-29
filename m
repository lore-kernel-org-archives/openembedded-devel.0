Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.647.1798569914889587029
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o4pemTAe;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3923167c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569914; x=1799174714; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D18RceDisRdC9+TukLRfj+kLsWAV1TJ2Hy2PV3tFoFw=;
        b=o4pemTAebMc202pa028gxNwf1O2De+7QLvxNL9putPyg0wwsaRvux1BQmfPHW8pRQ2
         skkeRZq8Fic5v9c0WKwqlxjbColwVZqFeVhmHtI12OKrD0DjqfA2pwRFWv/VeUkr0M/E
         IfBQgQAfFy1tp27ondi51d9KhVYFxdz3yl/TgurzoCjOo7Pqp4tBdmP0CJFOzXbrV6Gq
         6kUSfyLqFR1I7sTAiYZw/lgdvbb2ypCYNzbwTVlmxwR5eFxEZ1xmUwYY5rffZlTex3Y6
         xo62tD1FfL4cAYXbgeKPyAYpXHSJQaORcI9hqfCXbg/Kp4lyXEYGrCmwXDAjMYFT94Ar
         zOeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569914; x=1799174714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D18RceDisRdC9+TukLRfj+kLsWAV1TJ2Hy2PV3tFoFw=;
        b=Vk8uGqazWX/3VwDnsqchdCGtW29s+Q1YNRelLMorx0QkNZ9tR80YVSSyH/bske1ALC
         G35YoTvLo5Vcz1ILu1JMG6qa1OexKc7Wx0K5Rttr2j+BmRHsXWOgBZnyFMQ1gUQTIvSH
         jUswAcYMuLOsnfJFk/DVPcYaY+aPtv2sQOd59HcUi74VODWufgoa4BYPL8sDvwbgc7VN
         jyFXMtEy/ByeOmm2WUXW9WqIikzDpzE7qZJGsswsJolMgqvho7eHK+SKarEsLP0CR1Gn
         C6pJBhkTkMJQq5vjIzTgYp/LjpWMG3iSJ6/8mKOUG0x3PUxXXRJqGfqm1ZbEJwsx35g+
         vCkA==
X-Gm-Message-State: AB4q+uEjioN8TJg4I+xlB67n7+LOXqBT7H8B99+U8yI49WnmCruwqFl1
	gee+pUv9ISSNP465N7j8u1AHrTYlsLOe9nxnrJgoj+Pmvu8GgN/X81nJVKTeDaRFKAk=
X-Gm-Gg: AZFdTZcp974Wurzc/nmUsck9WQbErZJEg7v7z0ahHBz7vXSFAMup3ZRzWkV/qvPEWzU
	K/tPQNogCDOnVr+0jk0eQ6coXfBtLgNXZTdI6Md1iIKJAnHpsmIyaqmejlWzZjNdf430vJphffx
	gge3HWb78aQ+ZPBo8jLJOJSY1zDkbRQpBfDafc+COIQ6TS2JklWFHsL9G4L/0JfHEh145QZvSAv
	cJJupCxLu/zFUZReJdREB5dasePAWwGZ1q+5JtMEh40hqhyzZbAo/W3U8jC3i800wSR55Yyu11X
	jqX8Fbm2tEzU+3ghCRbHmMc3XOcHZdfeBO+USu9BFzUXcvhyWe1zd724PVM5e/n4exhPIHvMU5f
	Pa59T27+KKCOKqinn4hIfnWxjuhnCqrWKszVUMfNcsihiFTizsVsQaPbfDQy8CdzEFiH9Qe49Vg
	sJcz0asXSW0q/4hlgsKQx+q8z+syVb4fQq6u2aqQwegHq7al+8jYEYatqyti4pXkDilB5f72EH8
	nBDfSzrdo43Lmil37z9eWt3U10YPYE8WxH+elwuwDKQmE3OR6ffm+iwKdW5qxj6Up3HRC5beQDn
	gQ9dxnAopLCxfRDq7BixPJyTTnUOqWgc58Ac95zTirBZ5q+QPnuCTIyVzPzq3kzUcybB7260q8v
	m6mrO7UotJDYbRH4iGYa5sNO5JahxvvRbznz7PM7pySLuHhVptUaw3S10NJSM+vP9wYtfHan5Ie
	hpOu4vXuQYx28njFzSO6RO1STpUTraxR4Ij8Smd+qAVr95fmxdafgmA41B5/A6sN5AohDHX6YbJ
	ihyFjDsVU05YGBei9R5QgcdFcGo51qfi2sFZnG8KEYgwWsDcRlxYuSzrBky/edmiQjVM5sZsLHb
	EN8K+Txoj9AvJDdqTA==
X-Received: by 2002:a05:701a:cc86:10b0:191:444:425 with SMTP id a92af1059eb24-1c9b38321ffmr20093757c88.2.1798569914251;
        Tue, 29 Dec 2026 10:45:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/9] python3-annotated-types: Upgrade 0.8.0 -> 0.9.0
Date: Tue, 29 Dec 2026 10:45:03 -0800
Message-ID: <20261229184510.3644310-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135144
Content-Type: text/plain; charset="utf-8"

Drops support for Python 3.10 and adds support for Python 3.15. The other
changes are documentation, typing syntax and project tooling.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...nnotated-types_0.8.0.bb => python3-annotated-types_0.9.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-annotated-types_0.8.0.bb => python3-annotated-types_0.9.0.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-annotated-types_0.8.0.bb b/meta-python/recipes-devtools/python/python3-annotated-types_0.9.0.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-annotated-types_0.8.0.bb
rename to meta-python/recipes-devtools/python/python3-annotated-types_0.9.0.bb
index cf71e67632..596227bb7b 100644
--- a/meta-python/recipes-devtools/python/python3-annotated-types_0.8.0.bb
+++ b/meta-python/recipes-devtools/python/python3-annotated-types_0.9.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = ""
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c6afb13fdc220497ee5cded1e717ed67"
 
-SRC_URI[sha256sum] = "13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7"
+SRC_URI[sha256sum] = "11f17b0eb9a5cfd57c449c85cc6e642cd0f741ed77b0f9edd66b90d1b693aeb4"
 
 S = "${UNPACKDIR}/annotated_types-${PV}"
 
