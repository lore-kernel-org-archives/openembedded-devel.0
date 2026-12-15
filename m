Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6884.1797372289937032005
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PFq7CJfo;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc28257948so12591455e9.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372288; x=1797977088; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFUmmnrZQeQTZ232/AbpOjohDPGxbnr9ZCpxRubZpTE=;
        b=PFq7CJfocPbuMB4/+8vSxlb31tnuH/lofJ184ohABVNu1IF9Z0vlFU61G9gd6iU3X4
         6EdqcIp/ekWAgkXVvSKjtlD94RDqjb445wc1c2ByFEamWZOHhuhjuau0mDbZpxGem2eu
         tnUw55j2AkgIh4SPw+5ssPKyaA7el4GMrJJX4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372288; x=1797977088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFUmmnrZQeQTZ232/AbpOjohDPGxbnr9ZCpxRubZpTE=;
        b=Ksqs0IXfT+OFC6XA+Ah2Ed8GcMkNLmdKHVtoQgcXZeQB4GKOzSxWJr8JJRJcIzSEtF
         FnViTdiphb6I/oak80/zRSsmX2Ac8IOIWtzVF7mrlQtxK3iQ5kZxZveGVB4pfMP1EVlf
         ++1Ugg6Gc0HAboXOfa9Vv4sTjsH/vT7K/W7pEZioQfKws0w8+QNjLp8lG/QfGrwqf8ck
         7nkWbLq/3a3hMpyz+7CaZsIGpahJCGVU+SKSbd+R5X7XMn1AEa+jReligCUDnfxb5Eii
         OW0DIFWdRC8Yl9lZaBJ9siXUwVqNJ2zazEqRdKkTzJ02RgzA5RYyfsH1lprtd+dSM6Yg
         QKbw==
X-Gm-Message-State: AB4q+uElTAOK7666t1mNiGynlellwWzg+5nPTBLkKihC2B13wxykxBoX
	ztg/Pn1O2R0KlpoGU2ubwjYWZCB2jVlOJ+at0yWOu6fVoREfMaeN/xYmtxayPde+pdve6Ez2bPj
	ijZPO
X-Gm-Gg: AZFdTZdmqZM3mzE3+nyqS0fhQyaOhiqIGBoHNSi5c6NQ1IKVc/UNBxedANTEd3dXWRW
	7/OP2rQtfQEyg0tUAHnZ6htCYnJOIDw0jT6U16XTS0iuygPRsGjE7CqT1oYiaNu1EoX/bYU7GDu
	tWXSDXrCfrDfyPyRg265yJqnz5pD/QWbKUrc99PpRHNzizzcxgtqGQGhg+MxLejWn4wEwM0mNPd
	5dP4SKd6ZohRLXODbO7MjK3yAw+zf/bL8i31Ba3sjCsYsqvDKeNNa2oLOWTCUr6ns7UNTUulHQg
	8PRyqTlLJYM0uE6KpR7SwWmIMU51o9E9lto0JdSrL0KEqBZxpx3sgZN6NnKk+4hkHaxOZEu8d5C
	GeqvBg+m1LuFq8Cbax8J9kuI0nNzOo7pfAjwm9BBXlkicY5F7rlcKoY54mvERQdVrhVwBo1X55X
	0zUFUwVcbDGWpFV3LveP8d+8gMFwsqR4+CWppnEIuXjXuLEPODUmxrIi1SdIjW0y/aNBgfLRVXG
	FiDJQ/eauLo1PoqO1NlKL2Br9yqsjfPtx/hNFtGkqADWCOw7nJkJ0IcD/WyJ44YJgTJZxfXcGnx
	WOMkPirveoTzKbaIjitruuD4q0ovKFoG0gxUBUHAkxsZ9sOG2ZIv+YuPTqUKMXajeEXLDbr1WF+
	qz5slhXqm1kiW3QlsegzDkzeSIlWdByTViZIdh8XQz6P3t1OYyYPSYARGFeO2a0GusSzloLlwLf
	w=
X-Received: by 2002:a05:600c:8b85:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd92d2d2c9mr10267045e9.8.1797372288572;
        Tue, 15 Dec 2026 14:04:48 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:48 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 08/21] python3-grpcio-reflection: Upgrade 1.86.0 -> 1.86.1
Date: Wed, 16 Dec 2026 00:04:24 +0200
Message-ID: <20261215220437.827542-8-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134494
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.1:

- Core: normalize HeaderMatcher names to ASCII lowercase and
  restrict DNS exact SAN matching to DNS SANs
- Core: support signature algorithm configuration
- C++: add ML-DSA to the default signature algorithms
- Python: clean up AsyncIO server callback references and string
  decoding

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...reflection_1.86.0.bb => python3-grpcio-reflection_1.86.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-reflection_1.86.0.bb => python3-grpcio-reflection_1.86.1.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb b/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.1.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.1.bb
index 7da0160999..9398ee6314 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.0.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-reflection_1.86.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=fe8c552b7748e45c00ac55ac0257f6c9"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "aa88def5a822544ce85bc2112a10e1629fe8a0b6d98b2acf9831501a013fac8d"
+SRC_URI[sha256sum] = "c29a0ef4531107241239d4c903bb2ec2046b63963802c917ed603cf3f431a3b8"
 
 DEPENDS += "python3-grpcio python3-wheel-native"
 
-- 
2.47.3

