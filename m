Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.242.1797524676048904880
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:24:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=aoXZa0oq;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7116805e9.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524674; x=1798129474; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UD2q8ZaXPxsT4oNByLU+xHl8YvNZn74qhRDwTGOtTg=;
        b=aoXZa0oqf8uQGV1nAILNsUnRjek5yAQfoj4k8i/il6M5Rbgg6Ej7wbr/mG9ZsM6b5Y
         paAs+0L5mAxphVT9XXyQDGDwFdl6WXzGzpRpaWafonKrcXn8A892JxKEWofpCkJVd4Ea
         dAojvDqO0HMMeer+c8dzMsTv/37u9BWnkxJgg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524674; x=1798129474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UD2q8ZaXPxsT4oNByLU+xHl8YvNZn74qhRDwTGOtTg=;
        b=lMjZq7+qACOQpEPMG4KJj0SC/iBnqGS1i6LYW4KeoaprAHuI1yKlFOPkhWhuQWzSzH
         NqVuoFSWAKOKjfa4upxnKl1pytNLhchFrCy1HPhpEw+ibijscZZMS2WjThoSX6+zG6tL
         QSt9gXKEDbw6yNTQUx9d44ehEl/R+LvnBO2EJVtaOTATZ0FBTXFjEiJCd3VsufKKLcjh
         TUDWizXxtPhkH70bhK5eEvg+1n0O0Dwu/aHBOQm7XtJTcOU78XfZWBXH6Dqh2bt+oFtQ
         AKIrsXkpJ5RmPpCOzBLL/WrE9E4odYbaTuiXNJE3JLAwdfYRfLZWWgTKpCViRVqtKKrh
         meUQ==
X-Gm-Message-State: AB4q+uFc7B0JA2kFOd+4f3y2db1JwqA+gpJP4HYk2BZoCo2A6MO5qfuh
	dlvX+rweTJYcjqPH2/z374KlvL5mmuXdT38g7kfTOjJ8fOX2X6q5dxmQFXuEO/HaFwBvFrIp+0N
	mSpcY7xo=
X-Gm-Gg: AZFdTZfrQSWIM3oGzGuU/I5Cl/X5EqUeaLNsgfxiBg3mlv3OgKxIfTbO6C5gp4S2YwH
	tKWap4H/6/a5QJv7dFFvz17J3tZnxPGXw9KQtapcDE5Y/fF8AXMLdbYzWsqQaxcf3n540585zIs
	TFjMwumprvU0wzaSM5PSy6ulGczOMJpcUMXwrws9yZ4+o2y9qgTysC7TSCCRKgWOUUONiFeni8k
	bq71c7V1nomwH94pCuix6UEbzKxfF2vQtfBFZNIbUQmWR+6+brxOdeIC1rX5oL54WS5j3VA8Z3t
	lyg51gFAn0Q5AUG9rwKD80qlNGWaAVNm38D1pfzbDhzOfgKcLWic4KaTXW7k1gqr9IXNLoWWV/v
	qmKUAMMcC2XWMzqDBCwRZ+RePDfaccm1aq1WSIPZXWUhkL5IUFmmiixkgENtnr3JQdYrvdKheyz
	pKGHGIhvuqDyGnd3UsIrtoGv10mstzyM5b3gyxo27MDJPEuQcBIQqOCg7SswT3FUyR3ga9UNf7q
	7Xyv1pJwiI18xBo5BOtR0A7DHJnDkHNAPHDm+KWmS4TQvWNeoF5cgz9YKYy8pVbD8SxBqPQJVcp
	NUm9DKoQHci6wxTlAQeCQTm7RcdNpnxdZq3elbXE4rQFur88E6/sZwy9DCGP4rI4n4ncWpcCCnT
	2TwmJwgvf1smXsv5YOgICR/YeWAGNH0nA/3hIIx1bHl3QXrlKFVM8T1W6/6CMleMrl7cqjh1bDG
	k=
X-Received: by 2002:a05:600c:314a:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd9e0bba58mr46491825e9.13.1797524674397;
        Thu, 17 Dec 2026 08:24:34 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm1227045e9.1.2026.12.17.08.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:24:34 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-filesystems][PATCH 1/2] gpiod-sysfs-proxy: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:24:30 +0200
Message-ID: <20261217162431.543632-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:24:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134615
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../gpiod-sysfs-proxy/gpiod-sysfs-proxy_1.0.2.bb                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-filesystems/dynamic-recipes/meta-oe-python/recipes-support/gpiod-sysfs-proxy/gpiod-sysfs-proxy_1.0.2.bb b/meta-filesystems/dynamic-recipes/meta-oe-python/recipes-support/gpiod-sysfs-proxy/gpiod-sysfs-proxy_1.0.2.bb
index 143e310247..0dd2eeacbc 100644
--- a/meta-filesystems/dynamic-recipes/meta-oe-python/recipes-support/gpiod-sysfs-proxy/gpiod-sysfs-proxy_1.0.2.bb
+++ b/meta-filesystems/dynamic-recipes/meta-oe-python/recipes-support/gpiod-sysfs-proxy/gpiod-sysfs-proxy_1.0.2.bb
@@ -51,7 +51,7 @@ RDEPENDS:${PN} += " \
 "
 
 python __anonymous() {
-    if d.getVar("PTEST_ENABLED") == "1":
+    if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         d.appendVar("SRC_URI", "git://github.com/brgl/gpio-sysfs-compat-tests;protocol=https;branch=main;destsuffix=tests;name=tests")
         d.setVar("SRCREV_tests", "2882af358480afcf7eed85584cddd560d6673637")
 }
-- 
2.47.3

