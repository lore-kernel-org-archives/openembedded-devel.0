Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43045.1796073567073364257
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q7R8ETDi;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8029730b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073566; x=1796678366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M70k+nCXOLgisMAo3yQBrTBP0e9fhNzhXWodFbh2Z5E=;
        b=q7R8ETDidg8WQ54EdhrVkTPa3Q/26rHMBnT0fxL6DixGQKVM9bZfOJP6dRT1zauXBL
         AxNMpA14NQz24q01YYGLWBx2iAgGvYJlb6+7rYrUsptdaQcRmKMfcQLW7TjTCianw2v7
         ZUES0g1FOEgG5WPco+DS/j0iw3pARBxCyQ/IIlOHUBw/hg5OXCMVJWlNNvIiyqzE+6gc
         /PMFmmIeB0hWe9IikC41J+usjEbeXepyos99fr0Tia7/4yQB/y2p51c9F3h5j5c5nZen
         Jq1DvG/LdRIkkEqT33hEk1qUbeIIWiIiXdyuTRr+R4ipmCb9a+yJmz/F5rr2J7wt3C8L
         xPig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073566; x=1796678366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M70k+nCXOLgisMAo3yQBrTBP0e9fhNzhXWodFbh2Z5E=;
        b=QVpaJyuBiucZP0qlvsrMkcWJqXIioq1lRpcPPNv9QzDyMm0VJjzEA/DEtX8GVQwTXP
         zGss0sU959OERgdNPHx2ghDl3MY7aBc+730ZBFnU5GqvW9Zl0Z/j1hEuzSIMH96bkYVk
         +u/dGd7sqSvYoVc8PLNFqdA171oO3q0j1ju97M8dpSTCSs17Rf2glH8O0r2QWoNC7wvv
         uc+g9LW+4qmT4ssCjsFjwLTg9Z1D3oS+9zjmulSkj+GV5lMp9Ux73zYKBS7xyPrRJHZk
         xStyaEb8y7bMgbRegd6840xA3rFr3Uh7GsnqxDFOilkvw+giKbkz0GZ9dTee5UFr2Fjj
         Sqiw==
X-Gm-Message-State: APuU4Z8ZyR6JbVf1S6Cu2wnNWd801x+f6qJp3HVjP6fTSfqrqPDs+7X9
	Awt5NbBK0DIBGY/GcVmZt9kSGqUHu0ClnmR+8ps7P3JvsSco2Lz/QUIZh7u+DquM
X-Gm-Gg: AZFdTZczYjhgkd89arelZIZmklNLrkhJ1jwHUFiUXUKlbBw++wduNmuev6sInlex3LN
	MITUSsSWbFw1VxP1VA8zQL+1QpmnJ7ERxeLz+RxOkQRGQnPtl4sBpdbsRbSP5ZI07TlMk6G14ad
	sUnay/mEFABSlliAw+oG3jELMqnWR6EDnAu5TZ/VlbqGELMg9OkL3NMr2wZCbu1g68aQRPTh2W6
	40Ss8ViBGK0djYn5/7idhO87YuWo4qoaUZs0Md8c48wNI6JjrDhwmPvUFgaeqIyL69RiolMec6W
	93ZVJGYeeF+NVXZv6Ic9QflXQ54QMP7BkFw+ZHoSd7pcVC9PpWOeS5pZH9K6N09LHoP7Ztq7Xyc
	gXoetGWVS84q2jCkNfePZx8gQlYHjp7OKONSv1QOztfhb5c14ipQBa1n9G8ATRNfwjX/X0NkptG
	p1YC+noG6PfG0WUrsxsz7A/kPdmWJuIhtP1GFi4MzRS8+lMsItMzgR6R/EQfsqDi7s+Jy/olDAn
	st1q+BtiIlAIsIDrfMFyJG/PBvNeeeae3RJEqPvBqLvBZDagK2dLKigUUmViFJGfChYC1vi3BHj
	GcLnAoAAZLuilyR5ZxGL3nCGWlxrNRbo3JsQvx7A7SRkrgpz/ifZpyAYR+JsetenCR+aYk9vBLn
	LB/AXyiJ2tOgmTxnEAO/NEM6bh/zkYhTlLanYk5vaDGShh/SVlBgBVcR+FYAfbL3/If32+HyA2F
	Lvo8N9wKoUWWq9eOXMD15rMDb30VERpEjTGccnn1liGBgiGTjmJQ0qrw2oFjZ8oNhai5VKR2vCj
	tnVC2wHxUrGK9LF7VJi9/cLuF0rQfG0ls/d095MvkiBHhs4SiC4VaSY3mnlj2W+JhDujno6W9zT
	lx0Y
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr36894238b3a.22.1796073566415;
        Mon, 30 Nov 2026 13:19:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/9] simpleiot: upgrade 0.36.2 -> 0.36.3
Date: Mon, 30 Nov 2026 13:19:12 -0800
Message-ID: <20261130211916.1887290-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133602
Content-Type: text/plain; charset="utf-8"

- Modbus: an RTU bus with a virtual:<name> port connects to the other
  buses with that port, so server buses can simulate the I/O modules a
  client polls, without hardware
- Provisioning: a change to a provisioning file applies the files after
  it again, so later overrides keep their values

go.mod and go.sum are unchanged, so the generated go-mods and licenses
includes stay valid.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../simpleiot/{simpleiot_0.36.2.bb => simpleiot_0.36.3.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.2.bb => simpleiot_0.36.3.bb} (98%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.2.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb
similarity index 98%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.36.2.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb
index b4f7c8545e..68c431f296 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.2.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.3.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854dd
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;branch=master;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "7265a673baf73d8e4c97db7390929f132e734959"
+SRCREV = "a15baead62418331b47835608564af1dd77f62c7"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
