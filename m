Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4811.1798097500002904359
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hOHgbRmC;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab327ff1bso1664670eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097499; x=1798702299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BXJN3nTEb8l0Tg3HpFky0WYgYf5S8M7DFfYY3hZgvGM=;
        b=hOHgbRmCylV9Wkh3VnBM4YYm9UL67DBxaMnHVS/pHPAYjhV/UTo5du25etR9zyvHWP
         LsLIkfMJj52wnjh0D3Ej0gWlWjhF6bsLQKixzxhronSYZnIHLdAzzz4RxM61oRxHIl4T
         8ZHsmv930bnkiiUW4/EW2aVXx73ZElfaLZuIMd2eH/2SZ7uoCkNFz7W/U6JjAACiR0b6
         13tR1TrtjYKxQ3b023czTsAtb8Vmgpi8nhKv0/PKUYKSHGfMxIA1BX0VNPYx9OT7mGFQ
         Oh505y236obOKAhK07JOku/KGE096gEez8WWniZhT/sUf2Ofng2LUSTRc/ZiIliYKqgH
         mB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097499; x=1798702299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BXJN3nTEb8l0Tg3HpFky0WYgYf5S8M7DFfYY3hZgvGM=;
        b=fbv0ZHo2WfhX0qPcAtZ9c2M3cuXPQHJj7Me6PuiYrtmDgj7TBHcvah6Ddot/ZfMxzp
         vN00n0cNG0yK4yN3kbGb870OnpLl9G1ZQRtV+gff3k6CXnyOttOxcnGNNsuwjV/om/ef
         4OGaRFSPQf+4IgaFbCZ3oAdYiFmmuldiML2UmmhOHlqp8UHBWV7GoQKht8UnsQ/i/W5V
         KbkTBgJAaR+R9oiK0wyQSNzaYTyXb6jTvrcOGPn4N0kBzuta8AvD8y2qOCk6CEhZQyq+
         28EqDY4UgxqjAbKe1o0pQp2Oq78e6afHHe2KSHmc4HoXcYYZTA1r4hjUPTROGVhYZb4q
         L5WA==
X-Gm-Message-State: AB4q+uGvwg7lw46e0MIMjkKclAuGGUKPvMnWmGFxwkLb8oOycSWrOQC6
	A2At/Uz5yBkHF/seREe6/RQjXLDsXJAJGJ6s6wgqkAzYKq+tNCRSBrLYBgPbZy5Eggg38XOi
X-Gm-Gg: AZFdTZd5fMNV9+UCRYYtOUb4Daco+RboFmF+HidNsdf9Ohl7UiPqI1ekpaXRoiBYZ4R
	Z7WIYh6TwJ7T7dsnzmj8XfmlV/OcvV/YTMn8S15PXWh73FthcrYbaCqfOUsmlsT2KiyJE2dSnlh
	Q/leSffMwasM3UjrxeDapqOuKDr4QORaMzAxaViIMvnEqEZEKswYgY+qbBXtgHT0dWT/GfLKqqi
	dlrcjIEHuw00r+Wll5iH9z1CNbrq0C1nwM0R0hEl+KXZ5WdTNDKPdqQzSvwdtpJLEs8ad43ewpM
	ilnRDAKRiWmKx1RoQRBV62ChRVy6dSLuY31XA223J9C+JakeaJfXcQzSx7kfGjV0VWto2+5YYX7
	elCDOd3UR4z4TckmrlVnSoOvGBFaX0XVzy0fZH+uKOpGv3d59lIvyRshJECSRyoej19e9eLHW5m
	9rYuEWZ7Xac1FEv3y12LliFEnR0Pg2eg5g3E5EqKb/xIZWl1Rp9ohxWpXFgZnYK4o1iau+BexRJ
	G+ubOvD1LrUffvOBZ2rC+NRQXqh7aZIlm6gzzUIeYHZtjavBLm6fgP3xnr0ZzzsOPd4YnJS1+Xy
	RMgUCv5wuAsQLObF5j/MIhGS+LN79lUdTjNY/2n9RjR7bwg1pY5nljkgRuW7b7DK572ZxqghFFb
	acnaEiRwtaIbCmpq4cVay0tBuvORxS58K9DBCmFBGrRfGzFr5BA5YCTCRzburdWA1DpNedaXmhn
	Xin22jnp0zsJfB18Y5ka1tUfn4Pd2zjVrd2cgQkcelS6Z+quIxa98A0wP9InkQrYKZCPcqFAN48
	OjiKpL9ye6j6GJbBNv4hzSLoWuiP7xGTYdMmA4lkhGfSAfD86LyKTqhPtqfwMJMqibtH7W5dZpq
	fJiLqNcahnh0tX0LGCJ+TRrSYg==
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id 5a478bee46e88-38b279310f1mr11711356eec.9.1798097499337;
        Wed, 23 Dec 2026 23:31:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.38
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 08/10] python3-txaio: Upgrade 26.11.1 -> 26.12.1
Date: Wed, 23 Dec 2026 23:31:20 -0800
Message-ID: <20261224073122.706846-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135007
Content-Type: text/plain; charset="utf-8"

Drops support for Python 3.11; no functional changes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-txaio_26.11.1.bb => python3-txaio_26.12.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-txaio_26.11.1.bb => python3-txaio_26.12.1.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb b/meta-python/recipes-devtools/python/python3-txaio_26.12.1.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
rename to meta-python/recipes-devtools/python/python3-txaio_26.12.1.bb
index af2f377e76..93591e61ff 100644
--- a/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
+++ b/meta-python/recipes-devtools/python/python3-txaio_26.12.1.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Compatibility API between asyncio/Twisted/Trollius"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f3b6f0e9bfce02a086e4ddfbc8504e33"
 
-SRC_URI[sha256sum] = "036e11153f7cf73351ad4d001dbda3b139941cac0708a39b8fb663482383d3d9"
+SRC_URI[sha256sum] = "00b0da63035300c8b678b68aee4a8eaa6532e14c9452936967169bb22a691ab1"
 
 inherit pypi python_setuptools_build_meta python_hatchling
 
