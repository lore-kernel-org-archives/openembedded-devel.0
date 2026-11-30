Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28568.1796028468587217342
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uzdWVA9r;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a07078200fso5252117b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028468; x=1796633268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Cc8OBJfojzK/hv/vfB4A2KM/dBM/glDG8bTC7Vz3fI=;
        b=uzdWVA9r7E3KfUv33dYQYgr6bnoBkHOzOqdICZDXWofQJcFXncJvFsGrEmcUKRAwv+
         njMw2SLjMPQnozDzPOxBLSSvaMBHuCXAcq3TirrVOi/QtJTc50Mynf2DqooSK+RM0d5+
         6PMaBhdZo5+HMFkshmC45vxhiyfM1ISI3f4fqmmLB+ujinbO/AquszZoRd7JWxLNP+bV
         k2ev7PqJU8TSKXTmV8xUpWzCmE4ByhMUbtgUQY3gvxHMXsNQUAPTB9SjyQ+lmq5VABAq
         g8BuKJV+lueaitmf8OuJv3Y8EZ+hLc+B2wTWTyQ66uQjXXXotrvnZxGTYLHCmekDRzND
         4zFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028468; x=1796633268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Cc8OBJfojzK/hv/vfB4A2KM/dBM/glDG8bTC7Vz3fI=;
        b=LZlHHlPt8FYWAcujzl1OE43TV25O+gTKPa8hVpvrWT+jVnZxjqXh06RmduG+22VFBn
         6t83h4Znwmyz1om5eNAWtYiGUq1mXjs+hZfoQBCU/0VRg2Cu0tMHLuYz1UEWyae4iIlo
         FnO/7ppkNxQleh+nr7mTjSLngrM6byVzSW4zxKboFQvMBEauqxU/Vvut3UL+uUCVneTV
         QMUYyrIYuI4i5KIrZqpAvJQQ/bkSGuZBuyAcOJ8p9ytdQgYTrXtVNHDlX7Y0GPq+7QaL
         XxAR+k4ogp2e6hS8NiGXJs8De1zgo6uuQMkJvGtQVSRceWHtcAaOpn2BfUeery+a8yy0
         mg4A==
X-Gm-Message-State: APuU4Z+mTMQQnwk+34StktKeGTYNTncRxFPI1BFVH3WIvuULMqd4L1+f
	3+TCHXVqObIq4TIPisOlLD9yzsFBGRbJvseTWu99w3HgmcTYn1qL4jUIZ+CUTUTI
X-Gm-Gg: AZFdTZdf8e0CIBfESCQEc06HizzOrojbgzCCIWdLWnz+r6pQbTNe0EFfS+n2pO+TVOx
	afYfxuDp0UG0l8PDaUrx+RUVfHcIHCEk4/BdTieBpr1J/QKrLNmfrZg2QkkEuazyGzP/0PvxLs2
	RkvDprVkpNiJzItBU1UsmTHL9Z/kY1P2rptM2OFp0Y1L6R85izwEIcKRCMpj3szpIdDh4UWmFRo
	kDOh/d1Zq5Wlk6xwVSqZ8e8usEKusYr2I7pXICJkO3uR6Wm5OtGPv4t9kpt2HcgPgmlpYeXZsfI
	6exRZOuNlq84OJVQrJ47Ii8mnv8mLh1qznPDE66jWfXVyK9Pp+vWmPUJb/y8RQsLnDmi5isHUOn
	n8T0JdkDGPzWCA1mkeaAuTE5WzB98jMyi3SAmkopcKMcKPl4M8exbFsZ9HZqyi0TvN8BYCAEhwo
	yzxvuVjVbxfIOIKrBSO9fVW3Ubya8+kA+imuGQz9RUAvFxmrEtaonsbiMM8JoD0jLIDf4nqzRBg
	x3fQuPJB7fqVWfz/6oS4ybEcgki6ZhdhAVQAwtAr6aGPvhbR36bxGJef9/HhtD11qZZNZ7G5AWN
	F4lpx6AWXqnQg5HP9F+sDPwr388z96KIKRcZg86DwZ/64tsbkZwUPgmTT4dIFh+fcmJwVAV6A30
	ecbJgxcvV1c+vf+q+86LFYJhpGapaJeQ5MoNya92c0VlzWwCpP5uMbcl/ZLXTq86KIVgbtjJ4N+
	7tpr0O1xrcauQV66whjEZJOOaeTf6Vwydwab+n9n/6vz3R69JSex9vo8xB88MeS8zj6eWP9ivvW
	wnX3kvZ9QQLKVqZ3BK1YpWrRVl9/NcnY+sbe7tE/uqwr38oeQP/7k7gS8ax8w+T9uP0zx9GjaAc
	hKE9
X-Received: by 2002:a05:6a00:c08a:10b0:886:3a6c:a9da with SMTP id d2e1a72fcca58-8c91eaeb4b8mr23878771b3a.26.1796028467633;
        Mon, 30 Nov 2026 00:47:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 61/72] syzkaller: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:32 -0800
Message-ID: <20261130084643.1500716-62-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133498
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 22ec1469fe8c (2025-08-12) to e1f06033b21b (2026-11-27), 26=
29 commits.

Updated syscall descriptions, executor work (SYZOS KVM fixes, vhost
vsock pseudo-syscalls, newer BTF kinds, loong64 hooks), fuzzer and
manager improvements, plus the dashboard, syz-cluster and syz-agent
services, which this recipe does not build.

Regenerate syzkaller-go-mods.inc and syzkaller-licenses.inc with
go-mod-update-modules. Its "go list -deps" does not see the recipe's
CGO_ENABLED=3D0 and, with GO_INSTALL defaulting to every package, pulls in
modules only used by cgo builds and by the services (Kubernetes, genai,
Arrow). Set GO_INSTALL to the packages "make host" and "make target"
build, and run the update with CGO_ENABLED=3D0: 63 modules with Apache-2.0,
BSD-3-Clause, ISC and MIT licenses.

"make target" and "make host" compile different subsets of those
packages, and Go only extracts the modules of what it compiles. Run
"go list -deps ${GO_INSTALL}" before the build so do_populate_lic finds
every license file in both variants.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../syzkaller/syzkaller-go-mods.inc           | 125 ++++++++--------
 .../syzkaller/syzkaller-licenses.inc          | 141 +++++++++---------
 ...-syzos.sh-Use-OBJDUMP-when-it-is-set.patch |  36 +++++
 .../recipes-test/syzkaller/syzkaller_git.bb   |  28 +++-
 4 files changed, 190 insertions(+), 140 deletions(-)
 create mode 100644 meta-oe/recipes-test/syzkaller/syzkaller/0001-tools-che=
ck-syzos.sh-Use-OBJDUMP-when-it-is-set.patch

diff --git a/meta-oe/recipes-test/syzkaller/syzkaller-go-mods.inc b/meta-oe=
/recipes-test/syzkaller/syzkaller-go-mods.inc
index 807f2367a2..711cf58cea 100644
--- a/meta-oe/recipes-test/syzkaller/syzkaller-go-mods.inc
+++ b/meta-oe/recipes-test/syzkaller/syzkaller-go-mods.inc
@@ -1,76 +1,71 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
 SRC_URI +=3D "\
-    gomod://cel.dev/expr;version=3Dv0.24.0;sha256sum=3D4456189315133136b72=
bfb40312d731c8957cce38a2807ac21d09f5158259bb7 \
-    gomod://cloud.google.com/go;version=3Dv0.121.3;sha256sum=3Debd16ecd463=
7745c842ecc337241a4d77cd9cdb1a2f422c7f9cabc477ae5da25 \
-    gomod://cloud.google.com/go/auth;version=3Dv0.16.2;sha256sum=3D38f4f9f=
b94b864bff2e7852c826ae6605a9fda6510cc6b6b3e02a047dd4243cd \
-    gomod://cloud.google.com/go/auth/oauth2adapt;version=3Dv0.2.8;sha256su=
m=3D4cd64264bafc4dd05f645452d6e1485adf92309130bd82b4c595db10cd534963 \
-    gomod://cloud.google.com/go/bigquery;version=3Dv1.69.0;sha256sum=3Dfea=
7514e6dde4d4c9bd1d334034d89c980759afa303f020c3a273f7d9f3c095d \
-    gomod://cloud.google.com/go/compute/metadata;version=3Dv0.7.0;sha256su=
m=3D89c19841bf87fe53034aed53505c527fe6674d3bf0f21c0e972374f94fb08eb4 \
-    gomod://cloud.google.com/go/iam;version=3Dv1.5.2;sha256sum=3D5ef0d3a00=
d72b44c498688551616bce430386bbfc99b5a7f76c0788a92733984 \
-    gomod://cloud.google.com/go/monitoring;version=3Dv1.24.2;sha256sum=3Dd=
93cb9138747418f2e2731c2312c4dc1a75daf3c2a35be7a337901c5c7251381 \
-    gomod://cloud.google.com/go/spanner;version=3Dv1.82.0;sha256sum=3D6c99=
7bbf50a2d9dee4094bf13cc0440d6ee7ec707c681ecbc58097bf99e3fb86 \
-    gomod://cloud.google.com/go/storage;version=3Dv1.55.0;sha256sum=3Db14e=
f810eb8117e7c8a7e3478b7d48434929264d89d62640e08b05c48b3cfcc6 \
-    gomod://github.com/GoogleCloudPlatform/grpc-gcp-go/grpcgcp;version=3Dv=
1.5.2;sha256sum=3Dd5c597a20d3a7057a9c3b3ada021930351247baf5e65f08996cecc840=
27446b1 \
-    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/det=
ectors/gcp;version=3Dv1.28.0;sha256sum=3D9fa827784e2495cd18f204e06abbd109a9=
dbe1a3b330bf82294b8aac7285ad3b \
-    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/exp=
orter/metric;version=3Dv0.52.0;sha256sum=3D999dd61d8aa7b61f89b547ad271c4597=
bddd3de3c4e9801a672fe2d759ff5c3a \
-    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/int=
ernal/resourcemapping;version=3Dv0.52.0;sha256sum=3D2d0f67011ae88b291137176=
80c240c02ef3c3c84ab74868b11fcc831c59fcc17 \
+    gomod://cel.dev/expr;version=3Dv0.25.2;sha256sum=3Dc39e70b056124141413=
ba8c80cfca8a5f6becd0c870a4c48788cd15d625db975 \
+    gomod://cloud.google.com/go;version=3Dv0.123.0;sha256sum=3De9c9509cf75=
beb9516795eeb113d01a20e2a71496a66ed736b6ed2a516878d52 \
+    gomod://cloud.google.com/go/auth;version=3Dv0.24.1-0.20261001053825-db=
c26066f70a;sha256sum=3D7dc5ed5fe3bb149bfa02d8dd76264cbe79e496db03c2a8fd9017=
8c8934fc686c \
+    gomod://cloud.google.com/go/auth/oauth2adapt;version=3Dv0.3.0;sha256su=
m=3D4c991104cea02fe9f2aba1d177a691b57f5988ecf63aee4aefa05b77b0fd405a \
+    gomod://cloud.google.com/go/compute/metadata;version=3Dv0.10.0;sha256s=
um=3D5814f9cc62d49d73e213091485cf977037ec4c219d1d831422c24f2f40735346 \
+    gomod://cloud.google.com/go/iam;version=3Dv1.14.0;sha256sum=3Ddb617c93=
74fbb4f468019e621de3ec4c1cd9c6f8374a2719d9fcc7c9d54be5a5 \
+    gomod://cloud.google.com/go/monitoring;version=3Dv1.30.0;sha256sum=3D5=
726b06143f5a46007f514f0755911543752b674dbd0a08170ce4f0de2d2564f \
+    gomod://cloud.google.com/go/storage;version=3Dv1.64.0;sha256sum=3Dcf93=
516fd77415c19f68390f5ee2d6bfc318d5982e3db952444cf23b49585d7d \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/det=
ectors/gcp;version=3Dv1.34.0;sha256sum=3D015c095ef37f71a767379525ec16cd7d4f=
11aa249f0e9cc8aa5f5726d04e4b85 \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/exp=
orter/metric;version=3Dv0.57.0;sha256sum=3D52a49b23d1cf625b39b0301868454681=
4dcda532d6ad6da9aadbfd3df419b42f \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/int=
ernal/resourcemapping;version=3Dv0.57.0;sha256sum=3D2d24f5866c4d9978043bf7c=
830aa09ac17fc3eb3916e9dd1e9edb2078e61e922 \
     gomod://github.com/VividCortex/gohistogram;version=3Dv1.0.0;sha256sum=
=3D16ebeceeb7e4066f90edbfb90282cd90d4dad0f71339199551de3fbdc7e8c545 \
-    gomod://github.com/apache/arrow/go/v15;version=3Dv15.0.2;sha256sum=3D8=
7b75aac27b395f651f232b4b89c184a6ab23a65596acc46b4efacb116f98adf \
     gomod://github.com/beorn7/perks;version=3Dv1.0.1;sha256sum=3D25bd9e2d9=
4aca770e6dbc1f53725f84f6af4432f631d35dd2c46f96ef0512f1a \
     gomod://github.com/cespare/xxhash/v2;version=3Dv2.3.0;sha256sum=3D145a=
26cdc7c49db566017b807c4989ee7f7ddeb569423e9cb99f995fac3621d3 \
-    gomod://github.com/cncf/xds/go;version=3Dv0.0.0-20250501225837-2ac532f=
d4443;sha256sum=3Dc7b36d6c805ab8718fa8700f69bee29c225f10258fd29315683b10239=
8c013a8 \
-    gomod://github.com/envoyproxy/go-control-plane/envoy;version=3Dv1.32.4=
;sha256sum=3D6baebcc1f441672ade0dacb4ca553a3d857f915590ca07bbe79314ddf62e6f=
ae \
-    gomod://github.com/envoyproxy/protoc-gen-validate;version=3Dv1.2.1;sha=
256sum=3Dad9d2639aff17db6be291069c5463c46ed8ac37a0c6c1b57fae5465c5effb567 \
-    gomod://github.com/felixge/httpsnoop;version=3Dv1.0.4;sha256sum=3D75aa=
471311265e9860df0e523400b4650ed0c1a33262786a421f07226792e494 \
-    gomod://github.com/go-jose/go-jose/v4;version=3Dv4.1.0;sha256sum=3D272=
74e6a0878655e62a8c042934dfbb33c6db5992bc31b21df5df6c1cb944e58 \
-    gomod://github.com/go-logr/logr;version=3Dv1.4.3;sha256sum=3D523d7a358=
7fe73f61ef41c8bc627f7d7f38de8104d46278154b307e60770ad70 \
+    gomod://github.com/cncf/xds/go;version=3Dv0.0.0-20260202195803-dba9d58=
9def2;sha256sum=3D6f1b8ceaaa6e773dba2595bfe7b75f54d98f901c8f1340d420138095b=
36778fa \
+    gomod://github.com/envoyproxy/go-control-plane/envoy;version=3Dv1.37.0=
;sha256sum=3Ddea96dd46aa4480f6f5dad6b52b9059d088d06a090968557dafa8cd633f629=
a2 \
+    gomod://github.com/envoyproxy/protoc-gen-validate;version=3Dv1.3.3;sha=
256sum=3D83a909ec95b94609da1f610a866e0553dd4ac3a7b485f7dc5c734692fa326754 \
+    gomod://github.com/felixge/httpsnoop;version=3Dv1.1.0;sha256sum=3De340=
5a361843f8e69f64e41b523512925cd50fd5ea108b7912534922c31b00e7 \
+    gomod://github.com/go-jose/go-jose/v4;version=3Dv4.1.6;sha256sum=3D625=
06f3369fc124682356bbe8eb442f982422401dda99ace200694efc962da76 \
+    gomod://github.com/go-logr/logr;version=3Dv1.4.4;sha256sum=3D3ab107c1d=
280ce798eaa744efd595982fa709d4023f3f38d24189827483c1710 \
     gomod://github.com/go-logr/stdr;version=3Dv1.2.2;sha256sum=3D9dd6893bf=
700198485ae699640b49bc1efbc6c73b37cb5792a0476e1fd8f7fef \
-    gomod://github.com/goccy/go-json;version=3Dv0.10.5;sha256sum=3D96e417d=
4493705f470f7f29858a09cdbe68330f2d7e74cd024fbace4745c0615 \
-    gomod://github.com/golang/groupcache;version=3Dv0.0.0-20241129210726-2=
c02b8208cf8;sha256sum=3D163367355442a630b12b0b452892cd98e99fcfdf7e40b68d358=
be73479cc1c23 \
     gomod://github.com/golang/protobuf;version=3Dv1.5.4;sha256sum=3D9a2f43=
d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
-    gomod://github.com/google/flatbuffers;version=3Dv25.1.24+incompatible;=
sha256sum=3D925600f16ce3b62c77aff5a662435984ed37af7cc05577169564e902e0c31c2=
9 \
-    gomod://github.com/google/s2a-go;version=3Dv0.1.9;sha256sum=3Dbf8f4b15=
9d3fc201477822ed2514e4f05f58c764b78ffed73ec0accce5fb7f07 \
+    gomod://github.com/google/flatbuffers;version=3Dv25.12.19+incompatible=
;sha256sum=3De029cc5ea5f0661de945a92a8eeaa8372e6af5d0aac4c87e9bbe883ad57afd=
96 \
+    gomod://github.com/google/s2a-go;version=3Dv0.1.11;sha256sum=3Dee48fb2=
49912b3e655080ad30d938d6b8f9864e1d16242879a69f51519745f86 \
     gomod://github.com/google/uuid;version=3Dv1.6.0;sha256sum=3Dd0f02f3772=
17f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
-    gomod://github.com/googleapis/enterprise-certificate-proxy;version=3Dv=
0.3.6;sha256sum=3D6c44108f588c97a6a08b5ed907c3cc47dce31913f219a6d02b13e463d=
355603c \
-    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.14.2;sha256sum=3D=
1cd109cf4d1a81363f956885d1f7e7086bf9805122dbcf9382ca0c54a21979d5 \
+    gomod://github.com/googleapis/enterprise-certificate-proxy;version=3Dv=
0.3.23;sha256sum=3D32ff02358b87b237ed6eb6edb7e76aa6b1ade05fbd3c6cd88426323e=
a72a23a6 \
+    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.27.0;sha256sum=3D=
aaa3967d42c6b5b6033eb004f5520352230ab6f71b9636545be284795538d0fc \
     gomod://github.com/gorilla/handlers;version=3Dv1.5.2;sha256sum=3D7a69a=
0605890d69e91404e46b2d2063ef3c5c4e05c844ea154ef95d3479d7b7b \
-    gomod://github.com/ianlancetaylor/demangle;version=3Dv0.0.0-2025062521=
2726-86fd2c0a1a74;sha256sum=3D7ad8b2ba609745ed4b8923c0c2e8ab44acf7386eb0d6f=
d7ad7bf6da962bd0743 \
-    gomod://github.com/klauspost/compress;version=3Dv1.18.0;sha256sum=3Dc4=
679e4cbc820a21758199d985be754abf5eb2a38e6f1de95cd70b2e7ef06905 \
-    gomod://github.com/klauspost/cpuid/v2;version=3Dv2.2.10;sha256sum=3Ddb=
89665fa22cef477dc551b72d49707c516b749c17ed154bf67eb8081ee08dff \
+    gomod://github.com/ianlancetaylor/demangle;version=3Dv0.0.0-2026050504=
4615-1ff4bf46051f;sha256sum=3Db7081184ec993d3e8539219dc174141fb37f71e6e7272=
57467d03c0561dac4fb \
     gomod://github.com/munnerz/goautoneg;version=3Dv0.0.0-20191010083416-a=
7dc8b61c822;sha256sum=3D3d7ce17916779890be02ea6b3dd6345c3c30c1df502ad9d8b5b=
9b310e636afd9 \
-    gomod://github.com/pierrec/lz4/v4;version=3Dv4.1.18;sha256sum=3Db397db=
34ff05610125e7c9de6de067a174a70ba3ba7dac81ba8ce4f22b1c0933 \
-    gomod://github.com/prometheus/client_golang;version=3Dv1.23.0;sha256su=
m=3Df104d43e35b9217845792ec8eabbde59e31a11aaba64c47408cff8bafde2aa9e \
-    gomod://github.com/prometheus/client_model;version=3Dv0.6.2;sha256sum=
=3D67017b19f220c6ab91ecfdd10a93824e2a8b09fcb6390054dbdc49df3354a9ca \
-    gomod://github.com/prometheus/common;version=3Dv0.65.0;sha256sum=3Dc97=
b1ab4d2c723923b367dbe48c283eafc0b94eb14faf8c98d81746b015242a9 \
-    gomod://github.com/prometheus/procfs;version=3Dv0.16.1;sha256sum=3De4b=
74815566cbf5aa372d23e1de32f16ac5c3c4c80bc94a31fdee60a1de6074a \
-    gomod://github.com/sergi/go-diff;version=3Dv1.4.0;sha256sum=3D63aef186=
0b251af1421ba0a014a6bb08a60833f13f948f3d88d66754bb484f53 \
-    gomod://github.com/spiffe/go-spiffe/v2;version=3Dv2.5.0;sha256sum=3D3b=
96ee2cef9a550ec779125216a03225fff44d3d702d51b6ef21e2202d2517d6 \
-    gomod://github.com/ulikunitz/xz;version=3Dv0.5.12;sha256sum=3D0cba3268=
140e7c112c329b19ce3d4c8d4768a784fe0c80112bfa7bf43ace1a4a \
-    gomod://github.com/zeebo/errs;version=3Dv1.4.0;sha256sum=3D5b7fb5cbe6b=
bd36933e8c98572f85121994e9842aefc90986f8d3a192cb69257 \
-    gomod://github.com/zeebo/xxh3;version=3Dv1.0.2;sha256sum=3D190e5ef1f67=
2e9321a1580bdd31c6440fde6044ca8168d2b489cf50cdc4f58a6 \
-    gomod://go.opencensus.io;version=3Dv0.24.0;sha256sum=3D203a767d7f8e7c1=
ebe5588220ad168d1e15b14ae70a636de7ca9a4a88a7e0d0c \
-    gomod://go.opentelemetry.io/auto/sdk;version=3Dv1.1.0;sha256sum=3D006d=
3a5a7292d11f093ce65fcd5a15d15fb7bd11d0e066503f91bd64c4bffe2c \
-    gomod://go.opentelemetry.io/contrib/detectors/gcp;version=3Dv1.36.0;sh=
a256sum=3D67e381df5c7e78edda7b773ebdef6e5dad42486e87eec838329ade6919985119 \
-    gomod://go.opentelemetry.io/contrib/instrumentation/google.golang.org/=
grpc/otelgrpc;version=3Dv0.61.0;sha256sum=3D9812bf570350cd1377bf458b71ea5d9=
fffe44733fc2dccbcfd1f5c564a6b27b7 \
-    gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;=
version=3Dv0.61.0;sha256sum=3D0009120ed94c4279573eea0f01841f7c9ff51cafd1c95=
59fc09820c9f870f399 \
-    gomod://go.opentelemetry.io/otel;version=3Dv1.36.0;sha256sum=3Df3cdc5d=
41b3056ab4fa95ee1145708d12e5a5fd0106f79c3f0133a7f5f1ef799 \
-    gomod://go.opentelemetry.io/otel/metric;version=3Dv1.36.0;sha256sum=3D=
a4ff3b88cca25a317752193a65547250822cdd6acfa08d9cbb57071d1e1c4951 \
-    gomod://go.opentelemetry.io/otel/sdk;version=3Dv1.36.0;sha256sum=3Dd16=
c77fb714cca3036530fddba0baf5f1ad21a6de8dffd73130668807c61b01a \
-    gomod://go.opentelemetry.io/otel/sdk/metric;version=3Dv1.36.0;sha256su=
m=3D946a0d0d2b5ab3636a848a3041f8b7bd91e505cd563dc9907a3836076c9e214f \
-    gomod://go.opentelemetry.io/otel/trace;version=3Dv1.36.0;sha256sum=3Df=
8877234c555f5f793fed92b17e2bf6744f6c504871eb713fa1e916ba0b6c6b6 \
-    gomod://golang.org/x/crypto;version=3Dv0.40.0;sha256sum=3D6a55423d3273=
59615db923c5f17e5f10c4c7d91c39ef8d0b7f6e0876f89ff9da \
-    gomod://golang.org/x/exp;version=3Dv0.0.0-20250711185948-6ae5c78190dc;=
sha256sum=3D01d8fecd44e904b86e66c78cf6b403b27312513c0534455ee7b9c86600d9b7a=
a \
-    gomod://golang.org/x/net;version=3Dv0.42.0;sha256sum=3Dcc9f79d1c8a796c=
756b636cee007b4ac5eba7b1f3276cd42658f4ac4a28cfbc1 \
-    gomod://golang.org/x/oauth2;version=3Dv0.30.0;sha256sum=3D1e1028d0b190=
948f0cd44229bfa298440cb2481f601f992e12424bc6fa1f183c \
-    gomod://golang.org/x/sync;version=3Dv0.16.0;sha256sum=3Dca43984183eb14=
f7f50d33da350312fed1c42e106dceac2437bfd5084b497dcd \
-    gomod://golang.org/x/sys;version=3Dv0.34.0;sha256sum=3D27d5489227865ff=
ffc3fbbbaf6100952ca2925eba19cfdff01e6e76b986b4bb4 \
-    gomod://golang.org/x/text;version=3Dv0.27.0;sha256sum=3D1230ce66d74ed4=
510f1578f25b4e53beee00926dc24c86fab7242637f8415ea8 \
-    gomod://golang.org/x/time;version=3Dv0.12.0;sha256sum=3Dcdcb04c43b1129=
19c5e0d0fa1d90769124ad56918a44e6cb0747876ed7e5015c \
-    gomod://golang.org/x/xerrors;version=3Dv0.0.0-20240903120638-7835f813f=
4da;sha256sum=3D07ee9f680118861ee732ce0df4553b834383b87e0519fb9a0990c51d7ab=
d6885 \
-    gomod://google.golang.org/api;version=3Dv0.237.0;sha256sum=3D944b38303=
416810562a220f444ec7c0c13834793a9e7e46ce0f644c3c5b478e0 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.25.0;sha256su=
m=3D677986b15218e6e5f740fd0801a6024726e71bf909ca1a504417eae281df4519 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.6.3;sha256sum=
=3D92f5d9a39b75bdc3f6733563934438148a3c3661420a8f742fea8cbf40d39abe \
+    gomod://github.com/prometheus/common;version=3Dv0.72.0;sha256sum=3D7ba=
7a7e373c9c87626224e24526d664972848b24a00f36923b94e2e93a6fe182 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.22.0;sha256sum=3De13=
d43da4a9773cecdfa8b86e745bbd8efda07b005402c673a1e882b6dbb6804 \
+    gomod://github.com/spiffe/go-spiffe/v2;version=3Dv2.8.1;sha256sum=3Ddf=
34d070c935ee4e5fa9f66ea5d82eaeb28f130be69b87805bf5a4ce6e2763ce \
+    gomod://github.com/stretchr/testify;version=3Dv1.12.1;sha256sum=3D6874=
ed1c4b0b7e9feb27989b16c179b36590020633436ae260cefc5f5565589f \
+    gomod://github.com/ulikunitz/xz;version=3Dv0.5.15;sha256sum=3Dca1830f9=
abc6c99a003ad28f2b145ea0af0c99d5769ddff08d23ce055959fd12 \
+    gomod://github.com/yuin/goldmark;version=3Dv1.8.6;sha256sum=3D6cb11723=
302ba0dd45f8d7a26f7fa3c48be23523622c18293783ce82a3c5de46 \
+    gomod://go.opentelemetry.io/auto/sdk;version=3Dv1.2.1;sha256sum=3Da08a=
16fc0a7041cdb875f47a260a56000632212c85f65a302a043c76380c8335 \
+    gomod://go.opentelemetry.io/contrib/detectors/gcp;version=3Dv1.44.0;sh=
a256sum=3D5d071282c30ae2ba273984315615de34bf670216d2adac37137b346f52ac2cb2 \
+    gomod://go.opentelemetry.io/contrib/instrumentation/google.golang.org/=
grpc/otelgrpc;version=3Dv0.68.0;sha256sum=3Dddc8a80568f4d34ed938e8372295b3e=
7745af69b57f03475b449318d01d7fde7 \
+    gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;=
version=3Dv0.69.0;sha256sum=3D6f2e1d300fe09d55ef13886efa33b06e9bcbd4d5f04f0=
014b0a2871402a28a28 \
+    gomod://go.opentelemetry.io/otel;version=3Dv1.47.0;sha256sum=3D275ce19=
c11b3f26830a4b3d884e6a59f3e4ef51e519ef3fc3bcbcc5e71f9b37d \
+    gomod://go.opentelemetry.io/otel/log;version=3Dv1.47.0;sha256sum=3D6f9=
9ff1e779241c778d62872f651ea7bafce80246b5cfac321aa133f196ad811 \
+    gomod://go.opentelemetry.io/otel/metric;version=3Dv1.47.0;sha256sum=3D=
cfa35ad1f540114d39a381cf8773ba7d2aab47f0fa42040d409e86dee9ab27f6 \
+    gomod://go.opentelemetry.io/otel/sdk;version=3Dv1.47.0;sha256sum=3Dc01=
b323e4173c1700ee0352533bdc26816d1e4fa33fb15a0c24b35f9978c4918 \
+    gomod://go.opentelemetry.io/otel/sdk/metric;version=3Dv1.47.0;sha256su=
m=3D0d63b5fa4f373296a54137ed76e74dfc0b267bb5e579f313d1e76eb1bd919c37 \
+    gomod://go.opentelemetry.io/otel/trace;version=3Dv1.47.0;sha256sum=3Dd=
fffa6cb848954b5d3413007b6553ad3e508a9fc992a81ab4bd9026c236229be \
+    gomod://go.yaml.in/yaml/v3;version=3Dv3.0.5;sha256sum=3Df2d70caa35f662=
83aec58b889af8c5f07c374c5934be27a738c1215263e19205 \
+    gomod://golang.org/x/crypto;version=3Dv0.58.0;sha256sum=3Db0a45594cda2=
0ddb4264d84aeff9b588b8570bf6a2833c51a0b821734a298d95 \
+    gomod://golang.org/x/net;version=3Dv0.61.0;sha256sum=3Df6843a98d608298=
e48a6ca287292c9a6fae066284050ce174d5ffb781c9b3dcf \
+    gomod://golang.org/x/oauth2;version=3Dv0.37.0;sha256sum=3D82b0472ff31d=
57867bfb95e28c2906acd54764949a215b6a01bda40f4ae4c3bd \
+    gomod://golang.org/x/sync;version=3Dv0.24.0;sha256sum=3Dca3fcf3ea8259e=
75891f7947e1a816a5b89402c542d45d8bbbd9e061b0c58019 \
+    gomod://golang.org/x/sys;version=3Dv0.49.0;sha256sum=3De73a06591ca0d70=
16ce3ccb45c36a8ed7128468aecc1a357f94d815c760c6b31 \
+    gomod://golang.org/x/text;version=3Dv0.43.0;sha256sum=3Db75131f628f6e2=
e4892fd638d33127e952a5027775e0162b94ba069cb4e13863 \
+    gomod://golang.org/x/time;version=3Dv0.16.0;sha256sum=3Dac27777be80888=
59ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
+    gomod://google.golang.org/api;version=3Dv0.304.0;sha256sum=3Dd8d89b9b5=
d9fb55e25f3072adf0501abd0e6bf0af50411be149fcd7d41c22307 \
     gomod://google.golang.org/appengine/v2;version=3Dv2.0.6;sha256sum=3D9e=
ab40689a66240d1132f31d2418a03776221ed07c3f72e22e9527ad063c9dde \
-    gomod://google.golang.org/genproto;version=3Dv0.0.0-20250603155806-513=
f23925822;sha256sum=3D631efdcf106cc5af4bb1e3298a40eedebe8a023a408b0465a5cb3=
ee486a57879 \
-    gomod://google.golang.org/genproto/googleapis/api;version=3Dv0.0.0-202=
50603155806-513f23925822;sha256sum=3Dec9d0cf0e96082fc6eef3a8beeb4cb74951294=
a57dac0d501b25a37e64df2594 \
-    gomod://google.golang.org/genproto/googleapis/rpc;version=3Dv0.0.0-202=
50603155806-513f23925822;sha256sum=3D3b43fafd95300765d08eb0d0137b699c5ee9c1=
05b6af93c4916e7081c97b3a75 \
-    gomod://google.golang.org/grpc;version=3Dv1.73.0;sha256sum=3D7d628abd6=
c4c133205db6b72e374bbd2f438b12a2a5f838f34fd8d95d91f8c0b \
-    gomod://google.golang.org/protobuf;version=3Dv1.36.6;sha256sum=3D3294a=
c8ea5089b3c231351afaea4f012e8027a9beeb523bbf31dcb383cc0ab99 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20261012220534-434=
1edf3f941;sha256sum=3Df62a50ea7791768298f4e811acdbd05fe267a9b9ed1c7c4d57aa0=
f029c047db4 \
+    gomod://google.golang.org/genproto/googleapis/api;version=3Dv0.0.0-202=
61012220534-4341edf3f941;sha256sum=3D0167b14fa3bb74f04f9e477569082e3879c11d=
c193e3e9a62042d59ac996c3bc \
+    gomod://google.golang.org/genproto/googleapis/rpc;version=3Dv0.0.0-202=
61012220534-4341edf3f941;sha256sum=3D4728954680ee41fdb6d90adddcb175edb179af=
d93d1a7237e60b1e969626162c \
+    gomod://google.golang.org/grpc;version=3Dv1.84.0;sha256sum=3Da14bebefb=
ac1ec115d9e1f8042006c185d65adf43a91644f3e58df0688831b95 \
+    gomod://google.golang.org/protobuf;version=3Dv1.36.12;sha256sum=3D68f8=
a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
 "
diff --git a/meta-oe/recipes-test/syzkaller/syzkaller-licenses.inc b/meta-o=
e/recipes-test/syzkaller/syzkaller-licenses.inc
index eea869aaa1..490d67c745 100644
--- a/meta-oe/recipes-test/syzkaller/syzkaller-licenses.inc
+++ b/meta-oe/recipes-test/syzkaller/syzkaller-licenses.inc
@@ -1,83 +1,78 @@
-LICENSE +=3D "AND BSD-3-Clause AND MIT"
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+LICENSE +=3D "AND Apache-2.0 AND BSD-3-Clause AND ISC AND MIT"
=20
 LIC_FILES_CHKSUM +=3D "\
-    file://pkg/mod/cel.dev/expr@v0.24.0/LICENSE;md5=3D3b83ef96387f14655fc8=
54ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/auth/oauth2adapt@v0.2.8/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/auth@v0.16.2/LICENSE;md5=3D3b83ef96=
387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/bigquery@v1.69.0/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/compute/metadata@v0.7.0/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/iam@v1.5.2/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/monitoring@v1.24.2/LICENSE;md5=3D3b=
83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/spanner@v1.82.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go/storage@v1.55.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go@v0.121.3/LICENSE;md5=3D3b83ef96387f=
14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/!google!cloud!platform/grpc-gcp-go/grpcgcp@v=
1.5.2/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/detectors/gcp@v1.28.0/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57=
;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/exporter/metric@v0.52.0/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd=
57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/internal/resourcemapping@v0.52.0/LICENSE;md5=3D3b83ef96387f14655fc85=
4ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cel.dev/expr@v0.25.2/LICENSE;md5=3D3b83ef96387f14655fc8=
54ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth/oauth2adapt@v0.3.0/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth@v0.24.1-0.20261001053825-dbc26=
066f70a/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/compute/metadata@v0.10.0/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/iam@v1.14.0/LICENSE;md5=3D3b83ef963=
87f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/monitoring@v1.30.0/LICENSE;md5=3D3b=
83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/storage@v1.64.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go@v0.123.0/LICENSE;md5=3D3b83ef96387f=
14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/detectors/gcp@v1.34.0/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57=
;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/exporter/metric@v0.57.0/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd=
57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/internal/resourcemapping@v0.57.0/LICENSE;md5=3D3b83ef96387f14655fc85=
4ddc3c6bd57;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/!vivid!cortex/gohistogram@v1.0.0/LICENSE;md5=
=3D13880cf5821e7668762c89bb8a6045d3;spdx=3DMIT \
-    file://pkg/mod/github.com/apache/arrow/go/v15@v15.0.2/LICENSE.txt;md5=
=3D9046099156f93a7f0ac340571476a58b;spdx=3DUnknown \
     file://pkg/mod/github.com/beorn7/perks@v1.0.1/LICENSE;md5=3D0d0738f37e=
e8dc0b5f88a32e83c60198;spdx=3DMIT \
     file://pkg/mod/github.com/cespare/xxhash/v2@v2.3.0/LICENSE.txt;md5=3D8=
02da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
-    file://pkg/mod/github.com/cncf/xds/go@v0.0.0-20250501225837-2ac532fd44=
43/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/envoyproxy/go-control-plane/envoy@v1.32.4/LI=
CENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/envoyproxy/protoc-gen-validate@v1.2.1/LICENS=
E;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/felixge/httpsnoop@v1.0.4/LICENSE.txt;md5=3D6=
84da2bf3eed8fc8860e75ad84638225;spdx=3DMIT \
-    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.0/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/go-logr/logr@v1.4.3/LICENSE;md5=3De3fc50a88d=
0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/cncf/xds/go@v0.0.0-20260202195803-dba9d589de=
f2/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/go-control-plane/envoy@v1.37.0/LI=
CENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/protoc-gen-validate@v1.3.3/LICENS=
E;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/felixge/httpsnoop@v1.1.0/LICENSE.txt;md5=3D6=
84da2bf3eed8fc8860e75ad84638225;spdx=3DMIT \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.6/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.6/json/LICENSE;md5=
=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/go-logr/logr@v1.4.4/LICENSE;md5=3De3fc50a88d=
0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/go-logr/stdr@v1.2.2/LICENSE;md5=3D86d3f3a95c=
324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/goccy/go-json@v0.10.5/LICENSE;md5=3D33a07164=
132d795872805bfc53f6097d;spdx=3DMIT \
-    file://pkg/mod/github.com/golang/groupcache@v0.0.0-20241129210726-2c02=
b8208cf8/LICENSE;md5=3D19cbd64715b51267a47bf3750cc6a8a5;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/google/flatbuffers@v25.1.24+incompatible/LIC=
ENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/google/s2a-go@v0.1.9/LICENSE.md;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/google/flatbuffers@v25.12.19+incompatible/LI=
CENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/s2a-go@v0.1.11/LICENSE.md;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=3D88073b6dd8e=
c00fe09da59e0b6dfded1;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/googleapis/enterprise-certificate-proxy@v0.3=
.6/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/googleapis/gax-go/v2@v2.14.2/LICENSE;md5=3D0=
dd48ae8103725bd7b401261520cdfbb;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/ianlancetaylor/demangle@v0.0.0-2025062521272=
6-86fd2c0a1a74/LICENSE;md5=3D81729dc66d48cba483290ca39318923d;spdx=3DUnknow=
n \
-    file://pkg/mod/github.com/klauspost/compress@v1.18.0/LICENSE;md5=3Dd0f=
d9ebda39468b51ff4539c9fbb13a8;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/googleapis/enterprise-certificate-proxy@v0.3=
.23/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/googleapis/gax-go/v2@v2.27.0/LICENSE;md5=3D0=
dd48ae8103725bd7b401261520cdfbb;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/gorilla/handlers@v1.5.2/LICENSE;md5=3Dc30eee=
78985cf2584cded5f89ba3d787;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/ianlancetaylor/demangle@v0.0.0-2026050504461=
5-1ff4bf46051f/LICENSE;md5=3D81729dc66d48cba483290ca39318923d;spdx=3DBSD-3-=
Clause \
     file://pkg/mod/github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc=
8b61c822/LICENSE;md5=3D0c241922fc69330e2e5590de114f3bf5;spdx=3DBSD-3-Clause=
 \
-    file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.18/LICENSE;md5=3D09ece85=
f3c312a63b522bfc6ebd44943;spdx=3DUnknown \
-    file://pkg/mod/github.com/prometheus/client_golang@v1.23.0/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/prometheus/client_model@v0.6.2/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/prometheus/common@v0.65.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/prometheus/procfs@v0.16.1/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/sergi/go-diff@v1.4.0/APACHE-LICENSE-2.0;md5=
=3D2ee41112a44fe7014dce33e26468ba93;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/spiffe/go-spiffe/v2@v2.5.0/LICENSE;md5=3D86d=
3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/ulikunitz/xz@v0.5.12/LICENSE;md5=3D3c8225532=
3cf3d48815acdbf9068b715;spdx=3DUnknown \
-    file://pkg/mod/github.com/zeebo/errs@v1.4.0/LICENSE;md5=3D84914ab36fc0=
eb48edbaa53e66e8d326;spdx=3DMIT \
-    file://pkg/mod/github.com/zeebo/xxh3@v1.0.2/LICENSE;md5=3Dacf3e468cbf9=
2b877ec5cdff11749253;spdx=3DUnknown \
-    file://pkg/mod/go.opencensus.io@v0.24.0/LICENSE;md5=3D175792518e4ac015=
ab6696d16c4f607e;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.1.0/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/contrib/detectors/gcp@v1.36.0/LICEN=
SE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/google.gola=
ng.org/grpc/otelgrpc@v0.61.0/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327=
;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/ot=
elhttp@v0.61.0/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache=
-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/metric@v1.36.0/LICENSE;md5=3D8=
6d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/sdk/metric@v1.36.0/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/sdk@v1.36.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/trace@v1.36.0/LICENSE;md5=3D86=
d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel@v1.36.0/LICENSE;md5=3D86d3f3a9=
5c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/golang.org/x/crypto@v0.40.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/exp@v0.0.0-20250711185948-6ae5c78190dc/LIC=
ENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.42.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/oauth2@v0.30.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sync@v0.16.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sys@v0.34.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/text@v0.27.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/time@v0.12.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/xerrors@v0.0.0-20240903120638-7835f813f4da=
/LICENSE;md5=3De828fb91fe88d9e5d620842cf8bd81b0;spdx=3DUnknown \
-    file://pkg/mod/google.golang.org/api@v0.237.0/LICENSE;md5=3Da651bb3d8b=
1c412632e28823bb432b40;spdx=3DBSD-3-Clause \
-    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-202506=
03155806-513f23925822/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
-    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-202506=
03155806-513f23925822/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
-    file://pkg/mod/google.golang.org/genproto@v0.0.0-20250603155806-513f23=
925822/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/google.golang.org/grpc@v1.73.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/google.golang.org/protobuf@v1.36.6/LICENSE;md5=3D02d400=
2e9171d41a8fad93aa7faf3956;spdx=3DBSD-3-Clause \
-"
-
-LIC_FILES_CHKSUM_HOST =3D "\
-    file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/gorilla/handlers@v1.5.2/LICENSE;md5=3Dc30eee=
78985cf2584cded5f89ba3d787;spdx=3DUnknown \
+    file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/internal/gi=
thub.com/golang/gddo/LICENSE;md5=3D4c728948788b1a02f33ae4e906546eef;spdx=3D=
BSD-3-Clause \
+    file://pkg/mod/github.com/prometheus/client_model@v0.6.3/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/common@v0.72.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/procfs@v0.22.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/spiffe/go-spiffe/v2@v2.8.1/LICENSE;md5=3D86d=
3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/stretchr/testify@v1.12.1/LICENSE;md5=3D188f0=
1994659f3c0d310612333d2a26f;spdx=3DMIT \
+    file://pkg/mod/github.com/stretchr/testify@v1.12.1/internal/difflib/LI=
CENSE;md5=3D37bee94299cc4febcbc4c52da854074d;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/stretchr/testify@v1.12.1/internal/spew/LICEN=
SE;md5=3Dc06795ed54b2a35ebeeb543cd3a73e56;spdx=3DISC \
+    file://pkg/mod/github.com/ulikunitz/xz@v0.5.15/LICENSE;md5=3D3c8225532=
3cf3d48815acdbf9068b715;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/yuin/goldmark@v1.8.6/LICENSE;md5=3D9ccc57110=
0d655d5a450059a79f1339e;spdx=3DMIT \
+    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.1/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/contrib/detectors/gcp@v1.44.0/LICEN=
SE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Claus=
e \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/google.gola=
ng.org/grpc/otelgrpc@v0.68.0/LICENSE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7=
;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/ot=
elhttp@v0.69.0/LICENSE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache=
-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/log@v1.47.0/LICENSE;md5=3D24da=
d3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/metric@v1.47.0/LICENSE;md5=3D2=
4dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/sdk/metric@v1.47.0/LICENSE;md5=
=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/sdk@v1.47.0/LICENSE;md5=3D24da=
d3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/trace@v1.47.0/LICENSE;md5=3D24=
dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel@v1.47.0/LICENSE;md5=3D24dad3ab=
be7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.yaml.in/yaml/v3@v3.0.5/LICENSE;md5=3D3c91c17266710e1=
6afdbb2b6d15c761c;spdx=3DApache-2.0 \
+    file://pkg/mod/golang.org/x/crypto@v0.58.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.61.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/oauth2@v0.37.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.24.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.49.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.43.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.304.0/LICENSE;md5=3Da651bb3d8b=
1c412632e28823bb432b40;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.304.0/internal/third_party/uri=
templates/LICENSE;md5=3D4ee4feb2b545c2231749e5c54ace343e;spdx=3DBSD-3-Claus=
e \
     file://pkg/mod/google.golang.org/appengine/v2@v2.0.6/LICENSE;md5=3D3b8=
3ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-202610=
12220534-4341edf3f941/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-202610=
12220534-4341edf3f941/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto@v0.0.0-20261012220534-4341ed=
f3f941/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/grpc@v1.84.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=3D02d40=
02e9171d41a8fad93aa7faf3956;spdx=3DBSD-3-Clause \
 "
-
-LIC_FILES_CHKSUM:append:class-native =3D " ${LIC_FILES_CHKSUM_HOST}"
-LIC_FILES_CHKSUM:append:class-nativesdk =3D " ${LIC_FILES_CHKSUM_HOST}"
diff --git a/meta-oe/recipes-test/syzkaller/syzkaller/0001-tools-check-syzo=
s.sh-Use-OBJDUMP-when-it-is-set.patch b/meta-oe/recipes-test/syzkaller/syzk=
aller/0001-tools-check-syzos.sh-Use-OBJDUMP-when-it-is-set.patch
new file mode 100644
index 0000000000..5341a097cf
--- /dev/null
+++ b/meta-oe/recipes-test/syzkaller/syzkaller/0001-tools-check-syzos.sh-Us=
e-OBJDUMP-when-it-is-set.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 29 Nov 2026 01:36:35 -0800
+Subject: [PATCH] tools/check-syzos.sh: Use $OBJDUMP when it is set
+
+check-syzos.sh looks for <arch>-linux-gnu-objdump and otherwise uses the
+generic objdump. When the executor is cross-compiled, for example for
+arm64 on an x86-64 build host, the host objdump usually cannot
+disassemble the target binary, so "make target" fails in check_syzos.
+
+Let the build environment name the target objdump through the OBJDUMP
+variable, as build systems such as OpenEmbedded export it for the cross
+toolchain in use.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tools/check-syzos.sh | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/tools/check-syzos.sh b/tools/check-syzos.sh
+index 865eb23..3f1b6a9 100644
+--- a/tools/check-syzos.sh
++++ b/tools/check-syzos.sh
+@@ -76,6 +76,11 @@ else
+ fi
+ echoerr "--> Detected architecture: $ARCH"
+=20
++# A cross toolchain can name the objdump that matches the target.
++if [ -n "$OBJDUMP" ] && command -v "$OBJDUMP" > /dev/null; then
++    OBJDUMP_CMD=3D"$OBJDUMP"
++fi
++
+ if [ -z "$OBJDUMP_CMD" ]; then
+     echoerr "--> Arch-specific objdump not found, falling back to generic=
 'objdump'..."
+     if command -v objdump > /dev/null; then
diff --git a/meta-oe/recipes-test/syzkaller/syzkaller_git.bb b/meta-oe/reci=
pes-test/syzkaller/syzkaller_git.bb
index bdd4cf6a40..384eeb0bb7 100644
--- a/meta-oe/recipes-test/syzkaller/syzkaller_git.bb
+++ b/meta-oe/recipes-test/syzkaller/syzkaller_git.bb
@@ -6,8 +6,10 @@ LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3D5335066555b14d=
832335aa4660d6c376"
 require ${BPN}-licenses.inc
=20
-SRC_URI =3D "git://${GO_IMPORT};protocol=3Dhttps;destsuffix=3D${GO_SRCURI_=
DESTSUFFIX};branch=3Dmaster"
-SRCREV =3D "22ec1469fe8c0ba256de07e8f97fa7b375b522bd"
+SRC_URI =3D "git://${GO_IMPORT};protocol=3Dhttps;destsuffix=3D${GO_SRCURI_=
DESTSUFFIX};branch=3Dmaster \
+           file://0001-tools-check-syzos.sh-Use-OBJDUMP-when-it-is-set.pat=
ch;patchdir=3Dsrc/${GO_IMPORT} \
+"
+SRCREV =3D "e1f06033b21b05580a0f70130bae79f56b54f31b"
 require ${BPN}-go-mods.inc
=20
 # Upstream repo does not tag
@@ -17,6 +19,19 @@ inherit go-mod
=20
 GO_IMPORT =3D "github.com/google/syzkaller"
=20
+# The packages "make host target" builds; update_modules lists their licen=
ses
+GO_INSTALL =3D "\
+    ${GO_IMPORT}/syz-manager \
+    ${GO_IMPORT}/sys/syz-sysgen \
+    ${GO_IMPORT}/tools/syz-db \
+    ${GO_IMPORT}/tools/syz-execprog \
+    ${GO_IMPORT}/tools/syz-make \
+    ${GO_IMPORT}/tools/syz-mutate \
+    ${GO_IMPORT}/tools/syz-prog2c \
+    ${GO_IMPORT}/tools/syz-repro \
+    ${GO_IMPORT}/tools/syz-upgrade \
+"
+
 COMPATIBLE_HOST =3D "(x86_64|i.86|arm|aarch64).*-linux"
 COMPATIBLE_HOST:libc-musl =3D "null"
=20
@@ -37,7 +52,15 @@ GOBUILDFLAGS:remove =3D "-buildmode=3Dpie"
=20
 LDFLAGS:append:class-target =3D "${@bb.utils.contains_any("TC_CXX_RUNTIME"=
, "llvm android", " -lc++", " -lstdc++", d)}"
=20
+# Go only extracts the modules of the packages a build compiles, and
+# "make host" and "make target" compile different sets. Load all GO_INSTALL
+# packages first so do_populate_lic finds every license in the list.
+extract_modules() {
+    ( cd ${S}/src/${GO_IMPORT} && ${GO} list -modcacherw -deps ${GO_INSTAL=
L} >/dev/null )
+}
+
 compile_native() {
+    extract_modules
     export HOSTOS=3D"${GOHOSTOS}"
     export HOSTARCH=3D"${GOHOSTARCH}"
=20
@@ -53,6 +76,7 @@ do_compile:class-nativesdk() {
 }
=20
 do_compile:class-target() {
+    extract_modules
     export HOSTOS=3D"${GOOS}"
     export HOSTARCH=3D"${GOARCH}"
     export SYZ_CC_${TARGETOS}_${TARGETARCH}=3D"${CC}"
