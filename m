Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10274.1797657083037117044
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fyG5W0OX;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso5913607c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657082; x=1798261882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRGW1cBKjQJtI3FInl/VxTgQZdsa1F7S44YLXhI3EIw=;
        b=fyG5W0OXfBTn6G3t/fYXb3EXYJC1I8fZiYm43/RKMSCNs3GXfSVvo26G+pMqeNubYN
         tY0OalwkltGpnxEKTf0bSgx+6D44kQMI1oEMLss+O91nrXLK+A0/NCdzrXgyE2I0ZegM
         M8ZOBDj8ya2s3fBp8J7o7x1xX09rPg1xHZ7vwnmFHEy4cDt3LqVzoCckm0JNd9AJJkoS
         RXPxyH5zyy98kDdtdcBHa9/2u849emXcTYKZ9vTCJd5rs7NLIen3O6ia/wtEUwpDY3lk
         LEUOb3Tjubk0RASGpcKcIgkPKEpndbz9TJYXqmXXcfAlyj8aevQfB87qvXoz7PJiirdQ
         ffQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657082; x=1798261882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRGW1cBKjQJtI3FInl/VxTgQZdsa1F7S44YLXhI3EIw=;
        b=qzvcrwI4e0We1Oqnn/FA6PonLPWF3K457vtNXCKmvcQiJM+s+C+rCvt+8KxDfLpdxl
         kvG8jZCbbmYbizU5Y6Tsy/rVYv+m/lQKhbLzJOQGW36oRjKK/ztnz5/BlzhQDVosqJ2Z
         0lBP+KljquLRkTT8nehnvaLglymYkEOddRtOfEQ2+qRCrlucREGc7q/oOtMWPyFMmg8J
         578bDzPOnwgd2iNH/34pQZPA0VprGPiK/hChrYVXTDboEtHkRpIukco+dLKY/sKkfgbm
         9KyR9CTHNPxwptmkrM9qySvsKmIJie6yDmRYgGrXBX1sUpOpOMfcXthRPI9mUUVNqKtm
         oHpw==
X-Gm-Message-State: AB4q+uG7cRFOT4tGV7F0cwYaCYKZ5D9388+HReZyLZM1GJuz1eKltiXl
	2UY85y2Qxw0IUROZcDDF0+8iwfnG+cFC+slz26y2dls97EPuAlXjo9S2yMxNx8AD+jg=
X-Gm-Gg: AZFdTZd4ww2+2BOrWzdnWIKkSVssY9frjlLOYNvCQYb29iXmD6OatLGzWXe9P7WLbuD
	fdMYSHSOQsib/35VxWbpC3ZUn8ICG6OfrGw4UmbqPJ0oJJuOjCFYZAzM01DTsAb2PDaq/ZQlePf
	H/yXnp8ljXPd7AGYwQqvB8109oLIidUFQxF+VGDLToV9FxdHAPv/FO0DDDmsRXpvCmYy59GmcEn
	JZfAtfNmJnfQx/d/o2i0vdcDjTwxgtum3KQKCQOl6o8ONcX152cfsXRz/HkiGQxqLPPTstGHOv3
	5Z6ubCd0tYoSpFztxGTj0N04HdLsBL1s/DoZpyFU9YK5zkdJYz6mhT/W9YcuEvqJmApjAHcPTII
	YzzjqP5ifnOFVmj6TLBHiAb8jhuf2Yh0c7EE0S0IndnGXxfAkqvqTyQp8+3xlj+RgTL45FtaJY3
	MN7feVOgANJyc2tPaUQMgqRu5h2BTCeYK1fRZnA8Nb9K21oPKvgXGJJo6KnIsGlEkn+73lgmVzE
	1Fa0M1/C4IbEyhvlrH1uO18ENORkW+dEg3I8Vdm+P05e487DG20Z4wmj666Hzbsoy7y3oIzqZEg
	zpj9EgoadLh6yhKn1pbcg8wFLDkOyJ+vPE7eLisDuJgaBohHKRAe/0IL1MGcuwYbQATUgQYXnzD
	4IKB8qeX3ou+QIXhvrlOmaGrjOWLIlE7nI8PJGUNNbOgXwSVqcMDlYmwa2kXpaDvBAkXPfS5aQ9
	pggwW9wj80lITgaJra20f1fPcvokTGoHcVciHgR1iZBSXouV8Q4/7cpKQswjZ+cKTeCYV+IMZAj
	lbvSI4k31/7pzntxOmqsUGqjZ2FKqUBE3up6z0YKmb/x0l8iG73LmHILEqBBr9QDRhoxMJckmW6
	YnvCFEf2mAEj+WrxrXSJtuLXlnalLGPEQYEzA7FoqXUEdN0=
X-Received: by 2002:a05:701b:4191:20b0:1b5:5699:6703 with SMTP id a92af1059eb24-1c14f18367cmr1196099c88.17.1797657082395;
        Fri, 18 Dec 2026 21:11:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/9] libiec61850: Upgrade 1.6.2.1 -> 1.6.3
Date: Fri, 18 Dec 2026 21:11:11 -0800
Message-ID: <20261219051118.75060-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134646
Content-Type: text/plain; charset="utf-8"

Security and bug fix release:
- MMS server: ACSE authentication bypass with an AARE message
  (LIB61850-693), out-of-bounds reads in the object name parser.
- R-Session: signature check bypass via algorithm overwrite during key
  lookup (LIB61850-680), wrong HMAC-SHA256 signature length, unchecked
  allocations and key access races (LIB61850-696).
- IED server: crash when writing a whole RCB structure (LIB61850-694),
  use-after-free with association-specific datasets (LIB61850-695),
  report handling data races and deadlocks (LIB61850-701).
- Client: get-named-variable-list response parser fixes, connect state
  race (LIB61850-702), teardown deadlock (LIB61850-688).
- Reject control objects with arrays in ctlVal (LIB61850-699).

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb}          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/libiec61850/{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb} (93%)

diff --git a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
similarity index 93%
rename from meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
rename to meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
index 53f30b9fb0..e14956d315 100644
--- a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
+++ b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.3.bb
@@ -12,12 +12,14 @@ HOMEPAGE = "http://libiec61850.com"
 SECTION = "console/network"
 LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
-SRCREV = "6e7a603c771d6124cd3cafea7ec38b7e0f2e7aaf"
+SRCREV = "852d5ec6b7b434e9c7ddd1869a1959482cbe41a8"
 
 SRC_URI = "git://github.com/mz-automation/${BPN}.git;branch=v1.6_develop;protocol=https;tag=v${PV} \
            file://0001-pyiec61850-Use-CMAKE_INSTALL_LIBDIR-from-GNUInstallD.patch \
 "
 
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
+
 
 inherit cmake pkgconfig siteinfo
 inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python', 'python3-dir python3native python3targetconfig', '', d)}
