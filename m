Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11461.1798904920617900901
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 07:48:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H4OXxO+y;
 spf=pass (domain: gmail.com, ip: 209.85.218.52, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5ad6a709adso38823366b.2
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 07:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798904919; x=1799509719; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdm0To0Oth8avknjucjwtEJIEhdLSJjOIeC7J6Ree4k=;
        b=H4OXxO+y/QFjaW0CmhJ1aWP2Q3T7G/Om3MQ6Bu/IeD/BQ5FYfE7q9kTijnsv1UmudN
         0ANeUFVYy+1fE+Sew1HpXy5p/cSkxMbWUzj/DTno9m4bCaZ9FcluGNAgf1nDKIFpyiek
         jNj+1EvvoVywJ4pIJH1cTALmgaif+tDbgPXNTEcacdF87eTgAlNdQwlkypJ3gQNbvCnj
         L9L3sc8cqk4/b3A7haZmkWKLGa66TKlPfGWe8Gou+q2iDLpIq8Bzw0iiP7g/6m6oYdoG
         XaXrN2MrEsu2f6VYqQBM52E95He+7IYeSlip5yg0ze3tFVS0ijCYpTffhNIk6lpyjAYO
         903A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904919; x=1799509719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdm0To0Oth8avknjucjwtEJIEhdLSJjOIeC7J6Ree4k=;
        b=UOwj2RK+EN3GrV9iMOWBk12/6KbCn0AC0VP6iPQk6Yk9MwsrmUgL8isxa0nIsyaQyP
         mAeT+vjkMYicoZmkgsgPPeyqLLbcmSU/yrwXGi0xd7QP1XAdQuTgMNMsV1z0Vz5JThf0
         YjmCt7sSm92M2wdmPj7+ccs2DgNGHVyUQeTQIWmvTsg/E78/KIKr9XwvCqKHXJrOWlGg
         2snqUx4wmqLC+ycG5YBggVj+jBwhgb+haWU0+qcz6byQxG6xtkJ2AbfXXmpH9HnEWmEb
         1+lWeD/adkJmb0sUCHQWsvekcuc5Q0hvdSbLbnlzFqy/ZuuM6/BdiZMvWgX7zl7zB1PL
         mTow==
X-Gm-Message-State: AB4q+uHIumo9THNnlvlm1jIaSVIjYPWxCi+TqKvaHPnPXAha8LT+LvDH
	zT4c8wzbQ6dLqCln/j3P7FjpjUVwMKO6nUtzNmFRLsDePz0l89m76e31buRzAA==
X-Gm-Gg: AZFdTZdfaP1qZqGPMShXNtRhA7Ydv2V53iavQyx2Ppi6Rb/rsFa37/iFCMmCDf2g3US
	fVN0qoYg7WTccRHGxILzkhpjgnjGLxOj2P/TFj7mlaXwJKZHvPO2uN4WE1Iox+kxxiZ7pepliCE
	wuaK+wfSjcuLUgqmfi/kEG6Jb2MbGxDZ6qQNvDQpbK4POIRQj4AaJyP+Y8ogffxg2fF0T6TS1Mx
	J5wBNrkEcCHRLm6r8DCP+zTSrYILzf5ziSBNQFv3JwBqRFMeHWjdE+MGSzSLlqxTbIisE2Rlb6k
	yGPwgqQWyOCgJxFvqCUf2glFtLYD3m3HVgiLB0KfJv+MlUTjsKjGPykiP2LASFXU6yl6xNIiYTN
	9EM12Y6fUVPWnFtud1D3fNVwjzwq3rzi8DMfDmnknJv5+1KkUrrMz/DAkkI491kW87XLhwUzqwv
	4wynHF82MbB7o8UPOMKA+QKMvNCN5LKIn/W+vFDudvztHiajPxrO4F2cNX4trt/bOu00ZQfuTiX
	Vi5TBCK5g7F59qJorAnEH0PxWLMkXEOPAI/2dZhqCU2LS0Uef13MSrd02dRDhUA+3VuTpyM0llY
	7Z4chbBoLHy4zndqTC0Mnnhlajs8dKuT78E0esnaFeHZkM67Y5IOAYhXLuyT4qBLGQiq6au5Ua5
	eEZuZsk3vKjjqDbcibr4LupUm/fG+biwv08jPjCowKPIOKhs=
X-Received: by 2002:a17:907:a0c9:b0:c55:83d9:9817 with SMTP id a640c23a62f3a-c59ea7f87fdmr2094296666b.9.1798904918683;
        Sat, 02 Jan 2027 07:48:38 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm1276186666b.6.2027.01.02.07.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:48:38 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [meta-python][PATCH] python3-dill: fix Python 3.15 compatibility
Date: Sat,  2 Jan 2027 16:48:12 +0100
Message-ID: <20270102154811.4147689-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 15:48:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135259
Content-Type: text/plain; charset="utf-8"

Python 3.15 no longer exposes the co_lnotab attribute on code
objects. This causes dill serialization to fail when accessing
the attribute unconditionally.

Backport the upstream fix to use getattr() with an empty bytes
fallback, allowing dill to serialize code objects on Python 3.15.

Upstream-Status: Submitted [https://github.com/uqfoundation/dill/pull/755]
Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
---
 .../0001-dill-fix-python-3.15-co-lnotab.patch | 26 +++++++++++++++++++
 .../python/python3-dill_0.4.1.bb              |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-dill/0001-dill-fix-python-3.15-co-lnotab.patch

diff --git a/meta-python/recipes-devtools/python/python3-dill/0001-dill-fix-python-3.15-co-lnotab.patch b/meta-python/recipes-devtools/python/python3-dill/0001-dill-fix-python-3.15-co-lnotab.patch
new file mode 100644
index 0000000000..af295d96eb
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-dill/0001-dill-fix-python-3.15-co-lnotab.patch
@@ -0,0 +1,26 @@
+From f22385f3e0b34ae9aac090de2d2c26586af0cc3d Mon Sep 17 00:00:00 2001
+From: mmckerns <mmckerns@caltech.edu>
+Date: Sat, 23 May 2026 17:52:30 -0400
+Subject: [PATCH] handle missing co_lntab in 3.15.0b1
+
+Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
+Upstream-Status: Submitted [https://github.com/uqfoundation/dill/pull/755]
+---
+ dill/_dill.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/dill/_dill.py b/dill/_dill.py
+index 27ab56c6..da8aee22 100644
+--- a/dill/_dill.py
++++ b/dill/_dill.py
+@@ -1187,8 +1187,8 @@ def save_code(pickler, obj):
+         with warnings.catch_warnings():
+             if not OLD312a7: # issue 597
+                 warnings.filterwarnings('ignore', category=DeprecationWarning)
+-            args = (
+-                obj.co_lnotab, # for < python 3.10 [not counted in args]
++            args = (                            # [not counted in args]
++                getattr(obj, 'co_lnotab', b''), # for < python 3.10; 3.15.0b1+
+                 obj.co_argcount, obj.co_posonlyargcount,
+                 obj.co_kwonlyargcount, obj.co_nlocals, obj.co_stacksize,
+                 obj.co_flags, obj.co_code, obj.co_consts, obj.co_names,
diff --git a/meta-python/recipes-devtools/python/python3-dill_0.4.1.bb b/meta-python/recipes-devtools/python/python3-dill_0.4.1.bb
index e08e97113d..62a0376436 100644
--- a/meta-python/recipes-devtools/python/python3-dill_0.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-dill_0.4.1.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://pypi.org/project/dill/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7a60f86720d45856324c45945cfed6b3"
 
+SRC_URI += "file://0001-dill-fix-python-3.15-co-lnotab.patch"
 SRC_URI[sha256sum] = "423092df4182177d4d8ba8290c8a5b640c66ab35ec7da59ccfa00f6fa3eea5fa"
 
 inherit pypi python_setuptools_build_meta
-- 
2.53.0

