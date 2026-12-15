Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102489.1797348448513912710
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IN0+6p0f;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so1929254eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348448; x=1797953248; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5wLOOX2aL3ieMB6qbC7TDBgBT98c7eypDmdlcu2RnM=;
        b=IN0+6p0fyadiQrPBJ/yzvMvlmw5f/4YFvOSR5i5C4NChZL56VQyXnqq7MBDSlQr2Gl
         p1C25Yl93Z/Y3rlNkWOAuR3MTzHjJ5FRKI7sjaWM41ws/hByX0seOSYpjpMeKKKaUsMT
         0ajxFu0fkwNcqAf+OsevHdsJt3uu/oKruZSd+T6FAvdQ0HI0hSuNAM++lndTZiRTo7Qp
         QCmzPkBK4cLPKjiwEQb7ax2qJQRkZ92ZcBCcLfInsoNFuRe4zZwyTTPSCkranAIglDzM
         Ke/nqyGtAGFV959P3nAbFPCR1/gbmLoD2EkRpv8ZXDFhYHAQoUduBs2zRDQRSxWdklM7
         BuNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348448; x=1797953248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5wLOOX2aL3ieMB6qbC7TDBgBT98c7eypDmdlcu2RnM=;
        b=k+fnp7ChxG/V2QZ+3XNDcV/WlJNBOyfLJW9vZT/1ttenjms5J7dvdZ/nMqSWitLKAn
         fTmuaIX3ZRGv5bnwTgl1aeVbZirsS5wnGUaupc3Ia9X+P1Bq57k2b398IiEdPRAJzRb3
         qSgL5Lq3aEqHoApmFayD4p02BThgicLj/l3caxzq3qk+iApwcgmyjiyLfs6FxSxmsRVO
         3TTqJAmz9WWXX8yZrh5v7VxnmkonoD7Pykmi4XTctSdhIKLeKwCcC1hhNP7l2VjrBgu7
         BKGE3YhNoD6eunfDTM/1Ho6C1t9vXFuieDnDTUOMr0VZ7oLen3EYD+jwJny+cGF8YPCR
         7bDw==
X-Gm-Message-State: AB4q+uHfQcs2DF9/+sVAbYAWWM+DuFhkQ5+wzxoDitHaR180NFcIczXe
	Q5cSLTBukIgQ7eDj+Z/yQxHQlSLBZNYebG86zIfkGQzUPZIFgib8oT/8d2sn3IeRyZw=
X-Gm-Gg: AZFdTZfm+iy3B9lJ44oC77KtHlN5iZ3Z3uCG9p/wIXOyI72+RuQKTfrcPQxu18BhEPG
	9Yq2ArdqwA6wGwnswg1wdVOEwhpDlQShxLs3UEugqEy/kep2Yrah3lMQIQ84v9jLxbnBMlh6Q8A
	GCIwj/hPRkThkvWy8FhW5kFCnuQibpByGmaE+T2vMlDH8+fZu2NlkVFOOsqJw6lhQu7CGGdneUC
	nCT6bkxm6ymC5gJCjzZkuDbHIrWdxwPf17t4fQY7NF5hUoOy31qdWhkgYijsLFdJN2mr0kb1yKt
	mugdvj5JJFuCmTkNri4xLPASuG6cf+Rq08QeiVuu9saMfIqGMBZMjVE4URjZcf0zNiBjU/vw75H
	k1YIxsVoTlYU0HWnwvQLG+0aCGFdyjjhFwsmD1lnFXg8HpPwXFLwiv7Of1vuPsolnCfM7RNpOXm
	KvX/Go3IJCkDySN6GbPG6+T22xtu1Zh2tiTFpVO7BT6tY/wXcJJU8yBV0LS3SMsTUjVUCuhBD4V
	BeAFV3E7h0EUs0o/lZWs28KFL+QY589fSXK+s71HX9V2LiF/h1DZOtXywDJItFe7J7cMxeZR1sN
	HNL7ljdvRZgBy2RpXQy+NllTZkpNGeIWpnNQtjC8Wq1H3KJ9THn0iT9yJ0R/IF5HqQRUIHLFQh1
	DVm1szpUFJPyeQ8YK6SICGKQUn2mg7TvjYxWX5oND0MIBhOEfFnTgUSxX8s5oqonAw/HZE3Wvq8
	DjYz12Oh46UoSOR12N5hCJLVAvK0uHkC9sSS0QsSFUsSOluhSflwyEnbhREe9Y7K2CgNYAr/xz+
	UWQx3tOAokCrazh2vmT7IJ0duUnGQT147OIi7UZ/k5gJuRxqYu9+SOWsxf1firjJtuVRGD4R0Ir
	Nr2YePNiS3w0fyYslw8bnI9V/w==
X-Received: by 2002:a05:7300:8cac:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a40aa3ef6mr3217066eec.14.1797348447801;
        Tue, 15 Dec 2026 07:27:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/6] python3-pytest-env: Upgrade 1.10.2 -> 1.11.0
Date: Tue, 15 Dec 2026 07:27:19 -0800
Message-ID: <20261215152723.3934674-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134482
Content-Type: text/plain; charset="utf-8"

TOML env_files entries must be strings, and a missing file or empty
path passed to --envfile is a pytest usage error instead of a
traceback.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-pytest-env_1.10.2.bb => python3-pytest-env_1.11.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.2.bb => python3-pytest-env_1.11.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb
index 63deeaced0..ae2359c21a 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "2f069bf77b6924ba7c70b2f9bccf51d76220b924daabde09b2e836bae0befa53"
+SRC_URI[sha256sum] = "b81ca08112684f94f2220638ed1c3799164c352acb6b4c6e22005390e164fc7f"
 
 inherit pypi python_hatchling ptest-python-pytest
 
