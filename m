Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28600.1796028520126374226
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aO+1IET5;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so19289744eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028519; x=1796633319; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QATvuxfPma2S6YHG5n3qeAaAuzobDaX/9+A3u0jkko4=;
        b=aO+1IET5mjUZOlD1kLxVBApB1TayuzSvasglDYRWU/YGTXPrOtHLIN8K+Aa/EbUsKQ
         bK2cU34jvl36/JNWu44kR1DaPE1E9z6i37dzx0k2BTO9gJIlxKU/lrHkat6OJap/oQ/E
         iOlnvyZ4m8pheiSvs9Fsx9DN/SoIDJfzdPd7v0U74T3EJY+ySMobve2bSyQ4c0Ih2+Ex
         0xpkK7AdKV3rLwI7N7MfNkcGVJ1h4PZtQv3x+bRdz3En25tX8OuniVc+3+1//eHt9EvK
         O6zeAU6KrUFXT/wsT70mZ0edIdWJmEFF+LHKgrmvKQCBgXdqazMkURX1Oavc9Tym4N+b
         lsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028519; x=1796633319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QATvuxfPma2S6YHG5n3qeAaAuzobDaX/9+A3u0jkko4=;
        b=DhmRxQ60YB7Qt8gfKjoxlYC4+Wd6s2nfiFfpxjrf+FFeA2YXsP4vM8QcHjCHSVJ7Zl
         43lZJHdqj1AaAbplMGhXA0EuSl5AWeD301o391QSmZYYeASwdJi4RGxIVv+SroiSS1P1
         YxG1rcojFqPuEhGldfKBKCxMYSYuEuVUlA2I0D7vVpzQoEqt7qou/F689CWaTUX/dAUs
         jCFfLhbuIrv6qmDMx63duAm9qFw06wG8c3xvKQR353xV5PaRd2bb564Q5pn6fAwXQxSZ
         wmxU/JshwY2T4bWvbVmToVjOFbM8ivAI1Xu5NQxUHgfhUzMgNfdWxWKPPPuHft17YqOo
         sUdw==
X-Gm-Message-State: APuU4Z83CExXBXqZlKWHOH8Go6lWD7Hu9HIyvuhzKhIoJxsYnw2okw+z
	YVK80p3XqqAWtzvaQfnacVLNVKhyPLBBhoF/VNkOT5E97gmfC2iwL6sCbgSPzTvB
X-Gm-Gg: AZFdTZfLpnQWVLUTQxmEDrQL0iSghx14FDC3YSYzct7h+2XqM5WUNHtOMTbxHyDrdec
	mwG2SyKpFlt1gyan8US8Pa16kpIayIstcYgnLePlA3zKD45WVPwjKpiTocbgLXLPnHXHs7cPZSO
	2loI10uROS4yAopcgl6db8WB6s6WBBiobfuyJVMPmbYqvLJvg5WFMVwGWPNXphd5mjQMofJmwv5
	Ww9Xm7TBff2KAS64ZU8tvjwlLFw87NdulUJjDzTyEI0L7m2WvBGPyS38ew/1XTXWfghAuJTO5Mc
	N8XPnJMbG+yGmDTaKiJf1lCXwH8nIOZ6sFD8C2mBG6rUN3QB+Dj6kUsSnmYOEOIvF3lBQ+zgoxP
	X10UItcYuV8yNMuT09w+Rf0GzUqiCAh5F9a5O1rxwGRrLZ+8L8S9QLz3NIr5jKhjJPKI17U+0wG
	5NbMwCv+JYhQqKEfsQLTCihGcbIod9PA+qgem0oNeqWsIR9pCiUIu2P9qjamTBGyd/GxJReJ10L
	9iNsATQgoJGztYK6qUrWHpnFDTKfIA1FUC//T/LmaJ9NkP9E5rTLVqhdBks2yn9YzmJuXqLtSdz
	ZLLZv15lRrPjUW2g/3kRfiQdx8VlPG9K56IblqWuMvzZXehEIutQPUTeqjvHQr9WxTU9x2zmTTo
	hr7VXR2XU/h8bdvIpjyN9uJTDvmWqSuJxNwAUGf5qBpVT2vFTAjupCqDKTCYZJ7Gy+iOsE/EQhZ
	sffV4jJEZm3hNP7Wu/DCerR319LsFvGdTmmBf8rqPFhxLxcchUIk6fhHN0Pov+ePTzSA4BqMl0O
	2BhQhZjdsfyU6E7Qx13HDZx3eilCuC7hSyt2y+bZfHMHhl7oes7RpG/DeWeAijO1WOmOCbUcRjR
	KdKN
X-Received: by 2002:a05:693c:600a:b0:37b:4a2b:81a with SMTP id 5a478bee46e88-3863f13587fmr31539710eec.4.1796028519373;
        Mon, 30 Nov 2026 00:48:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/22] python3-eth-keyfile: Upgrade 0.8.0 -> 0.10.0
Date: Mon, 30 Nov 2026 00:48:12 -0800
Message-ID: <20261130084821.1501209-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133523
Content-Type: text/plain; charset="utf-8"

- 0.9.0: the password argument is bytes instead of str; adds Python
  3.13 support.
- 0.9.1: fixes v3 keyfiles whose iv could be shorter than 32 bytes.
- 0.10.0: drops Python 3.8 and 3.9, adds Python 3.14, and adds v4 (EIP-2335)
  BLS12-381 keystores through py_ecc.

The project moved to ApeWorX; update HOMEPAGE. The sdist is now named
eth_keyfile and builds with setuptools.build_meta and setuptools-scm, so
drop PYPI_PACKAGE_SDIST, switch to python_setuptools_build_meta and add
the native build dependencies. Runtime dependencies follow pyproject.toml:
add eth-typing, eth-utils and py-ecc, drop setuptools, which is no longer
imported.

License-Update: copyright years updated to 2017-2025

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/python3-eth-keyfile_0.10.0.bb      | 19 +++++++++++++++++++
 .../python/python3-eth-keyfile_0.8.0.bb       | 17 -----------------
 2 files changed, 19 insertions(+), 17 deletions(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-eth-keyfile=
_0.10.0.bb
 delete mode 100644 meta-python/recipes-devtools/python/python3-eth-keyfile=
_0.8.0.bb

diff --git a/meta-python/recipes-devtools/python/python3-eth-keyfile_0.10.0=
.bb b/meta-python/recipes-devtools/python/python3-eth-keyfile_0.10.0.bb
new file mode 100644
index 0000000000..e554e0ae95
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-eth-keyfile_0.10.0.bb
@@ -0,0 +1,19 @@
+SUMMARY =3D "A library for handling the encrypted keyfiles used to store e=
thereum private keys."
+HOMEPAGE =3D "https://github.com/ApeWorX/eth-keyfile"
+SECTION =3D "devel/python"
+LICENSE =3D "MIT"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dd3f53e7cc5bf80b16eff1f4a38c7318=
2"
+
+SRC_URI[sha256sum] =3D "3003b20000d68203e8fbf45456851a524f859a7432d2fae73b=
e4a9aebeb4b8e1"
+
+inherit pypi python_setuptools_build_meta
+
+DEPENDS +=3D "python3-setuptools-scm-native python3-wheel-native"
+
+RDEPENDS:${PN} +=3D " \
+    python3-eth-keys \
+    python3-eth-typing \
+    python3-eth-utils \
+    python3-py-ecc \
+    python3-pycryptodome \
+"
diff --git a/meta-python/recipes-devtools/python/python3-eth-keyfile_0.8.0.=
bb b/meta-python/recipes-devtools/python/python3-eth-keyfile_0.8.0.bb
deleted file mode 100644
index 41ba0321e5..0000000000
--- a/meta-python/recipes-devtools/python/python3-eth-keyfile_0.8.0.bb
+++ /dev/null
@@ -1,17 +0,0 @@
-SUMMARY =3D "A library for handling the encrypted keyfiles used to store e=
thereum private keys."
-HOMEPAGE =3D "https://github.com/ethereum/eth-keyfile"
-SECTION =3D "devel/python"
-LICENSE =3D "MIT"
-LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D6749008d847c14b9718949c2e24d5c0=
a"
-
-SRC_URI[sha256sum] =3D "02e3c2e564c7403b92db3fef8ecae3d21123b15787daecd5b6=
43a57369c530f9"
-
-inherit pypi setuptools3
-
-PYPI_PACKAGE_SDIST =3D "eth-keyfile"
-
-RDEPENDS:${PN} +=3D " \
-    python3-eth-keys \
-    python3-pycryptodome \
-    python3-setuptools \
-"
