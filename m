Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24510.1798190961945507632
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FF/LrKbZ;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1389928b3a.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190961; x=1798795761; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJGku00trt5adfs5VVTZFfz9kuF1mZ3gIJ8sKfAvDWo=;
        b=FF/LrKbZkjBm85piSf2NfvGycQaZuSkepMyu0JLlmwmQ+wOvv+bSgeEDIv/KILIjko
         8sgZOWLtL62JlWhEuSf8uGC2Z53TUO9PVMrg1FI0bgk8dr0TVDdVBUHNEf1ngpnKbZlU
         bPDAsLt9zj6HVuBtgCI6DkMtVdaKieum8LhBSNZspEgtY4Fz37NwDsQDFlgFIZGWuKVo
         PQqIvk53vyfS2nUGjXZNWLmR/vcu7ehL9kpxaqPSTlDZjrj54saYTfc2oAXVB0NhB9wR
         OSNQ/4yxwcWTi+KLStkB9uhkVc7/UK+KUrjJFz/3u89/PfKw7Pd5/X23vJD+DEw/XnSM
         sR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190961; x=1798795761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJGku00trt5adfs5VVTZFfz9kuF1mZ3gIJ8sKfAvDWo=;
        b=nnIF/Wk0fsfr6YLLjyyYgLnud7j8Ks/rSrRFmvVDg/oMaWXiotIT7ljtUe1OE7tGPu
         L60aCAuen06Po0aEypfE0hcjVmpe2hMuVkEEIOh4WmGK7/+M8PHZjKmTbYYgdy7e7mE4
         hbVSK7dhEFIJwqoaw6+qJhqbdbOfrz8z5mPsthVD6PgaoLDdVUkJ5rh8qWRUzqAjpbYB
         xlxxNF0FaDJv2DE4BCA5XBQIJN7JLUEiyutBtO0INGcbnYSRRpDQVr/GRvYkxrIU7HGq
         gj+lnGz1hMxhUEdlav7xyOOc757H3S9PcaoSWbL2ylczOH8MHG5HdydiY4hiECVPp7rW
         6Bpg==
X-Gm-Message-State: AB4q+uFOKGZO36kvyFEciATAge14rPdpXahhndT95uYW7vA/mvbSDxYn
	kWAFEMHYSog0hLkB2WOoz7uMqM5hOYAhuKBJg13ff+akb+AFiM3xEVkvAi9GdA==
X-Gm-Gg: AZFdTZf48wy4nYbSoPhzkM/wIYh9xU0D0pRAZvd/RpX6egoDRVewFyBUGEEKuBjy7dd
	fNPr7KxYDDluIaEldxlFg/66BReE7Rs/baRnMPxCFXJvDZjfrhIwuRh/oyNq7W/jr2SlWvn3tqN
	Z2oSbyGWuX64SO8e1IjlAgmAmhGbpqZvoCagiSnnb2y2KzOm2ASO2Yu+8rmP8szwD9+Wj+ze9PL
	Zqr4iXU98F3OASfpc9DzgcSu+9/KsFwT4Q8aQNpkp6D1VX7jwVoOUb8ycPxUOkmEfdaXo9E+n5l
	gbY4fXcvuBc9qgcax4g+5itE9bJapxf5oQRv/K1AShDDvVM5BpvQR7JJCAfss/lFLCjj0PoUvDz
	45u25aNHU38+Xti5vVO/D4+7QZwJFQvgiBxqp9Uh3tpA1cyBKzuXRPGZOA9XIa+L5paqOxdIlEf
	LjMS8EjlEtn2Q8gygAcpRBVko4jIchK/fxSkRxmkaLmQy5SGeaXABWTEKevcvtZJtLAUiCkhcQf
	n9J2dXoE8tBw8q9sBEUMpz20I0DNch4sEk1EXeTcaaTh994g1WbW/dRBHI37HfVoEhZqH5VQ9LI
	FT0R9YuDt3kW0uvcRgrQ4PyZgFURYBDbGSfPm4eldrNiFNHa0yMWJ25udSP+f6kNETSnDZdrJps
	h5Xz8NyKnTjpeSbU6m2PX5MGxQYZGaWriSOme9Yxa35ZA
X-Received: by 2002:a05:6a00:3d55:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f274dd60c2mr9875928b3a.26.1798190961323;
        Fri, 25 Dec 2026 01:29:21 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:20 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 12/12] geos: patch CVE-2026-137070
Date: Fri, 25 Dec 2026 22:28:42 +1300
Message-ID: <20261225092842.1485070-12-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135034
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Also backport commit[1] to cherry-pick fix identified by the nvd[2]

[1]https://github.com/libgeos/geos/commit/eb7971954a8a54afdc6d5ef68c7c117961837eef
[2]https://nvd.nist.gov/vuln/detail/cve-2026-137070

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../geos/geos/CVE-2026-137070_1.patch         | 48 +++++++++++++
 .../geos/geos/CVE-2026-137070_2.patch         | 67 +++++++++++++++++++
 .../recipes-navigation/geos/geos_3.14.2.bb    |  5 +-
 3 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_1.patch
 create mode 100644 meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_2.patch

diff --git a/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_1.patch b/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_1.patch
new file mode 100644
index 0000000000..011ddbb305
--- /dev/null
+++ b/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_1.patch
@@ -0,0 +1,48 @@
+From 69c07780cda0ce8711d8863ed53030c6f43e90a8 Mon Sep 17 00:00:00 2001
+From: Dan Baston <dbaston@gmail.com>
+Date: Sat, 14 Nov 2026 21:09:20 -0500
+Subject: [PATCH] util: add ensureNoCurvedTypes() helper
+
+(cherry picked from commit eb7971954a8a54afdc6d5ef68c7c117961837eef)
+
+CVE: CVE-2026-137070
+Upstream-Status: Backport [https://github.com/libgeos/geos/commit/eb7971954a8a54afdc6d5ef68c7c117961837eef]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ include/geos/util.h | 16 +++++++++++++++-
+ 1 file changed, 15 insertions(+), 1 deletion(-)
+
+diff --git a/include/geos/util.h b/include/geos/util.h
+index fe0825b85..59fcfe491 100644
+--- a/include/geos/util.h
++++ b/include/geos/util.h
+@@ -67,7 +67,7 @@ template<typename T>
+ void ensureNoCurvedComponents(const T& geom)
+ {
+     if (geom.hasCurvedComponents()) {
+-        throw UnsupportedOperationException("Curved geometry types are not supported.");
++        throw UnsupportedOperationException("Curved geometry components are not supported.");
+     }
+ }
+ 
+@@ -77,6 +77,20 @@ void ensureNoCurvedComponents(const T* geom)
+     ensureNoCurvedComponents(*geom);
+ }
+ 
++template<typename T>
++void ensureNoCurvedTypes(const T& geom)
++{
++    if (geom.hasCurvedTypes()) {
++        throw UnsupportedOperationException("Curved geometry types are not supported.");
++    }
++}
++
++template<typename T>
++void ensureNoCurvedTypes(const T* geom)
++{
++    ensureNoCurvedTypes(*geom);
++}
++
+ 
+ }
+ 
diff --git a/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_2.patch b/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_2.patch
new file mode 100644
index 0000000000..3acb289425
--- /dev/null
+++ b/meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_2.patch
@@ -0,0 +1,67 @@
+From 531d52dd921ce4f8aa2305c2cb2adb84ff540609 Mon Sep 17 00:00:00 2001
+From: Dan Baston <dbaston@gmail.com>
+Date: Thu, 19 Nov 2026 20:04:47 -0500
+Subject: [PATCH] RectangleContains: guard against curved inputs (#1617)
+
+(cherry picked from commit b6754aa2eb591a2bdabfe7f730c1e3c9c71408e5)
+
+CVE: CVE-2026-137070
+Upstream-Status: Backport [https://github.com/libgeos/geos/commit/b6754aa2eb591a2bdabfe7f730c1e3c9c71408e5]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/operation/predicate/RectangleContains.cpp |  3 +++
+ tests/unit/geom/prep/PreparedGeometryTest.cpp | 14 ++++++++++++++
+ 2 files changed, 17 insertions(+)
+
+diff --git a/src/operation/predicate/RectangleContains.cpp b/src/operation/predicate/RectangleContains.cpp
+index 3f75e8fa0..c7716fce4 100644
+--- a/src/operation/predicate/RectangleContains.cpp
++++ b/src/operation/predicate/RectangleContains.cpp
+@@ -24,6 +24,7 @@
+ #include <geos/geom/LineString.h>
+ #include <geos/geom/Coordinate.h>
+ #include <geos/geom/CoordinateSequence.h>
++#include <geos/util.h>
+ 
+ using namespace geos::geom;
+ 
+@@ -34,6 +35,8 @@ namespace predicate { // geos.operation.predicate
+ bool
+ RectangleContains::contains(const Geometry& geom)
+ {
++    util::ensureNoCurvedTypes(geom);
++
+     if(! rectEnv.contains(geom.getEnvelopeInternal())) {
+         return false;
+     }
+diff --git a/tests/unit/geom/prep/PreparedGeometryTest.cpp b/tests/unit/geom/prep/PreparedGeometryTest.cpp
+index 3934af90c..958ebe056 100644
+--- a/tests/unit/geom/prep/PreparedGeometryTest.cpp
++++ b/tests/unit/geom/prep/PreparedGeometryTest.cpp
+@@ -3,6 +3,7 @@
+ 
+ // tut
+ #include <tut/tut.hpp>
++#include <tut/tut_macros.hpp>
+ #include <utility.h>
+ // geos
+ #include <geos/geom/prep/PreparedGeometryFactory.h>
+@@ -99,5 +100,18 @@ void object::test<3>
+     ensure( pg1->contains(g2.get()) );
+ }
+ 
++template<>
++template<>
++void object::test<4>()
++{
++    set_test_name("CircularString contained in Polygon");
++
++    g1 = reader.read("POLYGON ((0 0, 10 0, 10 10, 0 10, 0 0))");
++    g2 = reader.read("CIRCULARSTRING (1 5, 5 1, 9 5)");
++
++    pg1 = prep::PreparedGeometryFactory::prepare(g1.get());
++
++    ensure_THROW(pg1->contains(g2.get()), geos::util::GEOSException);
++}
+ 
+ } // namespace tut
diff --git a/meta-oe/recipes-navigation/geos/geos_3.14.2.bb b/meta-oe/recipes-navigation/geos/geos_3.14.2.bb
index 5cc599b769..0a2a4551aa 100644
--- a/meta-oe/recipes-navigation/geos/geos_3.14.2.bb
+++ b/meta-oe/recipes-navigation/geos/geos_3.14.2.bb
@@ -6,7 +6,10 @@ LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
 GITHUB_BASE_URI = "https://github.com/libgeos/geos/releases"
-SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
+SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2 \
+           file://CVE-2026-137070_1.patch \
+           file://CVE-2026-137070_2.patch \
+"
 SRC_URI[sha256sum] = "f447cda182fb1ae439b531d71d0b2f0efc420a1b4d963be9c9be723bba804e40"
 
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
