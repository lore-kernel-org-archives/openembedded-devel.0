Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38697.1798270085055978991
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RrrvqpWX;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6615067eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270084; x=1798874884; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGfAKxTm8C8CNtWJwJDRbVHELu+Zglmr9N7jCjT71xw=;
        b=RrrvqpWXhP9TKjsQWOI7HlF0uCNKA1FiX7pmzT9L6ijp1wyLyrquo0QsAE0jds3xs9
         eLEAIuhUzeokBoPNgboqCMYDbwsV48xS+3lnia1CrKIR5jMyAEPVIXwJ68bLUSDOj/ws
         GOSpT0c/dOIZ54qBwz8xefNX5Qerb15yVsHHtU+1qwK7F9vAM+fy1UVRgMgy2k+b0tAn
         KuoqOxvUggEArJgDeDS6L8U8OzG8gL+kpA5sswCIwmueM4te0zBJ8uuXovvxaSxROC4k
         B8ikrGHjKFk/s2Q/csPw7mBazv6VTR07vomVHm/tiwkRHrxlEhfQbYma+ASS7ICVVW05
         /sJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270084; x=1798874884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KGfAKxTm8C8CNtWJwJDRbVHELu+Zglmr9N7jCjT71xw=;
        b=nMgyl6c3WuhHsSUAGSfr2lIbuxk+uHnYoyqsjiezuPTLIlUnGFQ7ymTdhy8Mfjd6gq
         B6L9ojGkVS+U13k/SNoiALD0Eu5mLJ36SGIxa4XAuX6HFVIYqlLAHJbI+RV23oPrpQse
         DPA4l/IlaguSXKJiv+NEoYQBiv80GE0+9EMhBneluEW8bYi3K1iIe9GJ/ty7H21fCLpA
         MrmXbcxMSdQtsiHOgo6dRfzAKOJ596zZE2QTqn+In3YFxfqjv1VcKX+pV8FZrz3a+okF
         xis5REuMPMf8LHS+Hn5hyJESQzjXqeZAGzgZmWoM6Mq/wvnfYnvTGvwAihtDO+NJM7D0
         qSRw==
X-Gm-Message-State: AB4q+uHtkOh4Jj0LrPAmUkW+bUwGX+3DI+cgoPXThF5w8SlS3jvs+GKr
	HBQB167OQ3fhC0gScye6YOZzsywEIfRLaO+eI5XRzf5l6eN7LBq+Ervf91HFSGF48MU=
X-Gm-Gg: AZFdTZeDUJaTEsnncbxtn6GpFDSyznmTH+GLYFEEcTgt7Qkg55kvLVCC9uUER7/euCN
	9+HrJr2JMZKhSYyECnVrEyHc2V5J3Pg/UapuNF3n8rk9t6OmURuXRJx8Ar/DRunZnXZbiQOL5mO
	xWqe4/GF9oeb20Or+CYK6zthiuNbT0YnNyoxIM7WB2jIl1oN4CySqWepd3wO2m/mnaRY8iJS2Yh
	x8igyrv0MFvdbZ1B7tRMEXomRZCXTOVOtcMgr+xmOC1QreBoMeJb03vdnJcODJ5DBbe0kXkczLx
	l2hHfj+TiP4pNafe7jvspIohlHHBJNCDR97sUIIEmTVtXj4iqE0YbxPsZCf98dF3ZzdL8ijpB3C
	WK9sJ5NoIJawd2awWshDYTsWI8yUu41jxvEnO8HenXxmlwCbmrrJvRjByUtOGvqxrxJ6lTvcsfC
	WQmLjw4lmuTCwWfOB4OLOZgtfw8GYK24rqOsOcqEcXyitIK4UuyDEtWpPxc13Cx7Mp6sfDppjaQ
	0uq11/Oj+k8Wy5VJESvsfuqY5dW76JFU3M35K3rL+54CPjD5foHzp6xJ9kWfLIbTz68tsSWDfMC
	tYfsuBshhWt6702B1xMG4JmzWQ/LXpIHRyJZPSnCx/ykX9UcxHMHKj5uucvJBYSCEkeRo/Lakeq
	1VteoiruXMhgCIjZmP5W4kHat7dM3zszBC1kCWB11/QjvIpGzMq9VS8K5N/9CIHIZrLOA2+7Pbv
	oheEqSRugOez8btmRhpBVwWFA7RcMAiF5lFNkeGFEDv8G/j/MG3Ka2T5KKLu7231BjR7MmeGv2i
	/uFB80xunY4KJBh21J6bNh2QMjsHvPje9lO+w7FKkqFerbehnFymDsHw/61MopN71GBi2/EyeNI
	dqf7wkJJ3unV0mVoovtLvW7VYUud4GLvU5+TTLIZQfu0Lbhk
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr24707006eec.8.1798270084429;
        Fri, 25 Dec 2026 23:28:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 03/22] python3-bumble: Add missing python3-statistics dependency
Date: Fri, 25 Dec 2026 23:27:40 -0800
Message-ID: <20261226072759.648047-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135060
Content-Type: text/plain; charset="utf-8"

bumble imports the statistics module at run time, which python3-core does
not provide. Found by running the ptests.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-bumble_0.0.236.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-bumble_0.0.236.bb b/meta-python/recipes-devtools/python/python3-bumble_0.0.236.bb
index fb3af67025..184d279dbf 100644
--- a/meta-python/recipes-devtools/python/python3-bumble_0.0.236.bb
+++ b/meta-python/recipes-devtools/python/python3-bumble_0.0.236.bb
@@ -28,6 +28,7 @@ RDEPENDS:${PN} += "\
 	python3-pyusb \
 	python3-websockets \
         python3-libusb1 \
+	python3-statistics \
 "
 RDEPENDS:${PN}-ptest += "\
 	python3-pytest-asyncio \
