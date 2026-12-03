Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11895.1796296745439015133
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=u9RPVx00;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso7719030a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296745; x=1796901545; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu7exG0tESmPg13xg3fxRYeITCkZ8luL5XEORmeH9GI=;
        b=u9RPVx00EtcXLUn6OshQNe8hF9EmVlo7oCPhquWmLGWp/K8VtiJzqe/fEwi8fCZiPk
         J5qDkr1mA6VLwi1xl1KZvhYu34q7O7AxAOlHPfgcJLf8Uht9Mz71hOS8uyH2AWWd839z
         FOByW/dly+Dc5Uj3twW3YmKX4sVJbdMKttmz7JrR7FlWe25ZjtaJaHtfyPcS55TELJA1
         CN9qGKybOy/QNyvZtw3FbiWR5iAp+0B12usf8yqPb90c+k56wTJskvQMpQuHbxRBvp66
         PtW3jIuUmVVHjRhQEi6HeXQ96WxxTgcjDonL+SHYz+f+oWwhOeYlBwFCzBw1CWCTGQmi
         MPkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296745; x=1796901545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bu7exG0tESmPg13xg3fxRYeITCkZ8luL5XEORmeH9GI=;
        b=nG0C+E5xibNBEXAIwfBbJgAmOa/MtObD2WCUSrdZcikharbEoKVyTGf9+GV383sUOT
         JGY9uXUPtoJcPsPaoNhxHNMf65SYMO/VY4DoAvNlu2kEaFczVOhCYS4epXv7iMpvw2iW
         9ZW6d7eVtQEqQhWsgbJyY4HF8ivZzNPnCahz8RG9TMHw9WbOnPZLkftXagQIg9dt74MS
         jqyb3R+gTiOKzTig52DABcmdI9BZMmA2UrWSrHMOLtD6eqUaQO6ybKh9aAlUkR1mx+yO
         qTAfAgiCkNo6vAjqKR5m76Z3XFBBihQCHRX4xDax8A3+r9k3oZCX4SHrXgY2qzEnxFAd
         s/fA==
X-Gm-Message-State: APuU4Z9G1KQvNwiyeMbibQpuk+S8SkdkME7V1iG5fRhRwoNu4DCKzs2W
	8yrWx4mHuy2ZqdOwGvSVLY6KK5JXakymWl/3tqlqDJe+DDRwnUmCh6SaCLiVTi8l
X-Gm-Gg: AZFdTZetGAZbTdwoHWuWV18VCZpyO967WowlEGh/Pzb6vF/svNLhc1hYJP7O0+z8tVE
	YgDNc7UURCzhrlLsj0GaWGfPSPyZhxhlJGaDEuBKRbBxTVNno3FqFmzr+CzwoqHyucyOEWlEdaL
	d/MHecuRcmAGppKVenOpwr1C7JPYn4U9YpXiUiOBZUNsedPyCy6CWWUZlrAA1t+GlRtBbBNVKjg
	Bpe7DdXTGUPhloWKOaQDLu+1ltCUZdP5RM8zMy876iIHjbxKXPxUtXrAHC/0SgJlkgHKxgK6NWo
	lmWphWNMhCu2rANEBvhJVE8hRwUBQ8dzsKfBuWwI1vWCqpDcu1q1WM13o1YAA4baAH/WZ3lgCOM
	IPXjagmurHqihS/4ZgIF6is6iJv6/SDv8/vWnUkFIkIZPEY2Cf0WwPfZDk2GuT7HVuYqd8rGFBZ
	4zXIiMkphC9+B4oJVTA+8qgLOB1LUUolfCbQWuOVDYKgYjgMl3x+87Vh57zhpzhwVBQfE6bfUGy
	LLeOG6L8OfwDCzQKCrzqTYgfSibqXELfifjYXIfCI8vP6cHyaEOTqbiCHx0POs6xMGfDsBuSOF2
	9/+WTw2DhVcTMnMGRgze7+HLDeIJBmum0sjv+ntGyNP3lpM+bMJpXJrLoAb8GTaz/29PbaWshfV
	BE5ZfZ2j1t7L/mt+xJ0gjvAvPjE9Z5HQ+K12iGuffkC8=
X-Received: by 2002:a17:90b:3a4d:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b41c9c0507mr45117914a91.65.1796296744692;
        Thu, 03 Dec 2026 03:19:04 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:04 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 90/95] python3-django: upgrade 6.0.10 -> 6.0.11
Date: Fri,  4 Dec 2026 00:14:01 +1300
Message-ID: <20261203111406.4182597-90-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133980
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://docs.djangoproject.com/en/dev/releases/6.0.11/

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-django_6.0.10.bb => python3-django_6.0.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb => python3-django_6.0.11.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-django_6.0.10.bb
rename to meta-python/recipes-devtools/python/python3-django_6.0.11.bb
index e2ac220b86..62c24644cf 100644
--- a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb
+++ b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
@@ -1,7 +1,7 @@
 require python3-django.inc
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "6005d030df924f85088454c18bd35dcf082b058aa355ad3df520d8de9aef9f41"
+SRC_URI[sha256sum] = "54959d52de552eca94266c7d1ca5eff780245457432b0e8c4b26d43637bbc04e"
 
 # Set DEFAULT_PREFERENCE so that the LTS version of django is built by
 # default. To build the 6.x branch,
