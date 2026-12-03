Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11675.1796296707674979521
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gYv7OkkC;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so8995317a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296707; x=1796901507; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gepTL57U9u00JDjRkjW/0z0aGEOTQLoGtzDIueFiQc=;
        b=gYv7OkkCJww0C38fbm52j1cYNI389iChwV+rYcEjbxVksUPnsWEnTRQWUkMV+m8Zvy
         24WzhA6YuLk4fE4F5ETFoF2d19Vuaap9dMFRdj7lRTAzyars1p+NgNaeQKOjw0gK2/dp
         MenbBmLD6rsKPbnUWOpZYCYPeoEKaxQUJl8z6ZwxWWmCnFcokffWQSZ6LVPUi9q3C8+9
         UOg98QdzuHavvNkL6CJ2B3z4Yrr24skDVJi/+73wqsfFlMPj5+3LdYcWazrVvG+6YWL6
         C0t0Y1U9jXu+ULa47h6pz4tXVZOR0D4BWheACG2bxEyTIX5V0vEdr4nrNnL6DfFM5uIF
         jsug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296707; x=1796901507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gepTL57U9u00JDjRkjW/0z0aGEOTQLoGtzDIueFiQc=;
        b=ADLYvaFYab7LOG8St0vuBvs39q3D7DpKgmkkZ3gCxOI23F6M/k2KPTzPbw90qeohtj
         1C3JXrcaDIy53MA5Ee+0j/P6p4WrTEvRaufDKwo57nzKcCdwwiACQp1vjojfMISDrrno
         1/BRRID7dnKFinsbSdpAv5G0VNBXjeu4TZ4RtlnAFtiTSG9tR+3hGNBGzYLgEBVYVHi4
         BPthdg0xcuKp2PdVvtcv76Jo/rVzwjuxO0rjFJXLOWA4Bsq+UgbYs+0vJBDJmXzyFJU0
         AZ0vWYVqIHjfWGBBLTHL9HKMbLcgjOLJaDR2GvdhAYVBkmygogdBcEDbqExctK+BklQU
         d8wQ==
X-Gm-Message-State: APuU4Z/J0MEwyDvd2pV5KkxRd1UOWw9S0fd1be2nqfwPcrBxNjSk+L4T
	aBPvN/50gBwRtqSXVQ2ZnTINMszTaCKDMCa4q5PN5QlcOP8j729na0hSpR/IvgvF
X-Gm-Gg: AZFdTZc7PBfLBYUJ28Mfnr1NfnJYQu/SyXBWuf5dT3SjC50MAYQMi7x0pfMKni4bOYT
	V3LHy9gKv0VEo7T8QSP0qoqgfHQUPUk3j/rZ7FiC6BwxGfLHihSZg+zzhTDI1YbO/vCvQMK27xK
	ZY/k1GN/MpTl0neUIwPgzesYbj4k3o/nQlO6K8hAmRUdTFrt1RQ0lrI+rum3GhTq2STQoIUWoGj
	+Y13obElWJliRmZDZ8WuMpdsIHBj03Qs5J2wEMgvGFqEiOQcysKdabbJ2L9dFxPoJcsHaDO9z1B
	WZFf/6aQS1Y3/OQurE+Zlhpfd2g2Pa8hCT+G+h6dVhylbbs2Hd8wt2+G4Ev4519K6jXSQkk/B7s
	FiD0NVf5hyc81/ACSxwSeYUBz7y/7UShHvH79g+OWahLc0u9CBfMBiiKtCyKwrJHaXnbnG/bcc8
	sNCeuyTFuiWS9/6eM5pwIfJMtZw6v4vLg2HzgNokQhC9S0iEMGTq5NCE3A7TgCz4LOE83uoLC9b
	CWms+XSViEFEb9yzAw23pBevCVIg0x0JWhurnSiaA4/pGUrw0WlB1dMkEzhT6IuzSeasUV4snIR
	W7xdcSOPCkfeDc01ZcXYvybYHFLP7ypRFbQqfhtFzahOsGilLLGea1fhg0C6hc7RFZ2ybG375cD
	8KeZ4Sb1OWRoaP8r6zssKpc1Lut07VjdONsnbYE80aE0=
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b41c9324bcmr40122967a91.39.1796296707084;
        Thu, 03 Dec 2026 03:18:27 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:26 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 78/95] python3-virtualenv: upgrade 21.7.8 -> 21.7.16
Date: Fri,  4 Dec 2026 00:13:49 +1300
Message-ID: <20261203111406.4182597-78-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133968
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/pypa/virtualenv/blob/21.7.16/docs/changelog.rst

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...thon3-virtualenv_21.7.8.bb => python3-virtualenv_21.7.16.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.7.8.bb => python3-virtualenv_21.7.16.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.7.8.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.7.16.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.7.8.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.7.16.bb
index 820db11d71..78fe695681 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.7.8.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.7.16.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=0ce089158cf60a8ab6abb452b6405538"
 
-SRC_URI[sha256sum] = "1dc49c790072a9072cb1803f9bd62aa69cd583077cada32390f75505cdc64c9b"
+SRC_URI[sha256sum] = "d3fcf6954a07121c2b61efcb96419e2f40b3718d558998f13a7314e32cc42723"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
