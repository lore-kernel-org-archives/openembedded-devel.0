Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4797.1798097487235921750
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vnS63yak;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab327ff1bso1664534eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097487; x=1798702287; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TFt+CYNVyHgtlbRXvKSs5yZP/h70W7HY/NExg5immoo=;
        b=vnS63yakclD9Y8zpnphrPXQih3ABQSx4qbbmBWTPzTnp62otSYYX5DAPU4dfGDcibp
         mHlkDtTdj6CtOfi+RuXGm5dStGb/XSlwMBuWNnozWkc775rlHl3bjSmAAuEHhGbBK4we
         DFtA8gmERcW1sHe3yvnRlU/Tui4UE3i+lF8gBfAgfCDJRLfhs554OoCshc4jmNKOO3t/
         MYZMep2eydYc3fFUZuqlF+DeE7O+RuzGWknmYuuX3NSLMPqufrUNd+jZJG6Jb2mhHK0x
         vW6i6p86NzNHA/OSv5pz8BrME3BVj42BJs7qmhLrzU1xpeNc/4xYNJhPbMPgwFfustqC
         IEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097487; x=1798702287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TFt+CYNVyHgtlbRXvKSs5yZP/h70W7HY/NExg5immoo=;
        b=LO7bD2sznU6X7sefv+sJmdwf0LWWInRDOwqH4hj3ClpHU9lrcU2Wq/ycHu0QRWjNE5
         CfHbDLOibea6KVt/Ht0ieXAyDRWC8jd/Sy3jOog3OqFkhiJxClViiDJHjCzFPJakOaUf
         VsQQ1yW+pLAXCxEGGLoEJQF86KYLsr8PSQ8AUy+pQ93tXV30sMf+VEpFfLH8FY1x500T
         kzYwmLC1Rw3o/nIq3971MbXoy2oI9k8y1tdVB4hxur/R/ksrAwPgWgH/uEJwdll8VBdu
         Gvh5D1s0Oqn8Z+iXNsihAUofRdNWAy/D5h6eF3m50ruO1Ega/5Me75EiC5BYb5LAUJcg
         /+ew==
X-Gm-Message-State: AB4q+uHIwTShbfunDlnB3vjZLwmuAPVoMoElJTNspeMRTwM3ifWW3EIC
	ddXQ4FdseQXVTSp2lb95lPYSV0rQHLeABLBu0ShELsBrBjT1axqoWF+uLkq2A16aHcSbJKtx
X-Gm-Gg: AZFdTZffXVr04lAiKutvthMRytIwVQSlhH8jsGRU3X3+VBpVtiPRye2pa4/G8N2vekL
	JJVAM+VO/ndNnN14OhPgx65CNp+85PGmnt5VmVRMAOoQB/08xoSR/BO/pwYEJIukHOqGkpsxCvw
	ZNHppGf2ez1HfdJRCpDEiZxHDs8mzs96ZpWfh3lObWADpQt+l4jRU1tjnzTK9vYm9j1wpTaA6HR
	7FKUEfi61uoqepIGlfRYdFH6tum3M5XSONH4ZNg/VeVEWg5OoBGHqUe9CqH40z1oPpcZe2Rt/CD
	EOzrHwCg3pq4ut/gvMYpPQRJOCdEmMLJ4pNMEi66Z6F0JpYmDFcBomBoVU1WBgagB2KIb6LmV4i
	2izwNNNP9A0JM/jxGDsyCpNaqcYB27C6olsvz65EsbO+H+mQ2EoQFffs7kUdB/c/udNSZoqgyO3
	MEI7uac2P9Hm4R4R4IwtzrOUXxe1u8Ynnq4tpiDdYU2YPx1f1d6Ix/HPcd/MtvjGmomyCvWLmv4
	lBaHUAOPEZrzpzajir1WM8y26Tut1oem9esnabMAvdxL5QLuy0toGSrMNURVwDLTHcu84HSN06g
	LG/pII7prhoUe0v9S/d2Pcg3bN6W97gxNJ3FCoRImJmuaEhob647hAHDmLD+rPZoj6syxhevLK/
	VlN6ZDZ/N3VWkF8K2XRGFH6boTbVBMvYSI7qbFiwx+zGXS2m8wHKjN5UxuG9mHuHp5thP9DIKd0
	K+llIVIlCp7bpNJpnK58BOf5FYTyPx2YBDjppnU5oH2s1Z6jMpufjs2/mIn9cBP2qKgz4dHjZhD
	B8sZbUGFDjLHNrA0O3g41tCA+3ZzQsvRsa43CiD4eyJyRqVqdF04MGcU6BkK731rdBrZ5D3G4g3
	J5HIErvzKwyn8EGpTCSSH5Akm9Y=
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr12136072eec.3.1798097486552;
        Wed, 23 Dec 2026 23:31:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 01/10] python3-fastapi-cli: Upgrade 0.0.34 -> 0.0.35
Date: Wed, 23 Dec 2026 23:31:13 -0800
Message-ID: <20261224073122.706846-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134987
Content-Type: text/plain; charset="utf-8"

Adds the --timeout-keep-alive option (FASTAPI_TIMEOUT_KEEP_ALIVE); the
rest are CI and dependency bumps.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-fastapi-cli_0.0.34.bb => python3-fastapi-cli_0.0.35.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi-cli_0.0.34.bb => python3-fastapi-cli_0.0.35.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.34.bb b/meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.35.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.34.bb
rename to meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.35.bb
index 56283d5f40..4df42be7b0 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.34.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi-cli_0.0.35.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=e0cf8d811ea2046529403707b266fb5a"
 
-SRC_URI[sha256sum] = "7eeb74cf83edd75d22a9289713db03d8a0be3ed7a8daa48a3703a12d4f2a4615"
+SRC_URI[sha256sum] = "81bf6e05d796e2ba5d8fde405d2f38b335cf302946d69c63a545530d74cbbfeb"
 
 inherit pypi python_pdm
 
