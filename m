Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17165.1797695893865016545
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Og930JS+;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a43c0b706so4741280eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695893; x=1798300693; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P3ZyZxhaKqV+wQRgsvQ/2R5YHOEqBmk1b3lkz0VWZoM=;
        b=Og930JS+2xGAC2cpSm5lqko59ntBpV0P5n4/2SMSGCHFIMg7mKQz5hnBtkQzUw/vPM
         94VnM36ylCdhhsW7PEqQh/FaMc0oJQBLEeuhMn5ygykBf62hAQZmiTTtghouj5Ku0Nkp
         7PgrU4Q9FktG19N49qX4gZZObm86wJluz6aarvMHdcpQTsGBk3//HA/doQCSjlObVkfp
         1GcXj32SAFTgAFrt0gsHqXZ6H5ZuP9AGxtt2i02BGGwPJPWhJBYFM4e5adkMO8XcU9Nb
         CfH6ywmRMPSzwnp7z4EuxACFnalwZsmp+ntBuE12uaMS7+0yS0rihwd5Om5/0l2TiCJY
         qMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695893; x=1798300693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P3ZyZxhaKqV+wQRgsvQ/2R5YHOEqBmk1b3lkz0VWZoM=;
        b=ckeSDLC7AjbSAs7+QFxhtsuiYm/8j6xz/SygqDSYSINxdAzsfy5hxVLyFerPUCFl6N
         XUgWGR9kGg22Qu1orARiB4KppJBfsd2S4pjSUk/Hvl+MnYyy094V9iNzHQmWTThuCPy2
         Li9zgpwQEZRDIonaQrye++fwqrk1myUCMkrG2Z4cp5MovySPujTc2Og1g0BnjMZOEaFK
         kk3PA/kFtaP1qLDbOdmwoHTw+iHWO3XmTpDP0nd0K/Kl+PmdI5Aj0gMiCFA3hc2YHlPZ
         BDK6SDtAHbXKOq37xbb3b3ErkmeaLAdOZZ0qlvTcnYdyaH+GjOiIshtktpBsy+lSsswh
         JhwA==
X-Gm-Message-State: AB4q+uGo1dq1jMqcvR6Pq9d9lHwPF3N3dM5Zn00KMyrDZ8JBbPljbaJu
	vNmlMWUh3BDHJSvpOKRBhoc02AWCmsCUMEtnxr1uErd+nHWynPgMxZwqZfaRq+bWHCM=
X-Gm-Gg: AZFdTZfCPptNMAl/N8cs2E18n1ra8hWH/yJhNBxwtafflSZNmhnWoy4xSaXPKAbQ9wT
	2Yrw96Bu0cUJK2Z1VRQsDu6pmvrzGL2wWtf5oc3xCbL4F0zZYVnvnfy5S7nnxQ9yM33tjOads4L
	rChX2kUWtjDyrXstX2fxKUu+voK99HyaWLlYx20NT42OFsEHeeTsD2+9v3fZYmH33uiLTwOME0J
	sbBuq6QKXpRTr0shLl1pGppnwzMXZaOrI064njtEePe+vnLWlWZ5hC/0ht0nP+kIDCgpOVsvYqY
	3w5qXueJYc+9NVW2nOs7y9lp3cQvOth9ok7GE+HhJ6wHI/k744kVxKp5hOG9LY70etMK6rXeUIi
	mu8BwPophDmxjqdq3Tv/4htSLeBn4gr9TJqCght0PYT6Zd7T2ZloE29KhNDRvmxTi1WuovXJSPz
	RDLw9WYmOrpRDaSpf4QdxoE9eW5qBdzMmFm/sJ7hSg5OvEwULqS6l+CFOIx7Gg8VtBkKWEMqxtn
	08ePrW0mi46YaqfOPI4TjovMQ5brYudBj3zRgVa2f5CquX4BCrYB2yuDYK6uZxquInXMh+09yuJ
	IM+n+zt+xxaTWFcggC37eHYEemVvjN2ASOushK5wuyA75gBQbU/Pkh53+QLavWmFIO9exMjGMQP
	1IOVUYl3H/SjAO/4Mj3B0zykXOeA1H5AIlh3NdZm6+vcAb+4HAnp/pVkj2Ym4vTaSo3l0dlBvpc
	RxTyP/oarwzOMO1Q+QpW/rMU2odfXXJUpm9pp/vQMBaI02Vg61Mku+DO7fAlcQwsZUTjl8KspuJ
	2UzOCHDfVVB22mM8EhQdrCcFhzrQW4e952H83Ie25V3zhTJ0uS4ZL+de8SvXRbAVYMIWdK73+oj
	jk5756HEntFkcU1vKBrp/fcy9g==
X-Received: by 2002:a05:7300:546:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38a9a111bb2mr3009191eec.17.1797695893171;
        Sat, 19 Dec 2026 07:58:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/13] python3-xlsxwriter: Upgrade 3.3.6 -> 3.3.7
Date: Sat, 19 Dec 2026 07:57:57 -0800
Message-ID: <20261219155757.423015-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134726
Content-Type: text/plain; charset="utf-8"

Fix future-function name handling in formulas that reference quoted
sheet names.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-xlsxwriter_3.3.6.bb => python3-xlsxwriter_3.3.7.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.6.bb => python3-xlsxwriter_3.3.7.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb
rename to meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb
index f1b8d615f1..911a9ffc43 100644
--- a/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.6.bb
+++ b/meta-python/recipes-devtools/python/python3-xlsxwriter_3.3.7.bb
@@ -15,6 +15,6 @@ RDEPENDS:${PN} += " \
 	python3-io \
 "
 
-SRC_URI[sha256sum] = "eca2c42e07de1b00a7c32154661c7b52b198cb0efa37774e3d2c4b5d79125593"
+SRC_URI[sha256sum] = "2ccfa028fba09a864806f78894f3b225fe8691cf7cdad01c377fbefffafab97e"
 
 BBCLASSEXTEND = "native nativesdk"
