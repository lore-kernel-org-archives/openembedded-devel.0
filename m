Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6895.1797372303877178945
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=FdiYZAXy;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1101460f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372302; x=1797977102; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Kr91c7eoG+lkafeAeKJxbUUFpmukwvTsOTIRN7/3Ro=;
        b=FdiYZAXyoV+WUU+kbbSz00wfavXyICPu81GXbqcyoB60oDcY2Sbhph5qWe04x+8bgb
         zSD++tx6/GiL9v6XKBPwQ7WQQ3SawNIm5uSWaXBsC0qFgvpuPigBbSPvS+/msI45U+q0
         BkRQtsdl0ZTdudIwcuR1Pj8IdOMXnUtRW74iI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372302; x=1797977102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Kr91c7eoG+lkafeAeKJxbUUFpmukwvTsOTIRN7/3Ro=;
        b=XfHw4B9XnUSSiFVjQJ+ORYPkOYjMutZ8Nm6el4hntFtXFH3ykzNdrB0TyCXCKGCXdH
         nn3tjarZhb3TCNVkKxdFSwNT8mKnZPRL1vJi14mv3aIe27faYtWDQ+gLLFneYMKiLdYf
         pb6JWlVvFSUGMBQrXp76JSqsbeS+BjEK4AlAmLIVOntcwq5IbY0enep7SU5mARNB2FqG
         S5z8EPtPV3GoCYlVFz8vvbBS5Myp9LeUZ+GVrf41qzRDhrYW3X/7QkwYmRK7MY+9mRSv
         GOrVILZm2LT83JjZzBlr0zyEY4xH0OlHjyVs9ZfUaaKAwrz2JKUEmlA1rBc1LLNKQ/rX
         Ngew==
X-Gm-Message-State: AB4q+uFRd3AhELr5dp0uIdI4KFxzvvNwPqP4ZMsWJ5LDG03jzhwo6kcv
	ZHzzLLkxNmSQbLZTXsXUd76ixsEYk2EdvQtcBtDeRzQyGKFScUDKK4ivfKK+wilvlfQ/XNaGWmG
	MHERQ
X-Gm-Gg: AZFdTZe6tkVb3QfF35Uvc2bAVcgTwP5nEQP8fw4BQGii2LcMfIBZBgAUMVjyy6Uh4BP
	5eyN2XiEeN0olM+Ec4sE22N+Cs91Mom/iX7aGcBDQMs8ZPr7JDH3zH++CmGA5Wzwn4hMLil36zs
	CUAFabrx0nJEA9TumGFsf4e4h/THNXWy0TM+vaabYU6lAFLgfjIyMgcQk8vXfQcOcm0jmrO61RB
	VYUBS6YDCIW3G3D7tEOdxqwDtUihGY++CPt5E75qX1gwNEfXuWQuTYgXZRpeqW+vgBaFxxZpYJ0
	1NFgHhL2XMKqSxyVQMtePV+cwaGJI1o7xwfXAdgHVqYMbN9JJCPro2paY+zptKnYu/ggTlvasDW
	qaPMqjouvS4vYkre6MGyoV4HQn5hUeMHXroGWXDJ0TNcztOkQiXH+TWgnLpFvver1BSpCZj8dNt
	DNCQ/UdJ/SgQaAujgg1vWqP360Q48PRLAec8dYTvdHwOW8njQhwq4nf7Fn3wQTi91BrvCxwQoTo
	BgziHXIVJZHHr7+vbG8icw6C62PepOsPhIZawdz1M6C5fHnA8gXSsIsTsIPEkaGMR4rMHXUzWuc
	halZHDSqtyrEbB2LEeTRcCN8mdrIgaMctQTRd18kUDWhn1bbLyNXpf0lWx62Z2TM4igJAVYMa+3
	jTJ6gXIl6AR/tTqK2rm3mT7Av0NokuTqnz4qCP/GWxkoolQ5OxtpI7shHyoeYon961gvy7owjGI
	M=
X-Received: by 2002:a05:6000:200b:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4ea597dd97dmr1305409f8f.2.1797372302520;
        Tue, 15 Dec 2026 14:05:02 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:05:01 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 19/21] python3-txaio: Upgrade 26.6.1 -> 26.11.1
Date: Wed, 16 Dec 2026 00:04:35 +0200
Message-ID: <20261215220437.827542-19-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134505
Content-Type: text/plain; charset="utf-8"

Upgrade to release 26.11.1:

- Add ruff annotation checks (ANN, UP, TCH) to typing checks and
  apply fixes in src/txaio/
- Fix missing-union-attribute sites flagged by ty
- Follow ty 0.0.100 renamed rules
- CI/packaging and shared WAMP workflow updates

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-txaio_26.6.1.bb => python3-txaio_26.11.1.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-txaio_26.6.1.bb => python3-txaio_26.11.1.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb b/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb
rename to meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
index 68d660577f..af2f377e76 100644
--- a/meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Compatibility API between asyncio/Twisted/Trollius"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f3b6f0e9bfce02a086e4ddfbc8504e33"
 
-SRC_URI[sha256sum] = "3ee900b2331c93457530fddbccc1a320c4e2d7ac8f9073d01c3fbe87762ccb35"
+SRC_URI[sha256sum] = "036e11153f7cf73351ad4d001dbda3b139941cac0708a39b8fb663482383d3d9"
 
 inherit pypi python_setuptools_build_meta python_hatchling
 
-- 
2.47.3

