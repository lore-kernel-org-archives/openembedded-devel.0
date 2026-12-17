Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17974.1797503806613240514
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NbhDY8tZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1579104eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503806; x=1798108606; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQ/BKtX9c3OlIDNswsw3U3lGrZVmC6c5F8jnJ61FtE0=;
        b=NbhDY8tZhzq38oV1MpzhO+PHtQmdby+L6gkQ//T2QnNnXVvOmmwa4XaI20R0qxMVbK
         soK853EzCF2Uv0v/7QDqQcTOONFlaGwiltDcW6An2ba5a6ktCXQsOPVG59IYpC4oYzfv
         CSOYKsYTSCei4KdpDdLcqcdeArpECQgkzrwZfltzP6kxPQxkEZAFH6IXS4l5YpyzZC9R
         ngC1Se1cY6UCkijnh2LMQD97Kq3c25L0qGtV5K2QrSxgT1brFqNwXZJSV3Ed7hqprdZA
         YGlT3Hif3FAMeatHVu3APZzcPdgjMGLl1L7eWKjxmij5LT/gV9FImWvXFSz+eK7oYTs6
         MrBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503806; x=1798108606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQ/BKtX9c3OlIDNswsw3U3lGrZVmC6c5F8jnJ61FtE0=;
        b=gmuaGHzMyvf1AvU/kX808YaI+rOw9Wa6MugB4oJACI6eqwbMp2wvZ9VLNAf9oEBmfV
         bmOlRvlOBTuVxx5OuVCHwAXo37Kwam/3SwVevrf1hfB835Z1PiF+8cUQMlNbGmEFGQeq
         cbbHiufu3TU4wS1lv09RMiQWAMzx3493L0qRZ0iUSFbZjdR1wzT2bRaWF1V5KbKhFxfj
         UD26YwsW7+ncGE6Exo1kMRmg5GSuZp5YeMF2nV/w1zYmVjQ5Emc4ktOrOIqxBsVM8olW
         mkaGGnsk+pur4iM/Ak5gCo/FHGb8+gurKQRcAPqlBPbzVfPFN+8AtP35GVM/arzgnb5f
         D23A==
X-Gm-Message-State: AB4q+uGlq8Pd7rvDN4DeikjnMDrqGFMklF5rpeo5v5DRpNiqsJAvaJC+
	4VjhghHiXrYWWCdV7A+59sTstF5MT1Q6TS4oheeqAtMjbmrOVeXTPX5QPyLjDQk/Khs=
X-Gm-Gg: AZFdTZdJhGa4CfSLhFnDHIQMr1d5lPzKaUj3Px+G+lGXFGONe3hFt+8ThptFGIViD81
	FF/XVX02d1+/biKFUfl0Vv24lTQcBPFx1QQT+VCFXIVheQlcwF8moh9OebsjUUzceaP0XsYeixm
	B4SLWRkBJSKEY/YHv7eL3N1nSiRB3XMiuLIvFCaHY2dcD2gL16uzPngTaNahph5FDWTGbifnEub
	5NjzmdGEBgByLJNcBn4qByHmHuXtd4B8WCCt38ohVKdFM4FrbFa5a8hS0p/8+tgae8Jn2NBwccw
	JJI4/6Jp5vzwGj0JCsNTL5aEtm6ni0PRZNKLAHQVIneSVTR8mG2y5uDfqtTV6ioDfZdgh5LKA75
	dPNPABE9pcoL/6IAXgQSc8gitMwx8NhFQ/rP5fURQuIsTDIQejR0XiwGUv2Eq1Bz21uvW+cIabC
	uRIjVCtBLvJ1UTL1WZyi3LB5dEWcQyMg+s7HiSCLcaWCffYF/gc53v+N4g+mxt8j4rf/Ky/iF8+
	A6FrCu39gm3FwcQ7xIKXcjgCtM8dbUplsraDoLBCyvQBU7aC6KDvDEhSKtrwfEBazmTWMBabWpV
	LzVD9J3Fm7R8Ol4wv4BR3xDirRg7WNrhZ84yr3OU6eNqcJgPD9po/gH5tLUBBuVQPAwdbMEqt3Q
	6u/I3J0/HOa6xSkc6OJDjvU1j9/DgZDozzkBnm8xCdGaZzQPo/J+T/Qh8FXamgYQPQxgzSRUHmw
	ZqNv9hf+eZFjhtB8OpHmfEX/GWv/MSFDI3LKg7DK6erUyXnS48oRornBUImctJhk7bNySGMInqO
	fhTDG6YzX3NvtcMt+leqZjcIX13DajTelN2ilpzPGFmYYPD8HH8fjWhXX+MxEftxVbN58cykz5u
	5S7deGL+m1OFTpTuWMTsls8+Zg==
X-Received: by 2002:a05:7300:7244:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38a7264cc68mr1761552eec.29.1797503805904;
        Thu, 17 Dec 2026 02:36:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 30/30] python3-tox: Upgrade 4.68.4 -> 4.69.1
Date: Thu, 17 Dec 2026 02:36:10 -0800
Message-ID: <20261217103610.603544-31-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134596
Content-Type: text/plain; charset="utf-8"

4.69.0:
- Environment names such as c++ are allowed in INI and TOML files.
- Python 3.9 environments get an older virtualenv pinned automatically
  when the installed one is 21.16.0 or later.
- Environments are recreated when always_copy or download is toggled.
- pylock.toml, tox config -k and dependency-cycle reporting fixes.
- Security: credentials and secret-named variables are masked in
  warnings, errors, logged commands and --result-json; ${NAME} stays
  literal in deps/constraints paths; substituted set_env values cannot
  inject another variable.
4.69.1:
- Build backend is now python_sbom_backend:hatchling;
  PYTHON_SBOM_DISABLE=1 builds without python-sbom.

Add python3-python-sbom-backend-native to DEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.68.4.bb => python3-tox_4.69.1.bb}    | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.4.bb => python3-tox_4.69.1.bb} (90%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.68.4.bb b/meta-python/recipes-devtools/python/python3-tox_4.69.1.bb
similarity index 90%
rename from meta-python/recipes-devtools/python/python3-tox_4.68.4.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.69.1.bb
index 0108c2df86..a0db14a777 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.68.4.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.69.1.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "4a93500ed1c70217ef6e77f32bbc692d81d3ae29fa9b14945ad99d4c4139f756"
+SRC_URI[sha256sum] = "06915b403ff4823a4e882f4e6d90cf1234215ad9d4a64439ee116a34785dfe8d"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
@@ -14,6 +14,7 @@ inherit pypi python_hatchling
 DEPENDS += "\
     python3-hatch-fancy-pypi-readme-native \
     python3-hatch-vcs-native \
+    python3-python-sbom-backend-native \
     python3-python-sbom-native \
     python3-docutils-native \
 "
