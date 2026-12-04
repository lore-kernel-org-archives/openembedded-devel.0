Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3754.1796409178673002922
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S4kwKl9Y;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1122392c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409178; x=1797013978; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RA4vXWwe15VNC3kuYQNBUChm6OlRHP0tnFnxWs4+46Q=;
        b=S4kwKl9YFnC0TIWq94z5CCFzb/a1/Cn59wnzgqosKxCPxsDUWxkF/EsuXxVoTKxytQ
         NLNOvGAgroCjE08SEk2yd7zhC1flPZgyWErw5s+6xI/ZXThooaDvq4s+4S6Z59BpOoJA
         jEKRWgRRlRwlRV6OyZtvHLgmXD3iv5DiBSYeJA/T2bVe8GmQQxqfljOyKo3zyb0Dn/5J
         dnj6fZsCtiHAW6U97UA9xYAQgn968EhQKkwi5bQbD7KChwdGRgnj0HilZhjeGUqUvKR3
         475t30KDJ6l3gpeqPI96Pk2vgAF3o3fCEvPw3zdTikGwZtZPwNynIShRi3F9ZggMMTyU
         iTQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409178; x=1797013978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RA4vXWwe15VNC3kuYQNBUChm6OlRHP0tnFnxWs4+46Q=;
        b=jLP6KX/TvEtwilzMbiufYfTYO8enQWIxW16KgZXfFdUhtDEXX/7OSA3b05kF3fI0m+
         Y8t+oITGCrAusNsF9kuLQ3JrwwuljiaBkZwTRfXkjda/UrfQ7BzKvVVNu9uKSVnd8Ujg
         VU4N0Lm/SjYFIg/BxV0Zv0eOq8quowLi5cD4KH9kr9pBa77qvoAFzXW6xjent6tY79J0
         0k+DI+/TyYVx0MZshiyz2taO8jtybijbdivLfbMY4LBWNjrsa8jzaf2S5FzMoC8s87Zu
         lIFbmtJcJqk2IS0Ox+jHITj8regmKb0Zv2kA121Hr7VE4XkePQU1tRf8epr3XWACnegI
         1Azg==
X-Gm-Message-State: APuU4Z+ffhynFwa6EKCsxLjA/Qz8K+6q2jBSabO1RepqLLanO7Hc97ok
	EfXQyH7kmKdP8dV9tJ5JBXkvVnDFaBt2zHMoynI8FcvK5OlAc0dgt4neFC9jv8Ev
X-Gm-Gg: AZFdTZe9kahfyKXBPUb6WdXUwxIM/TsfoXZcFRxSxUPinRDV8ypWO+67ew7QRMHcjSY
	VqMLYRiUaXkSjQoco6sQRevYPeMkhOI+DC9/duQn4PeKM9NNBkPLPizV0fAS0XQvJcELV4t58m0
	cKYp737d/sk9qxobyiALTFSU9BdtnUtu4inD+OWg0a/C5+uXbUGdgVn1JCLFFhehzvXYNiBP4bA
	2zAM5nBGlgwEawNN0oMuNWYD3n2aUL8VIpVEx4ODsynGQ0d8SkLiLAxQawgIbTSm+XMpqwNxWTI
	lyOCgTOFbobocXsvLi65YKNnpQE3eJLOA1krDRATBOqF+3lqetoozcwCRkuc4W5vswlKJ3UJ5ve
	7fvm7utupzWnvkohCz77fL5txEK8U3Dedes3VtHJQRjWPVtWEVOpMhAO3dphyDgc7wSSZPQsZFc
	oW2jbw3rB7gxYDN8YlVohimpX5oQk9oU2ok5qKRhIDfKRHHhTL6N9l5sAqazPe24GaPHFJN3oU+
	0e0AFksfdMj2tyVBhX3lbxj3H129IvQrVDgHb9UNXnMZ6fRt68mUkiyVwNFgFBkfyw/7eIvfMWU
	STgKbZha79ItEw4SQarDYxfyRjBadLgkK6he0kVFzSqKG1L1/mfcrw9iZI4MJWUh/wkPIX+TsMt
	qGCiPQ2crxzq4iUGG3YGadd53Zuj1kJVEb9Iob2BFato/aYlPPsVH0kBKwCkY/aAlprel/ju11w
	STP27kILsYcgVimcy0LWo3zHgbYWtWCBDtWfR4nPquTknfJQvNzVOW4uDUJhvwT3vN1E92Grrty
	qoOeHSZfsutem4G5jiCpZbdyGqXoS1D7f6Td6tkdjH4boDRJpMlE1PO2wuPSNEs+/Rydlt0faZj
	YOie
X-Received: by 2002:a05:7022:ed03:b0:1b5:281e:1702 with SMTP id a92af1059eb24-1b5d7272e26mr2569522c88.41.1796409178032;
        Fri, 04 Dec 2026 10:32:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/18] python3-mmh3: Upgrade 5.3.1 -> 5.3.2
Date: Fri,  4 Dec 2026 10:32:40 -0800
Message-ID: <20261204183246.546189-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134078
Content-Type: text/plain; charset="utf-8"

Fix argument handling in hash(), hash64(), hash128() and hash_bytes():
hash64() and hash128() honor a positional fourth (signed) argument,
and strings that cannot be encoded as UTF-8 raise UnicodeEncodeError
instead of crashing.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-mmh3_5.3.1.bb => python3-mmh3_5.3.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-mmh3_5.3.1.bb => python3-mmh3_5.3.2.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-mmh3_5.3.1.bb b/meta-python/recipes-devtools/python/python3-mmh3_5.3.2.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-mmh3_5.3.1.bb
rename to meta-python/recipes-devtools/python/python3-mmh3_5.3.2.bb
index ef15ac41aa..67656ad48d 100644
--- a/meta-python/recipes-devtools/python/python3-mmh3_5.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-mmh3_5.3.2.bb
@@ -8,6 +8,6 @@ inherit pypi python_setuptools_build_meta
 
 DEPENDS += "python3-wheel-native"
 
-SRC_URI[sha256sum] = "bd86d0c86b52332319d981d03781ff77811a29db544a69902dc06b5506bb3e19"
+SRC_URI[sha256sum] = "4a47b083ad7d7ae99a8bf0119ca9d5b8aa8d8b0e43d10e477ab90f7a3b0ea382"
 
 BBCLASSEXTEND = "native nativesdk"
