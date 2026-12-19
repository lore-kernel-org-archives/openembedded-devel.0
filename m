Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10299.1797657132134907885
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G272XQ4y;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso3953709eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657131; x=1798261931; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbLQ5VKGF6o5sw2WciNSYNU75ChAgJCsdnqgLJSUR8=;
        b=G272XQ4ya22IcIL8NJy22jlkPSUQ+o1/mOsJVO3VznsTOD5es80RZArG8hbOZlvD0+
         sBuRsVIJwMSYw60WLw1Li1YJJY9JJ9cJLPw47wYxEiHE8UksmC37oq2ra3eu8HMNX0uz
         UB87lp+BhgxZ+fC4P9v0IrJmAzcG0qrNiJxQpINHF3f9giTCQCVA78h57+rWhNsyh7QB
         DIsEAhvTvkqjKembT36bsABNt0MqAETWmhGyEgSLWBc6a9Yys396DAq5JnsMR3vCq5Dh
         2IJH0A8Co44bIeCzSdZtl3aUiaOa9ETo871HpLRsd0Lqsmxuh83ms8q/Vbx18+Uq0sof
         Q/BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657131; x=1798261931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbLQ5VKGF6o5sw2WciNSYNU75ChAgJCsdnqgLJSUR8=;
        b=Vja8uPkVlWFLeAYkyOllJS91nFNMk79112j7qld+GBDHGohgto5STAOhAdsF/key77
         wRYwKvcsQ+FntjkL3R7W0FBz0Us7Z3H/ShcK8/IAI9eT6ikLU+REZMUn5wdvkSyD3EyV
         gwtbG5IQW2HqjK9mdSYA89Mlvx3s2SbxM7LpiX8c9cmX1t8rBUtZt8lTHzrx1Gj+TbWl
         xjFSnjFqum26c0ukwOKSwNLQFX4YbojFVzKwYvOKYTrrjiEjTkQXWiyNPKl6pogP0HGg
         vCMLPgyCdkJwz3Z0Jv+/KxPg1XXGvpZTVNqK93UicIXQjWCvKPWpoKOyOyu9osMZG8Eg
         V0Xw==
X-Gm-Message-State: AB4q+uEuICMsGwcdJ+Nd11pDzGBDFmYRHAX6UEFxk8pHhWovPtRigpOF
	X3ETXwkqt08VVxMmW7owfkenjTht7FjD4eKVQiidVexXestckYOLQvAHIBZx7scokGM=
X-Gm-Gg: AZFdTZerDEtKmyxw9Yke6GGHTErdomIOLoVy/wWwnHEq5x1JrBAib4mWB0Iy4LZspBK
	9MD6nKxMPSQ2rrSwiiAfFc+HgHnBIJGZM7/NO5h74PJ7KUcZYfaoKZ0oMh/BM1lxFBDipfVVVzJ
	uAdYadYjYQx0Yrmky+Vlpxp/vOzi+rs/V9Cv2avzZs8KCQS5yhO41YFSNLKAn9/KntSCQujHxQc
	g2WP0cPQvP6B/+eqvQ67Qn0AXXpMBOVG2jUw1OKzOG0HvQbl5Tnz72liD71kp1+KD53a+buUptL
	7O6bslAGsFDtRSr1mGeWxKhuoY/d1t3RoQxBOubD7tpwuJsehqY8EO+vcP2UABFkt22uH4iSF0f
	HykclMccICiAOWQL25JqSUzBV/ZNHNaexmcSB0DvenymJToAaW79o/WauI3HBYXJwBrTPySIvQk
	+gWDLimr/FkDzw+VZW0oKQgSOnPWuq5/AK4duRY0WVsiIEnFrYTc65oEwUC6G7r+vJGkUiOVrTD
	Bb+oS9DwY6B1ERNg10Hi8Gd0qaBT858fgqnqG+jwA1xM3bLpYIv0hgJX2qCL3LLXhDDcaZ61YhP
	J+/0PGt7mtnY6Tp1zCk+OvcUDutW1rqtCaHilAUJ7PMXRgvtQOzsevtGyXzhCFIOy0UHgtzFD38
	m6osVpeAYiDkeBy4ohXzWWPwZxU3czEnM60VfrvAc68q4A0j6ybrDBn3fxXUw5YKtPyvjlKEqvl
	JxWsWt0ODpPn+j4rxNtmbNLudIHiCghsuy4QDL6k8Rwra5Q72ueW7WU0wG97LLC7ed8ip/pMt9a
	28SME6CMQtEjHG9FLa78jlo/3kWEDCb0iUJH/lzsx0OV6tYgitOVCfjtfe6S6rAvVYEEbMIYwJF
	bVgoElf9GxwgPriHrU6Y7axYtQ==
X-Received: by 2002:a05:7300:4305:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a9a0d3c54mr1161248eec.7.1797657131462;
        Fri, 18 Dec 2026 21:12:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 25/32] python3-pyproject-api: Upgrade 1.14.1 -> 1.14.2
Date: Fri, 18 Dec 2026 21:11:37 -0800
Message-ID: <20261219051144.75146-26-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134692
Content-Type: text/plain; charset="utf-8"

Speed up metadata_from_built on large wheels.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-pyproject-api_1.14.1.bb => python3-pyproject-api_1.14.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.14.1.bb => python3-pyproject-api_1.14.2.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.2.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb
rename to meta-python/recipes-devtools/python/python3-pyproject-api_1.14.2.bb
index a17b53e223..0b2a697923 100644
--- a/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.2.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://pyproject-api.readthedocs.io"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "dead4b9c575bffaa898c932c29ab9dd5ca90941d2d4afd0f5e22603ac9091d77"
+SRC_URI[sha256sum] = "ca518ea59b8640691cda7dbb5ece3f3006c784a468640fc1bfa8cb18c8d9f9b3"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
