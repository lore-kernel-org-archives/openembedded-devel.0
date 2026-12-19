Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10279.1797657089887843742
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rSpFvi1J;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3981648c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657089; x=1798261889; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWf8pFE/k4iii/SHM8IoC4UDm75s3R+VsWVjJBbb3+A=;
        b=rSpFvi1Jv3qUwUMtORwHIib72VLAkBaNzJtHzjZH6OORaTfpSfpnqArFi0F2AjawSN
         fbdz34gB4aLzq7q1933iASvJ5Qa+vbPIJKzv78HWnql0ZP9WOrguJTJk1leCVUt5Qoqp
         +zvAX5bbH/qWqCpEALkWqhRdCHY6UQJDN9ntM1yaaG3GuB/bKgk2Mbgcb39S2dNzXhxU
         u0hNy/EWmz9E8jsUcYGhVOBHhBErRmkWy4iiAq4CxBNZMX6FKsEPf553sry3p7XdmG+l
         DhmylUCk+/lKFbIMDs5PgyGYVT+JGqtvnM5tCfFOIWdHEXMWhynse2HwM/rqKM6QazS2
         RnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657089; x=1798261889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWf8pFE/k4iii/SHM8IoC4UDm75s3R+VsWVjJBbb3+A=;
        b=kHpQsH6RTUvhMUxDeArpVDlXE5DhuEeB2zU+LEdNT6Jk4GlIP82SsVBPFPKCBnLRFj
         qyseXYSulHpYzUmAZK/kBvP4cLqEWyHl2NoJYCkS44qY03OtTLXrxjgDM0vUzUXLGqAN
         MV3FJjw6jlEhv8W4c+f0K3MTL7dIWan1Z1RRPpmRbqbyDtuKJ/G602raKagTvTudEJbt
         AygTAGJyEzqEsmxzZSqG4z2pgLx2F/cMmM08LKbs++EYyDFwpuDcL/HVmdOqdIVbsRhc
         qq1/GNLzOOiv5R+W4D9AP/g+Mhaq87PSg4vxdMfU4Bej4Gkd5ecs7QYVkqWSn+Mscf+r
         rEWg==
X-Gm-Message-State: AB4q+uEEytDJRB6kTMoLWwAwQtm0M/i8tMrEP9GYrF91PTL7mR6t62Bk
	iN9jV2mC8+DyH1NAKKoBKPu4jdU2MDSUcdyzSyKJC3+0W5NqLGNGBVx+rR9QYYAUL2g=
X-Gm-Gg: AZFdTZdnn6oWwSI77gy/MlMIoF6IpeTtU/tLdid/yql/eZyyaahu9yBqhL04jUEsRXQ
	sgYWjPh7sI8VMCJDYROaKTXHhu2CZwOqInxrUFSXkgseW02GOULcXHiIWGOAuij+dJ7rlhVPLNO
	1t6y7Z+gXZQ+yGuTPpugUXrGKI54HnvUZ8qIAyVS0Jpk6FdvVuW8o6ug/96RaeGEzPVKkVVAQ2X
	RQk+tIVhsGiZQURP8aAzwzvDa97dADn/JnwC/0ZLGv5deXwG5QRCUTUP+TglPcoRGACk1ODsjXa
	XqYhQC6+6AgzWmKLLL3bGml7trDBVYT/lqwn43kIM+PU5lWr3wYHZselA2o4RgZXLNKR1U5U0Pc
	8wdj6Iug5IM7Y4dh2Wu4PHVqrqATPfP7qC/oWmsD5IEB86/2hAymnrHeK5N/TiQjt3cZIgKDhXh
	7pz2US0Bb+m+DNf6q7RT77zrDbXjLtTrBIYeGem99v0wcFieNc/XDBiCJ/qULOa3Qgh84XU2kTr
	AR0Q65L7Id1eSTbUkkTVPHBHJ6GT1pCuV7DEewGMSpcQzBZaPq8yzDOLJkyo/pSx6W6bJGS5ttm
	S0oE5ogGBy33uSPlbSAwPYBlwTFbujz/GH9f5UiULauYxnsGiu+LOJsJtHLxisLzqvV+N/FTnHG
	AZQ5WHzBr7zSMd5rHPLvy4XBESZpD6Gatpe3ew36oaPzzSpKJaotki4wNKNZfXqH4gDNYB2VZeR
	wQ5/wfc9mNVDr9Q5fsPi0HtpbAGDBKTB6dMl5t/R7kNVIkAi6C7c0iu2B9ywVBc8zcQVJ6dCP09
	DuRcDZLzOOSGBJD0cCII7X7JMsD01Y7thrS9dQMJxvjwFtRQJUyJPuJcFHobBkKw2IbAXrcDa8x
	9OqUQQK01JLRbk/7nTfuL6Rvjg==
X-Received: by 2002:a05:7022:61a6:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1c14fd14a9fmr1641252c88.31.1797657089274;
        Fri, 18 Dec 2026 21:11:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 9/9] cloudflared: Upgrade 2026.12.1 -> 2026.12.2
Date: Fri, 18 Dec 2026 21:11:18 -0800
Message-ID: <20261219051118.75060-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134653
Content-Type: text/plain; charset="utf-8"

- Enforce TLS 1.3 as the minimum for edge connections and drop
  P256Kyber768Draft00 from the edge curve preferences.
- Enable tunnel bootstrap by default with --post-quantum; new CLI flags
  for the tunnel bootstrap API URLs.
- Requires Go 1.27.5 (oe-core has it). Upstream's own binaries also
  patch Go's crypto/tls to stop sending signature_algorithms_cert
  (golang/go#82536, ML-DSA-only origins); that toolchain patch is not
  applied here.

go.mod/go.sum are unchanged apart from the go directive, so the go-mods
and licenses includes stay as they are.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{cloudflared_2026.12.1.bb => cloudflared_2026.12.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/cloudflared/{cloudflared_2026.12.1.bb => cloudflared_2026.12.2.bb} (96%)

diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.2.bb
similarity index 96%
rename from meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb
rename to meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.2.bb
index b911365168..cb78c7779b 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.2.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/cloudflare/cloudflared.git;protocol=https;branch=mas
            file://cloudflared.service \
            file://default \
            "
-SRCREV = "95a2e917c062e198555acd6c3f541636cbf0010a"
+SRCREV = "73fc76dfd2d2af8e9714d0b31fbb81b95e4f40df"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d{4}\.\d+\.\d+)$"
 
