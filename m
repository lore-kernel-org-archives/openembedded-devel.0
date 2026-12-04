Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2063.1796344063354135681
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PxiRRPFg;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso89445a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344063; x=1796948863; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4q3dVAt8RXeuIFV/HEj5a+KavkNocWl64lzwHZ2UfRc=;
        b=PxiRRPFgwP0qmsr1SWfxxEpJ/tNKDe0aWeAFiaJOCfICrUCqz8odNwKNkwaf+og4Le
         IM5X0Dyc7dipKF5qsH0NUdG3jAz65yxFjXi9uIdX5yhUfpHTsF+KGcoE5oTGIty+sodG
         fZ4FhM0RicgzS/coixER+HEg2ekOost9KUu/fcUpGg2J5h3DmzSni0QV6XaXHuXh9u/p
         tLmWJXWAri0rWs46WtWsiw7kGeYCl4XA9Gl1l9vv0DOQoZW2OE49VfNopwzEVn3NE4zd
         o81WUQVu2hJnFQxZI8ngBdYU27sp07MmxV5NY2igTqWu7Mq0NA7FvdfHVM2HIRyf3V8k
         JIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344063; x=1796948863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4q3dVAt8RXeuIFV/HEj5a+KavkNocWl64lzwHZ2UfRc=;
        b=y/dx5MlM/U1p8bO0+/zFlH3DaW9kIuFt/tBadc5P+kEDi9mjOThzt5BJkFOHzZ5u8i
         4HiDkGS812dARLz53syoXOUVeA3Uxo1KU8U4IHSNkdqB5NrLt9wOIZolbYeM/vhjoHqA
         BIFHbUosqylIcokyvRbuRqTBVJrPHQPx9b5E9+ZuHzSu3g2ALam6oP7hjNT3QlsBCHCZ
         p+eG+S5yZ2mzUhYZJjwyiK5yN0nTgN/uOVYNgK7pbik51P/z3qTw2K6OVX9dsrcGrnii
         K2W1FBmOtUMIyD5PCKufXXRkvFt/nhIxkt3CUQYP7tqeeDL1bIAaF3D4NBWWC8G23xYS
         RyzQ==
X-Gm-Message-State: APuU4Z/ZhrQKTL0xKA1DWuVyk2Cvyhe21MDxGkgfGPY0Zkb+QtLZmrft
	YQ3MuvaW8xeQ9GtgboTJEB3Wbj1bBZLCEp6XIBG2y9ctV9TkZF1pqrHZh/Ozs0KK
X-Gm-Gg: AZFdTZeoMrKsPIJXPu/DWP4362nEvkFE6MSGjcMcvPW8g47QkBMyPHq9ghujJybtsXW
	sC+orHlP9oH5YpGsUaCnsSGg9PrvG6yQbbA2mIulFaT3i7Qr+79lp5Qf1sNWzvMcTEzU2gbChGz
	Wq2ecSs09a7WDCjikB2DuuaW66I7JdBrzkbSfyqIHGH/hQu03IBFCHt/420+2/SxN/kacde81eZ
	7GpNkjovYvm2+Z2obVVkM/u/yq/IcBUQXI1U8jEpN7h96o7OxsXRbLvsqEIbuAKVwkR2vSaIGjE
	qRarUUQonaYf4U+HrxORwsmeBr0m8QF3QLbEvX5/JDyV8XG6RM5uXNtekYOEJTkBePa6RVTA+pL
	hl/BqBhUQOPjUx5Q29oHIIDMOR88o4zrr7lJwhJMFpzpxHNwtJBpsreK8PWcAFYnIWEMAQVS+tZ
	yKfuyEHJuUM61ad8OkhA1rHKg0vizDtGgiSthT+R480icGjGOy8IAn8MSEBc971MooQIHIZpvDq
	2Stm2gulN9eF+R8RNKeBl9sZ0OHx5D40yqjGN+9oZT6TkkfIfqr6QweZdBV8JwdUgxjY04xmOWa
	q0DmryMdAkubbQdJZiYm49ljjE3HJLbIen4ik4sU4rJ8Le3jNCA4wKv3UcnqGQjcSV8EBgg/Y8Y
	u9+8HClH3xDAhFnngmljYPg==
X-Received: by 2002:a17:90b:3d92:b0:3b3:fd13:6846 with SMTP id 98e67ed59e1d1-3b5e0648c4cmr190069a91.11.1796344062755;
        Thu, 03 Dec 2026 16:27:42 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:42 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 6/7] python3-psycopg: upgrade 3.3.6 -> 3.3.9
Date: Fri,  4 Dec 2026 13:27:22 +1300
Message-ID: <20261204002723.1372667-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133995
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/psycopg/psycopg/blob/3.3.9/docs/news.rst

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-psycopg_3.3.6.bb => python3-psycopg_3.3.9.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/python/{python3-psycopg_3.3.6.bb => python3-psycopg_3.3.9.bb} (86%)

diff --git a/meta-oe/recipes-devtools/python/python3-psycopg_3.3.6.bb b/meta-oe/recipes-devtools/python/python3-psycopg_3.3.9.bb
similarity index 86%
rename from meta-oe/recipes-devtools/python/python3-psycopg_3.3.6.bb
rename to meta-oe/recipes-devtools/python/python3-psycopg_3.3.9.bb
index 83a1e33863..5f3875251f 100644
--- a/meta-oe/recipes-devtools/python/python3-psycopg_3.3.6.bb
+++ b/meta-oe/recipes-devtools/python/python3-psycopg_3.3.9.bb
@@ -7,7 +7,7 @@ features offered by PostgreSQL."
 LICENSE = "LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3000208d539ec061b899bce1d9ce9404"
 
-SRC_URI[sha256sum] = "c081f2250df751a943036e42db6df4571c66cd0aabe8291a7a506512b12007d2"
+SRC_URI[sha256sum] = "87c1d85c3e0e88e811d3c0b3808f947bd967c6faf34af6cd86fd021f77793d6c"
 
 inherit pypi python_setuptools_build_meta
 
