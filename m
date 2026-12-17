Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17969.1797503797608105766
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vNaZiaMR;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so871867eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503797; x=1798108597; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlTsvlBHJlaw3uaYgpXDt1DpLq4/w9rWwUzBOBskT94=;
        b=vNaZiaMRmtmEYVPPMXQcZabdKf3272o40kg3vYO8J7QkmopeY4jMo+pi6oeFsvd/Ir
         yQTtuKEDYd+BV6I1KYYLDmoiMDbqf0K6OzmqVA/4Er4MKmWM4yWAapnykEroJIgWxNkY
         gBryAbySbKIn1JQQQ+Q48FDKuJInxOqc86KY++5IVfnkSUdl8grztphjXgW6T8xdJzN0
         mTWS70mk/VSl4RguYMAw94RJiWZ1fGjZBfZu83OuiRTuUGZexyzh0+B0yOoiXHcwiEYl
         EUdhSKT/K5301mhyu98waN9s1FWmdhXz1ZH/wEFeKl5bmZTgYvFMTRYokMx8L6fCTlFZ
         nmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503797; x=1798108597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlTsvlBHJlaw3uaYgpXDt1DpLq4/w9rWwUzBOBskT94=;
        b=u7L9eYQB+AdHRETj6DFQlSWLwTwcGNqZhIqiuF8ZTR9rd7TeTUwEp1q1ahJSTl6SUP
         6k/IUN3rx7hvPxsaMQxALvKEbHpHO2I2gyarG/9HkHlfNob65U+ERwboyV3VKdOcB1o3
         NXQa1MRc/1PVfYaWtux72gUN5fyY5ffRzpEoIYhTuM/Q/W6jbxmKckJZO30TmMcEPD8Q
         zFVrpmFBMHx/tBgZLlZbkFvQZIhdbFho63tcYovoh8JqsAEFVs6A4RZlrd5YHj0mV2Af
         2slTjJYwy/dseqjtijvAZ8NtaMAUkywJ1YUaahTe4X84SsChJex4nyAfd89maKx9KOVQ
         rUzA==
X-Gm-Message-State: AB4q+uHV598PsDyWKhUzUq60u7TjwDYcB5tq1SITo19t0ddk+S4b+qEm
	PmrZCIe2e5GxRzatzeEmOY/FkbGj5f+M4m3SAEalXSNfMSOfHYpLp/aWYlqZguEQH2g=
X-Gm-Gg: AZFdTZci9ZZsW7NrebAQjwCo8rfBdWilhbZ51Xjq8n9aBQJWVM6yjsyQAnWj9JJeAyz
	wTG10Rky7pwon36pKAOGMkXDrl40/oZzvNFMBt5AZo7gyUKK3kD8pCH4mEHWO4surZx0h8P3qSP
	Uswp2NtQF1ckeTGJC2FLTAz60CbxAZjrXHvOAwyDzO5IwMkIur0ta4NjPYnWXaZi+pvVvS6oUh6
	MSFJ4AkzEYuV6m77L4zy5nUs8V50f+flVN8BGe3AZ1FxIdsuWJJYE08OdaxFFfvBGB5k9Or8Ye+
	E1FhwRCGFeslygWS0LBUBQSPC4ZyE4FbvDMzziyPY12hjypmwwk49EGpUrfHM23MBklUZBl0EqS
	VFh6X6c1ttGIBdqJH3TvaJWalEAZ3JwFGTbkKAyIfexVl9jiz+Tp01VUtXspD+bLdQjrBryBm7w
	b6bGJ13RUTmspaVL5F9QBFZ9u0Hd3Or3P3tIg5q+RL/ANTZ4SeOQeTU9c/JA4WPluSg9lqONP3u
	w6bxEpc1cqGvFTjsYSKOsSQKsYrh+ukIycEShMXV1d2WTQ1aBdObyTMfHiqVGUYEGnJ6rfxMmd4
	ztW4PcJ3ZZo3o/O/fwnirZiweD9GIiUzkayyOujovJdjtXeBwZMeeQadOai33f4CRt1DEdhdEYt
	PXJ5k6elzIGZik9It/EFM96RyWHhrfN8y4RLfnj7PI/yluYUhl5FYn+1tebIFX6TIImM3eY71T2
	W8y8/Sa3jDhr+yJr7t3odQM2ogN1gOS4v0nbu8gOBePNt/1IFpIlTQWIRmjZNE4hXc/5nDLudwC
	g/jWedRm2EtvkMRdmcOVNJf8Iwjcw/8KTlC5GFVqlFCKO6GrXaFuaXmbDYO0JfpfxuAch4l2Vdr
	PYVWfq8XssCKbV8/930COpPpzjc=
X-Received: by 2002:a05:7300:6da6:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38a72593f59mr1503223eec.7.1797503796909;
        Thu, 17 Dec 2026 02:36:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 22/30] python3-types-python-dateutil: Upgrade 2.9.0.20261122 -> 2.9.0.20261216
Date: Thu, 17 Dec 2026 02:36:02 -0800
Message-ID: <20261217103610.603544-23-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134588
Content-Type: text/plain; charset="utf-8"

Typeshed stub update.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...61122.bb => python3-types-python-dateutil_2.9.0.20261216.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261122.bb => python3-types-python-dateutil_2.9.0.20261216.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261122.bb b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261122.bb
rename to meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb
index 4fceb0cbc2..af6f470dd0 100644
--- a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261122.bb
+++ b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/python/typeshed"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b6800000ce9352c"
 
-SRC_URI[sha256sum] = "1db0012e9e63028891e36fd8a9f685dc4e8cf89353fbefcf6b1eb55538e9f7ed"
+SRC_URI[sha256sum] = "6590549f295f8211ac2c0f81a71c803f4da28f3eba1a46e97b517d28305f9227"
 
 inherit pypi python_setuptools_build_meta
 
