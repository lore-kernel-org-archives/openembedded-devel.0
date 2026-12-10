Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24116.1796918688157637444
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=dssS6VAU;
 spf=pass (domain: konsulko.com, ip: 209.85.128.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso3313865e9.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918687; x=1797523487; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6FCCt/jYnL2qzJaB9+FimLbFtFnwTsPiJrp6qzXyr4=;
        b=dssS6VAUbvnIO8hZVBfet9yW8cHujfScUOoutzYtOCpzN3IUDXu+Oraw5YMGXqG8P5
         DtzqmL49LqucwQVAOlrUzzCNoSpnC2YsyjYZVr6BWIgljVqRe9f/wOflv70nq2U+kpKA
         BI4CX2OWJT26fe735sZqggPzg/gHW++NTj5JY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918687; x=1797523487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6FCCt/jYnL2qzJaB9+FimLbFtFnwTsPiJrp6qzXyr4=;
        b=MVz8TUA/D0vwQnDG4R94D2W8rh+M9CUNhavtXZQRBt5GVd/oYvgTjuRjqirbsdtfZ3
         MqlTz7fp4Kylvs2cOWB+qCYQD6VvGKuWcgj7m9sxUCIWptKqkXvVhzC3tXbIqdyQ+NsT
         mLR7SEF1BoUoqbNLR6S+rA8UX4saF01/84FfJxnBFQmZ64LC3qwjh8ITMbU5hB8P7mav
         IXM/UU5NiCe5xBKGlOg0KhiiUNK7s6IO9nSfb/CvbaJw91jsA4QoUWZs+W/fqRj/++S+
         2HDf37ydBfqot6cBNSGImb0ryQZ7EX10R+NaZDlJh4qVAufY/4G+BaiolA/oCTxbiDzc
         DJhA==
X-Gm-Message-State: APuU4Z+OY9o7AXciZpNDQ5RSikFbJeTDPJavIF/0wHlCABe/rXnu5aK5
	yzZS7eN/r/2MB64OvIg2J3TlJK4nIuvmvi+c+lYZ+JoAazd3KbKA+4wWEWBUb2EKCjEKOw1cA16
	gdrjX
X-Gm-Gg: AZFdTZdbPAI5iiAkv8QDCAhxloIO4VBG9ht0kwCnm3GPcT3HhA3emSegXAMTB4K2/4/
	4qIJgexRAj0nQDpaxiWqRQv/cxUzvVFKOMRHD+u9nkA25m/yZVjgxU+gKJB4RHTE5+ng3axyUNX
	vdsSwogbhYRXH7Nj7fjM+acPAe/c7GpcOpEoK4GOrE2EmSbyMXFQED1JXRIT9exiySgQfsYCDTG
	FUEdewFMik6ddL2S6qNtYSuXl/mCWTAAT+pQTPH/IrLFh/Ko0UnFDt5nRx46UKAZGfYbrjtXe8T
	Yx4row7gVz+6KOLytUOdRmABK4EjK89Ke85UImx6wE1cloxCqQUVNEAHLxFOmdazCrFQRCrgT3N
	bGlA3eFNBfyFxdUEbUbBSAqkGAYl91DxnfLUq5DKNBroblsMxNIieb33zJPfr3YsoFo4D25RWQA
	hGVB4CIbVFmjqLg9beP+oFHoDwJNipKlzIBjmCBcQu6grBPmWH47HAFN1Aj6HK/CSGuriX8aIXH
	gbiZdQPFz/lXsYIKd/BUOYDN99RD5YJdlj01vkMPPdGIPy1ZNPFWFOeB03vOwkqn+28D+axZ3c5
	k+50mRTQvkLyVpH0nmkldxV767A5Y8Lc4Xf8B0z7A79wzSGRUe7123PM+Ym8RMO8Cjd1ds9hG5H
	Wy1Ss6m92T+BoB4k/93c80N7rRnx5htfVmmkY+BSpnoThw/E7meFvrA==
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr117289745e9.27.1796918686838;
        Thu, 10 Dec 2026 08:04:46 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:46 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 4/6] python3-gammu: Upgrade 3.5.1 -> 3.5.2
Date: Thu, 10 Dec 2026 18:04:39 +0200
Message-ID: <20261210160441.1619112-4-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134313
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.5.2:

Changes and improvements:

- ci: expand binary wheel coverage
- chore: release 3.5.2

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../gammu/{python3-gammu_3.5.1.bb => python3-gammu_3.5.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/gammu/{python3-gammu_3.5.1.bb => python3-gammu_3.5.2.bb} (86%)

diff --git a/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb b/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
similarity index 86%
rename from meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb
rename to meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
index b312b7eb05..c25a75ba56 100644
--- a/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.1.bb
+++ b/meta-oe/recipes-connectivity/gammu/python3-gammu_3.5.2.bb
@@ -11,7 +11,7 @@ PYPI_PACKAGE_SDIST = "python_gammu"
 inherit pypi python_setuptools_build_meta pkgconfig
 
 SRC_URI += ""
-SRC_URI[sha256sum] = "d6082d685983d898f9ab6b401b96a620857bf337bf07e38b80f6b8ab08fe459a"
+SRC_URI[sha256sum] = "43a3af154e9d06b5617e9ecdfa14cf5e1d399043822f8b385244b45c11851b13"
 
 DEPENDS += "gammu python3-packaging-native"
 
-- 
2.47.3

