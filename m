Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53140.1797869138322176152
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=eBkciFj1;
 spf=pass (domain: konsulko.com, ip: 209.85.128.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so10983995e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869136; x=1798473936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhujy6P5wFskN5INQ5s+2WV814TL20c+0TqxZ7a9XN4=;
        b=eBkciFj1OGBvCOELbTAJDjJX7t/86oAjID7ieNuMUzHhBI2y3OAeOWKQKgfXOP4tAi
         WRPQzHeaLjQFgNZDSqCTs8LRE/dZtH4L78/gKLNjPj1tEkvqk2iDCiJ4OqhkzZbdTO2q
         9+ndFDpR2hdCWxXCzJn5Jhz/o5m+wkCdWcYsc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869136; x=1798473936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhujy6P5wFskN5INQ5s+2WV814TL20c+0TqxZ7a9XN4=;
        b=ZghJdJD3rjG4xktaZv2TnuIUPXW232UzBCHFK9FAVXrRrofVv69o0/QHB0kZu3BW6A
         3XnvqMHmUGgEmQc6pr/UQMChjdBMjKCkrV6Eu1Lhq6mXieqrquAw3KJPKrZv+o0zQuLH
         9hEpRRvolw52+ObE07KCDBMP4X2psv0LcneF884dE70ghABOGpzpz8hvExpVfuU1KthN
         6hvv3p9mgPKvpY5Wpl0v6nFzlQfmPtvOWq3Gb04/KiZI0Wv4gFuHY/QTrhy9ZfubCmxu
         YjSNH13NhKxgnpjkwPRyWMD38GD9HAIxCwRN4MixGPwcA1xzTNxseblYjQd+2bjBC2LN
         j/dg==
X-Gm-Message-State: AB4q+uHagDzfSkUvflpXoBerhPOD81US+1zy0sg8KT0Y1Bkbc5xQfPJA
	OyLY4MkRrYLU5CFdabi1vJo2j69dxq9C5v/28NZhzcLfoeSoy67dKG3iruNXeG7ufWamUyyvwHM
	z8n868To=
X-Gm-Gg: AZFdTZfHIGvMXFvjdJ7Ogt+qdT07ufd1buuShPLMNJyZ72YdkUdenRIXQpYRgIB5crS
	CxcZmVGyKwmKhK4O7ZOOA0fc14Rpte1PhZS345YqI6WIeK0mW65Z0FDHazHdRllbUVRBQZnwiys
	WhQBeoRpgQL7Yu7PLprlKzuRtK0IFhSOAZLjYd2w6Z5C3yb0Gvv+TD8dJUwe6HHkLu6jz12h9va
	L3hfdGCHAeVYZObnD+QTwK7/CwwgFggptsfA8CLPO8WqKx0dwAT/K7yxmHrjVKcuMfLmxSXjPiM
	oGtHRZHPswnwxRYsQYaHfrepQ3FDVrfq+WHJqDMhP85Huxa6LxnZb474Icky6BzM7VTZXejiOLb
	gaQ8clUdext+CGUjQym1i/QcRkjRhI/skydWc8nPbpUq2Dip05gLlACzvLk4xw1cX4ihl1sKhm5
	QdDyW6zFMCD8laUovEFI6mKfRR8aHgN+zE72l+YMtZG4Anx3oZ2aCc2QpPq1H+syw2vnWOkF1Md
	wgioLoqrbEvA37CT+FmMIlk97VM6ganWFwcK4OTUu/CqyO8BSDRXq8fP5JfiLfv3P8MieJdwhEx
	dNh5Mcnp5B8+ld9ndre0rZXoflE5mShkxh3MwpLJ+xPrKbYDXi/tITRwbnSXBQH8EY2W2Hso9h1
	mKv4Jg91jYikhjMfl3BS4PjHQUH/+u3y2bqA5lchWet9RTe/kYsfBYnCCHK4/fEc4FfXht05el0
	0=
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdb256f886mr134202785e9.27.1797869136624;
        Mon, 21 Dec 2026 08:05:36 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:36 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 4/6] mpich: Upgrade 5.0.2 -> 5.0.3
Date: Mon, 21 Dec 2026 18:05:29 +0200
Message-ID: <20261221160531.164329-4-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221160531.164329-1-leon.anavi@konsulko.com>
References: <20261221160531.164329-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134787
Content-Type: text/plain; charset="utf-8"

Upgrade to release 5.0.3:

Security fix: GHSA-f4h5-53qq-99fr

When MPICH is built with the ch4:ofi device, creating a dynamic RMA
window (MPI_Win_create_dynamic) could register the entire address
space of the process for remote access. With some libfabric
providers, an attacker who can reach the process over the network
could then read or write its memory.

Besides the security fix, this release includes:

- Fixes for wrong data with Fortran 2008 array sections
- Fixes for MPI_Isendrecv, MPI_Isendrecv_replace and
  MPI_Get_elements
- Several RMA fixes, including hangs, crashes and early completion
- Fixes for multiple VCIs, process startup, Hydra, PMI and ROMIO

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb} (96%)

diff --git a/meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb b/meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
similarity index 96%
rename from meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb
rename to meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
index 6e939a0085..b06d909476 100644
--- a/meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb
+++ b/meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
@@ -6,7 +6,7 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=3a296dfb961b957b0e8adf67d8478d3d"
 
 SRC_URI = "https://www.mpich.org/static/downloads/${PV}/mpich-${PV}.tar.gz"
-SRC_URI[sha256sum] = "928c2f18d350a91443fe8024ad01ce2c6009e9c551e0a73e797fc567f119137d"
+SRC_URI[sha256sum] = "918238f0f68360f4b101138fe83f458a2b10851403de45f330b384acdfc6630d"
 
 RDEPENDS:${PN} += "bash perl libxml2"
 
-- 
2.47.3

