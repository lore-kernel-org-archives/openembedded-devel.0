Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10277.1797657087747334660
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EMo8Hz0Y;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2898809c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657087; x=1798261887; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lQx8TXpLshAE8N6qmC6riyc4B52SYHp28r/XIq/9SI=;
        b=EMo8Hz0Ya4GTBFV/1lXGfmJMXOGS6V5w+NumEr1hA72LpyxTBggydIXemGaWL5aLWX
         DgwfjU5tYjE1Wq9qdp/UWQDmc7BpYYeD4PPkmmwTijtMzbtIiWZSQyiDY9U8Rt4/vvXk
         stFbtiq6EGOYnYD1/ChLlA6CE21snB0aVY2Gy/Zu5KoQHXpHPe4OG8btZhk4FW2++/Yd
         cwFDzwlD6ubEmh0O6MKaQFEqIMbQH2HT88Vrz4O10yAc3LVkudwtjQAvZMqnCTYVXdsM
         gDHqlPQe63EFMUbQh+6MLsaXCow1vEDmDY9316zvRM2bu8y89dhrLRubukoMs+/WXIsR
         TClw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657087; x=1798261887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lQx8TXpLshAE8N6qmC6riyc4B52SYHp28r/XIq/9SI=;
        b=M6gCTr9QF93q2CZxI1z942+c/hBocqof5z7zD1NZ6gu4PCdr7F2udJHa4By9r9AUwn
         vbAzPrjgr/RtC1L5rF2FMXIdCumM9mGKC+uiXtp71XZIXsNNyWmTm1fSkMm9VzTD1+TW
         I8wICZK/Xiv8gQ74vIn21TCY8CFV8i9fx3/ULJLXh0ChWPFZf7uiNAJ59JF/hEaljbW5
         vf9y0UzdkPhquRXtYDiY7IaT/DcAT5GYZ77hhklFvSLBN/ahVJcq8IhTrvK+iRGZIsnl
         23xeiTQaWXr2/Cucg9DE4BVzL7tWAp16jH9YysaVpYMXuGkXwPRee1jsZA7KOwGe4psm
         qfeA==
X-Gm-Message-State: AB4q+uG5xsPqBmoTf8AS2giZAZpwwOUZg2ZAJmH1XmHtjuPbcEC7qX6h
	XLO1H7UAfHCAI3tA+jbhLnjFrRA3ZCgSjFbU7IN8aUALSFwLoaHUMg5MaMcZ/wCMg6Q=
X-Gm-Gg: AZFdTZezuPuhWGLEkZ9n5TR8LCsLmmhadIaQ81betChwuUeH1YXECWAaYgkClfN5FdM
	XYhGY42QY5lMpIViYJiWNEKvioXx11+Hv5aqrngou55gnomhlmB0ziEc+tzJcIPrY0ms+DrIoNO
	MpM7JjncLUTTFRC8ZIbR19T+VtRCn/6WpTrGYdSAmwX5eiu1MJPMUOhH+2el4PAz/JtcKhN+O09
	njgGlMZKmMRCha9C2Xz4OxSK6waI8KCLtmp6Z9WLp7ZARJb3n7Wb3yNvKZji3EZ/udPXtj8A2Ss
	ubCnCH2Ep7L/e5CldF4ycZoPQaK3gpNqXjwtJUoFElBvTBEARIgtfLbQdse5n8r1sT9JbEFX9uV
	zyyPdfly30M6hRuAGpexZXH/tIPjQcaCYcEeSKkwu6812J3XzDjUzEy0QlGv+CtRPXLjSyCckEF
	4Sp5gEeK4qDuqzEIwj+gZKtgk+xNcARJa/g/Z7kUb74eCEXzdGx/A7sWVmqa/Cv8+iqAha/x/3/
	xh+nOHvOFeTTJJMh/V/wXtS7niV1slTcZblomo2a9IGPzeCukO2d91ptpMTEpYYCh5UbixU/jFW
	21Ua6ZIVl92BToPHmBmuhlpYtJf1/De6MLtFYb6MRroHjqbVRNAKVYV6jToa8ssgRqe3JW5suRs
	Tev7UiCFiff4Kq0mJoJE0qLzpfYgOGGC5My2YpxDseSgshTGzLUvmR7PFWEjZRz+O9dUJWN/ybD
	q5zA5uCCZ33ymzERxssSNA3WoWlEEZ0tGUENXbulaIeqb9VPDQXlc8tL3sa0hlETxFxWAmloWaK
	kQW5dnttIQoCBvV7582GD5KBre1ya0RQdBhI9/UoEZpuqRquOU9fgfQv2fm7xcJyHWq2cJskrzQ
	5Uyh/9EFp/ssWQ2bqzlrZtMrCg==
X-Received: by 2002:a05:701a:cbd9:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c1c2a74b16mr483161c88.15.1797657087029;
        Fri, 18 Dec 2026 21:11:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 7/9] tailscale: Upgrade 1.106.6 -> 1.106.7
Date: Fri, 18 Dec 2026 21:11:16 -0800
Message-ID: <20261219051118.75060-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134651
Content-Type: text/plain; charset="utf-8"

Version bump only on the release-branch/1.106 branch (VERSION.txt);
go.mod is unchanged, so the go-mods and licenses includes stay as
they are.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tailscale/{tailscale_1.106.6.bb => tailscale_1.106.7.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.6.bb => tailscale_1.106.7.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb
index 2d4c0fc1fd..320edd3e30 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/tailscale/tailscale.git;protocol=https;branch=releas
            file://default \
            file://tailscaled.init \
            "
-SRCREV = "bd219a1824803eebe7d61aa7454d94c684f2d22d"
+SRCREV = "d2641f8fb86254fe12d145ff57e6846603ef0257"
 # Stable releases have an even minor version, odd minors are unstable (-pre)
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT = "${@d.getVar('SRCREV')[:8]}"
