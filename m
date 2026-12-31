Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26852.1798678733819921836
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uBjP/kU5;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1349833a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678733; x=1799283533; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q4MIFCSG4N/YPTul6upknZs+C/+S2IzqGlKBmX7x4g=;
        b=uBjP/kU5wE5GdY6miXyTIDWNaT8Hsafo0K5LYbX5lWDgxU9pnzBtPICLjNgFXivP9z
         xoKEycvJXjwE3k0hV4LTyv5P3hbgfBbH7t+UwIIhuteUf9rKv0V+xnaXxd+Tn9+p3GmU
         Yq3cOdiCiuI08xHu8HMrGcH0VC4kuuiIlCos7Y/dxHfp41VqL+Pp/jBFQR5QtL/Nl9pg
         U5DmAAFVhX48RPjNKnbwiz8tGM0jxJrcubYCXk2xBWmNvKDEBQtAX+osGBYXar/KMazv
         0Fwb5aAWUhVBCp/fWlm8zCm5hUFgtCBfz+1pfn52pCncRPplREq3Qf7IxHue4qBnTORz
         31JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678733; x=1799283533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q4MIFCSG4N/YPTul6upknZs+C/+S2IzqGlKBmX7x4g=;
        b=00csGhffY9AuvqKcdnN6A6Hk79/hWBmFO9bZb6hPU/vrqLVX22WoFMASvDc49Gv+gr
         /wU7XWMWOSPyBQfG//qjgZHOmSaeGwOaCRxbI3Zsrc0JlRXXAZGR2pg89lC7dEdKS2el
         P2oWzYFH9VMKtDAILptFmGGTyAZ58ITir+HB2RJDCxs3UAvQtQ3rs89QV1n7464Y+Ql5
         bASyyOImSvR+OFWWbTMP8fUTA48oN6dS2mJmFWnuVknZsHxvcjM5LrFXFeL6nEFZ4mOy
         XEDP0xY1xIjJoFgesyb6wZ/nqkSY/Gf/CkUlmX1a2ct+mpruYGHVDvJQqf8ThHCgzKuw
         BRuw==
X-Gm-Message-State: AB4q+uFfCAjUm957hVEjPJIwdYerudPBYwmVeRc5mG9bPUC3Hs5oDUvm
	fVRRObK/hOyj+fs6sGNElEcESz0PXg90Tl1nQ8LLv+lBUPD0DLZA56WvFkBDU9Fi
X-Gm-Gg: AZFdTZdwnAk9e2E391JykO0Zt8nuS+iUVa8kOFs9UNe+yarzSWpSPIxMY5gMWqhwaPb
	HX+5X5v9KsyJWxcvi+6Ja3QdDZZoLnbkiCvOhpOpBPARo//SXnOXpXG4zzO3G666ydkfr+bup9K
	+vUu2jdsrTQYumY4aHVTsFlTfKqQaZCEUAG97dZKoOnzQLe8qDCqfPyQyb3tGOWz1pSEmLw9t6b
	zIyKn/k3r/NQWWa8gd0HH6Spkv5s7RjpieibiwQddDWu8IBNAuCU/JSymTZZvImhg63OJ9lRDG2
	IcPlQh1AEQVKwTjpndeY7Bnei/Zrp4hDLmlVY8s23oWQaFQq2d+WwRhiyGtFyfdz6RPhycw3JGP
	BxToIFqC8SKhW0H9C0Pd0h9H7aCbhicVM81/oVygarjYhhYAwzJy45JGdV++Xe51pTcv2oE7bXf
	vVVqtHRKI+qlWtPzbJ1NEiyusO/a44PlxIFSTXJfvs3yqNyBlL9zMQLIBsDXJXKpBDo45/t3YGj
	Sm390RbQOPqkvpOICMeBwBDqGA1lOlDUF0MJByWZEI7sOot7ViFO+fvzEefI2SVU2GwIWK1mgt3
	pxHn3nOKhtonOrRXKGjpoleEUMnas4iq2JgO2L2aplg+gll4aYPuI/qi2MCy8q2ecO4a5HbXYG4
	5z6+yeHOHG1+2P+xVmZyT+lQtRYQiuGhuxQru4no4or6L
X-Received: by 2002:a17:90b:55c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3bbbaebaed5mr20669689a91.1.1798678733208;
        Wed, 30 Dec 2026 16:58:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:52 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 11/11] usbids: upgrade 2026.11.25 -> 2026.12.26
Date: Thu, 31 Dec 2026 13:58:12 +1300
Message-ID: <20261231005812.2017834-11-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:59:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135184
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../usbids/{usbids_2026.11.25.bb => usbids_2026.12.26.bb}     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-support/usbids/{usbids_2026.11.25.bb => usbids_2026.12.26.bb} (87%)

diff --git a/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb b/meta-oe/recipes-support/usbids/usbids_2026.12.26.bb
similarity index 87%
rename from meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
rename to meta-oe/recipes-support/usbids/usbids_2026.12.26.bb
index 756f98cf5e..f69e9dca40 100644
--- a/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
+++ b/meta-oe/recipes-support/usbids/usbids_2026.12.26.bb
@@ -6,8 +6,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=84dcc94da3adb52b53ae4fa38fe49e5d"
 
 SRC_URI = "git://github.com/usbids/usbids.git;branch=master;protocol=https"
 
-# December 13, 2025
-SRCREV = "ccc5a57d84913b05486abf86696d36f7574ba483"
+# December 26, 2026
+SRCREV = "1db7614e9a896ff26041f2d4a1e2b0fe022e9101"
 
 # The database is published as a rolling git repo with no tags or releases, so
 # track new commits instead.
