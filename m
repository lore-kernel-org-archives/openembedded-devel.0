Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47411.1797848313324342936
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WflsIrk4;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1538199a12.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848313; x=1798453113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BhUUq7sxHMdnXlSBY+6n6+7QxrWz7KBm0v2cSz/xag=;
        b=WflsIrk4skVGTLI7aOI7Jc/jF39/xr1RTYL8X2PgWQyq6W5/M1AvP/Clf7n7D1QyVl
         E6akoc9DMQjVnhmK69j6QlybSuMxmR6AwIZRNsShOVDA5MTZPKPIa7bNimQwoArXzJlr
         BtY+kfwfG1GZ5YbrGh5vAsePRflbuhrdSclf1LaImBuv98pjxiFKnAaA6In+sbL0soWN
         OqLWk0cbXCItB+qqc9jYgGD2tp0B41JlvqX1pIrimpY0EFhUG/wQk5bkLzQ5d0QE5dGV
         PUCFWGwWu9MSVTCd0H8BKcvkYDlCHBNN7EgjNb23pP9e24N8epwLZL4xCQ6ihI2JVY/V
         2HLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848313; x=1798453113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BhUUq7sxHMdnXlSBY+6n6+7QxrWz7KBm0v2cSz/xag=;
        b=S/dcgEpDlvHmrWtObXJ7/IgpvKCxEsROvTd5hr8WmNv+4N8NNOdkcbLB/TFyUJtcEA
         gHzDp23asgmCtOmwIU3k07YlWMgkWgQbHKH9C/S/6uKCRl43FFrpXGbqFO6gFvuKC8IB
         ayxGOYf1DJWfQAQso3tBR/DOuB1zkKE2REgjAEc+3izJWSK5az5tBowWmAekyNvvK/uX
         pSR+0YocWF8Tz6SZoFKOFSZXIWj07m5LWPLsI4NTTzbbgya93dmHKHh0PWgaIpBiFzjH
         FLWSxds2xfhCCZDxSYNa3pEH70BuNPKD7bmL+Lg2bMkAbXApaMGBOeIxUleFTAmLR3nw
         Ro8g==
X-Gm-Message-State: AB4q+uH95Ngqpr/AyOUTz6yGc996hPOyaQ+ljcarvzmeHXfmVHuKtOvZ
	9/0WthNn5bVM1RRM5VAaNTWi2BSHIBI+jGQQk6Yw1XEpSaWpmADNBdhEfzTrTw==
X-Gm-Gg: AZFdTZfEaPyOPMSI/2WC1SezZFRorJpgA3n5JuE7IVBlkZgXall4bRrDbCIpNyKLsgi
	M2u2ufd/kTr+R2aUJP4d1z6D2YfJWyqUp2BhqpF0PwfY7x3b9Tuh+QoymwzpLUgTdhTOSfuWPy3
	64I83J7vA15y4pUVJDvA7kbL2B/6pmpKQ/0RHeUdsdYQR8khrK8/0CRUB3hP662DDLYOEfgqkws
	Sf7Sd0yYohiIUzBmlMhsvXJoWmWbfHQtOc835/cXFJ6M70Haf2RdrHYIY6pGx+Er6XxfzQYtuLr
	hy7YV0GDWwEmC9YO3/fvaQcFt34M5bEk5q2qt0JWAW/O2C6nR00TqSw7WoK/ITXkvSrUael2Dor
	Fj4dkWcwJnCtz/ook7VJozSHcJ5juM1OFjrpzgOWVUN4EEGjYBHGQcC0oi7hVNt+4wv9NYs34Ki
	8iltg69DAC6L+tnNeiQgAbDJ3N+IdrdEW1bJDMJT3ZGTlHYmA9VWdFK7C41HEiIJ88Ov2Xs9uxL
	L5QS6HIyGGlwHeGV/h5opkw7WcuICt2oYSs5W4TBBkaifg5eKaSfuTTFU47aTYk0hQ3VvciBCV4
	BBqsBGh71iC1kSvKTJuaBwncAsPj+oLk2cUSZm1WxuGOPAP/XS4bgwvSdKmkqVeA+zHHxOQWJ7g
	cwhWG+QRaYUWaY/Sf8esleoICuYt6eRJ4vYBvKDmdkbwd
X-Received: by 2002:a05:6a20:a11f:b0:42e:b619:5518 with SMTP id adf61e73a8af0-42eb61958e5mr2672722637.4.1797848312685;
        Mon, 21 Dec 2026 02:18:32 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 18/25] php: upgrade 8.5.13 -> 8.5.14
Date: Mon, 21 Dec 2026 23:17:28 +1300
Message-ID: <20261221101736.2032361-18-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134749
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://www.php.net/ChangeLog-8.php#8.5.14

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-devtools/php/{php_8.5.13.bb => php_8.5.14.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/php/{php_8.5.13.bb => php_8.5.14.bb} (99%)

diff --git a/meta-oe/recipes-devtools/php/php_8.5.13.bb b/meta-oe/recipes-devtools/php/php_8.5.14.bb
similarity index 99%
rename from meta-oe/recipes-devtools/php/php_8.5.13.bb
rename to meta-oe/recipes-devtools/php/php_8.5.14.bb
index 55dcc07786..b548819fa9 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.13.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.14.bb
@@ -32,7 +32,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/php-(?P<pver>\d+(\.\d+)+)"
 
 S = "${UNPACKDIR}/php-${PV}"
 
-SRC_URI[sha256sum] = "47d50c36016784a4a71f019cd7bfa29c31e4be0de22d3fa06095b280a6299e2f"
+SRC_URI[sha256sum] = "594630390311b5a5414c10976290c1c7ccc89dfd6527ea8ca9287b6643093c55"
 
 CVE_PRODUCT = "php:php php_group:php"
 
