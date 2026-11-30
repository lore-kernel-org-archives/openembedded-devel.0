Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.40147.1796066815825030014
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 11:26:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Y5zVvv+T;
 spf=pass (domain: konsulko.com, ip: 209.85.128.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso77619075e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 11:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796066814; x=1796671614; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOqw4m/SWl1uuzIwCjmD3g3yJZN7kZyUcP9t+2w6WA0=;
        b=Y5zVvv+TwVN4655wqBtd8L9PsCTwSFjOm2SlIIfGjfYGkGoFP15uIPIdTgmT/AIXht
         3gCaxDvLKkLUGM//b1ZwPjtZ1rjoxCBLshgWJNGut+u+XYZ0HKAtqzhTJTI/HAuMSo8d
         u2YW4D0SttXFbv3TFw+5teskDMvagPIiXFvZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066814; x=1796671614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOqw4m/SWl1uuzIwCjmD3g3yJZN7kZyUcP9t+2w6WA0=;
        b=H3WBV9/vs7/GHYaxtCzprcDKT05BtmuCjoUSVmCVoMzwR3Z63TK+xPGGyLZOXmvXg/
         pLt1rEPie1+M2mCIetD7rVz6TnKPGOImiMW49v1F1ONtUscn3d5JgV1JAAHrS1NcGtNg
         m8e5lKZGysMn6GN+WHpTM2+M/RZISxlP2frz7aUyI0CBixk1Xfd2rINSFqlEpUZNSRjx
         W3zSishAbpgKn28dA2+S8y2mwzNKStoImTw9TyVG8wgu369G1xzb3+iHWo+wiy44nBNM
         uzUI48FgToAhzzdLByZpLqXpH/XpCe6IhN085PiPHfJ0Uh2KQp48FoCZEkmI6YGnFyZP
         5ICA==
X-Gm-Message-State: APuU4Z+LoE2niZSNuKlxxopE8exfFgFUJG7DoQaCZZ/oiquWR5o02BMg
	ektdtQc82ypV46B+urKRZaokoIvuVjW9cNL5GTsJykFcGIbEVI+raQC9G7nql0VnoWWwGky5vh5
	W+bGU
X-Gm-Gg: AZFdTZfvCz9dj7rMV5MN7UMObHfBLD/H0Kwti4D2gxBXqZwVUvWEEAdlctQEUkvXSzZ
	Mc/zg2RW0wwCoAX6shkk/W0gjx8Jz9Ed6uFo+1IWhZB0r+GZRWW6/1woycj33fmyhN11e1vsE3q
	h7VHIpCAAPYIfO3+bnFMA3NssFZQm+QHgIuHaV47Yy2yzUdq1R9LJ/4A3KBwv3gqU3onTJR80yI
	jQwcHAj4vcjvQUT9+QZZLjG0y7Zggl7dhPZQs34oQAqXoU2Nk0GOQGvgW45iM5Q8Gp6KPK5Sqe+
	S0WrWpxzgQq3gYLhJUp1NCdrUowJQmro0UfTEM0s97zz1wgQpbG033Zw6JxsjmxUjb1ljIt1roB
	K+wKeiIXE2qVkArFI1HEDgwp5xmRTV1vgtI5j+thtXiOe8WoTSSWHgRvY5U8lEqcpCVgRexi6vq
	8MUXUJmWYhVMCHw6Si7JunUa48a1XHz3NzjvsQLbvOA0uBWkb0xHvZaMIHOy330fCWUCnIQ5GIb
	8F0gm4cLe0uZLrppHxwfgVGTrUwGXbbM8v24hQHcmgMnR4K3j5zGsAlcQFaR7iClW+o+NeT0tXi
	dZp3fV2lSxSD2a7aVHysvV0KfYyyCIj9vz51FY7M1ksfe2jBcgnjwL6b0nGZIWBpUqWEst/mdAo
	HBIXtTd9T/YoJch+vNSUOeSVB1q33blABHMpSfujloDvE4Yr8ZBb6LQ==
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr695665065e9.20.1796066814161;
        Mon, 30 Nov 2026 11:26:54 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1017576645e9.12.2026.11.30.11.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:26:53 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 3/3] python3-cyclonedx-python-lib: Upgrade 11.13.0 -> 11.14.0
Date: Mon, 30 Nov 2026 21:26:49 +0200
Message-ID: <20261130192649.2042324-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130192649.2042324-1-leon.anavi@konsulko.com>
References: <20261130192649.2042324-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133592
Content-Type: text/plain; charset="utf-8"

Upgrade to release 11.14.0:

Bug Fixes:

- OrganizationalEntity equality, hash and sorting consider address
- Handle empty CVSS score tuples (#1087, a8813a0)
- contrib: Raise FileNotFoundError from
  ComponentBuilder.make_for_file() for a missing file

Features:

- Add correctly spelled ExternalReferenceType.RFC_9116

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...n-lib_11.13.0.bb => python3-cyclonedx-python-lib_11.14.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cyclonedx-python-lib_11.13.0.bb => python3-cyclonedx-python-lib_11.14.0.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.13.0.bb b/meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.14.0.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.13.0.bb
rename to meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.14.0.bb
index 4753915e1e..8ae00a7695 100644
--- a/meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.13.0.bb
+++ b/meta-python/recipes-devtools/python/python3-cyclonedx-python-lib_11.14.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/CycloneDX/cyclonedx-python-lib/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "f347c0499befdef9f8265fecc796907c1cbe211bd7d94f576e1596a70d040c36"
+SRC_URI[sha256sum] = "c8b4bf9c27c560e501b2070bb3f2513b653d65351e8516ae88fe3788efda30b9"
 
 inherit pypi python_poetry_core
 
-- 
2.47.3

