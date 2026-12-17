Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17971.1797503800880962280
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sVS7nbI6;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso944153eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503800; x=1798108600; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEequP8++wKM9QGZeNOMyAGnZX33QZAEXE41OHwLVls=;
        b=sVS7nbI69S1oCj3JE+JLylI8grFZCcvANpWcwYNXry1fB5axo2Bv3/D6Chn7LTEwrj
         q9M42XPq+Sd9ZQZMxMwg+ModAF6am01csRr8hCLLIccW/xsNE03mpHzxPVBuvCIVWkui
         JTqLVAqsgTrCNgDHMeMzSTj6QsZpbVCIxBMx0dB5QlfDUBx0XwJAmVdnNawzuJbIPpSP
         BWWeJbk1k8XQGRJz2skNnfXxcyi+PYA3VKaIN2Lh8oRG1+NDZE25zfDX0g4DpAzk2uM2
         akW07LF+7tHc8AX5+0UdI2mgI84WTn7gT6OpoEjzTtflneme8yeDVR2pX5Ew7msxj8EP
         iAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503800; x=1798108600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEequP8++wKM9QGZeNOMyAGnZX33QZAEXE41OHwLVls=;
        b=xJHh4KDouqFci3EJLqB8tlVRgqtVn6UdeyAt9ogGK034Fp5v9QLHcWAXbTfc17UHNd
         BkteQty6xVMaIvEJIus06ticBU6fgUTbaqIXtclJgTzDHQMEfSyabzkvULt6nzo2MbK3
         Tk63B0VamCX9SmlZeomMgO8f3H6yRXwAvoi5UkycEP9tGcHRWLtvLubrrEosARygkxwF
         BUFHV8+wZR3dKy1ycCma+N+RSOXnl666JGxZr9jv+Ry6PT8hTmA1w7aRhaMoX5V6OYlA
         IZEPPqs8HRJazXF9OzC8O7W1P3qutxGuLzDCOy1jDBcKs7Ky4yk9WNDQG1H4fs8zTZvx
         GCuw==
X-Gm-Message-State: AB4q+uGaRhXt+4jpigj8e4LfnB+aARng+u/3Jae8Yfj3WjcRjOFDfEAo
	bFWnSeo6fgcYgi53C8OCIS8sEKGRB2pTg+Jo2E8dNIpClbFpexYxd9QrjKh0zCEToF0=
X-Gm-Gg: AZFdTZfRbvjcynG2v68XGxnbJJQwCzKzE08a7aVTuy8oIuQcTlCUvRsbICla/YEzp1W
	j+9oXaNlYECh3todXUMOo6MFyZfnYgdHWB0LQlZ1EHPpbW9kltm9y7jBdbiVZNX1559Qq2m/QWM
	mp1pQjHHAskmiGgeihTjK+DgAX4sS3LZhdWiJNSOp7KGHVX1YKn9JkfqVPi11FJH0BLWlCJbwJP
	1qzJPdWeNc03yloYPQDNL40xLVfJ1rHGBLKIFxY3RakPzKDxGgm+H6Q1r8xOllDzZHduM+roE1y
	uiNf5iaED4g1NUZT6eFc1uysbCdnWE+qqSQPAlijHcnjJb8KT3t+j3d6cMOSSO7rsjvZBRzskGN
	mCsv4pJQHysBPhZIrbUZydQBU+zwRDZZce/FHn/wJSzhCDB0LFJ6U9ulaXlaPSzIneK5F7ctm7I
	I4ZFpxXGcQBQLPpJ2rn6NNUYztVhku1OLGhrq1LMb4b/Kms1BtZ8LOLiAmxWGSIGqWwjMMJuOdw
	RXWZA7q/8oy0yBVqKcqSxTYdKTr+7wUauthYI+m4SrElINpb7M/3THZZmvSt2aAOUfEf0IIRcW1
	DQBFetuOBnhAn2Tbr1kdv+fzAqUbxUcs4M6LuNwb9AhYvByoUgk6QJtpVBBHmkdnu5/jJKhTiFO
	T8qhXMKDqD/T05zZBKEBFFOsMcRMWM44n5Cn5qIhODsLiqWPCPs5Q59OgBqjsT6EubNk48bVwK6
	2iSptZD+TAmF76Caiv25kq9ekJI2aluXTPJvTah/u5XePht84QYg9GtDC1c/0jGyVmfHVGDcoUs
	yystL3CKh/ecr6LHKASi24rEKk5Mpv0HDu+RlVjrKGyOC+WQWsJSv8ywqx3e1Lq1hPqlIg2PHVn
	iQAD/9OLrGEXEnhViTMvUhY/zjqWnG07Z3EPMYRNJZp98C4=
X-Received: by 2002:a05:7300:cb82:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a7220ae22mr1748981eec.3.1797503800151;
        Thu, 17 Dec 2026 02:36:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 25/30] python3-platformdirs: Upgrade 4.14.10 -> 4.15.1
Date: Thu, 17 Dec 2026 02:36:05 -0800
Message-ID: <20261217103610.603544-26-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134591
Content-Type: text/plain; charset="utf-8"

4.15.0:
- place_*_file methods raise ValueError for names containing a null
  byte or ending in a path separator or a "." segment.
- Android: desktop, projects, public share, templates and fonts dirs use
  the same Documents path as user_documents_dir.
- Unix: find_runtime_file(s) look in the fallback directory when a
  missing XDG_RUNTIME_DIR cannot be created.
4.15.1:
- Build backend is now python_sbom_backend:hatchling;
  PYTHON_SBOM_DISABLE=1 builds without python-sbom.

Add python3-python-sbom-backend-native to DEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-platformdirs_4.14.10.bb => python3-platformdirs_4.15.1.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.10.bb => python3-platformdirs_4.15.1.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb b/meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb
rename to meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb
index 59fb0484c1..bad644609f 100644
--- a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.10.bb
+++ b/meta-python/recipes-devtools/python/python3-platformdirs_4.15.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/platformdirs/platformdirs"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=ea4f5a41454746a9ed111e3d8723d17a"
 
-SRC_URI[sha256sum] = "4c3da89ceb5c706064290a7c1e38bda618f8efeeecb10b738312a35ed6d9e2f0"
+SRC_URI[sha256sum] = "37a065fca59e22cfaa8774a1782e1583323c7675f6c2561f69a015d6669f6251"
 
 inherit pypi python_hatchling ptest-python-pytest
 
@@ -12,6 +12,7 @@ SRC_URI += "file://run-ptest"
 DEPENDS += " \
     python3-hatch-fancy-pypi-readme-native \
     python3-hatch-vcs-native \
+    python3-python-sbom-backend-native \
     python3-python-sbom-native \
 "
 
