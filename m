Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3865.1797998894954659754
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A0B6gRb2;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7309e15a4so13076435ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998894; x=1798603694; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPta00NdNs8jAZGnUQf0CZw/YrSFhQMYNQrsTLsuOto=;
        b=A0B6gRb2/V3eeb6P5lP4vM9wjVBFMoX9JUnzbjuGXOxHrF6eS3sYB75/AChPmIEJUc
         TvaaXwuWaPC/QDiN/1Ab26HO+Kxen5iZJZaJc45ExYhT5l+uiCyqPIUvoFcOVDKfukiq
         Y884UKyA5TS1/XXPWgNSC3J5PcsFhqPH6bsu+Hcm2U5B436oLP0jSzudY2mWPrfH9JMG
         rdx3H+UxTvR6xWxgi1jR1kEQMcoQ9hVwL7nWfcG+hQ0Rgr8VnBj7jHL40+NfAUl7qj5a
         mC92Fhu8hDZ+uZdLR/u1qyaAX4tRjH3TA2l7xcgk07Mq89/Ftt1eLcy06p+CEDbtWlSa
         SIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998894; x=1798603694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPta00NdNs8jAZGnUQf0CZw/YrSFhQMYNQrsTLsuOto=;
        b=ToFcM42MpXLdPG7xQr4+hS05gkYiqWdauGiYE9f6tZSXa2sO1vnIExWlS8WaJff90D
         j8z8/1iNF8sntK5RBH5MSwD2kYa7+fdh0B+qp/NBXx/yGIv6ht0nolUIQMqaeFxHhtvV
         zAHqMMWmiBUTp6TSbHXZBp8Wfz1iReH7yW5gUu+rabXDqw1vTwVx1PUEyYcPddleFhMz
         Cdtu6C3LwffSG+o4tssm0lC1gyHUaM2vhUT8r6qRYGpPTEeAUs9/DFYLh3k3u9kdB0mQ
         WCu5XCdhUmk2MlcsdN+yekWNIHz0s+AHguMRRS/AaIw8vUFXmA4h4cN7FIvqjZrfAsP2
         nKBw==
X-Gm-Message-State: AB4q+uEtRL+B5eGQ/QzTuOZIHb66YlEHutnAhRHfCqqoA04sga1RsTY3
	ECOOrwXuhlqNHk23LfR3cjO8RBv82NaAg6KGJnXZ3yLnLp09H/PaAtOsn6Jd8w==
X-Gm-Gg: AZFdTZcQFqCyt1X4GAepDGJ/w8okoumkJLIV6ItpSM20DK4pv9TmtWxtewxSLrpt804
	HsY8IgwfiR0nNnyi5lYhLYnT8KwkPFZI2xUeXHHfXAWJKP4YbdPnIPsY2Ba8kozLnuEI50N7/rJ
	GibCoBmgUvmpM8McXkTOvJkpEicoSesPkZhGJr10XKQpBf2+IiqL9jWlPs+uRrwd0cuhiQSm+1O
	FkSs2uecwH+/d4vmv9sKLQ+iXGS/xj8roCLD3l+HOx16yYHt2gWVwvbAGyDgPxqZjlviNgn33ig
	H1j4q2uHYJwcYpLVDf9tkCYsdnQZZAxkdYIPTfGfNR5Rqwe4vFQ+DH3sG2dA53ldt0AFHnpufVt
	BaVjV6otnA/pYqXEAN5mqYA+WqJ5PVTHgkEnTFCWVhD1tXfLWKQwDOnDIvrhPRls0qcgk3fDJly
	hyzmKWjPUaVuvJoRL07rr1A4JES1Z3BBE9G0tv34yaTe55tA6BfpnEtUzns6aFafwhiwKyY1gpk
	oBhBZeOSSXIq2Hc+QkxJMdTlLJyvvnf05M8j+7wsPKcoBRBNEXmIOBYrqvSak5qjI6AAsmpq5WF
	GeO7c7meqER1iaxc23Pi8ZRtXuWYy+xx1HfxM4Sk20BlNm7yz4sarF2tuAU2l77VV7EK+/jym3K
	1uNTOz0pI3p1uhmqtr+UlIn/XzSMJbee+AILMbDrfRzlD6A==
X-Received: by 2002:a17:902:cf42:b0:2f7:2723:667d with SMTP id d9443c01a7336-2f77237525cmr35396465ad.38.1797998894298;
        Tue, 22 Dec 2026 20:08:14 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:13 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 12/39] python3-aenum: Upgrade 3.1.17 -> 3.1.18
Date: Wed, 23 Dec 2026 17:07:06 +1300
Message-ID: <20261223040733.814184-12-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134905
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8d999f2487252216c56777b4b12842ab949a36ed)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
rename to meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
index b6c292c268..b6fd9c4204 100644
--- a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
+++ b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/aenum/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://aenum/LICENSE;md5=c6a85477543f8b8591b9c1f82abebbe9"
 
-SRC_URI[sha256sum] = "a969a4516b194895de72c875ece355f17c0d272146f7fda346ef74f93cf4d5ba"
+SRC_URI[sha256sum] = "e02e12ea6606b5ff0a92a872933f4c22e9c0f51a43c436e97ae0eca3ee51c2c5"
 
 inherit pypi setuptools3
 
