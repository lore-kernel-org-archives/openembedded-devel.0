Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13708.1796875495001424671
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LbLXkQNv;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so2461385eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875494; x=1797480294; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pe2J+Y/tzGzmJ5PzZg6FxztD0y5Xkm7Z1jmLQfJFeSo=;
        b=LbLXkQNv9/JrX9lMpxRR3ZCH+L8Duq8rg9xZcum6jjuRDOnsCsapcfUBnlAhLxbilt
         bWgy2yI8vLZshHOFCr3NdzivvzAUZ1c5Xwpilz0jTLC0e+iDR+k8dLgHwpGMglncnlGf
         l3qWOiEdFKRqnElo/t5v+JpAjgJytYau5mfJHs/AD6zO1yq+GEa1uMSriLfQPgfyDD/J
         9VvgtigoZgFJpSpfCUsF/m/y9gI2J32SKRfUpCCESwfaSLZx5ejN1cV68mjlcM/XGa65
         2geFCMx84G021riJOPAcAJbsyr7FAPi2u3xa8fc4Q9iS49XzaYDbHRXnZB+mp9XuUi57
         zMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875494; x=1797480294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pe2J+Y/tzGzmJ5PzZg6FxztD0y5Xkm7Z1jmLQfJFeSo=;
        b=FWfqniUQDVvD3zn4iEPLTFVHv6dlPOWKR/Rvo+/I7HvFiCM/0JDT6z53OxNUB2z5Iq
         byolGqA/HOobTZxbicEeG3sAN+pBtVgH4+Ur0zApanVY76kzdlFDl8pKvTP+9QiqXZoW
         FdVty9h6a8ZTCyYgdGGXAQss4CCl+vz7VoF21U2oFJIsVF2AaqoD2DQdDuVHtKjEqzQo
         TWHBJ5H5CqrKmzJ3e8cuPqaFw8bNXYZ1+vz5ZHZAQFuSLyOIDatJoO/9WaSzeKthPkHR
         +DWZbC99SOWCMM3swMd1vBdwmQ0JwuqD45sglYch7cneesOiqI4cyuErgXwi1JA8Exeg
         EmSQ==
X-Gm-Message-State: AB4q+uGRKSpIekS2AL9kLPrwbbJMeJ5LBZxMnBPQOJPjCj8MFBHUmjJq
	EsDJmWuGhyOkTK/1bI1SP1EUMGYBUJGLLUx+Wp8SKZbWTlEQFxGp9Xq5AhbJBQH6AbBj+w==
X-Gm-Gg: AZFdTZclaXy5TZ71eoE+CW7+rcpuvjBH0JkFLDazEby4ZLI+pzxbzwPtwZtKW79WpFi
	2ei0zTDnHaqxsvZFjLHd3BpnKAVUSFkDFxntN+EmJPYOvp8X2gwIfBM4gJIp9Awx+l/dkQzuS/v
	GycZBlwmqIHo2sJszNBGanSu0EmeGZUtRY2lgzz9N3mGLuR/hDNIfb3yqdErYcvmpsvumelDea+
	ffzAVyCLgO7uU+gBHOtpt8My1HC5rHZabg+BNMohhoF0ZajV4S2urYiHX4FW6QxUy3jxvxvqOXN
	v7DpH7uxY0XGyYWh9xU93S3P5Z8BCanfvjH1PiRr9KkQWinv/tf4n1P/ju4Pd27rQwLJ1oQ9u6a
	ccWsi6HWU30GNY+p99KchRXWXGwKjidDKpJycIJuPRe9suqEa/VtZhxs3vmHRLsspUVcOa5xYsa
	yGhGAMeewxwOw7IVxNjJKzki0GRrKCzj8hcQqgzU4ndJa/CcnBnMV4HsKs+/xg1NHJjqOBODhOm
	3p5Tv3EtD5miA6NZNnO9TL/Mk/15293DWVeUxvI5xUH/Ug2hA+PAcHEZ67kj7T909lQnD7fBgLs
	ZxZE/FatKM7c6ToVoPGiUHLR8EPc/8LTxnSqv18KvR7jlem9Cmz/kybiN0pEVAEusuD64cET7PH
	rp2p48nUQ6ovMzEIMFOVYHZpgTZlyaICOvDEhxopuNJpfZbaF+Xcdlb6DFB8fsFzmeT1ldQbavP
	4s8j7aGxvObs0vsgy9XaKcSOomm2+NaLDrjNx6nLfaJlpd2p1oP4VsHeoZejUrJahsU8NftDiDN
	A2+1Us3S+htV5soWvnsZ5jbK7o1fskP86jWbFtdWPWTqL57pII/+sfYMED55sDIbHtdLyTbDhnu
	ctJz
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389bc39c3d3mr4608451eec.33.1796875494002;
        Wed, 09 Dec 2026 20:04:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/12] python3-platformdirs: Upgrade 4.14.9 -> 4.14.10
Date: Wed,  9 Dec 2026 20:04:41 -0800
Message-ID: <20261210040446.1701695-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134288
Content-Type: text/plain; charset="utf-8"

- raise RuntimeError when the passwd home directory is empty and HOME is
  unset, empty or relative, instead of rooting user directories at /
- place runtime files inside isolated_dirs() when a parent of the root is
  group-writable
- keep python -m platformdirs working when no usable temporary directory
  exists, such as on a read-only file system

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...3-platformdirs_4.14.9.bb => python3-platformdirs_4.14.10.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.9.bb => python3-platformdirs_4.14.10.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb b/meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb
rename to meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb
index fed83e0dce..59fb0484c1 100644
--- a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb
+++ b/meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/platformdirs/platformdirs"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ea4f5a41454746a9ed111e3d8723d17a"
 
-SRC_URI[sha256sum] = "c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60297bd753684d5d"
+SRC_URI[sha256sum] = "4c3da89ceb5c706064290a7c1e38bda618f8efeeecb10b738312a35ed6d9e2f0"
 
 inherit pypi python_hatchling ptest-python-pytest
 
