Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11687.1796296747927927127
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aGjNzwC7;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cddac941ed1so6420362a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296747; x=1796901547; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TK/yTSKyj66dDjFNtqLRqX5yfcwM5DMDbneoxgUSywc=;
        b=aGjNzwC7yDFh3tiTvClCIVQAW5PuQkgwIIyWA9JriUee+T35tfo2++31HNv+KbIl+y
         ZnHR32gk9udkXYDXA6j9WwkEkT/+PoetFyDnlbCkIhdawLm39BLLJ1dJY3BAVgcVXWs0
         S05XPJnrM5V3cNFQT4LyCM+BAkR24oX0S/sNsMPKvm+wDD6tvhA+Z3jkwfnqRbMnG4vk
         sfu4pM0rm9lkKWX0eYmWNrw1tbeET0SKHRDwCWNusIwC7RYJCd5E2xsIzN6mF+OIGLii
         +KO81d2L3Q59OHMIC+4Lk/QuIrHZ4t5aCV4wJVDxmNihJO708VFer5lD9danftKzxDnL
         ieNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296747; x=1796901547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TK/yTSKyj66dDjFNtqLRqX5yfcwM5DMDbneoxgUSywc=;
        b=HYADHtS0VZFMuCHUpATKPqjCUbSM7hu2Dyrl0f0zepNXlBsg4emx1KfTzKiCvzRtnW
         WQsUiFFIpKZSLl7QUEW4Eph5Mza6Bh/Y6XwyLU+JiWZls5qfNoiBbNBGO8dRUvH+P6uB
         Z/1wwXj6d8SB2M9JGaT+rTMZBCVZAF1xFjPeZ3QDlHLwppknB3lAUTPOEltsL3O9P43B
         xl4qiaOYA8OczTqhtQ9L3L5t0fc/b4BYnMWz0O+m/SrT/9BjoU27WFEpgrYAe88KPMwl
         XZFVghVB6VTN84sFs8eVXXzuK1P5CnEGwhkcHjqs9u4w2G+rLxeluc24kmMQHtE7wjXc
         WU6g==
X-Gm-Message-State: APuU4Z+QT6pSSrYMUbgNgx1hu4qqex6iHhJrgiV/SP6eDam4klG1fCPe
	rFm/OlkgSRGeg03nX4S4CZRsb0pGlC2Dr/Us305ssxDRVG4mIzheuNlv1ZQCXuye
X-Gm-Gg: AZFdTZcgHIXrnhCbDlKilHUMVPHS8i2pmM90fgxHXgYs9r7/tSX7AweV1RNR7/eGjg4
	i0AMz705vDF4SZWbn7A7yQiV5vh4qRcPQOa/mGaCuStN2U1eZSfGBErD/jcYFh/iugzCn39nLwu
	Gx3pgo8AY5LTqQShKbeatvso9drcqzrDpC3dGnD7UUN5lGer8NVscdZCpH042DxNwhS3tLA6T6e
	wk7JD5lvm7eoH9clRGBn+JfzxrvcsCECKB06DS39f0mTMZ5C5oeZnnmeKsrl8tYhjbQRPzYaiKB
	0G2r/YiM59pZwoGZiFrGCJ3Lhz92g6SEIapD+DdoXhtrm+U0KJ2yVmFtQaE+bdgSrUpidYGtRq+
	8PAeU8JTxCzn8eA6cm0C9c94Jzx5CB3gkiJh91g2ceGtatBh4rxI1BQFimz69IE2BLnCeEHxEIL
	Q3MCmG4juZXDI436KDeBXzpfHeXcUsHxl9SZk4nummaWYd3TjfE5C25ybWtMPC/2LQ01QQ8R19d
	M9RVxdUy0QR60vr7BXSUDvYHkwQ2qcmNDthPU2ePazWJCCoDisXmpneMLwNz1GhQlYJT6wceRBU
	/j1fsgsVOCRrM3UCLveFPxv11l8ZiaApIMULS4r64vK4z2lH5ivcBWbWDd2JoUmrkS/Ds972+yJ
	AIJx/Mlho/7n38ftPAtaIKA==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b41c9120c3mr46429702a91.23.1796296747317;
        Thu, 03 Dec 2026 03:19:07 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.19.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:07 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 91/95] python3-django: upgrade 5.2.19 -> 5.2.20
Date: Fri,  4 Dec 2026 00:14:02 +1300
Message-ID: <20261203111406.4182597-91-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133981
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://docs.djangoproject.com/en/dev/releases/5.2.20/

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-django_5.2.19.bb => python3-django_5.2.20.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_5.2.19.bb => python3-django_5.2.20.bb} (61%)

diff --git a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
similarity index 61%
rename from meta-python/recipes-devtools/python/python3-django_5.2.19.bb
rename to meta-python/recipes-devtools/python/python3-django_5.2.20.bb
index 9cbf0243ed..767c3f4668 100644
--- a/meta-python/recipes-devtools/python/python3-django_5.2.19.bb
+++ b/meta-python/recipes-devtools/python/python3-django_5.2.20.bb
@@ -2,4 +2,4 @@ require python3-django.inc
 inherit python_setuptools_build_meta
 
 SRC_URI += "file://0001-fix-test_msgfmt_error_including_non_ascii-test.patch"
-SRC_URI[sha256sum] = "ad03d8abc51dbff95ebf34b27123cf0c26a3b62db7ba0cd520783686362533d1"
+SRC_URI[sha256sum] = "37a2895b4039ad388ffc8fb62603aba497b0c2fe884eb40ead3e8ad7a3ccad57"
