Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17970.1797503799836032228
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Kz88ll+m;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso553967eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503799; x=1798108599; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=016TKa/CQZwistvXhaqTbrw2xrMvu2QbWaNYVaC4Z9I=;
        b=Kz88ll+mVkbz9HXJdDIF8DeMoplGOGqS0dSqjXadA6KbeODXrmdcgulcdtXW9VYkg0
         VvjFTANO2C3qzW0PkRpRyi0VKd4yhpktbkmkO18whkxTHFgaHIAKPUktBUJnembDMBGx
         2z1en/roqElgbOm+21xHmyCmXw24KjY6/t88uVvjEsZ3diqqd5qwRfmg9jLV+uSIiynd
         aQ3EzLFywHRuBE8bvVGi3egB6A6zRnXRxvtCKs90F2Px20xPSGbePqkwrplyePs1RVK1
         Vze1383pXORFOzNLaEW3nNR0CyPEbM6h1hEBOeBVj0nunrSTe7oh73Me1JmAt0oXr2Qv
         tGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503799; x=1798108599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=016TKa/CQZwistvXhaqTbrw2xrMvu2QbWaNYVaC4Z9I=;
        b=q8kMWLvriWvclGm5rFIQxzysybWTwT0Igxl4wCE8ErIZwSKbuqkBHjT1oB4PC3q3Wm
         Ve0t9twRNGkwqLOp9JztqmZUcUQuS7NUwQMGMq+tw4tThXEKg0MZPpFWMrOjsY5SMvII
         029fgz7fUmzOlAZUMC7wbLbIqE02io9G6loixEBzlYUV6elSyPwzrsdpivOgOTZDfq1g
         eEGPcdLAd97Wv2b012+PhhvPe+/Dv8gP/1O8838yzbLa4o8Oq4NgX7aniwx9PmBra39p
         ktIAO40hKc3EY6fWDeoJu2/LbVlikmFAjhkwUh+6kn4b5ZqsLd35dcvMq4qnw551S2Xl
         XFMw==
X-Gm-Message-State: AB4q+uHrCS1Ajv1YXZlTsx+dGk0zwpCUmknUNYLKOVzEmy3tPIivo1+d
	8kIdRFNlLgDcB9VmmwJVEKbqVLNPL0+Sl6Mhucik2VIKYU3KRVear5QDm/vGdH623ec=
X-Gm-Gg: AZFdTZfMsgc+QhwP4mGEgpuv0Q83Ddj9NlMSbOZbwgnnthZcnEyouX7HzToL7gBzEOd
	6KAwEbvZXXQS69vLzmheCTLymYqAcjP7Kx7c+LSkRRvisWROaSWaiihodbecDTcmFTmHolkvIoe
	qjRsUR5m+3R7QshG6Dg4DYOVEKOYAGpqYGqnz02PFLZ7Ud0tLf53xCx1L4J4zCjjAOUJxhR9MdT
	+N88NQgQ5clNdHBEU49CWjBmWRh9wVcW6U8RKsvlAPT0l3WYYtp8GjJ9ipj7IP4QJLP5cvvSdD9
	R+VqmedoqkR0Qo3+WINbZoQgkU2dfL2KLLGtNJKv08FY0p3n2rKZVPFhl1skXF1LyC19av6pgma
	8kB4oAsI6/x6eDz95mxp1HeD3bzJLB5hznUGaHZrIGAr0QBjXsRkTKLP1Rm4ApULWuKLLqJ9qWX
	EsN+ZbLby9YlhaCxpC+CBpbt2ZgagDloDi5vgCktjOIGUsb5qC2hrRYRTIz5icbz6knrjn0kFKx
	LFgQfv672QlSrKavcq5g5g73xjr6tTticE4rwOWrJNljm0vm43g60VejVvYkJzwZje6kgdodiAo
	De55GeiBjcAMTfHt0sqaz2U9BoARXz0oJkfZTRb4mAY6GozyRNezN4kzQkx3lWN2R/XrG0IOEZ4
	NldBkYgJ4AXwUs7a9vYCBAE8Xl/XdgHdyJ57K26k9Ect5fUFCmCCyKI5JU1szEPgNbYLcxhMFsO
	jAJKKdHeFRgKeatkm/j/gQrxVkF2vFjSPrd1+xlv8Kgg540LH44V/F5yanSMkF5u6UiJemUIR0w
	Svxin6pjtr7pUHWxxDAvRgH/IjU3XilwhTi3+obpRkpLaf4JwdpWx5GCNMTBPh+Syw/zf387Mo/
	QZu+JAZ2vBY3BlvKaC4NPlT1Bw==
X-Received: by 2002:a05:7300:818b:b0:38a:71e2:8bed with SMTP id 5a478bee46e88-38a726046e2mr1869764eec.9.1797503799068;
        Thu, 17 Dec 2026 02:36:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 24/30] python3-python-sbom-backend: Add recipe
Date: Thu, 17 Dec 2026 02:36:04 -0800
Message-ID: <20261217103610.603544-25-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134590
Content-Type: text/plain; charset="utf-8"

python-sbom-backend is a thin PEP 517 backend from the python-sbom
project. It delegates to the project's real backend (hatchling, flit,
setuptools, ...) and, on Python 3.11+, wraps build_wheel/build_sdist with
python_sbom.backend so a PEP 770 CycloneDX SBOM is written into the wheel.
Unless PYTHON_SBOM_DISABLE=1 is set it also requests python-sbom>=0.6 at
build time.

The tox-dev projects (filelock, platformdirs, pyproject-api, pytest-env,
tox, virtualenv) switched from the python-sbom hatch hook to
build-backend "python_sbom_backend:hatchling" in their latest releases,
so they need this recipe, native included.

The sdist is built with uv_build and has no tests. Upstream version
checks use the pypi class defaults.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python3-python-sbom-backend_0.1.1.bb      | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb

diff --git a/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb b/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb
new file mode 100644
index 0000000000..5fffa16425
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb
@@ -0,0 +1,20 @@
+SUMMARY = "PEP 517 build backend wrapper that adds a PEP 770 SBOM to wheels"
+DESCRIPTION = "Wraps an existing Python build backend (hatchling, flit, \
+setuptools, ...) and lets python-sbom write a CycloneDX SBOM into each \
+wheel it builds."
+HOMEPAGE = "https://github.com/tox-dev/python-sbom"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
+
+SRC_URI[sha256sum] = "d25108fe223a90102d039c10712698ce768edda94432db2d1dbf0f4e140bec49"
+
+inherit pypi python_uv_build
+
+# The wrapped build_wheel/build_sdist hooks import python_sbom.backend
+RDEPENDS:${PN} += " \
+    python3-core \
+    python3-python-sbom \
+    python3-tomllib \
+"
+
+BBCLASSEXTEND = "native nativesdk"
