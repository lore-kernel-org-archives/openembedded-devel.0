Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11888.1796296730851524801
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DxahSnPN;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so4267604a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296730; x=1796901530; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3joDC5wGxONiIXJmsVy1T1bM+zRNArvOTvUdznf784s=;
        b=DxahSnPNfm0y9i7xAHXJPPro1BfKSdpwJNX7qObUfulqRZ7hnZ0dmZpuVUFlI2ZrKh
         EZnknmeoqQ/u+kHSqx18wfT3USfvMCHSUhAyfT1okft23d8euEb3ybH0pm9mLtt4kwGn
         55ZlTpMatJyjc4W12g80h541LxfVWfF+8mBCnhfKdtFIk2fhfy+lZMpj7aszpZPWiI5H
         +e3yqDU7Rv3gejss+K7ZojyQ4nKpfhKkzi6wMoZ8QGcDa5u9fBeAZ/CTAz2nb0Gekr8N
         nknoeEPGxYqtNzksy7xzEZ8sdAdP+0dUnsYYiCfQ1ndJmc+jRQi7tB2LPsvRzGt7RQd4
         aHqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296730; x=1796901530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3joDC5wGxONiIXJmsVy1T1bM+zRNArvOTvUdznf784s=;
        b=C2CYNj94mXfLiHlpUWdOAZS0q6GzC1lpMyjEKTeBD4rQYbjzWLen12gA9QkK6BbQff
         MDuxfdH9wUcNEtpzTKPngM3BKLijyTQR+Z4MrHzMZ6p1V20UpI2pioNFUzAw8L9Q7Xgx
         pA4+gntN8tP4FWspSn4L1ffL9YT/jCDClB4J7niX2c9Xd2P49tJcJy/rQ7O7DGWTeAJo
         plD910aVqUkoZ7+k/YfcbLfVFSO39qsnUSpDni/+SaJ+WllCXlFqCuUrg2qgdfb88Q1j
         IS2BaNcNZK7tJZi+i8Vt+JblNRk9V+AJ6r1Xar+6xLsijNBtSJkjthZzziCPPBNYZRXv
         BkNQ==
X-Gm-Message-State: APuU4Z/cWkqmUXe/1ZjFGafwlj7CuCoHFBnQmrUSkGZvPilZGQ7CaEzm
	9qZAVo0qGznCKYjdU+L9N2CHpi/rOL/iv6RCJ8sWnFWbqwEYBh6v5Qfbz960xGL7
X-Gm-Gg: AZFdTZf6Yb5J2ZnUwvmD7jvPTqr0BNjTRp/i/R8u0CszYsfa8pxmBZFoLS2/EJnGiSU
	H9IJC4zosaunwSKZ7Vt7SNJ9YzNmCMVoM+PCQeuxk0oxCQGBxPlOmvKcDRqFtDnKXIrzblpp1dQ
	/GEHhg1BSh5MXIzbsJbwba3s4apiDUC8Xr+kHORYnu0SNO2usXiQFALdQ5XLsoSalN3wz1Jbnq3
	kp2KAZVKqBkzyKQVc5PEJk6arH01TrKvpj+2LSt3HFefsD/IsexPkjAG2Le07tegYSNAbwKJDbH
	nqbwXB3WWT2+D415JSqPDgln+6FLTW/QjzJjUmNejS0FeYWQDursCZLvspMzICReR15s+bN8kw3
	J6sQ9Hqh3wWMCe6QqzsSqALBr0ptOnCxsDQARavj0b4azmFzdThx79iOGB+/cX8M5U51CnYOOyE
	zsqi590PNmEClU/CdqgOkCnFbe5HDqlUG/vRQ2sZItcIc6oNvrSWh2a+FTeiFL+rC4rcW2vusaI
	QGDtJi9ahYdyr9op4DrmRP3g2VoC6kGzL/qfrQkoarnlpawm58m3tEypACb+68vpjnDOGGJiouX
	mY0Ag5de1dBjunNj5gcGdUaBQpzQ8bx+hceF6khJGrAmWNqfhwkMVecxVF8GAItiSpIf5inTsBG
	QX2p+SJkKo0Zo/f5hMi1t4Q==
X-Received: by 2002:a17:90b:278c:b0:3b3:b0e5:57ee with SMTP id 98e67ed59e1d1-3b41c97ac48mr47318091a91.54.1796296730225;
        Thu, 03 Dec 2026 03:18:50 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:49 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 85/95] neatvnc: drop hogweed from the nettle PACKAGECONFIG
Date: Fri,  4 Dec 2026 00:13:56 +1300
Message-ID: <20261203111406.4182597-85-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133975
Content-Type: text/plain; charset="utf-8"

From: Alex Kiernan <alex.kiernan@gmail.com>

hogweed is a library the nettle recipe builds (libhogweed), not a recipe
of its own, so enabling the nettle PACKAGECONFIG failed with "Nothing
PROVIDES 'hogweed'". nettle already provides it. With the nettle 4 port
backported, neatvnc's nettle backend now builds and links against
libnettle and libhogweed.

Fixes: cd6cafd1040d ("neatvnc: add nettle PACKAGECONFIG, disabled by default")
AI-Generated: Claude Opus 5.5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 233162d37238abf02e8c2e0680e070661c2b43ce)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
index c341b21a64..470a80f115 100644
--- a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
+++ b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
@@ -18,7 +18,7 @@ DEPENDS = "libdrm pixman aml zlib"
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[tls] = "-Dtls=enabled,-Dtls=disabled,gnutls"
-PACKAGECONFIG[nettle] = "-Dnettle=enabled,-Dnettle=disabled,nettle hogweed gmp"
+PACKAGECONFIG[nettle] = "-Dnettle=enabled,-Dnettle=disabled,nettle gmp"
 PACKAGECONFIG[jpeg] = "-Djpeg=enabled,-Djpeg=disabled,libjpeg-turbo"
 PACKAGECONFIG[examples] = "-Dexamples=true,-Dexamples=false,libpng"
 PACKAGECONFIG[benchmarks] = "-Dbenchmarks=true,-Dbenchmarks=false,libpng"
