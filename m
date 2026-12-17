Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.210.1797524588747565525
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:23:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=LJW8AnrZ;
 spf=pass (domain: konsulko.com, ip: 209.85.221.45, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so785301f8f.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524587; x=1798129387; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MpwhJ+UFvkgWZ1OGtNbP8A7dCjpyL8czJ/inzAxw9M=;
        b=LJW8AnrZApDuYMEJiu52pblbuEobfLy6K5Hn/YbG7IgvNQwmHd9BfT9h7Wajb7mPV9
         7aEUKCMTtqsvtig6w6cXUcMUXIn19aeBr+iov7i33KyMK2f+A+h4itxfoB3J/ekroUXt
         rcb1g35rfHWeTIbQDtYbvyrgc+cbZJSn4MrEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524587; x=1798129387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MpwhJ+UFvkgWZ1OGtNbP8A7dCjpyL8czJ/inzAxw9M=;
        b=j+ownt1ac168dvYoB8ZahW8BolNKpVDPc8moRjqP6Ekoki3HSWJtXJPel8atHSEt7H
         1pgSn4o25L9VLowKtEe1TyRds7ifk5XKbv5dLv7wxlE8G/jHKix6QpFwkW2x2EVwVnUz
         F+y8/hOpZZq+Sg7ev+iRZrPbDGUB62Hcyvw8tJipYmBks0Qsy3X4i1WBHRCA3ipSkCc7
         P7gqXxWudzGfrMK4TSBowggUeUVtG4gKzA4EraPDzcplnks0aGdA3+lvQc+0qIU6pBxA
         nT+PW9JM741j2u8ETDV/UDuchnrUubdwVO9J1NuAxfVKSPg1G/fkZs/dV0PY0F3rH363
         M5rg==
X-Gm-Message-State: AB4q+uEdqVITOPWx17GHs//27fGmlDCZgCHOsav6gkvLCOfijrKNjrLX
	+HuUKUmm1m/TUzl4dHzhHBHVMli3793tg6p5ZiAHevOUKI2DioLKDr4PU3PTxg5fznsNI6XpRI1
	Nz0HGFSU=
X-Gm-Gg: AZFdTZfw/Ge/sGzUhZdo8zfUiG1vkMcImsncdHSGd622jBUjvEkpIhsKbJBIRLAOACq
	HcJC5mNosCDIVWJlKzqyO/gxkY0/d4to8HrYuBK5FQ0VLYUsIzo2qpE3o3YeUUAOxCLxReryGVc
	FL9xa2HD1MsLmo5ZQutBSS26urLRKTGmygfH8CgymGuIwlabMu/iJ74IFQjdqK+PjAMc6sGBu1H
	OYGbHUqHS2RIiV/ID1+1ztP+Vy0MFuiTiE55R50Ldkr3Y2EOJfwRLuV2BCa0I+qHgTGQP8HP1Go
	t94pILMJvaoYSZsb/uXSiNbmQckZXJdkm788YhWsNU3wTAJFwZ7guB/P9Og0NNGUUSaAw5gfQR0
	RrnpYbHm+YPAzuf4vXB5/p5RZHNMEk3Az6jI5mSkST9586rCDi3rGqL9y05a3p2Vs47r3r1KxZr
	MANBII7My3YzYwXnctkZN3A/OR+ETuBxGJ/zVbxrX6xC7r7Itf729MyUuQWNm/D+xrRTN/D6Bka
	U+LLRS2wWPga/b00DHJQ/CIkFqnR9W32UO9YYs6Y3LCmwmdfQ1Z7ztXnBIdW7joccEOJg4wsxid
	a06h6fR1HmmK4DX8K5qQ/5qDp6Nlg966J2TKBxY3QDSpUnPaGCH/n8d4uiKlr0sqyI17b1mT5Ts
	SvWVg7oNkZQ5AHrD2H/x3J9QXHOvcKwXcMmNY+XK0rlQGtHBVhnDfWD/RgdCkhC6B+15IvNp1f1
	M=
X-Received: by 2002:a5d:584e:0:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4ec1d79c5aemr4614513f8f.15.1797524587253;
        Thu, 17 Dec 2026 08:23:07 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14313788f8f.35.2026.12.17.08.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:23:06 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH] python3-python-dotenv: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:23:03 +0200
Message-ID: <20261217162303.534386-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:23:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134613
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-devtools/python/python3-python-dotenv_1.2.4.bb      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-python-dotenv_1.2.4.bb b/meta-python/recipes-devtools/python/python3-python-dotenv_1.2.4.bb
index 7b59ad5a13..487b8718bc 100644
--- a/meta-python/recipes-devtools/python/python3-python-dotenv_1.2.4.bb
+++ b/meta-python/recipes-devtools/python/python3-python-dotenv_1.2.4.bb
@@ -11,7 +11,7 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 # Uncomment this line to enable all the optional features.
 PACKAGECONFIG ?= ""
-PACKAGECONFIG:append = "${@bb.utils.contains('PTEST_ENABLED', '1', ' cli', '', d)}"
+PACKAGECONFIG:append = "${@' cli' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[cli] = ",,,python3-click"
 
 RDEPENDS:${PN}-ptest += "\
-- 
2.47.3

