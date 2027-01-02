Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12329.1798908050470525904
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XfbIrd8l;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5944574eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908050; x=1799512850; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YLcAU4l0+nmd2gKE1aceSOoNRPSiNHcovfUi0Hh3XtY=;
        b=XfbIrd8lTkJi14F401Y/vywH8i+DZ73jEwoX/qhSoZx4K98zTvJH9ge4G05RsRU53o
         S+Ip5vt9/f0yU3JPa4S5Gf1PCJZsaZ1lF3if/Mu0X7eoDcUcR47Px1rDvjxQOT+NsK1y
         0+UBtIXThi2WpCYrhtbyMLCz+SjkgBi3G2/UCC2dn18W+CtEuMH4FqXaSGQODqe3pGfF
         v1Vm04aYWtteb+R9xIGJmQQg1aOhgV7VEoqvZUyQbRkR17IkYluQ7GqE1f5Bte6u0EKa
         HarPV87/tzL1pqh6Jnzv+qmvC/0YrlchGmaXs37d57Dw64lco5dBbLVVxP2z8WqIi6tw
         /5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908050; x=1799512850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YLcAU4l0+nmd2gKE1aceSOoNRPSiNHcovfUi0Hh3XtY=;
        b=QDJyA2ShA/RJs0BIDvGP2BqxRL5okwXNTqYReKMjtVJDAdnL24P+fY0XEVFdGG+vl5
         qaiUe3HKOy4m0xAZn96tIajPa3laJa3/LgTlAk0SOyLONKasxrcly/cIRn2d/6itj34J
         18f8lgAKSKtSsBAIQPSozCID6VA3M/FyCQOvKERHdRiaa/7DP84xG15cmmwk6IWUb0+c
         UCESZVCwS5iN1mgwGzdDDFGljWu68vz7hL7jwuWY0eson6iQ7bpih8Y+d19a0DbsEcGp
         UI/eow34I+m/OIfmsf/aWTvs3xU5kt3rgVXl1H8sr7/pQ+mGwK0EoAzdfwom0nZIX5un
         Gl9g==
X-Gm-Message-State: AB4q+uGKMocI+eHDhy+7WirgouTUtJ2A4Qno4Hb6F4695gwJe3XXc4yh
	KFVS6fl2SJBkhDag9uoIPP6cxGeZgipox8Hrlwd0SHJ06wTMqWt7tlqdFaD83ZmS67Y=
X-Gm-Gg: AZFdTZc43dUDUvRpS+qQun8ntqyPvk8gbwkn+EwxxXAKBo2KsgvOXWoImkS70FD8ZRF
	QWBOrUka1+o+X3NkZbgYj2DKH7mLO6gF48YMcdCWCirgCDWtw3WY8QnhTisIk0HsfadlpKopc2Y
	h/maObu5LoorJzxRDIjbW817K6CzpAOlWY1m/UKYy4Nx3gXasZhVuJZyPqweLveWKLlZHb31E7R
	GtOdWdBppGpxgF+QRU4cxqNkAX5FaEhHlbFoycQPRmPHF5RupX5uK49YCrfEkbGyL2gy6R0EkG2
	AkpGYudLEJ4bX98igFdEvVh/iILZB/R9P7VcGxtwsMwXT4qshaT6l4Eci3nfS35IeV4N4J6TexW
	kzkOmsY1BodmsoKJdXO/9c+2nQhCDtLqtttSl1AoJPVq3UZZQ2jAhsLbwSZl5KqSh0cQyN6uaju
	e0RVZVeM49Z1HseS1WpLB+Q3y+DQ/AyjA3Z3n/o2eVDDBfhSpwRZlNYR7W9LI5+B1QuiX6cWx83
	e6Sw13IWtAECPMYH1Zy21zCiPQ69vLRDhY5Ekq7ZrOEik4GgG4yQt+MJJZH1cd/H2CA0ZpcTr1A
	lZv+0HDw8STDkZb1BzYWo7sgHchpuT63nCnsQ5f5Hep334xOlcW6AnY14EJer/uN0ZXmSHFZhUH
	+jOy7VEBGZGsY6IQWqzjs8fL4OclV0Z3uehbeUd7Oo+WuDYUUnqxCxAKakOywcukWf6VMMFLzxk
	vL74G/wiWW+40a/bkRur4kA7ygamP9fkfnKfmhth66wedrIeBHpqGhq+66fCbdOpLx6bloxDhyx
	sFfy64tIfOZkbnvfQD+q+beMveJkAWd8zjcEkm8jW5YRgmsErwd3Ge+oVIhqXhfoLnFMPPK8T+H
	8ZCom8F0NgL2M8IX8fSyv+49qg==
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr39129980eec.14.1798908049725;
        Sat, 02 Jan 2027 08:40:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm110895340eec.11.2027.01.02.08.40.48
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 1/2] ot-br-posix: Upgrade 2026.12.0 -> 2027.01.0
Date: Sat,  2 Jan 2027 08:40:45 -0800
Message-ID: <20270102164046.3684345-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164046.3684345-1-khem.raj@oss.qualcomm.com>
References: <20270102164046.3684345-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:40:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135261
Content-Type: text/plain; charset="utf-8"

- otbr-agent serves the OpenThread CLI itself now: ot-ctl is built by
  ot-br-posix instead of OpenThread, and otbr-agent -i opens a console.
- C++17 is the default and the minimum language standard.
- REST: unicast diagnostic queries are retried correctly, and multicast
  IPv6 destinations are accepted in diagnostic tasks.
- _meshcop-e._udp is only published while the border agent is enabled.
- Settings are kept when Join gets the dataset that is being attached.

Bundled OpenThread is updated to 6dcf3c08e, with stricter checks of DNS
and SNTP responses, of advertised prefixes and of MAC security headers,
random UDP source ports, and several message leak fixes. Mbed TLS,
cJSON and cpp-httplib did not change.

Refresh the two CMakeLists.txt patches. Select C++20 with
CMAKE_CXX_STANDARD instead of CXXFLAGS, upstream's new C++17 requirement
would add a later -std=c++17 to most files.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...sable-nonnull-compare-warning-on-gcc.patch |  4 ++--
 .../ot-br-posix/default-cxx-std.patch         | 22 +++++++++----------
 ..._2026.12.0.bb => ot-br-posix_2027.01.0.bb} | 10 ++++-----
 3 files changed, 17 insertions(+), 19 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_2026.12.0.bb => ot-br-posix_2027.01.0.bb} (91%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-cmake-Disable-nonnull-compare-warning-on-gcc.patch b/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-cmake-Disable-nonnull-compare-warning-on-gcc.patch
index 7c32166797..45c1b0008e 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-cmake-Disable-nonnull-compare-warning-on-gcc.patch
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-cmake-Disable-nonnull-compare-warning-on-gcc.patch
@@ -22,8 +22,8 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
 
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -59,6 +59,10 @@ endif()
- set(CMAKE_CXX_EXTENSIONS OFF)
+@@ -114,6 +114,10 @@ otbr_require_cxx17(otbr-config INTERFACE)
+ 
  set(CMAKE_EXE_LINKER_FLAGS "-rdynamic ${CMAKE_EXE_LINKER_FLAGS}")
  
 +if (CMAKE_CXX_COMPILER_ID MATCHES "GNU")
diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch b/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
index 923d716187..1419b54340 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
@@ -1,11 +1,14 @@
-Do not hardcode C std to C99 or C++ std to C++11 if not set
-OE compilers are using newer than these standards and absl needs C++14 minimum
+Do not hardcode C std to C99 if not set
+OE compilers are using a newer standard
+
+The recipe sets the C++ standard with CMAKE_CXX_STANDARD. Don't treat clang's
+vla-cxx-extension warning as an error.
 
 Upstream-Status: Pending
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -67,16 +67,6 @@ else()
+@@ -67,11 +67,6 @@ else()
      set(OTBR_SERVICE_TREL_URL "")
  endif()
  
@@ -14,15 +17,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
 -    set(CMAKE_C_STANDARD_REQUIRED ON)
 -endif()
 -
--if(NOT CMAKE_CXX_STANDARD)
--    set(CMAKE_CXX_STANDARD 11)
--    set(CMAKE_CXX_STANDARD_REQUIRED ON)
--endif()
--
- set(CMAKE_CXX_EXTENSIONS OFF)
- set(CMAKE_EXE_LINKER_FLAGS "-rdynamic ${CMAKE_EXE_LINKER_FLAGS}")
- 
-@@ -84,6 +74,10 @@ if (CMAKE_CXX_COMPILER_ID MATCHES "GNU")
+ if(NOT CMAKE_CXX_STANDARD OR "${CMAKE_CXX_STANDARD}" MATCHES "^(98|11|14)$")
+     set(CMAKE_CXX_STANDARD 17)
+ endif()
+@@ -118,6 +113,10 @@ if (CMAKE_CXX_COMPILER_ID MATCHES "GNU")
  	add_compile_options(-Wno-error=nonnull-compare)
  endif()
  
diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2027.01.0.bb
similarity index 91%
rename from meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb
rename to meta-networking/recipes-connectivity/openthread/ot-br-posix_2027.01.0.bb
index c08c730db9..f713150c3f 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2027.01.0.bb
@@ -25,8 +25,8 @@ SRC_URI = "git://github.com/openthread/ot-br-posix.git;protocol=https;branch=mai
            "
 
 # Submodules (recursively) listed in .gitmodules, at the revisions v${PV} pins
-SRCREV_otbr = "5b0d73192274a325a311e2569c5324d244beabaf"
-SRCREV_openthread = "d1f8c0a6badbfbd3ed60b5ed62e82826c6ba1a84"
+SRCREV_otbr = "eede2a2373b8f9cebc9157edd6a06109acf41578"
+SRCREV_openthread = "6dcf3c08e38f7e56355e8286443fc2da8cab7e3e"
 # v3.6.8
 SRCREV_mbedtls = "82e69999f91126589a28b70dd75b69fbcabe2711"
 SRCREV_mbedtlsfw = "ced31491c5ec907a6be533512f19dc1779230ac1"
@@ -41,14 +41,14 @@ SYSTEMD_SERVICE:${PN} = "otbr-agent.service"
 
 inherit pkgconfig cmake systemd
 
-# Use -std=c++20 for fixing
-# recipe-sysroot/usr/include/c++/15.1.0/ciso646:46:4: error: #warning "<ciso646> is deprecated in C++17, use <version> to detect implementation-specific macros" [-Werror=cpp]
-CXXFLAGS += "-std=c++20 -Wno-error=attributes"
+CXXFLAGS += "-Wno-error=attributes"
 # musl CMSG_NXTHDR mixes size_t and ptrdiff_t
 CXXFLAGS:append:libc-musl:toolchain-clang = " -Wno-error=sign-compare"
 LDFLAGS:append:riscv32 = " -latomic"
 
+# C++17 is the default, but there <ciso646> has a deprecation #warning (-Werror=cpp)
 EXTRA_OECMAKE = "-DBUILD_TESTING=OFF \
+                 -DCMAKE_CXX_STANDARD=20 \
                  -DOTBR_DBUS=ON \
                  -DOTBR_REST=ON \
                  -DOTBR_WEB=OFF \
