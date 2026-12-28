Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25731.1798440326124762007
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZaY1C/HU;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so8907405eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440325; x=1799045125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VpCo4/W4PZWUKM52Z6OOo32peXrx9+CI/jo7IhEEkus=;
        b=ZaY1C/HUsAs1ytJrbRY6ds+G4EUYwosGKBcteOcdU/CThKew4+q6FD1zBtH5bZs8XZ
         cFCjZyC420LhRtDS/O9UZvPNx0vaVS0sF7IRdgxuDfOg49l/U4izgyYiboAdpf/nOe3z
         /jLxngQ7/nfXZ9jLX6C2SX6VH5TilF4SnjY329ldamDFJdwXAeeTyj62DXtLAKiXwtcn
         o2/3P1IgknEgFYn9Qeob/LjKP5HlZvQx8cheGjPTNC3EYQ0BjppvUG4LaNsyWQlj9xd3
         gA/A8hxONtkIRthNLHlwmAuN8GstV4jsgVCD1SMx3IdPp2ta17ehWU45G7Yz9eKUsLgt
         P2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440325; x=1799045125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VpCo4/W4PZWUKM52Z6OOo32peXrx9+CI/jo7IhEEkus=;
        b=mmpyIaXIbcdKBC+2qIWhVgsXg+GPB+UpwHAqSeMfjrnHd7uVxHTwbveBEPOAeKbSRp
         aja5GYO24kuWA6BI/TZDYcrJ786fZ2DT+R701UZFma0vZWSAT7qCFpkB4UjoEXDeSgjf
         DmKNbOznC3WHq4HY6csNM/OExmN3vNsu+J36BIA1tbUPrBwmPQ6nGHeJQsbDH0t2odVt
         vazAikoD/jWKsu7emEaR7Fdhn2Zu60g0i6hMeMSTv+k5ohzOQal99llRoRnuqdV5+dl6
         LWi6Bekr7UQ3Du+ScvHcc2ioMNM87nsNDCOBmH5VlXPzv1OBIzW5qnbCFxPKM5HFRY0V
         JGLg==
X-Gm-Message-State: AB4q+uGQ5ySZfELZPToZbNpo4CBIS4ULLNbesnhCIRdv4r1hSl1x4PTb
	UKhWBu43KF2W/Ctmsnst2yV81lJRfBBhFNy97UquwgqRUfaBl8kXXqQaAyXL3JjjGvw=
X-Gm-Gg: AZFdTZfN6z16jsLDHLrDj3dCOSRFKYAMn9XoHC0JbccSKUZwVOvWepyiOEleGBso7ci
	LHI8lUwWFbStsPDK7EqpQMJrvCg84YY+1p+W+neu8h/pMIWu+Vb0u7k5RQUrU3cc9POF8vu39bs
	zw22aV1wBjLa4bcUVe5CL710cgQjrNAznnfc5O0OFYH07P1UQlq4ywVnduwae9SWyZf2Ca7GhU6
	1FbpDjF111VYjUOqmx9kWtwMjOlCtXIab0h2ami7fI0OTNttMJ0Bso5QKwgpwMZRPs0YUBVf8b6
	A7fwjdsCv3p1uQpKvZUisIE2sJCMNm9RbqpWXr6w/HtKYmxiqLKNonYmHYd6OpSmiCO5qJPfKdR
	7OWFDYUp7rAlPcjlzvZ+eSBYEDSs8ySoK7l+wy5GmnuNB90S/fzx2ZJhgAJzKyTtLWfBOd3lNtu
	6HNwR9YCPY9ot/a94522iO+Bx/vvhbh0d4w7AkEnV/1f1Db9tnlcGTWZcG2BrFvqwPDtl2A6iv6
	nHaBsQLni/ufjR5sFzE4u43gbod9GG/Yz9mNpG6cVadjDewF+5r5hdANyC95SCt/1IHun4Vtv+V
	U2d7bhLoDpUKyC12kUBdVMetlBeEfgzzYd/hTwVKeIzx1oUVeFVwKc2FTGcUEF8KZtp5O36GbgK
	Ui3DyfAYigWR8bMp8vd9w7tCsAFgn62RFsYBcmJLpok60iwlvZQrLsdghvbaiZzlJU2WiLWiMLm
	Jiz200J/YGcDuD+OT310e0B+QUIFurw5eOcndimPPNu5dP345B99KxuIm5BvCmFHxIJYLOFadVl
	6RabVS8qwEwBdFcUlWeRcFqyBcolu2OLgIO94RE5+PgNx2PLwinB10QUnE4QjEXOakvqe4MabGx
	qZRGOGhABLPl4uRzVKZBiFJazg==
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr29425385eec.3.1798440325425;
        Sun, 27 Dec 2026 22:45:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/5] python3-pyrate-limiter: Add the missing native build dependencies
Date: Sun, 27 Dec 2026 22:45:18 -0800
Message-ID: <20261228064522.1121585-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
References: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135123
Content-Type: text/plain; charset="utf-8"

uv-dynamic-versioning imports dunamai, jinja2 and tomlkit. Its native recipe
does not pull them in, so do_compile fails without them. The other users of
uv-dynamic-versioning list them in DEPENDS as well.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-pyrate-limiter_4.5.1.bb                 | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
index 9fcbeac973..9395da8324 100644
--- a/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
@@ -10,7 +10,12 @@ PYPI_PACKAGE = "pyrate_limiter"
 
 inherit pypi python_hatchling ptest-python-pytest
 
-DEPENDS += "python3-uv-dynamic-versioning-native"
+DEPENDS += "\
+    python3-dunamai-native \
+    python3-jinja2-native \
+    python3-tomlkit-native \
+    python3-uv-dynamic-versioning-native \
+"
 
 RDEPENDS:${PN} += "\
     python3-asyncio \
