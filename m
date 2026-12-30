Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8702.1798599039488132058
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ICdVb3Qf;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so11463957eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599039; x=1799203839; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7xzuv/m9Em9I41tYZG7hs3GmS3EtGJ2ft2Aw4tuMyC4=;
        b=ICdVb3QfEEOZMLgc36fBPBWX22qkQqQuwXSEw7/Qwao5EzqrT0OwGeqn6/oH3Xq1ig
         dwsvJ/OArgs/JTd39NoP/Ay4OM5DSVkkIeAxEsTW3Pg2zwSvvZhesztgHOoBQR3RzHmH
         Td0FNAUNYaSc1fpUiybSB89DKKncRQ4sUi6Tqp0PG2q2NXbsCRgG++VWPQ3xbwQ3COUo
         PeUb0w1pfUzp/o6ZHGJv7oSmtG0Z86CHSK9KAazhvOXVcgwFXc6JaRaWsQP407UHFmNw
         2jYjbSMryNGRjFB501BJbaYE4w9h+iEA+ljx7xzh5DZX3dYmyi58UUDgL5G9Aw1AFR0h
         AEVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599039; x=1799203839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7xzuv/m9Em9I41tYZG7hs3GmS3EtGJ2ft2Aw4tuMyC4=;
        b=xknv+BuTADrzOjG1DM6sR+WlASfrEb1Twts5qCmiJ7juvgXs40ewdgm+OG5snmGY/f
         Iwe178HuxRDRCxnTX7v0RIJkbmnMASNgQO9mZV98voW4N8bWDbkUAb8JsBDBBw+tsNjh
         /EYFD3SKwihTqPalUrYCB+BgswYD0VvTGx7VR2dT/bJ6EcC1Xri/iqbJKZO+UfcxVupr
         PmQfAwPwAxlmfC3lR2TEGBcX/VXSSUp5VizVQMcF+wLZaFTvne5SbRiCVbzh72yMmOKj
         2KgUPhZad7ZCHDDBlT9Z4WM+pO7XfVcLvx1dxZ9nSEO1k/oACK34xTZSjxfbq6bIFVwP
         uPFw==
X-Gm-Message-State: AB4q+uH49hWM8folVbVATnxfGAAmL9RGqEx8HjAz9xb6+MWrzVWrNs8h
	UEwjqfdsm4prvx7VL83pbGpixGk4r15q9fmCr/eumSmjyvmE69KeiOzbBashw22k8hw=
X-Gm-Gg: AZFdTZemKRFD9F6/FKpIOwG+Xhg6vUdU7nWl23oYwK2mY54IDkRv6I81UEHoWK5u1tL
	G4r1N2e0c8c9eyvMxWHpDQ9oWsIkbhorYsQcMbFerDD8e02X8n/j/5+aXibwgXQ27KqTFb7NwYr
	TQiHNWG1wsMizfjgu9fR169NQukot+OupuZzNrxcQJUou5jL3xvWF2Wc4LpospoqvXBUUAq6qqm
	rbusITNAuoW5Rm6jy3WzrCGCH6iEKz3CDeVGSSxB4fkSDylmWaoQikIaVMdcJO4GF/xy/JdgO5D
	/rw8DgjfSQhng2bTybLJls96g9J0XVAXNMO+sIVqN/AU9rAJ7kKTti6LulxFApAWOgbyiu1aZaW
	ZD7DXQk/6x3+hHCmLqyJY0KBjyt/oZ+8n/3PDXSXbQIwQVXzQpFsv5D9FN/GLE5BRW1BjMTXqUx
	uQ2OKzOqtnZX66n/0a+cLATksqRToF+nOhPLrQaa6Sqww5u6kCR0FIBN919rMRK0yAS/e/nExze
	4pLfMO7H8me6hMygw0raUy5GQRt0RLMODm4JKcrgteaJghPdGcQhuuCc1+hyQhQm0C+58ZKu+hT
	pzwv1F/JLfP+Pp11BMU+zpE8SXLxjTlkOSV9T6gD9XkJEUdnAiAuOxk1k74jQxD4ZYKn/SjLupk
	Fifg7lJRwdaSA5bX0vKbXB3p1iAHZZKCJLQcO9rpw9K0OmaK1M00uz70aq1KTcuyJLPEwxOivG9
	ZVAlG//XxE8OaAlle6Rw5URyFFMf0b0hREksC7pkdNGUsutkJ2aWIOdYJABCH5G1zzY4l/ENn4T
	nYTeBdFgst/qlC/JQ5ZuToe40iF7TB6CFop4SQYIvjm3mgIMqKxY6zYSLw+7ukleLcWV9PCq1tV
	TMQOARcMmZjh8IvwUVE=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr35892991eec.12.1798599038805;
        Tue, 29 Dec 2026 18:50:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/5] python3-fastapi: Upgrade 0.170.1 -> 0.170.2
Date: Tue, 29 Dec 2026 18:50:32 -0800
Message-ID: <20261230025035.67221-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
References: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135163
Content-Type: text/plain; charset="utf-8"

Recognizes bare stream types like Iterator without an item type as the
return annotation of streaming endpoints.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.170.1.bb => python3-fastapi_0.170.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.1.bb => python3-fastapi_0.170.2.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb
index e6cc1e9a01..b5b3c3248f 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "b193cbcdd04fb9ceaab462039042ac651277c4bd9d03f9ad60b909f9c56607c9"
+SRC_URI[sha256sum] = "fc899877963fd03556655e6cd7b470f232911b9d156c00c4cfed686858d58efa"
 
 SRC_URI += "file://run-ptest"
 
