Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28764.1796028517797943060
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iPSK+AC+;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386cf1041cdso9001085eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028517; x=1796633317; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB3PgOndbW77aYh5t2iWL812A0Wz+X6R1EpMAJnFIbc=;
        b=iPSK+AC+10zdKfWJ+ULkew7cTSnCuyqvwO7JCZ520hT97CYNrLJzWnQOtvDgm2MATM
         kupRo0mKbBn+9kutfiCu0orMw7+7XDVhM0vFZvNVz+vjkS3xGGbOGHsmzLfsbzTujufS
         G1mbRnxaNLtl8bzxsmhTgE98R6m7V1R4PzC3ng+NRPTGqrqfVxDlex0YEO0mSuwU/hLx
         5+xDS1uh8D28H/RA+IIRmFfEX7H7yQaCA2HioM6CZ4vFPatHTxixFo/JBw2L77fPoLnP
         MetMPDBDvZb3JcHAxMqxSg0qBnLeRhSLzrTRGdeappYbV/nFZ3WoXxULuvsmFTldeVZm
         /u3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028517; x=1796633317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FB3PgOndbW77aYh5t2iWL812A0Wz+X6R1EpMAJnFIbc=;
        b=0sHcR2DzpfeU81hUOJKZUTFyAs6CkzKpWZD+cqabjm+oH0cQ1GVGeGaCDwLmrn5Woo
         wJnBGJe/fhHuuVlXmWz+2zledAlVDfRR9fcKdbOlROWGPLjhwOlwA2IkyqJqT0C2+YRs
         9suuMXy3Cfo1RomU00M/jJZpG8WLucL+SEdcHBVKTziwpWTqQHZILm97Jpb9Q0wz4Re9
         Tbq/ZhmmS5/PEaoSE07ekWHReD3Fntt/ZbegQXsowTR317GB97WkXeoRsh0fc0aRwWmW
         uIuabqdk+JozQtjGX3HlEAWPiho1h2RNL++GTegpiFn/k/Vtmh8ziLX+DdnRo12eayZR
         URLQ==
X-Gm-Message-State: APuU4Z+yIVDbo02C4xlW5JesnGw3GJS8PshlogDMPidimPgJPcDBryi0
	j3AqzRUkFd5/HHhFXEJHMl1UR0Zo6I0yczmj8+7e5qU7+MjVrld1YoMkSKxylrdV
X-Gm-Gg: AZFdTZd/PbRSeXM537rKJy5Htd8GM2xWDb02o+lJhXpen7BfAGGo5xn+EQZeKy2sBMz
	dqdlSv56Ih/DFCrbk7qxiPaH/0/sDIh1KaHapi3HAzKgwcIhKbOJTyE/VW/4Wj1W7Lp6JVM7LOl
	7nJrSGCqnrb6GfwtFQG8bckp8pZJ3N0Kqhww05fAg2fTedQHmwL60pserCnrFdA3Trz5tM8G0JV
	YTw37xXQM3IqkJpinceyGB9382Cq6jzi8GuBWL9jYbZD1R/mQdA0wZBtdvPTqdZv8rsSwGiPt3x
	AlL0F/e6S7L1TSjGBw2dFURmaFwZB0QW0sNTT4s1GrhAVcMiBvSCS3SoGoJ5y235Al52jhO8cyo
	YZdrnuQrsG84myUVMUlLze/qOxnLxARPb6zL1mFtDNhfwYhD/kXjke+HgNlz1cCG71D5BmuPmCf
	Xlw0OBJa6dNej0+71XXFK45yYc2E2VoY49A3j/raWpoTkAZFo3ZhwbnwuJsLiG98LE801ImO6a3
	MGbiQ4wBQKciBF7vn3Fr1JyzYkTHPaQr0XdwEJpIOR8CmUw/kAhHQ5q7lxXBPbcGlzKlr5SrGni
	1vvEfq686+RzxHDqGRAk5YXqt30yuVLEM4DgagJm3P2DIFT8YKT0/oSCxMx9U5wMM6TKEwMF+yh
	IE0oaRh3RCgPM3WQlCzuiE2EjYzSBz48yPoXkpUVimuWsgfTVxIGs0kF/XCjNbFgDsIDBLBzM06
	zBMXGUcY2NEe3FQvuUfGpx3Gfmjj0cwJZY8EULAKRem18m36v239CIaSae2uEbsj5K55pHnZJ+v
	jEEH7Znzq/0uLEEK4G58g579Q5C12DiPoFS78qMGrV8GPjqdwyfDXQ6TFVv8ZxrPz9PzJHdPWMN
	6aMT
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr24306783eec.0.1796028516979;
        Mon, 30 Nov 2026 00:48:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/22] python3-uvicorn: Upgrade 0.54.0 -> 0.55.0
Date: Mon, 30 Nov 2026 00:48:10 -0800
Message-ID: <20261130084821.1501209-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133521
Content-Type: text/plain; charset="utf-8"

- Supports Python 3.15 and drops Python 3.10.
- Removes a ~40 ms delay on keep-alive requests with --workers or
  --reload on the asyncio loop (TCP_NODELAY on accepted sockets).
- Fast startup when reload patterns match many directories.
- WebSocket handshakes that cannot be parsed are closed cleanly, and
  denial responses behave the same on websockets-sansio and wsproto.

The version now comes from the git tag through the uv-dynamic-versioning
hatch plugin; with the PyPI sdist it reads the version from PKG-INFO, so
add the plugin and its dependencies as native build dependencies, as
python3-httpx2 does.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...thon3-uvicorn_0.54.0.bb =3D> python3-uvicorn_0.55.0.bb} | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.54.0.bb =3D>=
 python3-uvicorn_0.55.0.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-uvicorn_0.54.0.bb =
b/meta-python/recipes-devtools/python/python3-uvicorn_0.55.0.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-uvicorn_0.54.0.bb
rename to meta-python/recipes-devtools/python/python3-uvicorn_0.55.0.bb
index e238c4a0ba..ddc2a5c054 100644
--- a/meta-python/recipes-devtools/python/python3-uvicorn_0.54.0.bb
+++ b/meta-python/recipes-devtools/python/python3-uvicorn_0.55.0.bb
@@ -4,7 +4,7 @@ LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE.md;md5=3D5c778842f66a649636561c423c0e=
ec2e"
 RECIPE_MAINTAINER =3D "Tom Geelen <t.f.g.geelen@gmail.com>"
=20
-SRC_URI[sha256sum] =3D "a2e33cbfaa0306f8e6b0c13e0cb89d7d7a2da3e62b90c66e18=
c33d9807b28620"
+SRC_URI[sha256sum] =3D "b65ae5f0f30cdcbc26a104b93d7d19723aa5f46fec3915a6c2=
47d5795449331c"
=20
 SRC_URI +=3D "file://0001-ptest-disable-failing-tests.patch \
             file://0002-ptest-skip-test_headers.patch \
@@ -12,6 +12,13 @@ SRC_URI +=3D "file://0001-ptest-disable-failing-tests.pa=
tch \
=20
 inherit pypi python_hatchling ptest-python-pytest
=20
+DEPENDS +=3D " \
+    python3-dunamai-native \
+    python3-jinja2-native \
+    python3-tomlkit-native \
+    python3-uv-dynamic-versioning-native \
+"
+
 CVE_PRODUCT =3D "encode:uvicorn"
 CVE_STATUS[CVE-2020-7694] =3D "fixed-version: The vulnerability has been f=
ixed since 0.11.7"
=20
