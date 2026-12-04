Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3759.1796409183014785262
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:33:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0KqtgcLL;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2af4c8d00so446161c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409182; x=1797013982; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swdehtp39oMXHH0HwosJNRlRE+Ay3gm7qtPWcGNIZjM=;
        b=0KqtgcLLnIo4BvTspTcKULksIJZv2x9qzKLCrhP9m0EbzIcvfnbUHEvgdwxMedHJ6s
         dzf1psZVlgF6cNf+N5JKfpK2fbZ1jza+VCcI5S5vjItZOTF7cuEXi/h3Pk1Odglj+Obt
         xhn64D9nHf84TH+6CD7CErd/jcjNjyyFBtLXHR2kggZB5WNVxiPLZd8iUvKXZ9ApBOte
         64MrOBaiaQoffgzL0UdZ/IP1DWli2BeW6hVU/ZZDpNez5MGtbio3+r8Q5UuiaQuwxQlv
         HNSd9wyN25PAX2Zkfhb8/0GQEBo30dYk+jlLj8LDOezdPDdbwDxF3CnDj+dodqazBRcL
         oFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409182; x=1797013982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swdehtp39oMXHH0HwosJNRlRE+Ay3gm7qtPWcGNIZjM=;
        b=xmFcbPJfoUdBIvi5ffm1t3ISH7V9uen8kbpeYlzpgFvb+ASz5TX/dbENz5KXoCOS+W
         0OxHLX/KfKKlkvqLylXZe4KYavTQ0GxEb0Iq7pnU1KKZrl255h/r3eAwuxaQ4y07bCJu
         rGozmL0KPh2qwkaqqxS8JC1Fbkxsr0qSMNpS1WkatxEeTS5Fm4XqcV4BnI/MdTYRKl06
         x8Cr/dkxABMKTVWWPyuW2+kCPfpsDD6g6VjyyDAivwbjfZmPliba6Iijua2fXl7A3Umi
         yZeKtST8ozeeXCZ9lXshLwtWG+PK/0owL2rsDTfgD34R0xJv4sRxQmuKOpIMs2F6LmsU
         uAvA==
X-Gm-Message-State: APuU4Z9O2ZbSR9iAYr0cxrrplZorqRJg5tmuaualoTrUNcKQTLPOKRbJ
	VGpn/eWZ1jOO2Qj3DgzlD0GfUDOsUB+nLoRhZ4JRFIC7TwEXKOfALrVI2m2MBFX8
X-Gm-Gg: AZFdTZf/keN+rVUSZ9se5OrQYdkWtLJ1Yw+/kTaT8aajb3/C4MXLCdc3WjHUgTNIaxW
	JHt1ItY5qRI6zB5IJRThjgdFvepgbi7IpjKm6x0BBuTAl9bs36T2x77NjdGktCJII812/vlgG5h
	99napFVOZv9MpBn6EXmBzqQq01nOcR7QAnlrELuLJ3epVVixNj9fwYx0Yn4FoTP3J4jlZcmXkfL
	QatuuOtGyJYcO2eJCM2fh22QWx1Kd0iQjcIXV2yrlaUxnQcVKYAkXX5HltyMIMLrk6QTDw+ENod
	j2ZgXSn9twZfvDVZrYsdrbMFt5ZPlQxDKCg67110nKZvHE4qoNrIaaxA/GOvsyQPXT2j0shi+zi
	rr8x3O7w9RTmSfxG9fTqCIpq6Y4sAGTgzBhpaIuwVrw2SNcJDd+irulMkEyMEdb4Gtq/4p/6uTp
	LgTcNjV1+LC+sF7vvqTC4A33jvajCTwEH1My6R06moy8DxoY9DLUJSMnNOzuh8dl5lS4GOwxNRP
	RE9o2H2lqm0825MIZwQ7Ijq5s7rbWPdi51A7+iIGImg2xqGvqiO4tmRUlNm9jCkNICqHKhYAnf4
	DtmtyRv6Sk8msxGwfTIfeIjE+9sKXj6zAmaE9LubJOXkpgTUy0kkwZlKMiMDQPtI0HGnmUJoO88
	BlEhdRfKF7xXXgV2RDo7eS2lpKpxRRIq4evuj3NTuoQTNwAV3JB9c/1e2vHiDOU+Xawr5sbIjey
	yak+LtaSzyJU2ToZGxLZEu3mGC4iuW1tn9MrYvLvjWcwLHZtywCJOWd8p7o0b2ZnqoUHTfKEP7H
	eGdI9BwPHJXCqfWiCM/yNKWHWk1dm96W1CKJmcBAbDgD8+fc43rlgM51DCVlkjo8pFcnGax4vnb
	/xOUJd/vS1IFIMeG1iGT/Vv8Rw==
X-Received: by 2002:a05:701b:4516:10b0:1b5:9075:2334 with SMTP id a92af1059eb24-1b5d70e3337mr2579764c88.12.1796409182203;
        Fri, 04 Dec 2026 10:33:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:33:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 17/18] python3-tornado: Upgrade 6.6.1 -> 6.6.2
Date: Fri,  4 Dec 2026 10:32:45 -0800
Message-ID: <20261204183246.546189-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134083
Content-Type: text/plain; charset="utf-8"

Security fixes:
- GHSA-qg25-9j46-q7p4: OAuth 1.0a redirects reject relative
  callback_uri
- GHSA-f7gj-7hhr-3588: linkify no longer takes quadratic time
- GHSA-hgp3-38vh-pv72: SimpleAsyncHTTPClient no longer resends the
  body on a redirect that switches to GET
Also fixes StaticFileHandler null bytes, decompressed body size limits
and WSGIContainer HEAD responses.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-tornado_6.6.1.bb => python3-tornado_6.6.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tornado_6.6.1.bb => python3-tornado_6.6.2.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tornado_6.6.1.bb b/meta-python/recipes-devtools/python/python3-tornado_6.6.2.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tornado_6.6.1.bb
rename to meta-python/recipes-devtools/python/python3-tornado_6.6.2.bb
index 342c20d8a7..dee1abd0ed 100644
--- a/meta-python/recipes-devtools/python/python3-tornado_6.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tornado_6.6.2.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://www.tornadoweb.org/en/stable/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRC_URI[sha256sum] = "28e6311402af59c8b02e3fa0f5e7d8eb465b25081381803b127d97e6a4395d5a"
+SRC_URI[sha256sum] = "1e33a35c0c4add27f741305ba03a8730db5d15d2198c7bb85101843822bd1595"
 
 inherit pypi python_setuptools_build_meta
 
