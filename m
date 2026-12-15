Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6892.1797372301028394164
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=rjrzfijv;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so306586f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372299; x=1797977099; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1I5LBeQU9VlIHccvUxxPd3G2m1vERATGuhz8DjztGM=;
        b=rjrzfijvIZRfRo/I9kobq09A1VoVK2AQYI5nwobW746u6TI1ZbDs5SwqALTRpXGUcq
         3V14ifHpZEXy/KFgIrULiyQHio3ThqeVteZCd1K/I3sZl+xlvpK9s29WlSleaa2tfuDu
         m3kC+Uhle/1Ee2pYwYAAyt3mm3H7lMR+HtC2s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372299; x=1797977099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1I5LBeQU9VlIHccvUxxPd3G2m1vERATGuhz8DjztGM=;
        b=MhsjdGj0AU4F4QkScZBRx87anZt1ANH+X1Yst0qCNZJ66YUooAvkYYQzzAszGTVOBv
         TeEW9sGZz17DkNBzU4NL8bGLvIS2tLC3UM4PSViBO6N4z5t3LcLN88CCbH7nsdJqd/SL
         RTvNwycZIczfX82Od47Ku0EEMtuzdxNkPCYgki++ZaMkI0DVi/wfxKkvAvVWYDKmnsMB
         9wLdp4rLk8DWx32j+6+VZD8rYfHDe9uYtvbZOckbUUV9iKSk/Lk4/4slj4eI3z7oWLZg
         +IQ66LeDP42cAVaKFjE2pUoryms+sepR7RKCGrEgqk1WsGcQGVYcKsP9HbDCfNOuf80E
         cmBA==
X-Gm-Message-State: AB4q+uGkeo1ClydGBbfWPx122yuc+oIiwZ0bizyjzQ8Fje/Mvv6Dnts/
	/eusSKgxgJqZt7JTIBFofB/JgLQ7JLFtcQBiIJixhNKbNnqOWfxCYl24lUsKZ2S60PeyEx3p2XI
	ao870
X-Gm-Gg: AZFdTZdjM15v3KTy5zQ6lNyUubXMzrwbCjZRgnNZqFvEeNHhZ7R6ipz7+qe9A2oZJMI
	+nV3wWqcLcnuNhX1FmWnoSPusaDaa96AYmZQKBzjnlSVIWbcIwI4vVqxIabNnnH+YQooBrdXI9M
	Z8Gu93qCYaagkJTzMlFK/99EMkshunDCr/n2pDEBbQoViaAJhvDojw75aF02XHgKlGApntDtqZV
	GsNfHSJQvWDIgHS1sCQRgL+e4pm3m55oDZqMvuJBq2pZvagmkk6VI7NtGQsTug/TSXqP7+jit2j
	eDjeizNbmy7YH79Nb5U8A6AAhaI8Q3uU1qsTlJOSKNd9xVqiryc1XTbsZcG7YkJhxRRJQNiQPgT
	LQ9PoLRgAannZ12lCsMSl1NRWR3BaTo00DlRagvDyFnLtqkfztFvIFqyJ9Uwbr52a+De/okeEvX
	XV9a4D+evEqup0VVHJ845aHnIaVSeX5mvBgJL964stj/6ZqdC8FnT18IcjfNUzesF+XbcL5e9sa
	4nL0Sfwl7jFeffwD+icZftFaDi9Y/JOMkuLGQwlLzY71+0gvBeTQz8ykSjgMLVWC8ow2laC2Qee
	GO6MbppUUGi41W2Dqg8I12qzSi5QQds7dFXxqTqoXDG8ZBYGsYXNWMBsrlVoQXeDjTy99AjBBVt
	JGpwS58v6nukZoQEQ0bqhnYHfvG98HjXKZfqEFg+yLGGgETRcTd5lM5y0D8uBO/TBovh1KVQ+LZ
	Y=
X-Received: by 2002:a5d:584c:0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4ea8000668fmr367722f8f.51.1797372299709;
        Tue, 15 Dec 2026 14:04:59 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:59 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 16/21] python3-reportlab: Upgrade 5.1.2 -> 5.1.3
Date: Wed, 16 Dec 2026 00:04:32 +0200
Message-ID: <20261215220437.827542-16-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134502
Content-Type: text/plain; charset="utf-8"

Upgrade to release 5.1.3:

- Restrict rl_config global values to primitive types (numbers,
  strings, lists, sets)
- rl_safe_eval: limit resource use of << and >> operators to prevent
  unbounded memory consumption (CVE-2026-149215)
- Change default encryption strength to 128-bit (was 40-bit RC4)
  (CVE-2026-149218)
- Remove unused reportlab/lib/fontfinder.py due to a pickle
  deserialisation issue

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-reportlab_5.1.2.bb => python3-reportlab_5.1.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-reportlab_5.1.2.bb => python3-reportlab_5.1.3.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb b/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb
rename to meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
index 1aac4c2b1d..efa4ad234b 100644
--- a/meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
@@ -4,7 +4,7 @@ DESCRIPTION = "An Open Source Python library for generating PDFs and graphics."
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=cf24392f451ff6710fca1e96cefa0424"
 
-SRC_URI[sha256sum] = "2d2785281fc435e39fb33eee7f8c10b10ffee626dad9de360310390aacaf2f38"
+SRC_URI[sha256sum] = "8e6a2d0fb4841072f214a147dcc4ea639e8e276f34e9742fbd1028495bd7aa6a"
 
 CVE_PRODUCT = "reportlab"
 CVE_STATUS[CVE-2020-28463] = "fixed-version: has been fixed since 3.5.55"
-- 
2.47.3

