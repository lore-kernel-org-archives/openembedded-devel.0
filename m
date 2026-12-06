Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2115.1796528422220126722
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 19:40:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v8Y89yG0;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f066274caeso13259055ad.2
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 19:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528421; x=1797133221; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fbeA+YmSmcSiKIVolYtVTdjryQNnysLZL3VV4twaaQY=;
        b=v8Y89yG0H/+xzIvzu4iO7Ik6Fcj14ObC99Sv4GS294D3DdR8P/M53o/gEtzMvdkDT1
         oEeVL9OoMaL4PfsdqNGxYNlC6edPqEUI8mHX41NvogIonyplpiV44a/jlBas6q/e1JCD
         gbfsRhWoVGL+MDy94vUokiPMW9z9PBRwbTzbNxrfbs+7hv1zssURYp/02Ma2UcJsmuIM
         kzTF12agDIjd7/qbaTvTPGT9yLP8XQQCxoznkz2QCglrmz54y41Nn4EazUGfTzNPhSu/
         l3fF9RtvRASgRPA6xOj5lALdUSswZV9yCD1S4arLh3uaBIEXSxBIruadsAG6pm2htbrm
         /Fmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528421; x=1797133221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fbeA+YmSmcSiKIVolYtVTdjryQNnysLZL3VV4twaaQY=;
        b=wqKqAOHwtsONiVphgk2qqBinonjiooulKwnfFV2gSP3PneKfz4CPvSnCEeN7wCbRRo
         jNZp8LXkZlBzqCPaaCJDD4qrvpjPTAobuEKx679jfUGsIciObY5daA6II+2Bwl4k/TVi
         kKGUkiDJxCDeVQuNnqXmB5aoT8NRfYj6mXfOOjnwpExjwxFpzUMFtGs3kYj09heSXKvu
         13TAXscdDE/rcrckdoynpXDtcuJEJL4dPEo091Ow+PBXgOFtrvrPtxpUUZwy3OOeDdKr
         jIhGVXvBIer+FcJDqPsAfQ6+4zqXnWWgKQTgiMn6xgV0GttdqiHhTPwvfRQH794IBhcC
         BfmA==
X-Gm-Message-State: AB4q+uFAE8AM0paTBZYYCJyGlqyP3LO2Kdl3GU3tet8z36AtuAYyd0FY
	M2KSrRuBUlM7ffXzPCCUHQmIpC8fGITWaG5ga4yGARFb2grx4614KAfza90zJg==
X-Gm-Gg: AZFdTZexJeGmtETC9qnGkst69v25kI6Kgtbv6BgXWs0s3/anc/If8qZ0I0SfyvTWqj+
	YdX5Z3wigi2F9oVk6WPwPhhybl2IUmNIsmn5YpJx+OW2cHKk/8TJRIG3SkjIPDHYBMBb4pVUP3I
	qzEIc0AEOKXtZg+YKGDpWAfxBFG5pLRjP6OGY+Ratys+M4nsSg0+nfk20kMFc1nyHsoJ1bsYSTH
	LevUzIYT/TfXN8y/m3WODZ+SfhvqfNkFykWMy2ttcQ+7iqpSolIVc5rp1RGz8nekI9KKhikfKcA
	xPg6Jd3I3V4EgzIYrbbqkHBaMeQAL1VqjqBP0uvkU2rV45TeQH9i3sD7ximjdX5BCnskxWjtCTw
	w/CaCPMeapjMGEFfd87HYZBvLKzbnqbpsC8cwqI5WDvJVLSgDO7bDeZeEPk7Ikxq8j1mbY2yO9T
	Jk+IW0hRt7s21/fBx3KxJLaH10KfRMoyTkP74MhaAjWeEdchUHiIGh8zsmPje3Vnt7L/Ab5Ewv9
	WXPhjPNYgk4Qd92K5WhLBHCeGOcgqRQB2i2S590d7ZS3SN+oaBa4zRkWoVxAI+yfGeo0ZyUBEJk
	XMW6A357fEjVZOuEasjtKLsusDPSW/CJ3M2xSHuSPiy1m3PcTrAYuBJW+rm4JYdfUqNrPV/9AFV
	aRRIyWfBAjRewj3Gz494Oin8x
X-Received: by 2002:a17:90b:4c41:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b5e05d78a4mr6492210a91.12.1796528421541;
        Sat, 05 Dec 2026 19:40:21 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm10915161a91.8.2026.12.05.19.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:40:21 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-perl][blacksail][PATCH 5/5] libmozilla-ca-perl: Upgrade 20261105 -> 20261204
Date: Sun,  6 Dec 2026 16:39:54 +1300
Message-ID: <20261206033955.584654-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
References: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 03:40:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134139
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Update the bundled CA list from the Mozilla repository as of
2026-12-04; this removes the Buypass Class 2 and Class 3 root CAs.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit eb7668b8c341030c29eecabf713255341a1bdcd8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...zilla-ca-perl_20261105.bb => libmozilla-ca-perl_20261204.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20261105.bb => libmozilla-ca-perl_20261204.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
index 186ae18a9c..e8e1683ee4 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261204.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "b29dfd05d0f0038091fab9d7a184e8e476bc24fb5de5963cd23d21d262e0be10"
+SRC_URI[sha256sum] = "f945bd61c5188c36587981d89884f3c4d0e77f5eba759372da405eae71755966"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
