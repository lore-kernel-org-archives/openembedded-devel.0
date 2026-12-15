Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98932.1797338465352653984
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=iU1uunHd;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so5424005e9.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338464; x=1797943264; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k9I2Mw/mUAJ6AqZWR5Xhb1iFDz3vUoMkw91AMsRtWJ0=;
        b=iU1uunHdl9VcxRXltd86PBkKJpvkMJXQwgvXvy7x0wmn/oMQ7jg0RVKi/ig/xfB3G/
         ViwiCHrL/8Fem2YkoDutbyStI+FhM5xm8eFOOlZRzknLOc9irwAmsIEiKgdnIWS3qIej
         GhM4J7TBTY17AO0qqalQWjz/Zf7oNEFEj99UM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338464; x=1797943264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k9I2Mw/mUAJ6AqZWR5Xhb1iFDz3vUoMkw91AMsRtWJ0=;
        b=eFY0+S4rGZDiMF0mRdYUMgxk9mldvQ7NNcQ/SCS1kyKGAHbaFWRizjJLZlRNMGJHso
         rfvZ2G2J5ZqPbkfAEsXOHfivDBBfMOmnh7ykM3tKATrMuNXaPSPEbr+sR/MSTpX0FXVh
         HkArNbV0kkbrfq8JJwelnOGxbG8YSf1rkZiCg49exr42T1WVpgRY1SH35HvkDKU+i/Eq
         ROaFHCPRDuFRW7IlqSnrf2xKQV1+RkRP7JhY32Up2LN68Z9PvPyGY8v9JYADHIZH3NIF
         25iUEmwDfZul2RK+kca5u7MhbkFthmsZLRQh6gJI7Ysr02vAcejzJXlKMGgVh4X5bym5
         7rfQ==
X-Gm-Message-State: AB4q+uEENyNb7Zqj5UpaTs4GmKWawu0wBnU6v8Y73RVoHNfD8j1ly71T
	DKm+CXTjLYvCl/XAbl4qqU9vaGgTMJ6dz+CXduzzBqOxdG22fV5G2wum4Tk09ahYyB2tX0kqoTJ
	DnRp9suM=
X-Gm-Gg: AZFdTZdJ3T1CSwa/M6iIXg8ZB9EjgdIPWq8kgzTKaCaXf6tF18VSShWGaXadimRkIYa
	f8kijQBD4Xwl/9Xu6LabhkC4oH8Dmv25ZeerjrLDQEDoupervy+O3JZoegHDR8DWJMiyuJR5DSb
	FuAPL9q3i8XWBfmTskvpGLJvQLlmk11jc+SY8D2CRjY2dg1+3t4ZSjaBtXo3kPFhdhhN+0QvbKt
	QGKYQsKw9VDQ6uKivgpL9F0guGQi9IYJH/wtmAvBYH/0FmIA1JlsNye01UXHvHxpvRUjEOXEthA
	YPBgoHzgGKNPHH9tVru1GtFVlynvdDZyU0gggywHARfNn8j8MPa4oRXGs5o31p/pN1hnQs9zxes
	kUKyT7PLCsjHWoS0XBiAJtirGTQNFn5eF9lDYc/OF2V/LHWgXHuTM/PkJrzjxpimmLhBu73LI9i
	2l3kNfCZNxMcOt2SBGfhnbeyHqtXzVUoGNi87QN/Dmltjq6Smq9UtjdSYFxYdROJr0dW7rJism1
	oAvL6N98b+S32xAZKhE4o1+rURB6+UzcIoEAxi24cpIVJxW1EgEyUzyu94+u8IUs0IqrHqly8h2
	yDzlKd0otIZkoJn3F+mDSuIYBY7WU986rRB02Fyqd742sHdj4WXD3aoy
X-Received: by 2002:a05:600c:3b18:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc368dfd3cmr180003425e9.35.1797338463489;
        Tue, 15 Dec 2026 04:41:03 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.41.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:41:02 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 8/9] meta-python: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:49 +0000
Message-ID: <20261215124050.260560-8-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134464
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, CLEANBROKEN and UPSTREAM_CHECK_COMMITS to
boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-python/recipes-core/images/meta-python-image-ptest-all.bb  | 2 +-
 .../recipes-core/packagegroups/packagegroup-meta-python.bb      | 2 +-
 meta-python/recipes-devtools/gyp/gyp_git.bb                     | 2 +-
 meta-python/recipes-devtools/python/python3-behave_1.4.0.bb     | 2 +-
 meta-python/recipes-devtools/python/python3-bitstruct_8.24.0.bb | 2 +-
 meta-python/recipes-devtools/python/python3-cvxopt_1.3.3.bb     | 2 +-
 meta-python/recipes-devtools/python/python3-dateparser_1.5.1.bb | 2 +-
 meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb  | 2 +-
 meta-python/recipes-devtools/python/python3-flask_3.1.3.bb      | 2 +-
 meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb    | 2 +-
 .../recipes-devtools/python/python3-itsdangerous_2.2.0.bb       | 2 +-
 meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb  | 2 +-
 meta-python/recipes-devtools/python/python3-lorem_0.1.1.bb      | 2 +-
 meta-python/recipes-devtools/python/python3-paramiko_5.1.0.bb   | 2 +-
 meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb  | 2 +-
 meta-python/recipes-devtools/python/python3-slip-dbus_0.6.5.bb  | 2 +-
 meta-python/recipes-devtools/python/python3-smbus2_0.6.1.bb     | 2 +-
 .../recipes-devtools/python/python3-textparser_0.26.2.bb        | 2 +-
 18 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/meta-python/recipes-core/images/meta-python-image-ptest-all.bb b/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
index 525af30f7e..4265dbd269 100644
--- a/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
+++ b/meta-python/recipes-core/images/meta-python-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-python-image-ptest-'+x+':do_testimag
 do_build[depends] = "${@' '.join(['meta-python-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_PYTHON').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
index d9021559c5..65e07c19aa 100644
--- a/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
+++ b/meta-python/recipes-core/packagegroups/packagegroup-meta-python.bb
@@ -544,4 +544,4 @@ RDEPENDS:packagegroup-meta-python3-ptest = "\
     python3-pyasn1-ptest \
 "
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-python/recipes-devtools/gyp/gyp_git.bb b/meta-python/recipes-devtools/gyp/gyp_git.bb
index 830b26bb50..2527acb1b3 100644
--- a/meta-python/recipes-devtools/gyp/gyp_git.bb
+++ b/meta-python/recipes-devtools/gyp/gyp_git.bb
@@ -10,7 +10,7 @@ SRCREV = "1615ec326858f8c2bd8f30b3a86ea71830409ce4"
 
 PV = "0.1+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit setuptools3
 
diff --git a/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb b/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
index c2d746bf2d..a5e6cc358e 100644
--- a/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-behave_1.4.0.bb
@@ -7,7 +7,7 @@ PV .= "+git${SRCREV}"
 SRCREV = "b566aca44e77dfa54f16ba97d1973de30042d0e0"
 SRC_URI += "git://github.com/behave/behave;branch=main;protocol=https"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit python_setuptools_build_meta
diff --git a/meta-python/recipes-devtools/python/python3-bitstruct_8.24.0.bb b/meta-python/recipes-devtools/python/python3-bitstruct_8.24.0.bb
index d6896163bb..392728329a 100644
--- a/meta-python/recipes-devtools/python/python3-bitstruct_8.24.0.bb
+++ b/meta-python/recipes-devtools/python/python3-bitstruct_8.24.0.bb
@@ -7,5 +7,5 @@ SRC_URI[sha256sum] = "c72d8bd3b1762a5bcc9fde16bfa4d52800a4bc8d79f81bc7ee0e0bca5b
 
 inherit pypi python_setuptools_build_meta
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
diff --git a/meta-python/recipes-devtools/python/python3-cvxopt_1.3.3.bb b/meta-python/recipes-devtools/python/python3-cvxopt_1.3.3.bb
index 550ec7c492..9239e8df4e 100644
--- a/meta-python/recipes-devtools/python/python3-cvxopt_1.3.3.bb
+++ b/meta-python/recipes-devtools/python/python3-cvxopt_1.3.3.bb
@@ -20,4 +20,4 @@ export CVXOPT_BLAS_LIB_DIR = "${STAGING_LIBDIR}"
 export CVXOPT_SUITESPARSE_LIB_DIR = "${STAGING_LIBDIR}"
 export CVXOPT_SUITESPARSE_INC_DIR = "${STAGING_INCDIR}/suitesparse"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-python/recipes-devtools/python/python3-dateparser_1.5.1.bb b/meta-python/recipes-devtools/python/python3-dateparser_1.5.1.bb
index 8954a9d894..394b914105 100644
--- a/meta-python/recipes-devtools/python/python3-dateparser_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-dateparser_1.5.1.bb
@@ -7,7 +7,7 @@ SRC_URI[sha256sum] = "1c3d4a568b4f4d615adfc2945b54596adffc14f955c9b435030b523622
 
 inherit pypi python_setuptools_build_meta
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} += " \
     python3-dateutil \
diff --git a/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb b/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb
index 840593da5c..f72ca5d637 100644
--- a/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb
+++ b/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb
@@ -18,4 +18,4 @@ RDEPENDS:${PN} = "\
     python3-threading \
 "
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-python/recipes-devtools/python/python3-flask_3.1.3.bb b/meta-python/recipes-devtools/python/python3-flask_3.1.3.bb
index 5249647852..42ca7530fb 100644
--- a/meta-python/recipes-devtools/python/python3-flask_3.1.3.bb
+++ b/meta-python/recipes-devtools/python/python3-flask_3.1.3.bb
@@ -13,7 +13,7 @@ CVE_PRODUCT = "palletsprojects:flask"
 
 inherit pypi python_flit_core ptest-python-pytest
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} = " \
     python3-blinker \
diff --git a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
index a9978e4bc6..0b49eb920b 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio_1.85.4.bb
@@ -46,7 +46,7 @@ GRPC_CFLAGS ?= ""
 GRPC_CFLAGS:append:toolchain-clang = " -fvisibility=hidden -fno-wrapv -fno-exceptions"
 export GRPC_PYTHON_CFLAGS = "${GRPC_CFLAGS}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 BBCLASSEXTEND = "native nativesdk"
 
diff --git a/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb b/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
index 9b5ae49698..3b02cdc0b2 100644
--- a/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-itsdangerous_2.2.0.bb
@@ -8,7 +8,7 @@ SRC_URI[sha256sum] = "e0050c0b7da1eea53ffaf149c0cfbb5c6e2e2b69c4bef22c81fa6eb73e
 
 inherit pypi python_flit_core
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} += " \
     python3-simplejson \
diff --git a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
index 87f4a9cc8c..844af5225c 100644
--- a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
@@ -13,7 +13,7 @@ SRC_URI = " \
 
 inherit python_setuptools_build_meta ptest
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} += " \
     python3-modules \
diff --git a/meta-python/recipes-devtools/python/python3-lorem_0.1.1.bb b/meta-python/recipes-devtools/python/python3-lorem_0.1.1.bb
index 0d94a7a05c..dc72c8e35e 100644
--- a/meta-python/recipes-devtools/python/python3-lorem_0.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-lorem_0.1.1.bb
@@ -11,7 +11,7 @@ SRC_URI += "\
 
 inherit pypi setuptools3 ptest
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} += " \
         python3 \
diff --git a/meta-python/recipes-devtools/python/python3-paramiko_5.1.0.bb b/meta-python/recipes-devtools/python/python3-paramiko_5.1.0.bb
index 96cbb70210..0c2a5f20de 100644
--- a/meta-python/recipes-devtools/python/python3-paramiko_5.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-paramiko_5.1.0.bb
@@ -8,7 +8,7 @@ SRC_URI[sha256sum] = "239b5f9b2a53006cd54f83cf8495ee742083708ead947882c8dd2786de
 
 inherit pypi python_setuptools_build_meta
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 RDEPENDS:${PN} += " \
     python3-bcrypt \
diff --git a/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb b/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb
index 7f3dbd1ec9..5655f5df99 100644
--- a/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb
+++ b/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb
@@ -18,7 +18,7 @@ CVE_STATUS[CVE-2026-6409] = "cpe-incorrect: the vulnerability affects only the p
 
 # http://errors.yoctoproject.org/Errors/Details/184715/
 # Can't find required file: ../src/google/protobuf/descriptor.proto
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 DEPENDS += "protobuf"
 
diff --git a/meta-python/recipes-devtools/python/python3-slip-dbus_0.6.5.bb b/meta-python/recipes-devtools/python/python3-slip-dbus_0.6.5.bb
index 85bd8b92c2..cd644be589 100644
--- a/meta-python/recipes-devtools/python/python3-slip-dbus_0.6.5.bb
+++ b/meta-python/recipes-devtools/python/python3-slip-dbus_0.6.5.bb
@@ -32,6 +32,6 @@ do_compile:prepend() {
 
 # http://errors.yoctoproject.org/Errors/Details/184713/
 # python-native/python: can't open file 'setup.py': [Errno 2] No such file or directory
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 inherit setuptools3
diff --git a/meta-python/recipes-devtools/python/python3-smbus2_0.6.1.bb b/meta-python/recipes-devtools/python/python3-smbus2_0.6.1.bb
index 47f17238da..9f9e83585c 100644
--- a/meta-python/recipes-devtools/python/python3-smbus2_0.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-smbus2_0.6.1.bb
@@ -8,7 +8,7 @@ inherit pypi setuptools3
 
 SRC_URI[sha256sum] = "2b043372abf8f6029a632c3aab36b641c5d5872b1cbad599fc68e17ac4fd90a5"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 
 RDEPENDS:${PN} += "\
diff --git a/meta-python/recipes-devtools/python/python3-textparser_0.26.2.bb b/meta-python/recipes-devtools/python/python3-textparser_0.26.2.bb
index 14800dda92..c108a5ab43 100644
--- a/meta-python/recipes-devtools/python/python3-textparser_0.26.2.bb
+++ b/meta-python/recipes-devtools/python/python3-textparser_0.26.2.bb
@@ -17,5 +17,5 @@ RDEPENDS:${PN}-ptest += "\
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
