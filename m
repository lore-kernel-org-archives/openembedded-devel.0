Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11859.1796296667705347228
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eOpvqWum;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd69954c755so10323248a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296667; x=1796901467; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpeepYrzAVWzJceSsode265lL4cSDz/aFpvM6t3r85o=;
        b=eOpvqWumCy2Ch4AaNJ4s/sommBu/2OFymtThcaaMbd0Nhi22NSnvQT6V5COmuiNoBH
         0e69bsABLUIkMmvI3zC6W7buuggwwzwFIiXdhy864YtFvLyiHHdp1LCfLlmrSsSsRkjX
         xaAAGtb6BmM8wkfcphYYJa1s94GGzrkxykytTBeqJPZmxzTk1Jdouq2uhhwP7He32eiT
         1KfFt2ONdgJaQcXFp2SoV+Qhi7d4OXYbJ+qai9rp4sFcQDJY16idnnkYHcKsP8x909WO
         LyyQ4RS5djtZ5rh5n+OU54lxpaUjCHPjdG+7ibGR3ORbJ+piufr2gRc8vyPCcBiQUCfi
         //rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296667; x=1796901467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpeepYrzAVWzJceSsode265lL4cSDz/aFpvM6t3r85o=;
        b=RG1rpax5QUIkZ0lhYiDLCbqA3HLcLazN/+v3rLaDcflfZ0c7Kv3OUKOMtMcr9UTO6q
         dN7C7EY0DeNVXdnELkeWoVuZ3T3cLevVcBNLMYgImjTwXKgM4V0qDQTzUrgGXtLYBWKu
         HXLFQxVEskuovLgAu08/dGgmvsBcBhw2kPkiJMbDXa6Xc6u1oJDhYTU2gK06Mc6zKv7D
         FTNzNgml+3KtLr7rbGkUb2d1RGjnYCnIiH0dx3xLW7rpH0vV14I1ZnWM/pAxltXk62wB
         kmXEMsdleNgcfHsMuq7nqF/99b5KTcS9wMWDdGm2sOk79eVF6k0seLzBUL3qIebFE6NS
         Z4Hg==
X-Gm-Message-State: APuU4Z+LUcWPndKShdUA1nAvnR3nn7AJV5hMOInsGFpc1/dSykIRJgrC
	G0xKcItWDuvibJBYorNW9N/qgIzE5VhJe+9DnZ7sgkZJl00RQFfg3lLo6qZtMa4d
X-Gm-Gg: AZFdTZd08z+XvvwSNATyxAdPxJ69/Okzd6JCaiWezwptp9u80/ehwl0TG1aBe6x7pK+
	RPn0tWu+llBqXhkw7cG2/OK0WDlWFKcwj5BW5jab51oPUT4ykv2nld2jOvs/dxmr67j0ghSLiVM
	K+nUHBjk8Lw4pIRFSa4ZxB9jPEpoLWFW22TQnn6743mbCZ1QIe3KcApTTrc3daGuFUHr12NwPsC
	JxQR6oSG4oymtcO8MbLMT5y5gloVthF3J9gRn20xaHm7roSl4JQaPyYcB3KrWvaziRlgfojG1gM
	f6Crg8q/uv05yxG2kAIVDN3tbHe7qiQbJ/U9L9M4GEa34VkRRfxFQReL1+h3xfoKu4F3oBl2Koj
	pRRJI6b4nsafQioUadej+9Gabiu6uoTQRA/nRrV3I/vMjhl+Dg1i13LNeyXx1f3iwZJZCiPIfPg
	ni4PwUWjXidf8+DMR5zofTidPb8/o0anYItcpWuCvH00JzuDp8m6rmmOcAnkKwznINt4kE9Cq2Y
	Nb6I68aMm2EBpFfhXiP9h/5jVETp2+Qha9PSzruaNjDI9VxhyxPirhkiFZ3t96pHwmgRokk2JZi
	h2W7BdFozYjaL57y9pZ+J6/xSVZOhQr+LbWoI7UpfuvUNpoX2vSaweTQUkmva+OWezcAkydgJkh
	4BNsebAHXQl5txU4fYhiPQQ==
X-Received: by 2002:a17:90b:2cce:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b41c852834mr42755616a91.4.1796296666889;
        Thu, 03 Dec 2026 03:17:46 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-python][blacksail][PATCH 65/95] python3-tzlocal: upgrade 5.4.4 -> 5.4.5
Date: Fri,  4 Dec 2026 00:13:36 +1300
Message-ID: <20261203111406.4182597-65-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133955
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

- Recognize timezone file names with multiple slashes in the TZ environment
  variable.
- Use HTTPS in place of FTP to retrieve tzdata archive.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 2f5478b91fd9c86d1909b5bf5413c376ef51aa7d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-tzlocal_5.4.4.bb => python3-tzlocal_5.4.5.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tzlocal_5.4.4.bb => python3-tzlocal_5.4.5.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-tzlocal_5.4.4.bb b/meta-python/recipes-devtools/python/python3-tzlocal_5.4.5.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-tzlocal_5.4.4.bb
rename to meta-python/recipes-devtools/python/python3-tzlocal_5.4.5.bb
index dd9b6ec93e..d55e5ce9e0 100644
--- a/meta-python/recipes-devtools/python/python3-tzlocal_5.4.4.bb
+++ b/meta-python/recipes-devtools/python/python3-tzlocal_5.4.5.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/tzlocal/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=57e0bd61643d81d05683cdce65b11d10"
 
-SRC_URI[sha256sum] = "8dbb8660838688a7b6ba4fed31d18dedf842afb4d47ca050d6d891c2c15f3be4"
+SRC_URI[sha256sum] = "ba976898bad27945178c9ca25c222c19e322b30c10342b9f40b46714f70d2d5f"
 
 inherit pypi python_setuptools_build_meta
 
