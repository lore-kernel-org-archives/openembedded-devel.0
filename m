Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11874.1796296702706712762
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=N6seUx4t;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so626743a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296702; x=1796901502; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02gcJ+qua3XGn7X/Uq3QjzE5Vkm8hj06hvWEmjoKrRo=;
        b=N6seUx4tW+n97joupN7paUy3RC3ZPi5o731MNxGFD6voftg3Zfl0ccfufQG9t5tpnn
         uSZeY20DsbJuofv7GvquZZQm5GdyOUny8+YySTmhHU+dLeAN7EQOogKrAnEBbEYkCbhi
         scn4Ql7r8TP2D8a67XWWTs5BI39On1mg+JhYSWdUk5Mkg3DoLXbR0EXKCsbTaa4yYncz
         e8pHT5HhFhRztl1vdqBCiqYmW8822TchpHxW/gX5zoveuK/vDpD9YDryGBVIDluNpJp2
         uZhJT4r7LI2yBGomnjVi2Wsxuham4/hEacEm18OHTW6vIBvCdstVYfO8sxl4ccM0d5jS
         Q4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296702; x=1796901502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=02gcJ+qua3XGn7X/Uq3QjzE5Vkm8hj06hvWEmjoKrRo=;
        b=02olbtkhZ3zETFRYmGZf8QEm7E71BmDeyDgoYC+62CgCgSR/K0S6mw2jrlbek1AhT6
         P/OmNUsNND2QdPOSXfi0pgIoA2IFW4RXjz7mNmKptjMz19Qs/Jt6SdTOCTuJSk33krUp
         A2qrSGjOfltxjB/18wDwfJYeulEvXur2ub9g4+c61WDV5HAClJ5D2U3flLfO7bjDdQJ4
         bJhbDqNgCRKJhFva4VBC+xMXEB9L+noV2P4atLsMounrF3dUjH7WNEz9pUEVTxgDuI+j
         OSsjkXc6cUGMUnlPBhVV+XFAmjP1nDJ9NQ0EBMyA66V3B/yiYrHSE4+rw131/SSnfrac
         Kc8Q==
X-Gm-Message-State: APuU4Z8fZGQqmC3da0/TibtNB0K1KfDtQHlIbxpFs1PnE7rWLsrZe8Nu
	Q+gyvfzj2+Bw+iswjdCu+6FX9D7iLblq42SjZhtRSRVzA1IZ+mNHu+HDNoaP3uas
X-Gm-Gg: AZFdTZfLJC5WSlyjUfpY0OrK11VjSBoVuWmuZJKJVADNimyehKzI7/zxDQwviDNenHj
	PzdCktlwq4Zztky+VX6a8klX+dwNk/bipiN21a9z+C13oek1vwAD5nPTHqiiNfDIxDFssf3u+hk
	U/QyGX8Eh/HK3wnhXTvDE3YPSnF8l8tZ9WNJ7ZtBy0TEYluTckKyrUD9sAQ8PBmceMwlmcC7l6Z
	+WrldT2ylYiF3S+Y98pUZH5T0QBUS6IHLBdng7BKg6GL1S3BkO2kDRVEZk9KvIaXV4sA88kdJmG
	LwqA8rkIufrsyPpGWSaXuuCtOayVyVl7BUKvhNxJIr+jwWVyo+eZ/zpYDEigXahr7JkImYhnOEQ
	AqXqus0WUxybgWJfs/dS1Eqw/F6FBvMzZ0XV/6QBpfoYkcWlbdeNskO1oOpjGcO7NjSBuMVxnhf
	cptt+SJmwVZ2MKfgSL0ZG/0MWW556RKvdAGYr7FV1uSdiEJmHgFm1IfgBC3XIhBSmHWkEmwT3fl
	q4o0hlkP1vARWeaFz8mXZL+qd7VWyjVIOaPDgDthZvsLJMqGOZ1a2LQQtwBB3FZZX/63xs4MFCE
	gJAduDgM8+nZPRbdCVddW7IkkF6VAyo7LB/4GynGcUIbPShI7YuT4aAPiTb8TjM0Jn3cvQi8Ai/
	46d3r3PMncDbyJ0YwiOnrZj1ZZg8t0vshC/clPTCLZrY=
X-Received: by 2002:a17:90b:39ad:b0:3ae:3b3d:c617 with SMTP id 98e67ed59e1d1-3b5cb71c182mr1174702a91.29.1796296702068;
        Thu, 03 Dec 2026 03:18:22 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:21 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 76/95] psqlodbc: upgrade 18.00.0005 -> 18.00.0006
Date: Fri,  4 Dec 2026 00:13:47 +1300
Message-ID: <20261203111406.4182597-76-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133966
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/postgresql-interfaces/psqlodbc/blob/main/Changelog.md#18000006

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d2770fcb0b6f6373b984bc0a57156915b8738c64)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../psqlodbc/{psqlodbc_18.00.0005.bb => psqlodbc_18.00.0006.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0005.bb => psqlodbc_18.00.0006.bb} (97%)

diff --git a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0005.bb b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0006.bb
similarity index 97%
rename from meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0005.bb
rename to meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0006.bb
index a770b60db1..086d2bd829 100644
--- a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0005.bb
+++ b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0006.bb
@@ -26,7 +26,7 @@ SRC_URI = "git://github.com/postgresql-interfaces/psqlodbc.git;protocol=https;br
            file://run-ptest \
            "
 
-SRCREV = "f6da5647355b110fc9cc005100e23ba980e20e33"
+SRCREV = "96fa03dbc968c40920c907bf18d3b4cbd8efeebc"
 PV_WITH_USCORE = "${@d.getVar('PV').replace('.', '_')}"
 
 DEPENDS += "postgresql unixodbc"
