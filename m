Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17773.1797503766004193873
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dip44qun;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a43c0b706so930018eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503765; x=1798108565; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvU4ymtmsaQeUN34LTe/kip9GZr1w/G4OnSf+g1yX5E=;
        b=dip44qunKOuzbbKJYmiC6y4oamFXtCGIBrZADQJQhi69/+SRGTCeB5wQbdaFultpFW
         LNw8sUIv6e7V0e73c603mqm8hoCV+C4hIOQLBaAMSh1syDWDz6QfwWfIFZFXybQCPR58
         oO7NUq7moxTcTFVYD/kKyUU6dHOwRmLiREiBvEkRpesNbqE0uAPb736mahRfWqx4iLLw
         jsxQhxvdOybhc8eveIbhoZlXGtvhsvZX08GYDKVRnFG7nAKhkeDdgjE2Qt9tUfT4GFUt
         zqzUlmOtJvHUSh4TQA5ZfsTFFJg37rNIEq6OpDqOn/kki4ggL0vgbS2hnk5WgyPUTvnl
         BAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503765; x=1798108565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvU4ymtmsaQeUN34LTe/kip9GZr1w/G4OnSf+g1yX5E=;
        b=SdAZdE94vEV0dHCbFqH+9R2pFyGyRVNaR6XwT9t+J58f2FjOSCMqOhEsOcknpLxsBy
         yf1Slna8a4CcjgHrvt6Y7U7qPDoorBWlK0xKQ4KB+doQxn4waBphZDGGsO48obYO1CcK
         hBpxpmGqpK5YJ389LdoUiVLHemAHojIaEhMUk6ud9F8Gsrdvu8VfbJ2bT5gIevi0Rg+S
         N1zm/oFeF8Use9Ad2Y5KzfxHpLYR51eF9JTk543FZ8ivxWlt9eRZCrkUsdc8gMVUyGlX
         /EjPytl99ZHSVQG7JkaY9P/M71z3LR/RncQihyjF7YKzFWlq/lPqSt+gcnBv2pu0evwD
         VWbw==
X-Gm-Message-State: AB4q+uF/CZn+O4k7JzZgSrTOQA3Rs/aRjWrV6Q0V77XYL30ySDqMzsNz
	nGEuvipKhiG+Ep1OVEuiE+CNDM6kIGbubcYyF6tGw9Co6yGp3/AD71jZzJvd8lMJ5mI=
X-Gm-Gg: AZFdTZdB3u/pQI/ImbrLwLG+iWKmpAlKa/LArClTPLgDZVLOE6GZ74V4N53xAWYCuAH
	1FbNqUusB4YkqBRkunJ8N0M5srgpZd8/gbcQt7KrKkTnww6niZNKtj+DUusoAEvbJAwdy2tDD7n
	yMYI0LtBhqlMP//gsBpOLeIrdag3IdipI1j0rl5en0e1/To6cJcPnry75ltx9iVr7uFhwf0r07r
	PJw3Ap45OQGouXQP9eh7ha49adI9mXQ0WgQK/uEYz6sqOVgjU3r8pKKD5wLfOH4YCFy+zHG2JBa
	Y7+wx+wW6Nucpp4X7acuCP7tETghhEfUWKBnZuyJm15f5HsreVMqiAsMjtcIm9lLfrba0SXMJw/
	aE8HDmFHrpif2tAZv0NW6Ghf5B16kLvCvcD0JHlGUIOYR2EBwTxYs8VBaxyjxni3H4l/2hth1Lg
	3/rBgaGVSZS4G00KfUBynQbLCzVxorEgxKS+jc/J1gnurxAdoUNVf0KiMcVHjpMVdJRYLl83cul
	n31zTGZo81PleXW0GQErnb5SSoGF17AiYCUxgyzr2aEQ4pneDbFUz51EwW+xez2sPlUP7AzfWMS
	Q7XYcx3o3tLl8asRO29KGuiYv0m+G8yyeohpN63hvgmWUb2EuiT2btx3aLhsMn7MnJqH/x+ut91
	mFRH9naAOKQG8+ttBCjpVuSMiER8tQioTZrSsnj9kh6bbZElk+FhXxbmxD0wOgq5JT8z95Cfo4B
	wAxSBLMhkWijCEH7LuIHuI7gNS04hpYE3aiMKp5xswGnb8U8u+qu9xOrda4hpLYSpD/hzSTYmPX
	egj6ravBh89d0Yp6yuvIBTbo35/4sODAA7A5FiK4h/wUnA2NInllCqcXp096QjC85tQ8DFd0KUy
	k/oWCz/eOhn20XsO1lYfmRQY/oU=
X-Received: by 2002:a05:693c:8806:20b0:369:5583:bf4c with SMTP id 5a478bee46e88-38a7263a526mr1208914eec.28.1797503765371;
        Thu, 17 Dec 2026 02:36:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 19/21] udisks2: Upgrade 2.12.0 -> 2.12.1
Date: Thu, 17 Dec 2026 02:35:37 -0800
Message-ID: <20261217103539.603366-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134562
Content-Type: text/plain; charset="utf-8"

Fixes a TOCTOU race in loop device operations and compares the backing
file too when looking up loop devices.

2.12.1 is tagged on 2.12.x-branch, not master: follow that branch, fetch
by tag and add UPSTREAM_CHECK_GITTAGREGEX for the udisks-X.Y.Z tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../udisks/{udisks2_2.12.0.bb => udisks2_2.12.1.bb}          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-support/udisks/{udisks2_2.12.0.bb => udisks2_2.12.1.bb} (88%)

diff --git a/meta-oe/recipes-support/udisks/udisks2_2.12.0.bb b/meta-oe/recipes-support/udisks/udisks2_2.12.1.bb
similarity index 88%
rename from meta-oe/recipes-support/udisks/udisks2_2.12.0.bb
rename to meta-oe/recipes-support/udisks/udisks2_2.12.1.bb
index ddeff141c1..2eb0f2a4ca 100644
--- a/meta-oe/recipes-support/udisks/udisks2_2.12.0.bb
+++ b/meta-oe/recipes-support/udisks/udisks2_2.12.1.bb
@@ -18,10 +18,11 @@ DEPENDS += "${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)}"
 RDEPENDS:${PN} = "acl"
 
 SRC_URI = " \
-    git://github.com/storaged-project/udisks.git;branch=master;protocol=https \
+    git://github.com/storaged-project/udisks.git;branch=2.12.x-branch;protocol=https;tag=udisks-${PV} \
     file://0001-Makefile.am-Dont-include-buildpath.patch \
 "
-SRCREV = "a0c93953d483f259164fb284d03691f11fe28009"
+SRCREV = "e6a8f1a91c13e08b9bc7584ded04e3f6a83a425f"
+UPSTREAM_CHECK_GITTAGREGEX = "^udisks-(?P<pver>\d+(\.\d+)+)$"
 
 CVE_PRODUCT = "udisks"
 
