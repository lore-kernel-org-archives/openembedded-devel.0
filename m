Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30847.1798699614655932321
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 22:46:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kBDfk3VI;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so15835843eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 22:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699614; x=1799304414; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nb8NbY5IPpfYfsSySUDavr3dgefvAVA0f69AOGRSy2s=;
        b=kBDfk3VIQ9fXmpN43mti9OUNZXoQ7jEqIJj4qK6rUsACrMGsAhLvCYkUCQ4JN/kHnB
         glJnLWtEAOedyoqraVu6dqBJ5oKWlojp0R+WiEZPef+jG+2L23wHglO3qEgenea2Hbal
         xtSC/38ZNW2uiYFjLPNGdkgjGTS4B20rsR7Kk3+n5QJDcSq+wJjI1j1HI8Uk2QNf6+fs
         MNKFq6TArd7vc/zFn5V+Ne/JyMgKEhvLX+bTbJTS7dDEyFP7qU1vK8XXBaY8x0+3nRMK
         8RSYooDc69Lc29npNIFmVTSqZSDbvxWIv+GGnqoE89kXXY+DQOMvKlnCc7daBGa45jq1
         P55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699614; x=1799304414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nb8NbY5IPpfYfsSySUDavr3dgefvAVA0f69AOGRSy2s=;
        b=0uiBDM/YSaq5+GdtLmcSnJ2VnZGlkDpeYC+5aFRmIKFNivl3DqcRdRb5T3BdK0AGv/
         5pfGuuQPsO+rNIkGryyTUV87mDH9u844D+253nZJHBuu0QOCGT0S2EIMgtOcQmK/OMm3
         s060Xphfy3+s7aWAaXhVT7GBpmHrTKuvLj8Q315CHkuoNtwNM0YeVhbW0W4NTgR4y0ND
         EQ6g8Ml9e+CYaZ2JThi4tXRdOr/2xacU8aGSyRC0wbRGYz8G4abgfDo+yF65scj3tqw5
         S06jeUgF38/+waG1JnxhduUe6fNFqFSAq0cpMs5pbhxnwhH7n64Z1tJs5bO50luw6mYF
         YC3A==
X-Gm-Message-State: AB4q+uEtSeqS5MtaR9K6fIg1Mnq7BaEDkLE5pcqkD5Ds5LVY/m4hwINJ
	xuW93Y6yU7AyE3xSycTcP6LUfN7K3ZQ6bSUReSR45IT/mRvH3GOFSjFdFR77bTrQRiw=
X-Gm-Gg: AZFdTZdz/pYg1hQC8nemR21E7H0jnWlwmOF3Au/xizUxvRLBQJ6J5nHx9YKRMMB7BSP
	a994FBhhddN86/QSnzRhjttioIFzym0MHfzQ+mRMlp4nqmsZmQS0SO38vjD3A7jIF4RzW47h9Au
	dBRjUF8jmdweN6xH9HyQ4pD2QxFicAmFFOEKvdiQ8suvSlcZS2j/CgAPvcjcyWXS+dJXuzOVdGC
	Oawl/EiT5+QMPc5J0TlFGW2h9MG+LgSxrdhiOuEypeU1Mv0u++RWYyCwDkpQ5e6EfHWZ1nNLR0l
	6UiRrk+etiUOv54m33gdyA4Uq0KjYiqUqlMPmL1Ps5QU/Li8hx3GcLiWrDASLd4l1yDjizHOu+8
	vj6IsqUsrcEpeq7NGUPWZwj5022bYsRWFG24BqLH/E1MhWBZZBjcjwSOnofF6SwdtAyI2FigBzz
	dvTN5s7GemuMZ7WV2JaHiAguKZpdx8OBuWOTyaX6opNcyfDA9A9UaZEpNa/2P9rkhHRixGnt1MT
	7YF6S/4Dd1CXzBKjsrOjjvIwKk12mESBXoFLWh0N+ia5wyxfPURClnc1brp69zKk84/5H0M3YtC
	Eef8ar4bDve9j6TkWCckeeXHaqbM/LbWcn/61tb0NP9wi+oCEigV9wj+sLOPd+BJLw9ZWATbhVA
	IL4A3umBn6YvdrnZTTWfEJ6k5iVUC0pbhE8Sla7fPG0MIeIcmumHRKDPcczED2SRf4KjJlI3Vmx
	W06rbU5njHt8gwRt0fbn5vKeG4wzDzPYiYPfVXT9q0QZjKDzQ2woo/UUNugjdZwgZcUsv3N2Ses
	yaIWtv6xjrrSrSnd2v7U9cBqb0R6n2BVvh96THzDA6d7hwagzoaIgePnopoyxPUKZ1UoyaEPSpT
	g6bpPYYmPhrQXdduwKNqHSG+7g==
X-Received: by 2002:a05:7300:504:b0:387:4867:8052 with SMTP id 5a478bee46e88-38b145b4ef6mr44634686eec.0.1798699613625;
        Wed, 30 Dec 2026 22:46:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm49597684eec.10.2026.12.30.22.46.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:46:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] opentelemetry-cpp: Fix configure with the otlp_grpc PACKAGECONFIG
Date: Wed, 30 Dec 2026 22:46:51 -0800
Message-ID: <20261231064651.1753844-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 06:46:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135195
Content-Type: text/plain; charset="utf-8"

The gRPC example looks for the gRPC::grpc_cpp_plugin target, which grpc
does not provide when cross-compiling:

  CMake Error at examples/grpc/CMakeLists.txt:16 (message):
    gRPC::grpc_cpp_plugin target not found.

Use the grpc_cpp_plugin from grpc-native that cmake/grpc.cmake has
already found.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...Fix-cross-compiling-the-gRPC-example.patch | 47 +++++++++++++++++++
 .../opentelemetry/opentelemetry-cpp_1.30.0.bb |  4 +-
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-support/opentelemetry/opentelemetry-cpp/0001-EXAMPLES-Fix-cross-compiling-the-gRPC-example.patch

diff --git a/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp/0001-EXAMPLES-Fix-cross-compiling-the-gRPC-example.patch b/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp/0001-EXAMPLES-Fix-cross-compiling-the-gRPC-example.patch
new file mode 100644
index 0000000000..ffb9fa582f
--- /dev/null
+++ b/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp/0001-EXAMPLES-Fix-cross-compiling-the-gRPC-example.patch
@@ -0,0 +1,47 @@
+From a61c58b3eec913ee1d1fa0ff998dbead230a1121 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 30 Dec 2026 03:24:31 -0800
+Subject: [PATCH] [EXAMPLES] Fix cross-compiling the gRPC example
+
+When cross-compiling, cmake/grpc.cmake looks up the grpc_cpp_plugin of
+the build machine and sets gRPC_CPP_PLUGIN_EXECUTABLE, as the gRPC
+package does not provide the gRPC::grpc_cpp_plugin target then. The
+example still asks for the target, so configure fails:
+
+  CMake Error at examples/grpc/CMakeLists.txt:16 (message):
+    gRPC::grpc_cpp_plugin target not found.
+
+Use gRPC_CPP_PLUGIN_EXECUTABLE, which is set in both cases.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ examples/grpc/CMakeLists.txt | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/examples/grpc/CMakeLists.txt b/examples/grpc/CMakeLists.txt
+index 78d5f78..3571351 100644
+--- a/examples/grpc/CMakeLists.txt
++++ b/examples/grpc/CMakeLists.txt
+@@ -12,10 +12,10 @@ set(example_proto_hdrs "${CMAKE_CURRENT_BINARY_DIR}/messages.pb.h")
+ set(example_grpc_srcs "${CMAKE_CURRENT_BINARY_DIR}/messages.grpc.pb.cc")
+ set(example_grpc_hdrs "${CMAKE_CURRENT_BINARY_DIR}/messages.grpc.pb.h")
+ 
+-if(NOT TARGET gRPC::grpc_cpp_plugin)
++if(NOT gRPC_CPP_PLUGIN_EXECUTABLE)
+   message(
+     FATAL_ERROR
+-      "gRPC::grpc_cpp_plugin target not found. Please ensure that gRPC is installed and found with find_package."
++      "grpc_cpp_plugin not found. Please ensure that gRPC is installed and found with find_package."
+   )
+ endif()
+ 
+@@ -35,7 +35,7 @@ add_custom_command(
+   COMMAND
+     ${PROTOBUF_PROTOC_EXECUTABLE} ARGS "--grpc_out=${CMAKE_CURRENT_BINARY_DIR}"
+     "--cpp_out=${CMAKE_CURRENT_BINARY_DIR}" "--proto_path=${proto_file_path}"
+-    "--plugin=protoc-gen-grpc=$<TARGET_FILE:gRPC::grpc_cpp_plugin>"
++    "--plugin=protoc-gen-grpc=${gRPC_CPP_PLUGIN_EXECUTABLE}"
+     "${proto_file}")
+ 
+ add_library(example_grpc_proto ${example_grpc_srcs} ${example_grpc_hdrs}
diff --git a/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp_1.30.0.bb b/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp_1.30.0.bb
index 5f62cae2c1..5fe0668855 100644
--- a/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp_1.30.0.bb
+++ b/meta-oe/recipes-support/opentelemetry/opentelemetry-cpp_1.30.0.bb
@@ -7,7 +7,9 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
 DEPENDS = "nlohmann-json"
-SRC_URI = "gitsm://github.com/open-telemetry/opentelemetry-cpp.git;protocol=https;branch=main;tag=v${PV}"
+SRC_URI = "gitsm://github.com/open-telemetry/opentelemetry-cpp.git;protocol=https;branch=main;tag=v${PV} \
+           file://0001-EXAMPLES-Fix-cross-compiling-the-gRPC-example.patch \
+           "
 SRCREV = "c7b64ec660c1b6c65dff0932b3d1c3483bc6db64"
 
 inherit cmake pkgconfig lib_package
