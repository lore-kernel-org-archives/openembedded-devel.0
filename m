Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3369.1796672767407585291
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 11:46:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VwX0lW7V;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso135006b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 11:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672767; x=1797277567; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgKv3n5JFKvcj1GS6SlKz+iEiCC2Ls1P53CAhFpmMEM=;
        b=VwX0lW7V/c4ZYV43oUejRu7WL1hH6M9o0/ElBvZEWIYZJFK16MNLOCEYWmMZJ4VYje
         gHJ00RVB0GkcQe48x7PPfjwZDs8FBqn8kq0odTk6tlhzARzE05Z7E1O+ky6GEXJ6LFpG
         6yVgWLvnSftCbZ0WQkQxvtqFdPCfr4osRmwQofDKFn7SXktjJc7ZDUZ4XnJVtneoUBiT
         8RxDI3lDL+ldTO4aB4DMXHUGAaRay3fOROqzADplpHwU/C2NCpeo9QBbpFXzWVursdLZ
         EppuJaeO5QNiAGa8RQSL2kZMPQLOReHEUQAuWqsiugCdbg0XMYwPtKEseapVjGMGnSXv
         mIWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672767; x=1797277567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgKv3n5JFKvcj1GS6SlKz+iEiCC2Ls1P53CAhFpmMEM=;
        b=jfmOfwoN3zE+ofBT0+1CZaLF4fXDA276OTr76h+mktf1PNTCRjY2fKIRdLgyUm7PXU
         Ye7polWGPZOV2k7tcX2AQInY52lflfPfHuMI7nTaDwKu29ig8pzU/qLx86j/j+xy/SS+
         rkRXaqBcBnRYlAzuQksuHRUp2rkxLMTVlbSRCkNl+LiCCPdl+cofytvEZrA9L40gVNwP
         RMGDbAXUXxvMow7X3G7ZC0Ff+PsMvpAewWohBF2M02jyaAElb+8wkI+J/coMGQZKU4F0
         TDrsrsa/UN55SIwwyZiRIR6FqCrA5uTp3zW2zVknniK3GcRLfEMs5gPuqSejvis38f+M
         qDLg==
X-Gm-Message-State: APuU4Z9Oy5qF5jzJQDhNQ1a9AoGpFMV8JVEtZSBo8w5HtvVp/LdhnNt9
	0MjVgrgk8NyuEiCsx7xeUgRXOZmKioDHWRqSBDMjMDRYhzmkU/eWbY3fVqD4+x7u
X-Gm-Gg: AZFdTZfmIrSWhLwa74kOx2uxULNh6Z8Y16xwXmO1dlEJHIUYOTU/ghGmhc4YcByMjke
	hFt3XVYtV/qri6U0T7eDK6VSzE2mKLy4x5fs3yfFI48lw1qlJJ56vGjTCOtcTCGARemnEtIE6/u
	umdIsW0xfYzE45VRgbYovN9PECnPI7QKr9UFE1g78VH3hzzR8jI80nBUiF3Aas2tYIPQ6f0unnp
	zhGzxLJKPQI38O32ecYqlWpwXldayl3tBkFu4R2Ty+aD8vJGZIUFTklAHsS1NTrSlu/41tl+zpA
	J7JyipNJmzkZN3aM6ryrUs2sHhBphsW64wgF+8wdAGG0aYQyLA7bgD00iX763Zvm1VEJNehUSqk
	fC9DuHercBrz/6037dibteVBXXuCJUD2ufQpFPN+6mhS/z26CM1khkSqYicMNWeZzbFjfhDrSoV
	l4MxJq2NQhTKsGKLqfNislEiAvITXkwfIGqeBp7nKS/gUc+ONWn3KpbPTujSq3jA825fDGlhA0d
	tRXxvLIHJbzFlCDpBEe2RvVOe78MlD1Y7R1OlcLZqtDDDjQLn3myiAZlnEXQZNkW4IT5srcVrdh
	EpenNOTQQ58/Mfr2CYm8sFuFM3LGxIYDsixsl8G2cz6Z2jbWpe9oBPtLh9F5puS6bTyiAWnXtqn
	ruvukNUIOU3LvUpIIuk2TPWA=
X-Received: by 2002:a05:6a00:801a:b0:8b9:227b:bfc with SMTP id d2e1a72fcca58-8e39b6cffd2mr373649b3a.1.1796672766634;
        Mon, 07 Dec 2026 11:46:06 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1a929f8cdsm2324421b3a.14.2026.12.07.11.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:06 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 1/1] python3-gunicorn: upgrade 26.2.0 -> 26.2.2
Date: Tue,  8 Dec 2026 08:45:55 +1300
Message-ID: <20261207194556.1805562-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 19:46:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134203
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Switch from PyPI to using the source code from GitHub to download the
bug fix release.

Changelog:
https://gunicorn.org/news/#2622-2026-09-06
https://gunicorn.org/news/#2621-2026-09-05

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...-gunicorn_26.2.0.bb => python3-gunicorn_26.2.2.bb} | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-gunicorn_26.2.0.bb => python3-gunicorn_26.2.2.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
rename to meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
index e19be89360..497a8f11b4 100644
--- a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
@@ -3,16 +3,15 @@ SUMMARY = "WSGI HTTP Server for UNIX"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5dc9171ccd8fcbd7827c850148b3ca98"
 
-SRC_URI[sha256sum] = "62b864895d9ebff0b2f9867ba04fe811c93121596540830c9c916d0769668447"
+SRC_URI = "git://github.com/benoitc/gunicorn.git;branch=master;protocol=https;tag=${PV} \
+           file://run-ptest \
+"
+SRCREV = "8d98faa9a13d3399a7bea81b5169e5cd72225395"
 
-inherit pypi python_setuptools_build_meta ptest
+inherit python_setuptools_build_meta ptest
 
 CVE_PRODUCT = "gunicorn"
 
-SRC_URI += " \
-	file://run-ptest \
-"
-
 # python-misc for wsgiref
 RDEPENDS:${PN}-ptest += " \
     bash \
