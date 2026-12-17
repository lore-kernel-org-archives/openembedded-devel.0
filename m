Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17954.1797503774117018099
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v8ac6Re0;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso943653eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503773; x=1798108573; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WpPeUb90KMcDbiPC/hMHelA7uWJPVnPt64xArcjbCgQ=;
        b=v8ac6Re0rDNGa9tLTMW/C4F/7Njko7Ic3AmTdaWVqoH5PaKHLJxTk6ESb/ge/ebRRX
         1WrOrQRwOmA5bS0FxFIi6Ky3/pP/MmRHCThiZAQgU+qoG6uIBYu9y2c3BfSGtsIVG1GN
         7QOQK3IZRsidLzw7KF8e5oB236dRIqJx5NCPAlaGrb2znY9ceIaC9JBJkBbyKsW72wF0
         SYOigmPmPlrgdkrh/ZBeJ8+nqJmMKtyokOy/6xEqw6yiVwGvC9CNzVdn+QmzYYQ4fBuW
         U1BkUGWcSSPgYS2ftpYENXnjSnAYr7p9kF0C3ZJeIVktyxtYMemm47K9O3bOyXOiZ5ew
         EXWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503773; x=1798108573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WpPeUb90KMcDbiPC/hMHelA7uWJPVnPt64xArcjbCgQ=;
        b=dkAvM+AyWCamsS0XHPEr4/OKNjP6HQs6ekmf5CM7eJ/l7fXg4tGnukyHwyS1JzBmxX
         oib3txZeL/33hsWLZlNTPFUMaNKhIqjMFrHhbnHiDtAyLGYCT783FZsMrda4dQ4RsRoj
         kzfHmVPDE1S2JRaGghSvsZy1kpfppJ9wqPHUBPM4uvYAr8UqbNj7plqzuwffQ/ugeORH
         1zB95ks1k2ZYPquTwyPtPagRFpqYql3jKgzrw+NQBhdBcO285QruXMNeYg4/t718qjFr
         pqippT7iwosuDDRDCgeFIDVFbGCKvf6XnuOiJX+tFuBC2l29EXVH+t78grQn2SiY61f1
         6kbA==
X-Gm-Message-State: AB4q+uFUBkyEOT/RNmkCrWdigYDsNhtxlnOGzxxlNJ/jPSCnVAguVipr
	Vg06Wgz8UrkKEN6CPfgPOGiYse8TaJe8D8vEvQgGKC+pAdN9x1vwf01IwzTBMxP81gU=
X-Gm-Gg: AZFdTZdYCOICFaiW0xnNHdrNHFg/+Bkb3Egud1RWhEcW+mqp5sEX1Dp6Ir5cjb6Or+o
	YveAd5HS8m98B7ht92Eap58MLYCxRjfP/Hzrbxuznv1q/Y9NqEO0o2x+px5e1Wnf6k+BnDZ/D9v
	HzUj9pgub0ioQ3tQh4FMnXaYcpu9oPUvcdbmu79HigkXxjHV6toFrW97Y+An8i425Tg+56mjCxU
	dEdEULtOo6pUlXrh5g6KW3PxUayW+p1BFvhnV1fN6PuZ1ufpCPOUz1v2Zpsggd8SWCW9YxV57SZ
	bhYmP8RZrXp1PY5xwpg2ildKX+2GPoZ/kbys6fa0qwJf4/mZmqUP15TUjwdRkKgKQt8MiJEu7TA
	0SLszeKIdsHc9Y/pvt8GC7qHrwSf/YFlWELUVHwRnoSNfIcH6L1WJhcRUyLbO4ST34g3Wvb625M
	2CUGiSHzVHjnU0hvn3wtdnCVCpYAtV81kdNrescTqjSc1k2FVe8jsdnbaD+W3YKDwcTS1BjI0wn
	pm8uaBk1kRGP4bIBtQRfNavSiAqlWCf4822P7eS67WRe2iaFl9ksPqceWQp7Y75Ux3qjmf+lw/G
	Mad3TqwZ7vJB5Ffii1j3N2TpY+BWKTVnU7BlmmDir2K/nosr0KEncj11nBGamoBXFkpNpG4KbIT
	/UV3It7/oI6aoNGKPoQ8q3vRjD5fAPkrQQulzQdlN18+DwSpaG5DJ1sGU81e0kJC2HXEDvasP9n
	koRmD3P/fK/UXUO2rx1SVcets3OUmLXnlIvoq7/bAVcpcRT0BOMSFvKZSxu2lg25qluBUFMNruK
	QeeAPd6lpcf5YMX7jb8sB/lerf/Aud4ogMHpKmP+1M/pXlM+ZjwW7y+9/C0oiYgJDSeNxL6+GcP
	yNS3LrQIiDL+90QDvyeiNOj/pqm3L6oNF7qmIqqKV9WGC58=
X-Received: by 2002:a05:7300:2202:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38a71e6a6eamr1941578eec.0.1797503773414;
        Thu, 17 Dec 2026 02:36:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/30] python3-asgiref: Upgrade 3.13.0 -> 3.14.0
Date: Thu, 17 Dec 2026 02:35:41 -0800
Message-ID: <20261217103610.603544-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134567
Content-Type: text/plain; charset="utf-8"

Adds asgiref.sync.get_current_task(), and fixes a context variable leak
with Local(thread_critical=True) in async_to_sync, lost context changes
in async_to_sync called from a sync_to_async thread, and context copied
back from a still-running worker after cancellation.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-asgiref_3.13.0.bb => python3-asgiref_3.14.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-asgiref_3.13.0.bb => python3-asgiref_3.14.0.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-asgiref_3.13.0.bb b/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-asgiref_3.13.0.bb
rename to meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
index bbc2a1739d..96dcaee763 100644
--- a/meta-python/recipes-devtools/python/python3-asgiref_3.13.0.bb
+++ b/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f09eb47206614a4954c51db8a94840fa"
 
-SRC_URI[sha256sum] = "034cc8cbf72d00553b4be256703ac545120b4e50af13b49dec99da899aeeecb4"
+SRC_URI[sha256sum] = "3304fce373d20fcfe5aa986f489e93981e8ef83a002c6fa2525d7a549048f928"
 
 export BUILD_SYS
 export HOST_SYS
