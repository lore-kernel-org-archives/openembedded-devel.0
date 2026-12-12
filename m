Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34463.1797079359696574219
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:42:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Fv4U5mKn;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso890526a91.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079359; x=1797684159; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GSdn7WR6IPo6XPq8kQeNx07p37LCPuN4XGcbxaQrRZI=;
        b=Fv4U5mKnvo4dY5QuTgOtOoS013GZdKW/MwKiBXKjFKtQ8iguesBwYhTVDpcmPalS+C
         UtXvv5cYM49dArByikOrBJohgav22djDUP5iEP5NqO0vqdle2EMRSJKWUehn8+AeR0U8
         p96s3BAWe1SjSQmt1iXgfncxijqN+eq3S/qUF4Z39V6dSHHjEWrQ4u4l+WHH9XLAn4J5
         +aSmebUlf6VT7ICOHlD8I9lgcbztHxVedR6zFlwf+YstzLwwkeyGuATuXqoOU72jy4BN
         zk7SQ4gqZDJXbhXYNTPp11N9t2fLk84TTmVWY4V9PS+6OhXjRlqD8LR/dwO1Vjo/IPAo
         1aSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079359; x=1797684159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GSdn7WR6IPo6XPq8kQeNx07p37LCPuN4XGcbxaQrRZI=;
        b=EtcpnrN8wPncYYOJ6KjH2xUI95zjiiBOoUupn+Hig84ySJLLrPDus0hu5PuDFekGWF
         +M54y2W5iP/kJ673+KoWg0Ms1Udw9ZEfaGNmJDqsu/psFMortA9EIbWLk/TBsxNwy4T7
         A9M1Vezv35BwLpV7OqYmXnT9lOcY7emOCUpa0CXc2jv91Mlz7Y9H5Wb/VkZavv7oDLk3
         mI2e2yJwnEUAvxB/T3tcRkck9b0zHC2n/K8U29cL2RjWiAMZoCFdJu/8HlbSZwsb5/nW
         u04kGEQntGlCX+RUYn9D+aABXJCFyRrQtSOyKWODGS+mg2eN/H32yXYmopok/YE15SsJ
         rCBA==
X-Gm-Message-State: AB4q+uGGtHL1OP+8R3skT+ywDc+ouO6fK7yZZSUbOPa/n2ChppOuEbQ7
	8cJmDQTkyzA4qCvvXrh1P3ZtRrOZSbjOsPHvYWXkmTPM6K1rWuRd+ZywCiQV0Q==
X-Gm-Gg: AZFdTZd0YZxgRJpsyF/Lx3CdkC6owXPTODv695fUJac7uePMwM1yrTLaJiYokfmXWz3
	zZE5x+fMpYkOzQfXL445A6sPi6kYLq3EDKamDN4DXL8gG68+lMvONjGPAnRMBsw2pVYpWOxUzIP
	XGsCc0JQG5YFQtIUEpgjok8blktAZUPHqlrwXFF/fpVZEOKXZQ0HQ6imQGShX9hKZiEji8EP4c0
	7nPrqVbxpMWsn8Nzr1krGMDsVw4aBBesWQPWR331H8bLzXDFRD5H7flPT4IRylBDC9LoPmeXAMw
	r3jLKGX4kHmUmoAgW2jmGdHQy6PeCyNNiyfLErnZ9rthjIt5ssxLBnJUw10IWIlttYzNyHK0ewT
	cvP0Yi7w0WV1odFVNx8s/Ged/Sx5aw8je8IqPs3KczC0N8PoNkcFLj0H2aggq9aQKadr9+a4cj6
	5xZH1ENU7vK+ck5/j1ijWlHTETtylFd3uq9Aez6hLEtq1Td/EeEnBuQe2oI/bOtdD/b7G4ue3Mq
	rXUxy6xgLoSN0c9u/+tPxtpp62sr7Bn5CP5q7tmqveamFm1iD1dBQKumsWE5jSkzcQDpnYDd7mb
	ic7r11EIhvv/KWJy7GZ3w6k9W1RVAKxxOxHB+xMx9p+XLPiLYO94LH+PWz3f82p62e5upuZJIiC
	N08ZX6SaCkKVbAgZYUjbMmOO9
X-Received: by 2002:a17:90b:17d2:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b8ea034b3emr518750a91.51.1797079359169;
        Sat, 12 Dec 2026 04:42:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm173051b3a.57.2026.12.12.04.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:42:38 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 3/3] syslog-ng: upgrade 4.13.0 -> 4.13.1
Date: Sun, 13 Dec 2026 01:42:26 +1300
Message-ID: <20261212124226.542234-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212124226.542234-1-ankur.tyagi85@gmail.com>
References: <20261212124226.542234-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:42:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134388
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.1

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../syslog-ng/{syslog-ng_4.13.0.bb => syslog-ng_4.13.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/syslog-ng/{syslog-ng_4.13.0.bb => syslog-ng_4.13.1.bb} (98%)

diff --git a/meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.0.bb b/meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.1.bb
similarity index 98%
rename from meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.0.bb
rename to meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.1.bb
index 73ce344ca9..4ffad05541 100644
--- a/meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.0.bb
+++ b/meta-oe/recipes-support/syslog-ng/syslog-ng_4.13.1.bb
@@ -27,7 +27,7 @@ SRC_URI = "https://github.com/balabit/syslog-ng/releases/download/${BP}/${BP}.ta
            "
 SRC_URI:append:powerpc64le = " file://0001-plugin.c-workaround-powerpc64le-segfaults-error.patch"
 
-SRC_URI[sha256sum] = "e82daa3139d1cd790f2d8f2699c70b56a521d8e5218f7e52633dfad1b1f63297"
+SRC_URI[sha256sum] = "aba5e2d59185974c6fcfa3ea0b9841d51e11d5ed5563809aa2049cb3993db13b"
 
 UPSTREAM_CHECK_URI = "https://github.com/balabit/syslog-ng/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/syslog-ng-(?P<pver>\d+(\.\d+)+)"
