Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3893.1796409172000049272
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M9F3HsZo;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-170135e43c7so2556817c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409171; x=1797013971; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFdUWf3RXQpuz+u+dc69RWMgpCiHTbV4t7yBT8HiOYo=;
        b=M9F3HsZoF3lRBSyYxf2cZ1YnqsA9Phwia+8I8mEW3EngR78gzLK0FepOW+Xi9HhRTR
         JToAx6RlOOeVWVQ7fKdo1cZEMA8NtcnwMy2DFfXgWK02CM7pkQLlqQ8IFFSw/bhYQ8Xt
         dO0CwxOi371CJbGOYVWq76B37o2gkY9Iw77wABHfZyH2j+uurwB2TEc1lpOvnG99Sh8J
         119t5SRCUJOTj3GCCwMwZeSJSEfzQGoTdJQdXXXOBrFkmaT0LNHyXbFXgWvmePEDtuoL
         yZiRnn5ZdvtKrZ4lkY7XqXE+OWl2H0x5QA4IMLlOsYlK5xO4qRIZHqjwhqOjBmG+/s02
         QOFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409171; x=1797013971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFdUWf3RXQpuz+u+dc69RWMgpCiHTbV4t7yBT8HiOYo=;
        b=MG9M978PHNxqTKSsm2CNXaWgT8pCe0bOcRkTu1taNuwud8QptStFNrZrLz9CAt6Cu6
         uQVRAiEkHSNxv0s8zoP8DMbEU7k6wOUKmYEsA+VTc0EX5zV2eYsQ5TgodSdPSwEoX4iM
         qxt7UXJoyCunGeCjded75lO110gToQ8ZveuZ5f7KeTFO632x1PUghN4YaI2uZEe9SsSc
         p4F+7AHsr+DWjlFOV8gJngz4GoprsGSzAhzk21NtlMKInMnU8NZRg/MBIGJF5GGOeByS
         B4oRnLKLqaguPoP/bMDJagbHb0Q3Xjt1ZGmSNghKQ4kNZ0ENGQjxdzSdj8aBZvi5VjIG
         A0AQ==
X-Gm-Message-State: APuU4Z9DnnzZ/RZtM4B3TU7fNSQU436XjW19Z9k/lzF7CNBpmcJo9Xir
	vSwXdWiHTJ6zCUFFhOqrjPCfJHeKOH3nnQ6DdyTt7Um7v/Sn7Y5oIcdXC3bCqBKV
X-Gm-Gg: AZFdTZcTHE5chsmpmpcU/kBuAb/cZm6VceLhD0BgyjPCVyP4d15B3vhthnIOsF1miu9
	SR+zcBWZDX6pZcRFHV92ljuVaJQGOp6ahXXh80JmA7KnTaBwtdQaRbsSQ2v96ZszjjyiDIYgKCs
	srEY6gB53FfcuhTLaemNqHhdMM5MaKAUEZ69RTtvJiY65qodfe64UV+1V8q6/b/KFoneJFdW29N
	Xo5asH4fmYO7AXrO0DxkVnP2v+qg7xajq5jFd0Yh74jbbG7YZBGhHDM+xJbE+n9SlZL16PVWvVq
	RYIrOE0etKkcUf4ZzKm2wKD9sJVDwPifsVOlR7kI8n+EN8CM+7dk/OfbvbFlUotx41of1B+VCUv
	hQQhQa7QYSboKp6+ChveOqqsrgkO7E9x/HXgnVfB7mledZbSymI6sH+gehF2fDuC6XGlc1SFC0x
	sYZl5qYrjGK1A0b6QUE5zeMV8eCTCqYpXoCxtsdm0/bPbRkDhAQ5tVTwZKvj/nIdVb/V9lLwYPG
	0+kTNGH2A+YYKXDGZiSjvhRwLYBYaLJiRZr+BCsd+pQn2YK7UuBRYMHeWaXA2WQwrK7e80eOEMX
	4OatiLXMcTo7LqM9HbaIxGJLIFfHPp2YpcRkJHmFkqdGX/JCdAGMEbHJxWexkP++5+OIJ/IKN98
	o4D8G4dQ8OeMImXWwJD3E0Eor9ffjE9JKq7+Aj95VgrMGPig+H12HHUWHQ5+8i7mqaCSkO9p8Ny
	3kVeERaUhfK8mH4ZwSmCaPt42Prgj8boYZhG3e3Uz0cNY43iTAU09MNAUb/qdjqJJ2pONoqFc7R
	fhZ7nIs2v4MyDyZ61K/beB40kgY0S7tDxjiLm7I/ZKNyQ0R7qSAvyAUkaUn3kop1ZguKSeX3EUQ
	MVpd
X-Received: by 2002:a05:7022:1715:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5d70e2b77mr2587555c88.15.1796409171149;
        Fri, 04 Dec 2026 10:32:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/18] python3-django: Upgrade 6.1.3 -> 6.1.4
Date: Fri,  4 Dec 2026 10:32:32 -0800
Message-ID: <20261204183246.546189-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134070
Content-Type: text/plain; charset="utf-8"

Security release:
- CVE-2026-124827, CVE-2026-132092, CVE-2026-115868, CVE-2026-125673,
  CVE-2026-119642, CVE-2026-127929, CVE-2026-132809
  (file write via RasterField assignment, SQL injection in range/in
  lookups, XSS in truncatechars_html, cache poisoning via dot segments
  in request paths, two admin changelist information leaks, and a heap
  overflow in OGRGeometry.wkb)
RasterField now defaults to editable=False and range lookups require
exactly two values. Also fixes several 6.1 regressions.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-django_6.1.3.bb | 4 ----
 meta-python/recipes-devtools/python/python3-django_6.1.4.bb | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-django_6.1.3.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-django_6.1.4.bb

diff --git a/meta-python/recipes-devtools/python/python3-django_6.1.3.bb b/meta-python/recipes-devtools/python/python3-django_6.1.3.bb
deleted file mode 100644
index 64f6d412ea..0000000000
--- a/meta-python/recipes-devtools/python/python3-django_6.1.3.bb
+++ /dev/null
@@ -1,4 +0,0 @@
-require python3-django.inc
-inherit python_setuptools_build_meta
-
-SRC_URI[sha256sum] = "b5d2d9e35295065d13b1927b3f19a59bd119f737aa6299def14ccca1ae3c8c0d"
diff --git a/meta-python/recipes-devtools/python/python3-django_6.1.4.bb b/meta-python/recipes-devtools/python/python3-django_6.1.4.bb
new file mode 100644
index 0000000000..3f9f350b88
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-django_6.1.4.bb
@@ -0,0 +1,4 @@
+require python3-django.inc
+inherit python_setuptools_build_meta
+
+SRC_URI[sha256sum] = "15426d60693e8d1cdeb73cbbb776a2222a6953cf9e16de32e303bd9581e3cbef"
