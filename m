Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28775.1796028525788563380
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DK/CMcfB;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38644aedba1so17199695eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028525; x=1796633325; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tUMy6GLc4LPckpmwjjWStpbvXOD1Ox9y3QJcyEjdMfQ=;
        b=DK/CMcfB5/Xt+r6gP4ATigwzGN3qgH5HxnpgAmERGkZuoUoJqaj76yjYwVpRzGKd66
         fxa1QTE+rQHyjz9knqmX+fQcrKPZjz4HO/iP0RmZV00R46BseYL8GHSlbo7v9GX6xZqX
         JirXM4GIPLxf22A5A3wH1256i7TR5wal0I/cV8lgfpjyQ6/J4eBZRiuADek5K49gHro1
         iij2IY6euCMkwretBJcrgVVhX/K3brCpOFbUJVcSK/ZaDdYsnjDG23Dqf1y3ggr6CO+v
         fr0txlUaqdGfVEfWoy1ZTB0777itrVECABMvVnrFPRCss+Jc0w//dh3kEeX98rCdvBhw
         DUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028525; x=1796633325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUMy6GLc4LPckpmwjjWStpbvXOD1Ox9y3QJcyEjdMfQ=;
        b=gkpzIxrbPIJsJRTNXco8Scl01W3fClCP8+E5UY6MXI/LpB4VXb9EySkG5T4AuRdo6s
         S9QOH6m6TCdjYXest6RCB/pgtPN4vj3GciFynFSUu6Ovy86UkehQQ44Zy3uj7SeM0nS0
         P6CGjQr1N3HFzUMdJhK+jsgQAqisu6iCUbFfg2Gu1GgoWm1Bu6Ozwwb1Da8v+jWj5Kee
         2EjnIoTjftZl9Chl9BqFX1R28ULEkXMtSmeP6nqoY6liuk031V4iI5fR8WqdlaiK6xpF
         KVG/MNI+axAWTCmC9O1XEKkILyg+cZ7KscMlw/MQ5+LVttP2bEVKRYJ1mys2Xj2NAEwJ
         spYw==
X-Gm-Message-State: APuU4Z8op/GPXD54frdulrTLWHiijvOZ5aS27ThxKiNVLULs1irO5Sqc
	6NeUCb7pgujw7HWIwzqC3tx66sb4kcCG/HVkoVSiYWtl8NqmESE5KU1/6SWEqzcW
X-Gm-Gg: AZFdTZcZoQDtU1lB4kLauZssiTSz2BSFIgQ8wHQds6nTU9qcVYinwypo22Pzq4mQeD2
	pTXx2iSQrjVLqFqIl0hNKf18nVcM0wZjE+PHFdbr6QVByG10vgqDqgmRTC47A8NI1sF82gG9RF6
	dYb0p2M+ClrWsRp5Fi64rQlfAcggHw35Ou3PtXjxpiFYlAgW0HYEdAJU9ZdeXv8AHmapg4ARo/I
	iTesdhHBJa7krGqTUbZfoxRLV1d5dX1g648XZ94pSdS41RPxOrtPB1XzQ7b22CrdrWMJvyHsFnh
	qI5nulK1BDKZQhUZF8fFSkgvq2GPIE482nfXXbDg+d5R9C59A7Xvk2E6FSwHChfKhQ3dYbtknwK
	TMHAHxv0lROt5pz8MGvF0lwxHjvO4dEaSLrlN4qmFmZYsw8N07qvBxZYQSYfKVOXIy0hjpPVme0
	vjgYIYnjoA/sKwVEbxf+PXWWtM0VndjjY7xO14BTFdUqD/FJcNKBCOlKDjuLypnFW5Jxbwjycbq
	4y4JwjoBPFWihNTVCTbKb4KuJ5tPk9pGFqVOIuk1Z31pO+W9UMWr7VPTDvWAyDk1SP8ceccy5pd
	FpVbiIGUMLFsVMmrye1UOG5DcSRHdigVTKvU8uYopudPw9FkCRqJRmy7trf8OBBX5+Zz2JD55Ke
	UvtwoZix2/tlZHkEiOaTwOtjhbvTAaNUyhHcKd0Ucf9aFBQis0ai/LhGdayYxBbHn2d2zH6M1LQ
	KCMVxBaviet450C6fbJBDUfC85Bq290OTncaR0MomzSdPY6+ZuSvv+5neL0CJiUO4T1GZJfAQlF
	/R1pB9GEPw6I5FLfq9DrCOxYGbquQ7B0bUKSXjMwyaZ7aOOGgaR2nQuhC88tO5byHkBYXLGDN06
	Uwcw
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id 5a478bee46e88-3856c5b58e2mr33522163eec.3.1796028525119;
        Mon, 30 Nov 2026 00:48:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 18/22] python3-feedgen: Add recipe
Date: Mon, 30 Nov 2026 00:48:17 -0800
Message-ID: <20261130084821.1501209-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133528
Content-Type: text/plain; charset="utf-8"

feedgen generates ATOM and RSS feeds. hotdoc 0.18 depends on it for its
feed extension.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-feedgen_1.0.0.bb              | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-feedgen_1.0=
.0.bb

diff --git a/meta-python/recipes-devtools/python/python3-feedgen_1.0.0.bb b=
/meta-python/recipes-devtools/python/python3-feedgen_1.0.0.bb
new file mode 100644
index 0000000000..a887a260c0
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-feedgen_1.0.0.bb
@@ -0,0 +1,16 @@
+SUMMARY =3D "Generate ATOM and RSS feeds in Python"
+DESCRIPTION =3D "feedgen produces web feeds in both ATOM and RSS format, w=
ith \
+an extension API, including the podcast extension."
+HOMEPAGE =3D "https://github.com/lkiesow/python-feedgen"
+LICENSE =3D "BSD-2-Clause OR LGPL-3.0-or-later"
+LIC_FILES_CHKSUM =3D "file://license.bsd;md5=3D3628f96d4fc9f9324229327fc88=
c5ebc \
+                    file://license.lgpl;md5=3De6a600fd5e1d9cbde2d983680233=
ad02 \
+                    "
+
+SRC_URI[sha256sum] =3D "d9bd51c3b5e956a2a52998c3708c4d2c729f2fcc311188e1e5=
d3b9726393546a"
+
+inherit pypi setuptools3
+
+RDEPENDS:${PN} +=3D "python3-dateutil python3-lxml"
+
+BBCLASSEXTEND =3D "native nativesdk"
