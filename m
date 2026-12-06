Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.490.1796519028631997650
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TgOm1/Np;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so4565279eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519028; x=1797123828; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9dbjVDDccoQXSTnXA88/V6Q/UT+1f9C0SDyqH3JicGc=;
        b=TgOm1/Np0LAMPpu4sG5Mb+ODoHCfinkkfIT8r45S6UwoFX91UcvSPV1s0v7/bXLeZh
         MjVBIPuUKh7NY41UiiRNln1TZqL8FGeF2cElN+TowB8l423YV/YtB2rxkf0KaginaVl2
         G38K70Gk7o7wnoWMxRWPMUU5S2zuodmWYcZ0GebXxecurrkb6W4f9SYDIiYqsuuQjsmC
         ANyJbn8MoWC9rkrAtrl7qKwGQFVF22mYRTrG8uUWH1e4xrK6WC5UdGCc17ADbcDxBxJG
         C2Rpfxf/OE8ireov2ut+VIPJtFsD8KymTBGNft0mabAq2ix1uo6R+8KEyaOvj0An+EkR
         E94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519028; x=1797123828;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9dbjVDDccoQXSTnXA88/V6Q/UT+1f9C0SDyqH3JicGc=;
        b=F1SrySTJkFn/Rpld7Fy45HJRxrZQZLnjPyngW4HeEp2MoXev/RilJdTeLL2KbyF/hn
         wG6W6ncjgLFud38nRJPSneBwzGzIeyh3z9l0pLpFY9Ss4TLCmC7PhpWg96nU0xhXWd6l
         2jIkvz1qXc2VL53cTZRPhHY4V8wFxi9aKaxk4gH/0qYlJUFNfAbEHkDJnb6X2wvJU5ND
         +XyC8tP6lTWSf5Cv7DdU8H5eB6dq8lU4/5FWe4eFYLwHfLaOpF9CFgOcZglndPKDbe7+
         0u2BBkLiID0TkbEbARpaB4uk0grvkPa/OhvZk0pQjlU/sUA9ePFU1Szx7UzDdbyEKjdp
         noWw==
X-Gm-Message-State: AB4q+uGyIn961hgHEClmmsnllCCv21Q1DcWzLjFgXqwdFdAaTAHrb0fJ
	hf6IXCCz4XRNOLy7q/9t5hbYVG5IORrlihXhXZ2LzgnMo+C39+YXZDeFCFjHNX+tksSdVg==
X-Gm-Gg: AZFdTZdHoaIM2YoaIHGDfFkVhBS+vrbuMsQYcRqiEfgwWlyJUf+JkvEPK7oS++8JZ8R
	ETVqfdav6+pQuN/H45nqItKhOi007S4WMME9a4+9rZpT63Gp1VO0/Ah80/ErcSXE+/BXxq+BSYB
	Fc/5j98Qk+eTgfMRDl3qpJ7YbkCBAeDn0ZXVGcMx10Q8joO5sbU4x2R0T941QDQzpwqwOxxLBS0
	RWBQv3txDZPdQ5jX6Thu+8INoI00XUHCxDt+edsQAKGpzdiCu3rPZdStdHc+RbLi5jLiZ+GuHTi
	TAhS+nWx2dQOyLXVmQHZQILLmtUQJfFZvuAzFfi1lNYqREWy5Fl2XDOWKsqd3bL3eaTa3zdDgdj
	H0IKRGcHC/C11htw4K/I0NbsrttGmq+2PsmlRzVdxhwbqj9g2SWkDGMbIBW11c71GxSdibAHGfm
	AaQAiCIO4Q3t8wJMYizHSays7BBTY0o6zFfZ7i+F0mBEx9cuwdvTKVgDYu8uRnR/nLNCOY236+C
	h83oUFD5NF4NhYDwhNUnGU5kcaQ9h6Fbe67v/Y2irZlOTj9NZo2pk7Q3Kr/zWJHRenri8Dyunuk
	4yP7ex+s+GdBRo+e26G+Zq6ZpYZNtXQkGcA40HVH8c1dZTnbRiDNSkl17uGpYWLrCETusBh/bYK
	QlbcYtjthIvTjv1d+fAAACzumS3j0sw5h6XoyOwCmzTCDa2WJt1YedUgCj7XCVES9f+EOsJ6KIg
	u536SjJEuKtZcoDkvpG5zRG8GxVODodKji3tGp3YbFUBLyo00IyprvKwaFGcwBx+YPBredHeiQb
	pr3mTI5Erqiu5WgKM27kaNsz5/q7XojA8CWYMmtU7wwWp8Jhc8cco9usXSLEhCT3Iu2F6Knz49o
	lXpW
X-Received: by 2002:a05:693c:61db:b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-38752239e99mr7827017eec.41.1796519027872;
        Sat, 05 Dec 2026 17:03:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/9] meta-python: Recipe upgrades
Date: Sat,  5 Dec 2026 17:03:36 -0800
Message-ID: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:03:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134117
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- python3-inflection 0.6.0 fixes GHSA-288c-gcx2-3h8m and drops setup.py,
  so it now builds with python_setuptools_build_meta.
- python3-pyppmd 1.3.3 includes the 1.3.2 security fixes; the local
  SIGABRT patch is dropped (merged upstream).
- python3-zstandard 0.26.0 updates the vendored zstd to 1.6.0.

python3-fastapi applies on top of my earlier 0.165.0 -> 0.165.1 upgrade,
which is still under review.

Khem Raj (9):
  python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
  python3-fastapi: Upgrade 0.165.1 -> 0.165.2
  python3-humanfriendly: Upgrade 10.0 -> 10.1
  python3-inflection: Upgrade 0.5.1 -> 0.6.0
  python3-pikepdf: Upgrade 10.18.3 -> 10.18.4
  python3-pymodbus: Upgrade 3.16.2 -> 3.16.3
  python3-pyppmd: Upgrade 1.3.1 -> 1.3.3
  python3-virtualenv: Upgrade 21.15.14 -> 21.16.0
  python3-zstandard: Upgrade 0.25.0 -> 0.26.0

 ...i_1.10.10.bb => python3-a2wsgi_1.10.11.bb} |  2 +-
 ..._0.165.1.bb => python3-fastapi_0.165.2.bb} |  2 +-
 ..._10.0.bb => python3-humanfriendly_10.1.bb} |  2 +-
 ...n_0.5.1.bb => python3-inflection_0.6.0.bb} |  4 +-
 ..._10.18.3.bb => python3-pikepdf_10.18.4.bb} |  2 +-
 ...s_3.16.2.bb => python3-pymodbus_3.16.3.bb} |  2 +-
 ...md8-Fix-SIGABRT-in-OutputBuffer_Grow.patch | 70 -------------------
 ...yppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} |  3 +-
 ...15.14.bb => python3-virtualenv_21.16.0.bb} |  2 +-
 ..._0.25.0.bb => python3-zstandard_0.26.0.bb} |  2 +-
 10 files changed, 10 insertions(+), 81 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.1.bb => python3-fastapi_0.165.2.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-humanfriendly_10.0.bb => python3-humanfriendly_10.1.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-inflection_0.5.1.bb => python3-inflection_0.6.0.bb} (71%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.3.bb => python3-pikepdf_10.18.4.bb} (96%)
 rename meta-python/recipes-devtools/python/{python3-pymodbus_3.16.2.bb => python3-pymodbus_3.16.3.bb} (90%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch
 rename meta-python/recipes-devtools/python/{python3-pyppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.15.14.bb => python3-virtualenv_21.16.0.bb} (88%)
 rename meta-python/recipes-devtools/python3-zstandard/{python3-zstandard_0.25.0.bb => python3-zstandard_0.26.0.bb} (89%)

