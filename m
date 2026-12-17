Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17979.1797503816829840024
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ElQg0sFT;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so1579433eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503816; x=1798108616; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2JptQtAz9PdntU4FwmfAZJkkQG4kM7xcFXNmS8iEkQ=;
        b=ElQg0sFT2pTsvd1NgZ65qQoczIHKD2LV9IpxzDlo7RTZ3dqPd1uXTXlDEfkmyFhJms
         lsfzp+wpz/ziB4kYrDfb6MtGj14y5dmSH4vXsqaUksiJY6KFbllXgDXDlx0ZTOqrxOD4
         fXbRS7CMQ6bBgXasIFJAPoUyJvngPvQobLFy1TIKcjew+v9EJ7ZQ57EWyRtw7Wghze0x
         /Nh048f5AcIcz3pJwJ2uwYCQc+WCWMecejvba6Wi1HwYiG9KZDYFZ7Y7TiYt+HQAhWnl
         z4w3XIiCLvuMDIZj5KfJLVo0Srqw7pNA1//KKd5U7dUOr0/Alh8ADvhM5cnPCRi1r422
         8YmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503816; x=1798108616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2JptQtAz9PdntU4FwmfAZJkkQG4kM7xcFXNmS8iEkQ=;
        b=qjZQwbQJa4erZy91Tmo/24ks4S81IzQUl6iWfpV/5g5sLVr0RVnDN+BMDbxraegcig
         puY0LM7lQIjg4paRuND3zMSztK6WrwHzd0UsE1yfa7kmNMUViMMJZF0m0bXzgNUundeh
         KGQ3NYtY0NmIXYqL7c6cDFUP0MNsYy15kIq05VZxnkB5hq/yCGHbrcycSSeZMQJQd2cT
         y4C2Ank12fkXy8uZkjkOMrn0G0BAZB/z7heTxA5O+/0NUTq57FyKoADR/jQszzwNQVFp
         Vx2M+Rv/hE/26KQ43Q8iPQa/mHTcMiDczLiKYwuN1PgARFDUn+H2dkBK9Rm/aRbT6Io0
         xrJw==
X-Gm-Message-State: AB4q+uFXHHDptpc4pzq98u0tpaGokt1ZDfMHctttuu3d9eL3MXtpsZRG
	Ls9nszakhbrnQq20peYU1kRpj/EiqnMJzjfR/kscGC3nnEiNrpqwh3dKHlSyvm85RPo=
X-Gm-Gg: AZFdTZd320E9yTuz50+SPADaDk0MAMWapyLmG4ERC0s1RUSLCGhX9rhubZe8scUy88e
	qIDObP3DBRCLJcKcOkKTILEsDqrAtTDN+/erm4X3l1W7mYhnKrdi1LjrV9wutorxTf1jClorHY/
	uJ/ajdGyRGPpLF8EGtgN4zy99dEhSGCDomFkxXYMscKQN25kaFbg2CO1zCjuPUFa8u/WeX/B4Gm
	OJlmLd35ja87kQ+d429vCgRf7S0CQT95hrZZK0VmgsO9vnSaGtzhj0/NPotTfyrl3Fr1hoI9IYQ
	pntLrMgvsTaorHwBwS6yTRpB5PnRPslax37XOWJkUf5kX4vc4mx6Ljr4OuHCM4NoEZTx2nq6bm0
	ureujSOqftJ0HsbZaeHEfK3PD9ND8oc8iZvX/gqNtyJRZwGBrDSM7l+JYCgKIpFoDlszLwWDfP9
	X/3ZR7TErb68EdywG07L4obgdqp19ZDCi/Acka70cBWbzyCFGwjUlc4TnT+e6WhhdiUb9GQ4hEF
	+2y0edSuq46qGuFU9JPz1BBFpL+2b4UJKHLVvPa4C9u16kKLju3OG+m/PlfdxerGOInlmziQFzl
	ImCPttZBoKPD7isadAtBZJTKKV+DiHwVpzdxzdqo4K7PGdGirGu2xrmfETGYEBK5XLx0YxQIie9
	aupTXXqCiyOa+gPF+UOx1hpa4oahoQZ5p+PoEUl7n2Zps9rhLXR8szHJMxbI1Z0q4qexaGTfh8v
	gcFXDq35Rc+T1qCH+0IpSEIGZQlqCfSG5BxIiPTECWq09aeyibvXxk92IjIUB6eJudOskfi719T
	cBY5/LNqKaYeJ8jBRW08xX9tWz4cyLHh4b6FXVl4wwv8BhL6a2V9Bv/7cZqB99TFa44LW1VfGoW
	5ug+BYP7pbkvq2TM3VL/E7xzAw==
X-Received: by 2002:a05:7300:50a:b0:389:f2a8:c1c7 with SMTP id 5a478bee46e88-38a726129d2mr1745337eec.22.1797503816142;
        Thu, 17 Dec 2026 02:36:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 4/8] libxfce4ui: Upgrade 4.21.10 -> 4.21.11
Date: Thu, 17 Dec 2026 02:36:44 -0800
Message-ID: <20261217103648.603687-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134602
Content-Type: text/plain; charset="utf-8"

Adds a helper for global keyboard shortcuts on Wayland (shortcuts
portal) and one to save images dropped from browsers; the shortcuts
grabber requests XInput 2.4 and no longer blocks other shortcuts with a
single modifier. Leftover libstartup-notification code is removed.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libxfce4ui/{libxfce4ui_4.21.10.bb => libxfce4ui_4.21.11.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/libxfce4ui/{libxfce4ui_4.21.10.bb => libxfce4ui_4.21.11.bb} (93%)

diff --git a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb
similarity index 93%
rename from meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb
rename to meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb
index e047435f8a..cbe6b325b7 100644
--- a/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.10.bb
+++ b/meta-xfce/recipes-xfce/libxfce4ui/libxfce4ui_4.21.11.bb
@@ -20,7 +20,7 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11','openg
 
 # TODO: Check if 0001-... can go
 SRC_URI += " file://0001-libxfce4kbd-private-xfce4-keyboard-shortcuts.xml-fix.patch"
-SRC_URI[sha256sum] = "335b962a53058e2f560fc84f1bf1e4c4f2f5f88eeccb98900f329c48c469af39"
+SRC_URI[sha256sum] = "5840905d6d6ac08ea0b9f9150278ac909cef9491893636e4c3add4f16f83af7b"
 
 EXTRA_OEMESON = "-Dvala=disabled -Dvendor-info=${DISTRO}"
 
