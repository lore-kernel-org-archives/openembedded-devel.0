Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38701.1798270088037239186
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zEuWZK7I;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2044561eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270087; x=1798874887; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5rqHh5n2H9ZtC4uHVui29tHRPq0uh4qdd9oHJssKV0k=;
        b=zEuWZK7IJbkVH9TIbGL5jXzOLh0XqujkilhARvBeVyf1YyOeQn3iP7m2l9I6nmgEnS
         uOPC5py8BwdJA+HETd+zB9drtXOiX6Wjdadqv+36KYfGj2zJ/N3X5AhB1CylS7X+byAm
         wl4j55c1P2tABlwtyDOK4Ku8f89dOH2I2yKkLAfnn/5nAM+LxTYF5zNZ6mia2bLn0pU6
         4T10BeKWi4R4NJSixF/Zoe3KYYIZd2+xUe3qoKHeLAuLgycA5FYp+GCVNHFDyuhNTapn
         33r8vkS7tg8MMD0NKZGPfpB+keHC8sJxGxRYWHRxZ1uxtsJfzUFv7nrqPZOOSV+sl4a8
         E04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270087; x=1798874887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5rqHh5n2H9ZtC4uHVui29tHRPq0uh4qdd9oHJssKV0k=;
        b=zbJOnQpE3XwmyYDMbRvJXDy07GOzPcRCocGABa30ediHatzyxzWJZvcazWbhQKKfPN
         1jJcEi/sCBc59RS/iX3KYDviOLLEEiF9oO5dYMa+5NVe3z4cg9Fcr7FPyg720qRz4vxe
         vi+O+G2PRvAF/XjzTfEmOjuTBnqnIuQfWCnbi+qePbquFFmmxfUSqvv3FrIFJRAz5DBQ
         DZztbTgdfbhfm4K1coRC3Fp1h0igibsAL7iTivdE84PICz9TIe5Z5vie5e5A+3D+m4kN
         xycdYoauJMtl8MUS6Thu9iDpMBQ9wmmue98C9vOJyRurezH3th9Q1ZRicm++QJOJ9vU1
         iKKA==
X-Gm-Message-State: AB4q+uFd8/LPAKe1x5cx4kNYT/D9p7+EzLhur7STctjAsJ8Hc2wbwFxz
	beAJ7JulU6fXcp7gncoIucDoGoiwiW8USJcA1DfTZhfDZjECV3ctpMLNmWzFlV2MBqs=
X-Gm-Gg: AZFdTZdn7x9iB6+Z8T4QMim6F8HbRhY1AwwxmdjjHzRHrIKJbOLWHpwYsV9FXuw0xLX
	Qhkc7axKhvXLQpM93jOGECVJcHeIOoBUSObyBRnYYNKUtjjD5kesmQtgQpCULT3732+NFwqokeN
	D38azxzWoBk5U5+txTDG6zMnbUIDMlZ4caLWw3WEBee+rnxN6CgEVMjwloB+M6Sp47Brryknica
	PhwpH/tLny0zkhFlHc21Adva4teyFY1y4V9w78NPg3YZ5kJapubdh/VXfLhTeHZ+85D4/YvZsSf
	ZaDEMFksBCxBJsunPKYVKSExx0yEg990cclnIEvHSeOVwF9a1JvyZTKxpS3ahKFAu2KWyl0JvEv
	HGxf7eKGxLc+cCcaudDdgxgLmLlTPx8YS7a35GbK2Mvf1cS30AuUUMZ3Hv8QUhPu+mn0StiT46D
	nkcVoCxaDcJCUQisdmJQPR0dcFQaOj58s5JeJK7XQktBWzHO1LC+jQr1LqK+4aEGGFEPWSeyWPm
	0r2G2QpUHK/epA1YgPKR1sCjdGBKA9Qh3gWovCVyMv1xT5YKTnKBFl8DMkxu0imoNXDRoISMcWD
	5GZjeRrJX1cVt3IdPbRYS4GHU5s1XOKgXyY1o1tZrvO0TC3TvE3F6545MkH3EXLV5nU0xK5YMep
	PswgisF19YWF+3tkReCp3zT3XNEbjuOJdH/boJVYr7RGYKjudkbQdYk5bd22+jCxEIDR1miw4Xz
	Hfyl8BoZssojcuJF83wY4GrEhdf2obztRq5MadxxVst3YInZoKYOTSPurmznV00I4VXDYGhe/8U
	R4J2ENrbfF79oXS9whwoqjLckLKmH26Z89vZlErOt4P7xiwRMTfnA+F7/pEMZhzIk9VbmJ1/Ye7
	+OrlAuOquIPyiwkrIKXWoZJdo3jvZc13MAY9p378sCtTRlg=
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr19353407eec.14.1798270087415;
        Fri, 25 Dec 2026 23:28:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 06/22] python3-discovery: Add missing ptest dependencies
Date: Fri, 25 Dec 2026 23:27:43 -0800
Message-ID: <20261226072759.648047-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135063
Content-Type: text/plain; charset="utf-8"

The tests need pytest-mock and multiprocessing, and one of them creates a
virtual environment with pip, which needs venv, ensurepip and xmlrpc.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/python/python3-discovery_1.9.8.bb       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb b/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
index b45e64df54..6c1446e696 100644
--- a/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
+++ b/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
@@ -21,6 +21,11 @@ RDEPENDS:${PN}-ptest += " \
     python3-setuptools \
     python3-filelock \
     python3-vermin \
+    python3-multiprocessing \
+    python3-pytest-mock \
+    python3-ensurepip \
+    python3-venv \
+    python3-xmlrpc \
 "
 
 BBCLASSEXTEND = "native nativesdk"
