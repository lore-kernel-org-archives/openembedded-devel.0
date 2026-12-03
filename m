Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11617.1796296550770457583
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FIDUu1nU;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cddc597d062so8418363a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296550; x=1796901350; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnAc0FTxwZBvzSWL48k6CkZwugzqs18NNjtfI9xZDPI=;
        b=FIDUu1nUBYFdvhWMZWIW0qAokITqDpVaJJD0Z3RvI1YXJ6DvPytm4txY41Ciygk89s
         l77ulvHAM3wSC8RbccJJQicMyJgw2IdnKiExY7MO2hdKX6VrJtaBVB00gkYC1Jae/K3B
         /dBYJyYbLRLSPr3WfBgYspf8cSwYYQrS3hvYouRTso4DkGFcKemb3DIrmOjAfJ0JmDwR
         dL+67/N4JgzWG32MnoZe7NQJiRxbLMnhai/fQOnxapV7ATOqIwYBZams1ONX2ffFVB5+
         yy7ISwh7beUgMzSAUJmGBdniJcGOEGYyyUbFr2CXuP5duzuaZvsmMaP13HQK8e9oJETw
         ak6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296550; x=1796901350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QnAc0FTxwZBvzSWL48k6CkZwugzqs18NNjtfI9xZDPI=;
        b=jG9v8KVACn8wuZMuDnttAFA0PRzS6atJJxaU1lEBrPabYpZosgVcdE7/6ziwIGFG0E
         MKDJGdA5uezd51dQM37hkwTIiKzLI4IWk68ILCnliktnI90WHWM6YrHMsaA3jvoX5zpn
         ohWFrOTzxL8+HQCx7EBD0sIKIdmhb4I6KaF9BiKWe0uaCwHAKvwlzaMrTVwolX7O9NGy
         kLQFaHzr8TZCt4n9Ktcj6TCpppeBAN6i0t/g637ae9uno4uvply15TaeJCr73GhzSfhA
         B/Ax5GWSUZciICg4au64033xRos/BMelxOFeOD6DJElxE9gm7tpy6sAmNrPSh6VxR8X8
         STGA==
X-Gm-Message-State: APuU4Z+ObauIPVP9S3mJcaTQcBFGSd987oLc2U7ovmGnsH54mQkAZGJz
	huoHTE7weoUZXxKJ+0xteLKEl2rUtEK1KxSISND6gKekeAe9UufVeggTVJ3D1syo
X-Gm-Gg: AZFdTZdYfqDp4+XWM8V8ptXw4G9DyZOaVU3xPgzlUsh7dpgj0phhUK240cZhxXfL9mQ
	/PmkhoxpOR8351fI+BovrSfa+Akd/040RgOoXSK2Nqo40knsfj6nKcndDWgm3gmxQMdv+FckyeD
	ZhnncMe5tO+GIY0iOCVjLs4XKyoxGCDNrd2B1w+GQI4Fku4KY8qjA/V/0vaWrbygXAq8UmMWsFr
	pUcu7LkTaLr/jFm4TqndWBJIERikJgQDYzYtbOg1AOExayov0s3RITF2fpmA29Af78LY2XSgolS
	MZLpkvLA08JvwGsELlB1sxIzqBaHu3JIvBu1+UDr8y97OtK85Z82LdBIB98BQ2pDJCa5vwVu8d5
	rY+shcX1e8XRFQi7pwfZbgkpmtJKJAyyHYeHjMdKDfpI1PdezKSSPFIXowHYbxK3xzeEXZ9IXl+
	Mu2tBBsKDm9+7i7yVzSAtwJdbH92gxGzs31hcdqKATcF0WPByjWn6zYVh7C598ui8GjLm9zPIYq
	mj1BmaZv5jC98/Fol3uwuRsTK5tdPgc5DeAOTyDl2trArUARQylBWbFNXhws4ewko1pNIqv0UYu
	lz/g5x+lO3ygY8p3NrD+cQEnGsbNCSlRIu9FbNcq4XdeZeHIreyrUCiejymvInc9ftTOPIEgxAM
	w+MzPYh5X/OFZpl4KsnKYww==
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b41c8fe3d1mr46584330a91.19.1796296550136;
        Thu, 03 Dec 2026 03:15:50 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:49 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 30/95] libgpiod: Drop FILES for nonexistent gpiosim-dev package
Date: Fri,  4 Dec 2026 00:13:01 +1300
Message-ID: <20261203111406.4182597-30-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133920
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

${PN}-gpiosim-dev is not in PACKAGES, gpiosim.h is packaged in
${PN}-dev by the default FILES.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6100c146ff0da405dcda4b1357ae888bbcb8ca6f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
index 524a40c822..eb1c454f8c 100644
--- a/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
+++ b/meta-oe/recipes-support/libgpiod/libgpiod_2.3.2.bb
@@ -59,7 +59,6 @@ PACKAGES =+ " \
 "
 FILES:${PN}-tools += "${bindir}/gpionotify"
 FILES:${PN}-gpiosim += "${libdir}/libgpiosim.so.*"
-FILES:${PN}-gpiosim-dev += "${includedir}/gpiosim.h"
 FILES:${PN}-glib += " \
     ${libdir}/libgpiod-glib.so.* \
     ${libdir}/girepository-1.0/* \
