Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34430.1798721621403771459
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TL2NlLks;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so3556136c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721621; x=1799326421; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QHm+ID2vfDTU4U/NdJAbRWGNGTFHNfp/3ag+cvW7GlU=;
        b=TL2NlLks0ptX3GUdEXTSdmLhg9f8+pVBXl0mTrUGscBXs0ilmTD2WMGuC+Xwv65kvZ
         W6An0tosUwWEhxXn0lB/j5ub4yrgnOVs5eA4iYyV5YkJGOvlBAAJnOvqZnTwn65SRP5d
         p3EiYuTGD0DthS5Ft07FyYkl7ds+2IjGf+qtZXn3D85PGcJawrKRmqNWYKBfTD57768l
         YzDIjBRvCwV5GgbwykJX/AZs36uTXsr1T0dScMrfNDxT8kFE8abpF6U+X0QqOf8u47Sq
         k7RnnaCGZZQeBHVgqNtjM7FnQySlEYO9Zq5do0uKumBTssx0A55EuRDd4VxF5ynHEYCf
         rNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721621; x=1799326421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QHm+ID2vfDTU4U/NdJAbRWGNGTFHNfp/3ag+cvW7GlU=;
        b=kYyY1lgtl14Hps/y2sqbSN9KhrAmHDqk3SIb1475kXXT3Jow+qrPC+wjON9rDAg37m
         3pzUDpBUq6BImxvOMW8YuLB+xYG9P06877ZAc9m14Hf4gXaQK2a0SWMOwj0glA/od5KG
         SjGTvmQljoK5fZlhf9at5AXwb+Q2BuRbFOErHO5iITW69wBqiOfKb8iPH8fCr9h35p+L
         px0l7kZXE6PVlbjeVis3C90PkJBZ43EFSfVhcc8rYRyGuibsIDyW4Pzb4QLukMvNZkFQ
         UC3GBAdYuQCrcT+WswxV3xAOQmW77HlkkBTi6mYTEL3KrvfHGeMFCW64sf8zHjSvLEJI
         S57A==
X-Gm-Message-State: AB4q+uEgeW/akn61f2lgDkzXeGp/R9md8SdCcNkczuoPEi4BHD9C0I7O
	CHzWoKDt32bAD6/tu1l5amk26qYCcsjRhS/PPYp38+BaaZcdLPM0LdYF3FkbfW3VHY4=
X-Gm-Gg: AZFdTZeUbdSeg7Z0DTLt/KvlwfbPxhN/VRkr/CiA392p7UjPK7X0W+cB/08XfAfx8Kn
	p45cbI2mbBFpVdZpVjM7BRCC+VntbezPQ90JnbrEQfElpDHrUxJpwofkjBoqZplr44V58P12Shl
	WwCK7nFcM4M7ZWnxyzkvB23ojHd0IaLwU/4jAj1vInJaqqwemrFPPKN/er0MMQ0+8YssjTr6/4J
	QIta/YZUPWlL8dwhxJ9qk/lq9s8gB5um7oM1vUV2lQVQwDLpnb51pi9h3z/CEUU8WchELdvcxfd
	x81T4miYt/Por31/MLRX9yUDHlG1EBk51QN3NsYRCtcTXZeWmWQq7zOmI0gcSnC8vKnadI8J2B+
	fRPvYD19F/3gF8Ik7b3kuWWAVzbnQKHdvXVjuPGJIBexcGnMNE9MpUK4MJLdA8dUg4lVEMjrwk2
	sQQzp44HHxT1mO2yo/LoiQu9N1lJNPPqZq602VM3nAflH/2ZwpJkQbN5UXPm1pVnncDYorNLf2s
	1eamESJzq5h8RjDupXybjK1gzv7IToDZOWAhYqwOt1Zi7bmh1TSTG/uwimVB4iO4SGQgWt0IS7o
	CUzecf57ocn2j4YWD4U0jf7f4TB5RsG5kmBQuN73O37BXBCbVBy7TjN0HvG2OgITI8eTI4ZoB20
	QeNaa0IumCxjsRxCF42lf+fVUuZJIF4tMlKTVAM+JJyoJ+i1QMfdIigLm65rgEImwoEZEdr2oEi
	eG3PSch8S44EN560xnzhAec/hlgvg7kLCK5rriqJRpfN0tg28K3niosuwLbG/S8ForPc+C8SYJh
	/DmCA1sdhG4WCKE2W4oATSG4WcMkOg/FpWYyC9nFFeNZ/w4dkbMY1LAqq7U74z3QuYBLwvxTyN3
	j+Gy4AIL9qdYQ0Z5igHyfnpXIQ==
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27853216eec.29.1798721620734;
        Thu, 31 Dec 2026 04:53:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 03/13] python3-fastapi: Upgrade 0.170.2 -> 0.170.8
Date: Thu, 31 Dec 2026 04:53:26 -0800
Message-ID: <20261231125336.167904-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135224
Content-Type: text/plain; charset="utf-8"

Bug fixes only: OpenAPI output with more than 128 parameter models and
for callbacks of included routers, PEP 695 aliases in dependencies, list
parameters and streaming endpoints, and Annotated return types of
streaming endpoints.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.170.2.bb => python3-fastapi_0.170.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.2.bb => python3-fastapi_0.170.8.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb
index b5b3c3248f..20294415d0 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.170.2.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "fc899877963fd03556655e6cd7b470f232911b9d156c00c4cfed686858d58efa"
+SRC_URI[sha256sum] = "f73dcb3d193a2ad9bdeb811e12498bf874ca686e38443d6c674a69f423abd677"
 
 SRC_URI += "file://run-ptest"
 
