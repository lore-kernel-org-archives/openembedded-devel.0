Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3873.1796409146707251616
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ACR0c+KJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so1427947eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409146; x=1797013946; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7J8BwgfBkbz4Awwl6O4xjIfqfOuh6OqTz8lzoRkzTc=;
        b=ACR0c+KJZqUmp7kXWwnRK7hJ4navXYSepssrQTqbMNAe+zMGx+9hp0JV34ctzN5Rht
         3CjTryVxXOndcZW/waspdUpFT9w4BJyQ4tPus1zoS0d7EaXtNBkBWeI68DPN78WFKC0R
         NdCKqiHRyOyH2w3a1pmPOKXgqopBr6Ql9lGlrUtD/jhVotjTPLTQU3GeTIv/Jd2IspS9
         PXr78yT7yDqJ9Xg+q6juE27MLj+t/PuVcjxqfwqJkSgXjQ4IwEaGruFx6WvhtSSIvfrl
         QTjz83F6TYWiX8PEwPgm18mZQDt7sOxKEVe5CjIX7tupVvOUIyzC5w9W52H4gdl97DWo
         Eatg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409146; x=1797013946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E7J8BwgfBkbz4Awwl6O4xjIfqfOuh6OqTz8lzoRkzTc=;
        b=d7nnl6Tt5txxJVve+wzJZB9TV/Yq5AExCbkcE8LGzV0gEChUJjfNfxRQ02stT/2mQc
         +U0IZdE/BnGE++5pzzdvweMh/L0zfCP0xmVrjqPncVJ4tWs6H5haxRB5fjf84jQyB4yq
         mUFJnMmmcDP/76zoGNMNAcihzlPfcRfwhDOI5KKnddvTdZCrhLFrH/4iXAJ4LIOFcJAa
         iHqhPoIwrw0UCpTp487HV8JOZzMtR2WV0VaEnoLex8QmGs4/Vh1zwsaYFaRp0OnHQ3/k
         xEn9Dlr2D3Vl0/1waL9B8+ar+iQtW7JDl5P7tyjXfoqQ5DeY0rEDLO48iSFGZtXuoASe
         HSng==
X-Gm-Message-State: AB4q+uHNj8kGitzFOCgi1Z6EFzzyn+jcMQyfJgiK4oTQ492zmB0NiLaA
	AlKF2aJsLfCEsBf3D5HQrEYsCqHl96yNy4jNPka97lhDrmoNqo+unLTENeO8eLTQ
X-Gm-Gg: AZFdTZfZLcD4XSLKfZZ0iG3TJKh6BbZXOoEEQ4o+2r61a0ZGus1+BBLMExWNfnEStWv
	YfEKC7MaDR0+IZ8vlUBa9xSlChSnOaHFz9FopBUAqEbaFSZiztLkve8INED+i0M1lQMRm7dIboj
	kPYKvdPVfjmsfVGPjb271LdrzKJLOsHuxDkxQzMqXPWCdw9QEyEXWv1pA4kk1qE5LwHivANzIig
	hLuTV07ULsLI4gQKH6l7Yz8sT1LqNazyU02dZZHwmHfIJL1XQMRVoS5sAgVnfeSDscVFANCusn1
	afK6p4OnYd2ZQyE3smruCiH+EgbLLmed5bHxM7F20ET4M863eE0MWb5JyC/aTGbyynwSnMvBzKT
	3a0auTwMbfYt+MiKKBCHhJNwmVozy6Kr9dRjC41Fe586v8TVGwWhFXWkKbOiEw5dvYOW17WX8jA
	Ze5tNO/fvgfHuCSAlpO/IPTeTrV1gAoWTyODP30MV5cxeStvOqBeqtuCWvGVC+m+TTdWy8rqlX1
	FP4qX52+f0zNmHoHEXSSDFZ9tFdQ/ZFjwN8QaEY3Xgqf7lGx86bmAchSP9Rn7DTVxRECJDlHqGO
	I++GMp07zFqx9S+1ZRWr/A1oF1Ly3X2anoWIi2bYtKJpWPXobIKrbP4gGRYHoZhrzlk68EaQn4O
	L/IXqOepDdlFzVayHMExU7go4w9Gxh7M6kuN5PDQJD58+ce6AbvZg0z7ShXNSmapX4mB0Q+iRRr
	UEVL7AACwlrMu4jYwTs7St0mktiuXUhses7bK5dR0hcT/DT98lwsee9Y8x9TRRzK9ytoIeq6JUl
	7JblBN+oMYoBJKTM//11dbjjiXGXS1JTCuNg2fzj3UNgXg851mdGTwbb8zAwPnFcu18+ZY8wXyn
	7TIUDVCgQw717/S3S7o8ArxGig==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr3612068eec.2.1796409145495;
        Fri, 04 Dec 2026 10:32:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 10/13] libstemmer: Upgrade 3.2.0 -> 3.2.1
Date: Fri,  4 Dec 2026 10:32:08 -0800
Message-ID: <20261204183211.546018-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134048
Content-Type: text/plain; charset="utf-8"

Generated C code resets the cursor after a failed among gating check
with an empty string case (a 3.2.0 regression) and no longer uses an
undeclared among_var. Fixes for Ada, Rust and Zig code generation.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libstemmer/{libstemmer_3.2.0.bb => libstemmer_3.2.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/libstemmer/{libstemmer_3.2.0.bb => libstemmer_3.2.1.bb} (96%)

diff --git a/meta-oe/recipes-support/libstemmer/libstemmer_3.2.0.bb b/meta-oe/recipes-support/libstemmer/libstemmer_3.2.1.bb
similarity index 96%
rename from meta-oe/recipes-support/libstemmer/libstemmer_3.2.0.bb
rename to meta-oe/recipes-support/libstemmer/libstemmer_3.2.1.bb
index 4cf7724d15..6ae0020e35 100644
--- a/meta-oe/recipes-support/libstemmer/libstemmer_3.2.0.bb
+++ b/meta-oe/recipes-support/libstemmer/libstemmer_3.2.1.bb
@@ -8,7 +8,7 @@ DEPENDS:append:class-target = " ${BPN}-native"
 SRC_URI = "git://github.com/snowballstem/snowball.git;branch=main;protocol=https;tag=v${PV} \
            file://0001-Build-so-lib.patch \
            "
-SRCREV = "6389c79f91cd67ed2de3ebdcf84ec8c2d2d23c11"
+SRCREV = "dfa0d1823b8dfed6ae4f16cdd04b523f281d245b"
 
 LIBVER = "0.0.0"
 
