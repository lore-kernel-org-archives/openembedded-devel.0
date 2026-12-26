Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38704.1798270094055189435
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rwyJOy1f;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso6449551eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270093; x=1798874893; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XdIXOvjIRmXI3zXphqb1PP3ptCpdpEO79pRGtJww/ck=;
        b=rwyJOy1f8W6IeB3ZnDJNAeK7m4VqBj7wQQaQG0uO/Pt/3AOTx+mZ/hsq5DfRdPcs27
         OHQKxnZ0RoCKWCussyvwTJLePHjaTfNms1ejQ6UMHTk5/QQ9i5KC8M0gCA+BNa8/yzCQ
         aDQlpaUfzHz1XIRwYWLPEdHyA/7b8Uwz/BaREIf4L1oK2DyeWqZq8/7+P7BjvfwdBuXk
         92RZsInelbgekPAD1M+PrfGOuFKQylLZWIBAc9uhpeVosdO62Vqko6sCk+hT/NH7RULd
         3x2o7eeAEy+wc+rgyhA2WYyR+0WH9vHdsde/rc2t68v0bwhG+dv68ay3azEm2Mgqhl43
         NxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270093; x=1798874893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XdIXOvjIRmXI3zXphqb1PP3ptCpdpEO79pRGtJww/ck=;
        b=S2Kudw36vdWqqdtxKdMTusf/39Rl/ENSl2fN6X7TbGKFn3afNuoHyoINNHEjI8pIRC
         5998AhIKnzLcoNVVi4hG0YcCjfrK/ebjodvoYW7WLlw1ZiOX+nblIK2/UQrU83SuNCb7
         FIHCICne56FeL/93dMWf+7CEHUJKrldrqvPaqCbflcSiBERBpu3DKLxinYZXTHn1d5/v
         YMgILcqLmK26LN62R6J6A4vy7n23PUohOK90IhBo2lU0v7TOlGLbQSrWMyo3hRuphac1
         pymr34I0REzrYxSUV2ymGX4ASPlUfUB0Y2Q4Usy137T/OV/mHBUM9+SaW8s0m6qyuFoe
         HhJQ==
X-Gm-Message-State: AB4q+uHnfup5xOFo1WeTK00iKbwKHzxZMJJv8oWCfUcLmTF750I97eet
	lti4Mx5wfLifRjssslriVLhiDDEd1k+qX1PL4z0y8M4/7IFGcMg3Q8Wrb/+0kTISUmE=
X-Gm-Gg: AZFdTZen04QXHOV2JaZTVKj8dmZIkvn8eqXRuVoYXIhmO2zYFgrzHz6FEEOGnu+QOTM
	UFDLfr88xPwnkPJooQHD+NI/QXg1nlD7N7r3p/65VzKAvGRjCM0goHOHP8YN2MJWz1dzwfQcACL
	YeABFLVX/i0gUGsGFGPBoez6h/3cEu6p/LT74QxqU2yJODbjrjkbn3aNDihP6NFtdMVCJ9bKENm
	2PbRrsyZEFkBdp/rLGuv6W4tK38Sfqcl8dDwbIRc3CMo9vgyM4EHLUImKdqae2JC14g1zvbEZYw
	Kx4m4MXwKrPoG2qoK500+Nows7ob6A4T8DClWuMinXuD8UsSWgckfVI1IHXHcLjExp8wzqYO6cn
	PRg9Wx9A8EaK5dZseJ93oJuwh2ZdHcCafhpYrUN3WepP9JOzJRaFzooO8EG62chbX0T2UsivOMn
	bvbRXvPdARJSPQSSHN63T5i30aq1qNHqLNK5JKgPgMYWaVwojgiL8jqY6H9h0LwtbPNBVqgji5G
	AWw5TKfMPstZg9z6O1GQktYK1NA2xv7/QOR/x1odaoTJ+Bo73fMlk/SBicnMpJJ8xrYUvvOy7V3
	R9Krliiwav4EJiD6RIQI/BbENxEO1M8q6r3n/38upnphVf0QsxinwATZ3Tkd1nFSBpMTlxf547T
	cu5SMUZG6Y26tAwqZhOQ+ZmjSWMQzHkHYYkBGnj1BgfeVoWHeRxsPV8OlBb7xJOkxQUb7g0GitE
	m1caHr21wXeHocAFHKnF2tU5OMmONJV9NmsMydKhqPMjsWPit/CzB8mFkEdDhZVGF1rVyMouo1k
	OG8wOm/VdA6T1430NelsXJClLXVKiN66OYm5w/Rf3Dgpyjk5U1hOd6QsE8iB8mjOdqcUlcpQmK9
	88csbMyd6GYDYSwBmkFVb7mJbQ==
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr22289864eec.5.1798270093325;
        Fri, 25 Dec 2026 23:28:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 12/22] python3-python-xmp-toolkit: Fix loading exempi on musl
Date: Fri, 25 Dec 2026 23:27:49 -0800
Message-ID: <20261226072759.648047-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135069
Content-Type: text/plain; charset="utf-8"

ctypes.util.find_library() always returns None on musl without a toolchain,
so libxmp could not be used at all. Fall back to the soname.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...mpi-Fall-back-to-the-soname-on-Linux.patch | 35 +++++++++++++++++++
 .../python3-python-xmp-toolkit_2.1.0.bb       |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-exempi-Fall-back-to-the-soname-on-Linux.patch

diff --git a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-exempi-Fall-back-to-the-soname-on-Linux.patch b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-exempi-Fall-back-to-the-soname-on-Linux.patch
new file mode 100644
index 0000000000..6456c5d8d7
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit/0001-exempi-Fall-back-to-the-soname-on-Linux.patch
@@ -0,0 +1,35 @@
+From 44d4767626d4c2bf83448a6a3cd6430ba08a75b5 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 25 Dec 2026 17:33:56 -0800
+Subject: [PATCH] exempi: Fall back to the soname on Linux
+
+ctypes.util.find_library() needs ldconfig, gcc or ld at run time. musl has
+no ldconfig cache, so on systems without a toolchain it always returns
+None and libxmp cannot be used. Let the dynamic loader find the library
+by its soname in that case.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ libxmp/exempi.py | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/libxmp/exempi.py b/libxmp/exempi.py
+index 002d0fb..181d23e 100644
+--- a/libxmp/exempi.py
++++ b/libxmp/exempi.py
+@@ -59,6 +59,13 @@ def _load_exempi():
+                 # Homebrew standard location.
+                 path = '/opt/homebrew/lib/libexempi.dylib'
+             
++    if path is None and platform.system() == 'Linux':
++        try:
++            ctypes.CDLL('libexempi.so.8')
++            path = 'libexempi.so.8'
++        except OSError:
++            pass
++
+     if path is None:
+         raise ExempiLoadError('Exempi library not found.')
+ 
diff --git a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
index eb5922ab39..1803944885 100644
--- a/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-python-xmp-toolkit_2.1.0.bb
@@ -5,6 +5,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=30fa74de63728af31f13dc3bb8cb1756"
 
 SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
+SRC_URI += "file://0001-exempi-Fall-back-to-the-soname-on-Linux.patch"
 SRC_URI[sha256sum] = "ca0aa2c60d418dd2558767db59953ab5954fb5b87dc0b50cecd60566b0b4e2da"
 
 inherit pypi python_flit_core ptest-python-pytest
