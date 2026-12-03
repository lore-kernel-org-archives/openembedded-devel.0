Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11679.1796296721160771202
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S8/82/Hr;
 spf=pass (domain: gmail.com, ip: 209.85.215.177, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5931525a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296720; x=1796901520; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Wzw+qxRxrzEAZG6WQYmiowR09mgKuebMg4LbiRqL2k=;
        b=S8/82/HrDEKMOKPYpiJXpyvq+Udga1vVBcn7J5IDOBfgKOB7IQk6ziru1vFeYZQhlT
         xcsvieo6KmLvBjDSQ1wC1jl0d2alt34aL0fPXPYlbz1rr7frf2kprKvUjp43D1T9b5oy
         Feaq1zlBV/oByx5PmrO0q8zYukA4sOdDCxIldJJu7arG3D8niknuw3XC99osNU8pADc4
         vYifcSEkBboAipO67HCxsXnkPEaIp3hwIHoL8kCc25w2lOGCBRwJ5yYnQywM1DIouPXv
         5WDN8WJrZUZ9Gsa1XiAyjIwD7MBcE2I0hVAH1onwG92gHNDV03wEXMZbrfL4N0Gy8NRi
         Ck9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296720; x=1796901520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Wzw+qxRxrzEAZG6WQYmiowR09mgKuebMg4LbiRqL2k=;
        b=Dook3ZAsdCp2Ud9GS4qGNJrF8KXgGZmRss4xolbq8AL7i/8ju1J2PJSZeHm25faHA0
         FO0NzsVuyhg56/tLiYOa/3ks58Z+v7NqhhXAYhHy6PL9y7k2haEZb/C/SVrqzX/qVzYL
         epCzh37Dl3OszkpfAjOUZpk8w3tNrZGZU9041pqyv25mnyzUIpSrHGRsFTQsrvcK45jQ
         N/5h1nb7QSeAam76R9znD2f4D1CQTVqKU91rehwFVpNSPUOy/Z2BVRi5Tt4CPaT6q998
         BaUcvbFJPj1yzcgcj+eg28UBn+v5ieoHfr7n2DCI45Zs9vrjrhsHi1uhjtcFhzlj4I/n
         pLXQ==
X-Gm-Message-State: APuU4Z9EtiGmPS8/QDa8jOeOfWwvVLoEnqxZ9LEviZiOC1Rqyo/yluxK
	LxHgIfaomV295X1n10MJi7k6zr41qCUPERjhHCXxutg9s6PBaYThFZxApKe+qh3I
X-Gm-Gg: AZFdTZeTZUjvLhtUFCQ1/xcdzjLhHe0b3o+Y+lZMogqelbKd46qGfh6xe2+veWmy8HU
	kHFwN3y7SzD3FmDA4F+vsUa9E8m4YQIQ3WIkOe+r+wzdSdUCVN1tT8b1KUPrswoYeyThCM8NjQm
	UUGPoc1y5hDYfF+qQx6Nznwn4V89HuGHek+lQX1Ci8MThipYgulyE4lzw9NiGeZABMnXBX88Zw/
	RPK3eilfdxk7oreNOh/8BA9NLXpAeDfa8j2/wcPoNDd5K3GrlUOG7r4BGjsT0ZYW4WZPSA9T8Wm
	LCmBFexf5hcoZ3rnS7JQkWtsUtS0s3FZHZn8bVO6FN2s0TGqMpGP0RkuwGUWIrCIeQJzxijcvTm
	RkjoXIFTAXWyUYB4IwMStC1XMz+4Ji4pwyKIi8uDz5P0L+urm0+nX7rzrqClQxe9y45guzBOPp3
	ITXhjma3RZ7g41v3qIYaMWBUfpKJZRWMITYh9bFVT3EI/Q0s6pQ5F3MCqhhUnqBzd3bfDewUO4Z
	I+ZcUU+j8XM76c1tw6s3b870zcVLhm0PZ9BPL/AYAmTPv9gO9Gon5tgOYZdere/maNXDiXyxCCG
	rD4a6tQLmR266hgfqLnq0kzlqwoS4eQHUjHsAxvVjSLXqkSgkTO91xFd/eKix3vK7pj1u+S96BE
	6GPSmLl/v/Mp+ehdZQ6gNzA==
X-Received: by 2002:a17:90b:3a4d:b0:3b0:9882:9e5e with SMTP id 98e67ed59e1d1-3b41c8d488cmr46156857a91.18.1796296720498;
        Thu, 03 Dec 2026 03:18:40 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:40 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 82/95] neatvnc: upgrade 1.0.1 -> 1.0.3
Date: Fri,  4 Dec 2026 00:13:53 +1300
Message-ID: <20261203111406.4182597-82-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133972
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/any1/neatvnc/releases/tag/v1.0.2
https://github.com/any1/neatvnc/releases/tag/v1.0.3

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1f8b35d870a09d5e77b102f8731c1b50c885bc36)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../neatvnc/{neatvnc_1.0.1.bb => neatvnc_1.0.3.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/neatvnc/{neatvnc_1.0.1.bb => neatvnc_1.0.3.bb} (95%)

diff --git a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb
similarity index 95%
rename from meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb
rename to meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb
index ab462bcf08..68272dfb07 100644
--- a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.1.bb
+++ b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=94fc374e7174f41e3afe0f027ee59ff7"
 
 SRC_URI = "git://github.com/any1/neatvnc;branch=v1.0;protocol=https;tag=v${PV}"
 
-SRCREV = "4d6d09b544d84b836cf1906735354b4e694a0c1c"
+SRCREV = "783437adc56c2d7ce2cac1ec584acad798594267"
 
 
 DEPENDS = "libdrm pixman aml zlib"
