Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4828.1798097494078022039
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rQdDm+oD;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so2037440eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097493; x=1798702293; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mwrSKGQ/c506y5EjImNJEu8rcyrhndKyouWvayBtPdM=;
        b=rQdDm+oD4JqOuV+WSbdMQm++b054uSzWlNYaRvtsb4l0U9CioSp0pvHLfXElBcl1HV
         JvAaO2ioLES/xJ22JRehECHKPp8SDG5zyEtW+TfRvFujeKKFgf3wvhoGMtirWb2F0fZ9
         lkg16FxRSFaekTF2lrhY+7Rr3XHCHKQd+ErwyiNFKBe1QVqffMVBmPTHIF394oKhyBX+
         hB2MZ6py4KV0G8swDkPI7F5/XgzzQg7sYwhW9IEd4gyYJamW1ooSo3L8mUbjoFYgVKQW
         Z7IuqZKarR7BTYj7b5RrDkgAsZ33h8sVP0DwoY58YaHQHINokj/9fcqdh3GFOJtF8sn+
         uOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097493; x=1798702293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mwrSKGQ/c506y5EjImNJEu8rcyrhndKyouWvayBtPdM=;
        b=t+/D4XlxmZ25Gn1wjgbszfNuwjEwvBCDOsFZl7mw3eNTkGEZusKmg3e9zy38suqF/v
         UYz6NyRORHB2fj9OVVUWZsrk7cPSC1AbkqYkQcQbTdKjBOAgs6zw3AoaMP2upV2T9UYj
         dosEkzsi2ZKVcnUsr4gS7/5PWufWXjQUMwNig43J5EprJEXxZTYMeu+7Ny6/0b7pKGv5
         oCIDYB6KOzgNatr3y6A46dBRZeyccRo1nxsgECHd/Q33GpwVbYF2cFz/UUCNvS0QBdOB
         XNmBgLl3sXykXlFtWANRjn4gL/uTgGSLVsjZOflBoKtriZwhopQ3x2iRlN3LbbTjLt3K
         1Ncw==
X-Gm-Message-State: AB4q+uFMuwo44fxU0PeA5xdB0F9z7OXEtt6JHCHxWygN/zKyJiATtjzi
	ZBBPQ+Dohs052pAYN+6ADlCnDBHwMFoGbVy5VABIDeQKeRxXQGRKWPHqN0TLEdDkawq7I9JZ
X-Gm-Gg: AZFdTZfGDySTkbOKiPcHTaU/8GB0wp4CcCFna5N3ENXyeVuJwEi2SVWcA3TI11UGPkO
	4T7fmJbjVDVHRUVQJrGKkV3I45s4D/3APoKyeCcTJgRKtuv5Nkdt5/ZBrLgZX5zRX291rzSVtTa
	kSLBRFvqdbnLvMBEnoV2NnOwl+dfffyyPwRQyZetTPWvksjQ9MOubGstxcLtW0gLAjDS0xrOIRW
	DV5uc9flcNlR8YscwUw3G8mRxJPqf+O1rFyIgAJ0mGCDGCM/csOo57QkASBtruS/Yal7vgtqEh9
	0i+FSDX+IQJ4B9IvTcWvvsKXArUKfh7dBrJPtKNiSlh3MQ2fzQFxwMZ/ZwqTXDXT6PvSRHWiYBS
	UvvcEJaonM8GMy0NaWmOncMLV77ZS88n5sTm352I76FGVqmb2s+4wd/bKB/LVw5UKUSz5ytdlMz
	PmDCYHHQ/LjsdK/4bcVaExSOVqsc3txpgAbOt0EeNvCKIEdP/FbElfXaZ5vyphpjVWWYSTly19k
	m5EvIx+L5KiSyAsogaPwE3FOBEmgctde7g7mLhvTBPhUy0gryfOl3iuZZYy3aK/OZvQQgFGN5lx
	Z+3YNWMkJJzEBBK42b/3YMUKBdaaaazM6XE5g1os//+ywbjBCe8yMODDukeGsfrbKajeDVHY3UY
	cOUnPKZqpcgf5M1ikPYGEFYba25f2+erwe8It9ha1Y2tLk5NBHfItJA76PAM2JXHAsrtvTj5jF0
	USX8b4gOgvoX6q4KyP9VVIZ+CsVyB3QtSfs0aiVElSOGVujfnis7k9tsl7tqZzS6/Dj11GVhWb5
	hCwnxc3EZHNY1/PRyIo8s8HAgzijuKKCmcGlN+bltc5yYGVfiB84bc8+811hUqmGMUtZibqd91W
	B1iH+NTLnrlV84/R+K19AMjpYA==
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38b278cfc00mr10870130eec.6.1798097493467;
        Wed, 23 Dec 2026 23:31:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.31
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 04/10] python3-reportlab: Upgrade 5.1.3 -> 5.2.0
Date: Wed, 23 Dec 2026 23:31:16 -0800
Message-ID: <20261224073122.706846-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134998
Content-Type: text/plain; charset="utf-8"

- Mitigate a resource exhaustion issue
- Version synced with the commercial 5.2.0 release

License-Update: copyright year range updated to 2000-2026
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-reportlab_5.1.3.bb => python3-reportlab_5.2.0.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-reportlab_5.1.3.bb => python3-reportlab_5.2.0.bb} (68%)

diff --git a/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb b/meta-python/recipes-devtools/python/python3-reportlab_5.2.0.bb
similarity index 68%
rename from meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
rename to meta-python/recipes-devtools/python/python3-reportlab_5.2.0.bb
index efa4ad234b..7ee26892a4 100644
--- a/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
+++ b/meta-python/recipes-devtools/python/python3-reportlab_5.2.0.bb
@@ -2,9 +2,9 @@ SUMMARY = "The Reportlab Toolkit."
 DESCRIPTION = "An Open Source Python library for generating PDFs and graphics."
 
 LICENSE = "BSD-3-Clause"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=cf24392f451ff6710fca1e96cefa0424"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=0221528264e2cc548ea1fa2f5062c879"
 
-SRC_URI[sha256sum] = "8e6a2d0fb4841072f214a147dcc4ea639e8e276f34e9742fbd1028495bd7aa6a"
+SRC_URI[sha256sum] = "4bb927fdabbff6ec52d4cdf53a2668388c5a9261e509797782772c9cd25a1da2"
 
 CVE_PRODUCT = "reportlab"
 CVE_STATUS[CVE-2020-28463] = "fixed-version: has been fixed since 3.5.55"
