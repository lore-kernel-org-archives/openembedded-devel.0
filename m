Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2060.1796344056579606152
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bmWVjCuy;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso195115a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344056; x=1796948856; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urxB376+nZTrZX/E2V5bqTfZHkXSdVQONml1hjHZbws=;
        b=bmWVjCuyA18T/a0gskE6IqkoZ5882FqlXt1Zek4m9mS2P0tm376Jr7Tw683H+e/w1H
         cIgQja6VqAkUL03N/olH/05jKqQFuUmYDeWGLbC/lVNiK96LMFulgLAo8RVh6A8mh4jv
         XCZogLmezjDSoHZB3nEGyCdGzL/yYe0cvPYMdwjmcBbaFuxfOXotJBL6LG9auDT4zWr/
         noBe4NsPU1cgAkPhz1h40ukloIJjEKspzDC4/vej1WrK//QGW9jbeDvio5Xxhsy2SWUj
         unii4wUM+lF7KnsJ9Bd4mCDvdRvp8gwbHtmySkXiMAho2UaO1szm6a0/3GtsA1V/ZkOd
         MUhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344056; x=1796948856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urxB376+nZTrZX/E2V5bqTfZHkXSdVQONml1hjHZbws=;
        b=FWtLdCCF0+ozKUuqLPwChP6ujCr9HgmyZL+8REyueZofmtfjv3xfKejVABmK0q8bgm
         Hc0EQJkutUjiuBUEtXdmjrGg4WQm27rwFQTaxLNUMEfXzyOI1eXMtB+SmG41SQZl/XZz
         ASy+nqIKv+BKjhYj55XQKaCJbtdwv151le0A8YepNCkNjSa1wkAF3sZzdT+PKNcuNs6b
         dzKb25u+1mLfi1IOXlpsje5vtqXLlXr8nbfIv0FET1oy6wdwkmJ7LDnTP/rDbNUEoGFp
         Pgog4e1dMebiiY+ux7WYcgZvD8CF/VPvUxELpD4CY4gWnEI46d+hyO8R0UtPgIB6rK3Y
         9/oQ==
X-Gm-Message-State: APuU4Z+PrekQWcqaKekgp/Fhy8bidngDuB7XQPuDjCYptmAbQedV4qTG
	PK6sBWd8WbHw0uh6OyiUt7aDxtbjmzTlPP2NBzkajL62bcSRaK2AQZQGzMQGzw==
X-Gm-Gg: AZFdTZdOQWmxdVoTY4gbor+zTsMOYNOFxIyqudrn6mjVAFqmewuKEuljj5y51PqvKLz
	zywAKqcoidmTLslFKOTazVyl8qSH1Yi/kb8jdg+O1FFvJtbCQSzRoUUbx1sDfr0LfExdgD9b+2S
	uDhHnheEy8oBRA02U3ZvQEaM4fl9tHvuASSdKmcAwznBCD+6Fcw48ADZv+Yw56srr2C8dkLWRv5
	1rnnoJJrqARXHOTDi5it26lwfxll8gekmh4BMZnlQqDzP0wgGl2uJQzKbZ3agDwKfnpOxesxXH0
	G06LeTMWqGzd5RNhPr1gXDqaPQ2a86TH6rwtl1KBSenkyZFKotHJUyWrXxS0TRFQLc+GYbKf7uI
	62vS8o+YdZSG9fz6pPKY/fa2YXxAueKSIqcvL/hT0hndYayo/iTflNN//UOZ4KbzOguFf09QaVY
	ysyaB94/duex50EZJKjQRjN8+55FZ1/q4MRFaOZ3lqFB36VgzxOPpF83lqrJdPBULkiD5v3L6ND
	+0/Hrr/g9aYHZAnyI8Eej1ZIbvuMYGmkfvruFkGEmWKJOTDeLGnlbzaaC8jRZYC0Ysq/OYRPUqW
	9fpuNFJR6gAHEPwcFdEnP5eNzsr8kfv0T6eGoA2Go8S2Fse2ofW6TgeZ4RhGQ1I7fY0W2xKHlFf
	bq0fYWeaKHPGagMevlCarVQ==
X-Received: by 2002:a17:90b:3f0b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b5e06fcc00mr173201a91.66.1796344056051;
        Thu, 03 Dec 2026 16:27:36 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:35 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 3/7] python3-tox: upgrade 4.61.2 -> 4.61.5
Date: Fri,  4 Dec 2026 13:27:19 +1300
Message-ID: <20261204002723.1372667-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133992
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/tox-dev/tox/releases/tag/4.61.3
https://github.com/tox-dev/tox/releases/tag/4.61.4
https://github.com/tox-dev/tox/releases/tag/4.61.5

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-tox_4.61.2.bb => python3-tox_4.61.5.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.61.2.bb => python3-tox_4.61.5.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.61.2.bb b/meta-python/recipes-devtools/python/python3-tox_4.61.5.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-tox_4.61.2.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.61.5.bb
index 45584298b5..2c4b98619b 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.61.2.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.61.5.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "463b6eeaaf0929d60b4f7a87b26f4a7a764fe9832a74bf50b4e9d259b6a8e905"
+SRC_URI[sha256sum] = "d1f535a6ca4827c087e0a2a173dd74621d6e1688c740c8dd44e0377480020431"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
