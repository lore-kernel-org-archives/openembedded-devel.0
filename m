Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11652.1796296648764659226
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Z7ndHnmS;
 spf=pass (domain: gmail.com, ip: 209.85.216.41, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso3185891a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296648; x=1796901448; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pplJQcJN987UDzM/9l9waXFUamWhWsuH9zhnfkJRJgs=;
        b=Z7ndHnmS7kDtCJG4enO3ZvXi/T6iiiqVP8TVOGpXMqK7ByarY3NQ+B5oCYBEDCy6gI
         c+sDEMVQKp1vLnXXQr5B9jZw7pSMF81wdLmDNGLRHDgBX+NjgXK/iGOoENpavHlHGbYE
         Gf4NFSK72QmKxMz1yVCzJZJA756bwqUT3V5GSIbKAWkuLSFbtFGVUF4hmzoruP/HsE6T
         rEk80Rxrfsg9DMMNk2EPJzYiHwQ8i2g4dL4JeMnlKIJysKF9RNqWO8fQh9AZiq3ljkqa
         01s0dgwP6GhH8j4KNQ1tvDzybcmPptw4hoSUO8VTyFAHC21NBUjSr7jKXGMwOoUecCqi
         sbxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296648; x=1796901448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pplJQcJN987UDzM/9l9waXFUamWhWsuH9zhnfkJRJgs=;
        b=iUjQLov4MkbGr3HpupuavsgDL3A+wv0+O4tOzjqMCDzsHXAvCFev9hkselgcUrmu5e
         ky8zIipyUsPUhbjHf60IaMFzcMVUAgUZ/rDvR5pnErxycf5Z1HxAar93WmhfTzsWxGkI
         tak/cO5+oQH49SlQp2gUKiwc7EpFWb7RZ+kLU0b5KRHuTy65RZQppQSf4O8BborzlxJQ
         jpOCYIe19RecUkZHgYRTfzl0Z55glxbeKVuh5Gi+/dsIS9LrIjGarrO9AoXur63wnKqa
         KWDpfA+cUAFctgttv9ktU/VX1NDAIZaQ0Wq+FoOmE74WK7xzz83I0DRGaVoxS9FU/YCV
         3Efw==
X-Gm-Message-State: APuU4Z/Wt8M6fpWHRF5/USx5PRtz41/i3G1xYzNjQjVnkyQgNu6jwj79
	0JHxOF4qkEyc8xHmOPg0xf/J/ZAEfqAxEM3s3+0/TYdWhdch6Kf9ITP3ybb+tZH8
X-Gm-Gg: AZFdTZfJFUNr0Mm2mXBIHvLxSni8IRbIt0VqqVvBIIUNRlYm6FBCCf9P+0om8JYuIoi
	fZHKKBGGy5SwNeNMZ5XEKnI4IZNONifofzeG166IPh4+xcCYCz1s2huBlafqPCe7XPNI8Ruj2gQ
	KfWx93mSR9zX+5mfXFMrM9wuDvSeBgu9WsTvFGmfe9XLtcK00LxgpQ+Kh7FGYRJlYExcctsXwEb
	lLzhi/xxljKLJv8DpUe5CFDvRqqCoHQNs0sOVL39TGl0jiZzsoEk4JOXr/Jcv2/f4FpklN8PgIE
	boyvJFcvln0mTKaLfmWvwIX5lF+BfM2timHtGf5l0Xac1yU3sYdBWeCm1Oip1POLpxFXEJVua+4
	ClRPjy8G7V8S0PyQEyBAfWDFBnS/m9OVJFj7eQbCn6EDdZYJnnMyWH/X6kifUhcONoJcWpD4Uyl
	GRB/ybZYneMQq1l7J/rqPT0LhvbrkvL5WQ63I+0zgwZEcdXV9t5SFTVUpFGghCHSGwhNG23Q8/e
	Un9noR/+sJCNfYZLXyRfayANYPG3vDbN1YuYged0kZCfUdo5U/4IR8nHKJAD+1RKVd0jxXfMtDZ
	EWY/y4FKk0kq/8feCM5lcEHFOkQn8aZuEiCNvEcqJNTkfQdGlYRim3dqovKlG3zFae/DCARe7Zt
	GR5EYXZp9ydHKbqrPScy0sw==
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr44938867a91.52.1796296648132;
        Thu, 03 Dec 2026 03:17:28 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:25 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 59/95] python3-telnetlib3: Upgrade 5.0.2 -> 5.0.3
Date: Fri,  4 Dec 2026 00:13:30 +1300
Message-ID: <20261203111406.4182597-59-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133949
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 5.0.3:

- MUD server resource exhaustion and MCCP2/3 compliance

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0292c627b6110bbbce2d1ff55d9c122a0a43fcc8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...{python3-telnetlib3_5.0.2.bb => python3-telnetlib3_5.0.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-telnetlib3_5.0.2.bb => python3-telnetlib3_5.0.3.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb b/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.3.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb
rename to meta-python/recipes-devtools/python/python3-telnetlib3_5.0.3.bb
index bfa49f14d5..bab57e47a1 100644
--- a/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.2.bb
+++ b/meta-python/recipes-devtools/python/python3-telnetlib3_5.0.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/jquast/telnetlib3"
 LICENSE = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15abe157ad6f0b483975cc34bcc1aa99"
 
-SRC_URI[sha256sum] = "30bee6ccbacc5c7540ae1a4fb990809eb81993d98900597c0795a5d1ad45e40f"
+SRC_URI[sha256sum] = "71c845a3cc339d462cd54e5926b16e5fb38b775febf2fb3ce1137b6bb30e92fa"
 
 
 inherit pypi python_setuptools_build_meta python_hatchling
