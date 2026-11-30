Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28572.1796028473392426567
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A6CSloIO;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a07078200fso5252164b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028473; x=1796633273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmWw9ZlBjXB6Kkookwc/yPsW0QS0b/Pe1s/aCvRxMe0=;
        b=A6CSloIOw8g+GWQhTbraC53uIH7k8Qn0wlENbdzaIIDvgJ5uYDibY9BhDD86JV1/Jn
         zeFDeWZ8u4e+dEfGU1syRr6LL8621Q/fQevkH+RRiYpoIGkMZkAkseORsh+0IdYUSpue
         bH+Kf7Opc+NWhp6tS+2MxkbKW5Euc0DdLsBgZaj3Fm44OEe6EWp6eMD/B4HOWoBI1rMe
         w9q7kIYKZIWgvb07z9H7R8POOYweuzPoMJCUlUUFWjn+hYfprb1cr9evOeib63BKeh0K
         pigGHXGr6jnpxshp/6/MnxfiSOs9oHxYoce5GCjlP/kxTmPZDF5amR76IU3gytqWRByX
         xtCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028473; x=1796633273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmWw9ZlBjXB6Kkookwc/yPsW0QS0b/Pe1s/aCvRxMe0=;
        b=wRzlUP2EYWlDBpkpM7R4OZBbUHKmCjIPdqIO6iunjTNXPEdk4E+ebp5rxId1r7cF2d
         /cei5P8xCUtkEg5tgfKv5gD5Zm5/dzr5Wmzc4VnYIdGbUvwBr+6U0Xuf8qxNBKkcHqrp
         gPAv/js45ah6CI5ENm+NafaAzwd7vWScI72od5SZoo/fPVMxzKqwGbjPl5O+UQn7Juzm
         ORyUL2owaLY6/WbjeI+OHrFVvQQc+nFPZPYlF/YOINrZ0orzzFIalBAqlkVB2GmRVUPV
         fHBEuU9HI8j5AHWdVbZ6fpar0dvo/zDK4m8MT2noYjnyxvyoiJ/IYG5dPJQM4IAoDjBL
         iiRg==
X-Gm-Message-State: APuU4Z8l/lRWP5+E0GlcUrSsESbGkRw+7YuYecaJ+/Ut4PthCRoXrm1A
	+3gTfzVa9DvpVWe6HAFZaFWHOm9t2LKsOex0KJU6zHMJnp2fjhxjP5Ob+kxx4cQa
X-Gm-Gg: AZFdTZdjV0LOifuAHFcSxFvQBxSeCUV4L+/i9X5XxUqLTO3Odsv/7Q0A+NFg88YEbnt
	3jDz2NsX+nW0GofpS1Pd4qFqDwEB/8El25dceSreFQX4GggzIxmm2ZpvBfLrf3hrrjW3/ah5U0U
	qHoRJtbjdRGvLXRhRzP4JEhw3YjTlIGI62plr/q7QukzZod6zY978+pPuEgc+FXs4iDIKLi5yOQ
	JOlfsfW0epJX8vPXOT4IurwG7uracEmiHeV5FlrlApHM1Pb1Y8LYhNUrQqyk06/50oTFXvHslHM
	UrLXP+J+zWAVkK1+DGjqeBzKYnIZgHU2pY5L//9RqLFKn57Q7kMaYw7aePKysejD5mOGVTP992U
	FjsVKKaJUgoO+lAekK0WbnH1fu5du/25aeecbrzqIyAYPOJK14qBhxX2rtz1LwQRrjk/sO5LuMS
	+0s7bjhTh9R87OTI9ci0BrBHcBVRd5wHiLtkEaE58eBm7skFRiAtq3ySylUI4LeJB0sOi4Ovroy
	uz20aTvLAugBSZWUgpNkjuxvYRqMMvKLDc4UbD5gYUZnKOXoCnStmDUOodyVwd61G0ZKR5Jca0a
	WIV7jKeezT1xTFhN4D/d4nonCsMhappQqeCeXVaDlUs3ucfxf8w3qkqs1rYvWi129XJHnTflODE
	QYfyBUWJVf44MMoi+u0CJGD8SEuTjGKOf5vHn3CTZsa99wm7ezuAdNLAtAmED0RrJNRe+SvgnF/
	SxghWwaiVEJSg6RiZxahKdj4VVrNeeij/Sjeh4jx2LfIqWyR0uPGYw5U5p3pLqBVGhR1y2AbGi0
	qS3zYnXyqWnFLoOG1PL7bZ933aUYZkqdVm3yE3NAvslgFeCfPkzI0bncbBWOjbH4fEiWglhdtCC
	1Iqr5aDpCLw2qwQKi8wc66JFJ0Y=
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr31316412b3a.6.1796028471950;
        Mon, 30 Nov 2026 00:47:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 65/72] minio: Build the server from the PGSTY silo fork
Date: Mon, 30 Nov 2026 00:46:36 -0800
Message-ID: <20261130084643.1500716-66-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133502
Content-Type: text/plain; charset="utf-8"

The minio recipe built only the MinIO client (mc) from github.com/minio/mc,
which MinIO archived in November 2025 when it ended community releases.
The hand-maintained src_uri.inc pinned an old snapshot of its
dependencies.

Build the object storage server instead, from PGSTY Silo
(github.com/pgsty/silo), a community-maintained fork of the open source
MinIO server with the web console. It keeps the MinIO S3 API and the
MINIO_* configuration variables. Use release RELEASE.2026-11-12T00-00-00Z
(PV 2026-11-12) with go-mod and go-mod-update-modules, and install:
- /usr/bin/silo, with version and commit set through ldflags
- upstream's silo.service (disabled by default) and /etc/default/silo
- a silo system user for the service

The client moves to a separate minio-client recipe. Source headers are
"version 3 of the License, or (at your option) any later version", so
LICENSE is AGPL-3.0-or-later. The generated module licenses were
reviewed by hand where go-mod-update-modules could not identify them;
juju/ratelimit is LGPL-3.0-only WITH LGPL-3.0-linking-exception, not
GPL-3.0-only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/minio/minio-go-mods.inc  | 274 ++++++++++
 .../recipes-extended/minio/minio-licenses.inc | 284 ++++++++++
 .../recipes-extended/minio/minio/modules.txt  | 208 -------
 .../minio/minio_2026-11-12.bb                 |  67 +++
 meta-oe/recipes-extended/minio/minio_git.bb   | 173 ------
 meta-oe/recipes-extended/minio/src_uri.inc    | 509 ------------------
 6 files changed, 625 insertions(+), 890 deletions(-)
 create mode 100644 meta-oe/recipes-extended/minio/minio-go-mods.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-licenses.inc
 delete mode 100644 meta-oe/recipes-extended/minio/minio/modules.txt
 create mode 100644 meta-oe/recipes-extended/minio/minio_2026-11-12.bb
 delete mode 100644 meta-oe/recipes-extended/minio/minio_git.bb
 delete mode 100644 meta-oe/recipes-extended/minio/src_uri.inc

diff --git a/meta-oe/recipes-extended/minio/minio-go-mods.inc b/meta-oe/rec=
ipes-extended/minio/minio-go-mods.inc
new file mode 100644
index 0000000000..2b3d3b09fb
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio-go-mods.inc
@@ -0,0 +1,274 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+SRC_URI +=3D "\
+    gomod://aead.dev/mem;version=3Dv0.2.0;sha256sum=3D2e65ad430191927ecfb7=
b76bbcb08c4a0651934452551681ca9a8ae4089f65b5 \
+    gomod://aead.dev/minisign;version=3Dv0.3.0;sha256sum=3Db766accc5a5e196=
1ce2ae0a37ce937eeab9e877a48ec918f557a9c6c4fa528a0 \
+    gomod://aead.dev/mtls;version=3Dv0.4.0;sha256sum=3D51b322b8a5781293a7d=
2bc6b83b84ef2957e565b7152eb66b21f3d06fd10294b \
+    gomod://cel.dev/expr;version=3Dv0.25.3;sha256sum=3Df70839b31938413671e=
1f9a01e675272fb4707741c569e31684a79143b808155 \
+    gomod://cloud.google.com/go;version=3Dv0.123.0;sha256sum=3De9c9509cf75=
beb9516795eeb113d01a20e2a71496a66ed736b6ed2a516878d52 \
+    gomod://cloud.google.com/go/auth;version=3Dv0.24.4;sha256sum=3Dd6be3b2=
21d8c544b6913d726420b61382d3a41613c522586ecd204e1bea4fcfd \
+    gomod://cloud.google.com/go/auth/oauth2adapt;version=3Dv0.3.1;sha256su=
m=3D8855fd4b18f5c557517363cb9ddfa9e7c2201428ffcb3056b36bffe4fbf3309c \
+    gomod://cloud.google.com/go/compute/metadata;version=3Dv0.10.0;sha256s=
um=3D5814f9cc62d49d73e213091485cf977037ec4c219d1d831422c24f2f40735346 \
+    gomod://cloud.google.com/go/iam;version=3Dv1.15.1;sha256sum=3D4bc47493=
aeac6284680800927a5539655c7997c456cc62d58a555b37c57b7145 \
+    gomod://cloud.google.com/go/monitoring;version=3Dv1.32.1;sha256sum=3D8=
9b18f1a445b641bc38fb1ce3aa9297382b52aed68d4671d3b8454ae46fc0325 \
+    gomod://cloud.google.com/go/storage;version=3Dv1.70.0;sha256sum=3D3def=
1dd1938be169fe8581f9952cdaad0b0d1c0a4af5bc4893ee79523089c65b \
+    gomod://filippo.io/edwards25519;version=3Dv1.2.0;sha256sum=3D98f2d3ca9=
b88daa031b0fb2fb521b7ea386af1fed61b6f445a20bef7fa381c17 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/azcore;version=3Dv1.23.3=
;sha256sum=3D47732460ab9b5cfb89763342002059dad4ef59d333caf1405e0eda737a2356=
97 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/azidentity;version=3Dv1.=
15.0;sha256sum=3D818f833ae8f19c24b0f5f8c34f31ef910c5d4280802dda1f43a8a60cc0=
7a6ae4 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/internal;version=3Dv1.13=
.0;sha256sum=3D206818577e4ffcc34cbd55da36e52194226dc3a561817b4df422f4287050=
6113 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/azblob;version=
=3Dv1.8.3;sha256sum=3Dc5bbb859cd439a0f6e98937672c000cd10f0c8d775103735686e2=
686a08aef13 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/internal;version=
=3Dv0.1.0;sha256sum=3Ded9ddcf29aa291539b96dd81e93c66ed556cec018fdee0d93116e=
fcb49e6d4cc \
+    gomod://github.com/Azure/go-ntlmssp;version=3Dv0.1.1;sha256sum=3D3b80d=
75f2e559d6568163e6da8119cb7118fc60288b0f62c80829ea855e1b4e5 \
+    gomod://github.com/AzureAD/microsoft-authentication-library-for-go;ver=
sion=3Dv1.10.1;sha256sum=3Dadc8dd050c3f5b194f49b40ff9c9138da3e67b112f76c1fb=
77d8ce650def4e41 \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/exp=
orter/metric;version=3Dv0.62.0;sha256sum=3D27ccd8bed5ff97b432d000acf58f0785=
9fd72bf06b0605807bd9cc5c9ece0a06 \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/int=
ernal/resourcemapping;version=3Dv0.62.0;sha256sum=3D925faf85c93f3e26ac3d351=
09b6ed933738ea8c76e1ae63238bf45b9040849b1 \
+    gomod://github.com/IBM/sarama;version=3Dv1.61.1;sha256sum=3Da5ad3d6018=
945af59d4c851ee398784561e1c21bf99f870a4ff1fe4a5f3d9082 \
+    gomod://github.com/VividCortex/ewma;version=3Dv1.2.0;sha256sum=3Dfacfe=
eec2dac447211e733ed6f190e9068a8a89d770ea40b1d6955fa6cff36cf \
+    gomod://github.com/acarl005/stripansi;version=3Dv0.0.0-20180116102854-=
5a71ef0e047d;sha256sum=3D5169858a54f6f06f3089c45db233290fbaf1ebc2c977664970=
5b6cd9dc58a40c \
+    gomod://github.com/alecthomas/participle;version=3Dv0.7.1;sha256sum=3D=
53bb3247c5d0766e4e36d5906655160dae70e1eaaf385c689133cf87dc4090a6 \
+    gomod://github.com/apache/arrow-go/v18;version=3Dv18.8.0;sha256sum=3Db=
995518c4b955322340932d1913555ab00003b28e30f4a69c9b0ce9ea5b735e9 \
+    gomod://github.com/apache/thrift;version=3Dv0.25.0;sha256sum=3D3e428a2=
aa278e9eabb5cc3e601e0799f9e2ef1acc9586ba9b2f30dd682838ab7 \
+    gomod://github.com/aymanbagabas/go-osc52/v2;version=3Dv2.0.1;sha256sum=
=3D939ebf2a5481f2172e1a5e0c318d05aef5b6d950a960556216c3da7879a927f8 \
+    gomod://github.com/beevik/ntp;version=3Dv1.6.0;sha256sum=3D385cb6c9913=
b2e7614dc29f66c85de12861071f65f16c05eb858672b497891f5 \
+    gomod://github.com/beorn7/perks;version=3Dv1.0.1;sha256sum=3D25bd9e2d9=
4aca770e6dbc1f53725f84f6af4432f631d35dd2c46f96ef0512f1a \
+    gomod://github.com/buger/jsonparser;version=3Dv1.6.1;sha256sum=3D672b5=
eafb3cfaf6d9df425332e440b8dcb692d3b0f2c3addb550d022730e761d \
+    gomod://github.com/cespare/xxhash/v2;version=3Dv2.3.0;sha256sum=3D145a=
26cdc7c49db566017b807c4989ee7f7ddeb569423e9cb99f995fac3621d3 \
+    gomod://github.com/charmbracelet/bubbles;version=3Dv1.0.0;sha256sum=3D=
b245dafe1f179d4f0ce17b950ce12ac884ab0c7f69fd2d2f282be68e373d5468 \
+    gomod://github.com/charmbracelet/bubbletea;version=3Dv1.3.10;sha256sum=
=3D8afc524c11d18878b0ac3426fd3318fdf05ad576e65883c597996296c1b27117 \
+    gomod://github.com/charmbracelet/colorprofile;version=3Dv0.4.3;sha256s=
um=3D656472ff48f01a098418a31667f3253cf34e04d4e1cb6c1a0a80f76ad370b689 \
+    gomod://github.com/charmbracelet/harmonica;version=3Dv0.2.0;sha256sum=
=3D8494d728916551f0fc9a065fa854dfae2d75c7191ce839bae07de1a6290db40a \
+    gomod://github.com/charmbracelet/lipgloss;version=3Dv1.1.0;sha256sum=
=3D22512fd8c211302255bb6f57d8018eed9b8d8f6dd51310512901240bde9b061a \
+    gomod://github.com/charmbracelet/x/ansi;version=3Dv0.11.9;sha256sum=3D=
9815535699efc21636755cc84dbc92250182246e876e4ea83e87464d871cbf82 \
+    gomod://github.com/charmbracelet/x/cellbuf;version=3Dv0.0.15;sha256sum=
=3D2c5c421edef869c7f4b7b3fa29530a66897134764d95a750eed59ed5886d84f7 \
+    gomod://github.com/charmbracelet/x/term;version=3Dv0.2.2;sha256sum=3D0=
452a430f7e6882393f81ba19a70a63709960acb9743e1199a7b04d908e6b506 \
+    gomod://github.com/cheggaaa/pb;version=3Dv1.0.30;sha256sum=3D3ac3eac5f=
33fb478edbeeffb6072eb85c37d15908e2332c99a153a2d5d8450ba \
+    gomod://github.com/clipperhouse/displaywidth;version=3Dv0.11.0;sha256s=
um=3D27830c91cdfb2a648748db21f7a2734dcb50d21c620edde51d488ba4e7967e3d \
+    gomod://github.com/clipperhouse/uax29/v2;version=3Dv2.7.0;sha256sum=3D=
67b1278f1ffb4e4d783a390e48fe7396864650138e785d4b4bfca5914333f761 \
+    gomod://github.com/cncf/xds/go;version=3Dv0.0.0-20260202195803-dba9d58=
9def2;sha256sum=3D6f1b8ceaaa6e773dba2595bfe7b75f54d98f901c8f1340d420138095b=
36778fa \
+    gomod://github.com/coreos/go-oidc/v3;version=3Dv3.21.0;sha256sum=3Dcb2=
ec6d0b1e492fe1090e181bac867dfb3ad32a9b8e51add807c1d29d42bbc16 \
+    gomod://github.com/coreos/go-semver;version=3Dv0.3.1;sha256sum=3De7282=
0542b5913afe0a52e956e0b3834e9fbb080641fed183117f862fab74e8a \
+    gomod://github.com/coreos/go-systemd/v22;version=3Dv22.6.0;sha256sum=
=3D7759d251cb9c2f020d8b7b5fa075653cb11cad4861e3e194bf3484267bbabc2f \
+    gomod://github.com/cosnicolaou/pbzip2;version=3Dv1.0.6;sha256sum=3Db09=
989e94217988bf68ca3fe902a60a593db967d6c4f7f432612535b86066541 \
+    gomod://github.com/davecgh/go-spew;version=3Dv1.1.2-0.20180830191138-d=
8f796af33cc;sha256sum=3Db4d0923b169b194f0016ec46f3df1ab0c68e27999743e43fe2d=
e59ecb2484128 \
+    gomod://github.com/dchest/siphash;version=3Dv1.2.3;sha256sum=3D291faeb=
3d0f046d82357675347523408e456d2a53b11036163d08120f8127566 \
+    gomod://github.com/docker/go-units;version=3Dv0.5.0;sha256sum=3D039d53=
ebe64af1aefa0be94ce42c621a17a3052c58ad15e5b3f357529beeaff6 \
+    gomod://github.com/dustin/go-humanize;version=3Dv1.1.0;sha256sum=3Db87=
af6613bff30e9b4f7e7b8e740eabcd921dee3bf0bda563af2278e1be9aaed \
+    gomod://github.com/eapache/go-resiliency;version=3Dv1.7.0;sha256sum=3D=
a244568c59d0f83f8a9a0a2efba62dc4be54aa5d191ec90875ee9b583fa69a20 \
+    gomod://github.com/eclipse/paho.mqtt.golang;version=3Dv1.5.1;sha256sum=
=3Ddd4c27b9a61246c44fdca52ce7cb6d7bf16a904e12ed72929976c19a25b78a65 \
+    gomod://github.com/elastic/go-elasticsearch/v7;version=3Dv7.17.10;sha2=
56sum=3Ddbdf75b44a7721651c8dc5a813cefc6da9edec481e6b89cfa85ae59ae0fd0ba9 \
+    gomod://github.com/envoyproxy/go-control-plane/envoy;version=3Dv1.40.0=
;sha256sum=3Dc44cff219bc2d0ea5def447667fa4b2c50519e0c6a0ae4550f29b3075f53e9=
0e \
+    gomod://github.com/envoyproxy/protoc-gen-validate;version=3Dv1.3.3;sha=
256sum=3D83a909ec95b94609da1f610a866e0553dd4ac3a7b485f7dc5c734692fa326754 \
+    gomod://github.com/fatih/color;version=3Dv1.19.0;sha256sum=3D694b4265d=
c678e2a65b196371d5a6ec4eed3739f12a16021dcd2f0c1355d0ec6 \
+    gomod://github.com/fatih/structs;version=3Dv1.1.0;sha256sum=3Da361ecc9=
5ad12000c66ee143d26b2aa0a4e5de3b045fd5d18a52564622a59148 \
+    gomod://github.com/felixge/fgprof;version=3Dv0.9.5;sha256sum=3D8d0a70f=
f2a7ebaa1932c18d0dacb42bc39ed6dff2ccfcb442c1eda67dac1496d \
+    gomod://github.com/felixge/httpsnoop;version=3Dv1.1.0;sha256sum=3De340=
5a361843f8e69f64e41b523512925cd50fd5ea108b7912534922c31b00e7 \
+    gomod://github.com/fraugster/parquet-go;version=3Dv0.12.0;sha256sum=3D=
9a5fbc3beee112cee4cca7db7df8336a3991b540c0f0c94cac05e526f407085b \
+    gomod://github.com/go-asn1-ber/asn1-ber;version=3Dv1.5.8;sha256sum=3Df=
4f9f2f0f67a0c6ff26723d35968026a419b56ab155d24cc5cfdb339c22001b8 \
+    gomod://github.com/go-jose/go-jose/v4;version=3Dv4.1.9;sha256sum=3D75f=
13f1140b91aba36857582c12b72292de849cddc7ae326eb70a055946e3810 \
+    gomod://github.com/go-ldap/ldap/v3;version=3Dv3.4.15;sha256sum=3D4a725=
c44d87915e7b3f0a958cfbf091d9995f7875bc82e2336f666b40ab99978 \
+    gomod://github.com/go-logr/logr;version=3Dv1.4.4;sha256sum=3D3ab107c1d=
280ce798eaa744efd595982fa709d4023f3f38d24189827483c1710 \
+    gomod://github.com/go-logr/stdr;version=3Dv1.2.2;sha256sum=3D9dd6893bf=
700198485ae699640b49bc1efbc6c73b37cb5792a0476e1fd8f7fef \
+    gomod://github.com/go-openapi/analysis;version=3Dv1.0.1;sha256sum=3D21=
bfff84474eac2116e6cf50aab288c4dbb9755787bd6bb8603b88fd47228328 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.22.9;sha256sum=3D051=
d8685c61791cb57083da18eff3639f0a00dc4357c28b1598b675cf29bcc59 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv1.0.2;sha256sum=
=3D17f1ac86597f72014e1f6d4757b9c05163f7ad5eed211a1144704662e1ea5dd4 \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv1.0.3;sha256sum=
=3D1adc237e7a6db50c84463be19e172add5b9a89228c3a2af946ff53520e647cf1 \
+    gomod://github.com/go-openapi/loads;version=3Dv0.25.3;sha256sum=3D0fd6=
f6fb6c7368fdbd9a90dab3186ac034a666f55c85d75eaa98869014d69fd4 \
+    gomod://github.com/go-openapi/runtime;version=3Dv0.33.4;sha256sum=3Dc1=
8d4b38499d6fa3d96577ef67933f1015ff1248d230d018aec40d742b70e60e \
+    gomod://github.com/go-openapi/runtime/server-middleware;version=3Dv0.3=
3.4;sha256sum=3D90d8c019e389dcc9d352dbd182836e5ac61ffbfbe3487fb8b1892da4309=
faeab \
+    gomod://github.com/go-openapi/spec;version=3Dv1.0.1;sha256sum=3Dca3c4c=
bdb2db4b86609e3ce26d7c52e64eb5b871c545936e9a133531a0251b86 \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.27.4;sha256sum=3Dcf7=
554bea11e3dc0d276d20cf6b040656e4e327a0041880517d538990128f58c \
+    gomod://github.com/go-openapi/swag;version=3Dv0.29.2;sha256sum=3D7eb93=
2c6e8d2c65399cb0ce05ac07ed6890e8be8f89f0e14c3633c13b9e6b5c1 \
+    gomod://github.com/go-openapi/swag/cmdutils;version=3Dv0.29.2;sha256su=
m=3D9d3718108fe466f6939a02798e77610850bd3972b26bb4be767277b80a74491a \
+    gomod://github.com/go-openapi/swag/conv;version=3Dv0.29.2;sha256sum=3D=
40f074336f5332566d1e591fef0213e1f5b66a056c529f23a742f00c48e9a98b \
+    gomod://github.com/go-openapi/swag/fileutils;version=3Dv0.29.2;sha256s=
um=3D0df6e2bf0df5203870aefb951288b75edae2982c5ce7c74847e3f4ecfbe288b2 \
+    gomod://github.com/go-openapi/swag/jsonutils;version=3Dv0.29.2;sha256s=
um=3D9501519560dd16e45329d8347494818cfaabae577a12a465a15a97690b870429 \
+    gomod://github.com/go-openapi/swag/loading;version=3Dv0.29.2;sha256sum=
=3Dcda07b9e0b9a53015118fac77ca11c733bac26e7bbb3b89089cef24f1e3c5271 \
+    gomod://github.com/go-openapi/swag/mangling;version=3Dv0.29.2;sha256su=
m=3Dac4e040b22930aec1a70d099192a6fbbf68c9c7b624d50ab8f6faf08fb8859b8 \
+    gomod://github.com/go-openapi/swag/netutils;version=3Dv0.29.2;sha256su=
m=3De5cfc45406c88b20b54481afd011685bb2419a74ed7032348f9fea15d034e3bd \
+    gomod://github.com/go-openapi/swag/pools;version=3Dv0.29.2;sha256sum=
=3D896d9fd8b6d08753fcadd1f6f3e064068c8a5c0d7a9af58d4ecdbdfbf07afa0c \
+    gomod://github.com/go-openapi/swag/stringutils;version=3Dv0.29.2;sha25=
6sum=3Df48ab90eedafb4059e96fcb9bb63c9bf47b6a7a03f2c191dcf9d5698e2c9700e \
+    gomod://github.com/go-openapi/swag/typeutils;version=3Dv0.29.2;sha256s=
um=3D3029ba8a7894271a67db1bb24ebfb8e4945b960234167f0fa9c2fcd3fb13ac8d \
+    gomod://github.com/go-openapi/swag/yamlutils;version=3Dv0.29.2;sha256s=
um=3Dd2dd896648b99f6bd5c09e95c15002da7cedc36339cd53875e8ff1f70429109c \
+    gomod://github.com/go-openapi/validate;version=3Dv1.0.1;sha256sum=3D84=
6c4f6680e5448f284c3a1cae73f0d6b6a111250abd36ff7ff3dac50b5563e0 \
+    gomod://github.com/go-sql-driver/mysql;version=3Dv1.10.1;sha256sum=3D5=
40ca42579d19f7e548cda1a47f39cd26e1231577def50078ff9ab4c65b6dd7e \
+    gomod://github.com/go-viper/mapstructure/v2;version=3Dv2.5.0;sha256sum=
=3D326f8e00f648af4ae8e6e18c606325e4206a92d6ed42f486dc2f4da8e1897547 \
+    gomod://github.com/gobwas/httphead;version=3Dv0.1.0;sha256sum=3Da4646f=
1d12786fee639c489219e7c667b10f7dc19578a4e7222bd17c5d9bdf8a \
+    gomod://github.com/gobwas/pool;version=3Dv0.2.1;sha256sum=3D79b505a9f4=
2b141affca1eedd2edc87ae922482d052e16e3b6e5e3c9dcec89e1 \
+    gomod://github.com/gobwas/ws;version=3Dv1.4.0;sha256sum=3D4c8a4b60d07b=
e4c3a95d1840ff249f590503eebf2184f6c869f3a102a7ad4d0a \
+    gomod://github.com/goccy/go-json;version=3Dv0.11.2;sha256sum=3D74950d7=
475e8a68137688472f468bf7756cbd0a171f47a4ce4dba88fe57e60e2 \
+    gomod://github.com/gogo/protobuf;version=3Dv1.3.2;sha256sum=3Ddd2b73f1=
63c8183941626360196c8f844addd95423d341a0412e1b22d0104ff7 \
+    gomod://github.com/golang/protobuf;version=3Dv1.5.4;sha256sum=3D9a2f43=
d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
+    gomod://github.com/golang/snappy;version=3Dv1.0.0;sha256sum=3Dd712fef5=
67e361d17e879f80ea53ebfdf529185a6bc74a2aa1996133ddd0a930 \
+    gomod://github.com/golang-jwt/jwt/v4;version=3Dv4.5.2;sha256sum=3Dec5e=
e69a31fd478fc197fddce7c06dad1abe7543095a55c4ee6546ae79d99a0f \
+    gomod://github.com/golang-jwt/jwt/v5;version=3Dv5.3.1;sha256sum=3D5c9a=
74494e2bc746cee56558b5473252af5767f7ea4044caa9ea0fa2a056fec7 \
+    gomod://github.com/gomodule/redigo;version=3Dv1.9.3;sha256sum=3D37b903=
0308c93ce0067114f4133f4bcee000170c0bf64e01d421ac402dda074f \
+    gomod://github.com/google/flatbuffers;version=3Dv25.12.19+incompatible=
;sha256sum=3De029cc5ea5f0661de945a92a8eeaa8372e6af5d0aac4c87e9bbe883ad57afd=
96 \
+    gomod://github.com/google/pprof;version=3Dv0.0.0-20261016150608-1facf8=
f91b50;sha256sum=3D56656b37242e8bb14e118c06acf92ac0fea8fd56aa82c9029050e1d0=
7d03ac7b \
+    gomod://github.com/google/s2a-go;version=3Dv0.1.11;sha256sum=3Dee48fb2=
49912b3e655080ad30d938d6b8f9864e1d16242879a69f51519745f86 \
+    gomod://github.com/google/shlex;version=3Dv0.0.0-20191202100458-e7afc7=
fbc510;sha256sum=3D1bf70bdb4c889b47b1976370832da79060c36cad282f278f27960320=
0623775c \
+    gomod://github.com/google/uuid;version=3Dv1.6.0;sha256sum=3Dd0f02f3772=
17f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
+    gomod://github.com/googleapis/enterprise-certificate-proxy;version=3Dv=
0.3.25;sha256sum=3Dcce26ccf3612d6e094b807443618f628736df8aea0aa93db46c4abc3=
4da7c470 \
+    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.27.0;sha256sum=3D=
aaa3967d42c6b5b6033eb004f5520352230ab6f71b9636545be284795538d0fc \
+    gomod://github.com/gorilla/websocket;version=3Dv1.5.4-0.20250319132907=
-e064f32e3674;sha256sum=3D81809e9741b37f386c8d28c9c6a23511f4a2465fd024a690a=
4c44a439e32e832 \
+    gomod://github.com/grafana/regexp;version=3Dv0.0.0-20250905093917-f7b3=
be9d1853;sha256sum=3D79e15003a12157d71a1e851a680586b6a42bb8117005972c616732=
22df4b15cc \
+    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=3Dv2.33.0;sh=
a256sum=3D37dcc2ca4d3be63b766803ac1c077d4acf7ea6591ec7997070f9df4481066a1d \
+    gomod://github.com/hashicorp/errwrap;version=3Dv1.1.0;sha256sum=3D209a=
e99bc039443e28e4d6bb66517d1756d9468b7578d31f1b63a28103d8e18c \
+    gomod://github.com/hashicorp/go-multierror;version=3Dv1.1.1;sha256sum=
=3D972cd841ee51fdeac69c5a301e57f8ea27aebf15fddd7f621d5c240f28c3000c \
+    gomod://github.com/hashicorp/go-uuid;version=3Dv1.0.4;sha256sum=3D659d=
def02fe428597d7bced5fbaa16de4c75a1a4c15e3ee194438dea6be7fb40 \
+    gomod://github.com/inconshreveable/mousetrap;version=3Dv1.1.0;sha256su=
m=3D526674de624d7db108cfe7653ef110ccdfd97bc85026254224815567928ed243 \
+    gomod://github.com/jackc/pgpassfile;version=3Dv1.0.0;sha256sum=3D1cc79=
fb0b80f54b568afd3f4648dd1c349f746ad7c379df8d7f9e0eb1cac938b \
+    gomod://github.com/jackc/pgservicefile;version=3Dv0.0.0-20240606120523=
-5a60cdf6a761;sha256sum=3Dc9e31c91aebf96eb246bd410d1849cc7666d955a1e20ca2eb=
a1c30b4eb89335f \
+    gomod://github.com/jackc/pgx/v5;version=3Dv5.12.0;sha256sum=3Db779e770=
08c0a09644e97e76c134a3bbd942e3d40313233a3a4102855b6736b1 \
+    gomod://github.com/jackc/puddle/v2;version=3Dv2.2.3;sha256sum=3Df81a4e=
d00dd075d8d2952a424e82a34c417d3da9e82fa614f2da358fd3922aab \
+    gomod://github.com/jcmturner/aescts/v2;version=3Dv2.0.0;sha256sum=3D71=
7a211ad4aac248cf33cadde73059c13f8e9462123a0ab2fed5c5e61f7739d7 \
+    gomod://github.com/jcmturner/dnsutils/v2;version=3Dv2.0.0;sha256sum=3D=
f9188186b672e547cfaef66107aa62d65054c5d4f10d4dcd1ff157d6bf8c275d \
+    gomod://github.com/jcmturner/gofork;version=3Dv1.7.6;sha256sum=3Db7e42=
a499d6be8dd07069c031f9291a5615aa0d59660c7e322cff585ce39e8a2 \
+    gomod://github.com/jcmturner/gokrb5/v8;version=3Dv8.4.4;sha256sum=3D8e=
468a1161302cb12b6e3f16bf31cd3b093f57c14325e11b348df1472860e313 \
+    gomod://github.com/jcmturner/rpc/v2;version=3Dv2.0.3;sha256sum=3D90c59=
5355e5e2c9dc1e1ae71a88491a04c34d8791180098da103217cbf5f5574 \
+    gomod://github.com/jedib0t/go-pretty/v6;version=3Dv6.8.3;sha256sum=3Df=
6dfe2ff3f738dd91ba406aaffebdeb81a1b85edb240aec33f64306551373358 \
+    gomod://github.com/jessevdk/go-flags;version=3Dv1.6.1;sha256sum=3D23de=
cebb5a5114af1a687fbed64d6a674f1e976e70b2b4cdc27f52d0b020cb4b \
+    gomod://github.com/json-iterator/go;version=3Dv1.1.12;sha256sum=3Dd001=
ea57081afd0e378467c8f4a9b6a51259996bb8bb763f78107eaf12f99501 \
+    gomod://github.com/juju/ratelimit;version=3Dv1.0.2;sha256sum=3D881dd22=
b8ec7dadbbb1e9d08ed7eb2c1f1ce8b6b4c48f739bb65f4c7d2ec12ed \
+    gomod://github.com/klauspost/compress;version=3Dv1.20.4;sha256sum=3D68=
0860caaacbb74f2010f32e4eb81f14cdc597e8a4633c7316946ab7cca5895a \
+    gomod://github.com/klauspost/cpuid/v2;version=3Dv2.4.2;sha256sum=3D4cd=
77a9cc99022734e2efdaaab8c1b6459c55490d75b954dc4d2560f50b178a3 \
+    gomod://github.com/klauspost/crc32;version=3Dv1.3.0;sha256sum=3D95e490=
929338e405a34537bc66dcb286d196055c4cb34cb526fbe5aef8d7a847 \
+    gomod://github.com/klauspost/filepathx;version=3Dv1.1.1;sha256sum=3D44=
827508c5e83436dc00bba246e74a8d3254b0f7c9b9f7780fa4b8ad1cdc67d1 \
+    gomod://github.com/klauspost/pgzip;version=3Dv1.3.0;sha256sum=3De443bc=
66e64394fdd9f64b55d33e58f1571733150b05c295e83203485b8a2040 \
+    gomod://github.com/klauspost/readahead;version=3Dv1.4.0;sha256sum=3D15=
baedf4af16d6c8e7e754edc76c46d02cde93bf3681f14e0564a4114209ce83 \
+    gomod://github.com/klauspost/reedsolomon;version=3Dv1.14.2;sha256sum=
=3D7544fd48ea48ca5f433c401bfa11385d8b74a4d3d46eb82d5b518ae4386efa7f \
+    gomod://github.com/kr/fs;version=3Dv0.1.0;sha256sum=3Dd376bd98e81aea34=
585fc3b04bab76363e9e87cde69383964e57e9779f2af81e \
+    gomod://github.com/kylelemons/godebug;version=3Dv1.1.0;sha256sum=3Ddbb=
d0ce8c2f4932bb03704d73026b21af12bd68d5b8f4798dbf10a487a2b6d13 \
+    gomod://github.com/lestrrat-go/blackmagic;version=3Dv1.0.4;sha256sum=
=3D4775ca8eab443a882cc1772c25716810a889d478746c6a405f559750de42dce6 \
+    gomod://github.com/lestrrat-go/dsig;version=3Dv1.4.0;sha256sum=3D5ffb0=
bd56d8ee6a472cf7ff21472b792a3679c8c76934c58661ef05ca2ec692a \
+    gomod://github.com/lestrrat-go/httpcc;version=3Dv1.0.1;sha256sum=3Dd75=
132f805ea5cf6275d9af02a5ff3c116ad92ac7fc28e2a22b8fd2e029a3f4c \
+    gomod://github.com/lestrrat-go/httprc/v3;version=3Dv3.0.6;sha256sum=3D=
e9c724825002e7c25c54fbd1d7379d653dff4a7425cf0bf08814d864795ec664 \
+    gomod://github.com/lestrrat-go/jwx/v3;version=3Dv3.4.0;sha256sum=3Dca3=
227fdf4c5610177d690a248d10ad5dd2d1ce1cc06d39200a166a2ecb9c4dd \
+    gomod://github.com/lestrrat-go/option/v2;version=3Dv2.0.0;sha256sum=3D=
3456bd01638c67da62570123f3d12f5996d0a01ed521959c2fc85aa83d3ee94a \
+    gomod://github.com/lib/pq;version=3Dv1.12.3;sha256sum=3Dfef0e04c63badc=
fba51272ecfa1d555e393ae53901c5834e9e0b5aa39e5e151e \
+    gomod://github.com/lithammer/shortuuid/v4;version=3Dv4.3.0;sha256sum=
=3D2f82e4e3ed8265a0779056b99cb93b43cefaa5b6238059e1a69e607c077c3b3a \
+    gomod://github.com/lucasb-eyer/go-colorful;version=3Dv1.4.1;sha256sum=
=3D399a71ecf3e3aaa0af96a779f1c106688b095dbfd0a85455a7c706d3d7ff9ebd \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.16;sha256sum=3D1b=
43236db9dc34e69edf02373e3ba86c058cc34c672f3e3610425cadcf6efd57 \
+    gomod://github.com/mattn/go-ieproxy;version=3Dv0.0.12;sha256sum=3Ded86=
f3f06473b9bdfabe23c5b52cee0277ec11b63dd3691122588f07a4f4bda6 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.24;sha256sum=3D4fcff=
ec0bae0ad4af7bf96e2497a817d85de64af19ffe31d82bda362148234b8 \
+    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.29;sha256sum=3D14=
7e17eb8bed3777d475705ee7a8b12fbd39843317fda4fd76216b6150cf10b2 \
+    gomod://github.com/matttproud/golang_protobuf_extensions;version=3Dv1.=
0.4;sha256sum=3D0b44aabaa9aea5d28e667849ad4d9821351466c3591dd7beddb2d025db6=
d55f2 \
+    gomod://github.com/miekg/dns;version=3Dv1.1.73;sha256sum=3Dbbed3c53b50=
3db53002598615bf9bdb59918a6f9d72bd9151e0c52ab19e22a6f \
+    gomod://github.com/minio/cli;version=3Dv1.24.2;sha256sum=3Df5387f89db1=
7177f9373702fed1a34c3665f63bf0fed9f279119c04f178d49ff \
+    gomod://github.com/minio/colorjson;version=3Dv1.0.8;sha256sum=3Da6bf20=
4ad95817dcb32157a7dbfb455350e5091f0050ae873530a27bc5e1a9f1 \
+    gomod://github.com/minio/crc64nvme;version=3Dv1.1.1;sha256sum=3D276041=
e361bdd81dc28d03e3de9f7c80f784c616f0a7fa94fa34855fe2d0aa88 \
+    gomod://github.com/minio/csvparser;version=3Dv1.0.0;sha256sum=3D48e6c6=
e59c10d0cedc32f2c3960a46421ecfabd52513db310fc7090d9035b858 \
+    gomod://github.com/minio/dnscache;version=3Dv0.1.1;sha256sum=3D2505ec2=
27ccdd96f8da64c5e540f015d4ddc3e36774e0cce0a460aa8539dd74b \
+    gomod://github.com/minio/dperf;version=3Dv0.7.1;sha256sum=3Da4500d32b1=
de7241d1edf1f7f32467bd3dc58433034354fe303a3d719e8a1262 \
+    gomod://github.com/minio/filepath;version=3Dv1.0.0;sha256sum=3D0ebcf3f=
d5327893e82cb3904b43bd2cc0cff8c8ccbde12aef3e5f7c99d45afad \
+    gomod://github.com/minio/highwayhash;version=3Dv1.0.4;sha256sum=3D7161=
afca7e587e4e3b5f76f6b7b9422eb14b2246c13cc1e7d6a7ac374f5f219b \
+    gomod://github.com/minio/kms-go/kes;version=3Dv0.3.1;sha256sum=3D03b7e=
f45f4cf1a60bd6608b51474ccbcfd4cc22f573fc4ecca3284feef2d0d6a \
+    gomod://github.com/minio/kms-go/kms;version=3Dv0.7.0;sha256sum=3Dac010=
24917f26dc68ad08f7b9d72e82ab3f061bbc5e725760d14f3c12cf1f5ac \
+    gomod://github.com/minio/madmin-go/v3;version=3Dv3.0.110;sha256sum=3D6=
407ccbc984889cc282eec90b75025cebd80e25c3335e0fc174669f21a213758 \
+    gomod://github.com/minio/md5-simd;version=3Dv1.1.2;sha256sum=3Df829d35=
a6e6897db415af8888c4b074d1a253aee0e8fb7054b4d95477a81c3d6 \
+    gomod://github.com/minio/minio-go/v7;version=3Dv7.4.2-0.20261025165926=
-320af050c445;sha256sum=3D6d89ca3c9c691def7ba446fccb71d88f44b81d25b0131bd92=
69abe86cb05498f \
+    gomod://github.com/minio/mux;version=3Dv1.10.1;sha256sum=3Dc4a34ddb33c=
52ff42fc979e3967eb155fdaf781f27c076d4f8c5e68fe758e62c \
+    gomod://github.com/minio/pkg/v3;version=3Dv3.11.0;sha256sum=3D03b540f9=
155d2b9acdab545b27bff292940a74b07fc8473bb1839bb6e0bbaed7 \
+    gomod://github.com/minio/selfupdate;version=3Dv0.6.0;sha256sum=3D29994=
faa9d069fa749815e921c6a606fd6fdde23a7ebc7ae8a096db79e84a09b \
+    gomod://github.com/minio/simdjson-go;version=3Dv0.4.5;sha256sum=3Dbd17=
1ea96272c882507128f869714932e156a07f58b0091a1a27f7dddde61b9b \
+    gomod://github.com/minio/sio;version=3Dv0.5.1;sha256sum=3D3c93492e0d6b=
a5685aed06a48d9ac13269fb2dddc7b4330a3a87d476c80aa648 \
+    gomod://github.com/minio/websocket;version=3Dv1.6.0;sha256sum=3D0d192e=
d01a85366cc61ae5b63cbd1d3c242647d93d935914cccc31cdf382fc84 \
+    gomod://github.com/minio/xxml;version=3Dv0.0.3;sha256sum=3Deec7f98185f=
849ac85b798a4a7b2b1cbd5aea8ea360f563b47e715ee7fbb5c6d \
+    gomod://github.com/minio/zipindex;version=3Dv0.5.0;sha256sum=3D15b8a0a=
ead021bf011ac860cb3b8288adccf9078cdebbdfb84006f80457cbb1b \
+    gomod://github.com/mitchellh/go-homedir;version=3Dv1.1.0;sha256sum=3Df=
ffec361fc7e776bb71433560c285ee2982d2c140b8f5bfba0db6033c0ade184 \
+    gomod://github.com/modern-go/concurrent;version=3Dv0.0.0-2018030601264=
4-bacd9c7ef1dd;sha256sum=3D91ef49599bec459869d94ff3dec128871ab66bd2dfa61041=
f1e1169f9b4a8073 \
+    gomod://github.com/modern-go/reflect2;version=3Dv1.0.3-0.2025032223233=
7-35a7c28c31ee;sha256sum=3D49f3fb0f76b1b98b52b5e6e8eab2a48454eab33904b93762=
5941c28138a7fea4 \
+    gomod://github.com/muesli/ansi;version=3Dv0.0.0-20230316100256-276c624=
3b2f6;sha256sum=3D59c0d420908d51df3c701510337fbe42bfb4d48fcc5f490b5eb2f36fc=
25f91b9 \
+    gomod://github.com/muesli/cancelreader;version=3Dv0.2.2;sha256sum=3Df0=
654e7f8f8a49b02ff10a75ccaa0eb08a65aaacbc45f5ba93305276e2ac7f61 \
+    gomod://github.com/muesli/reflow;version=3Dv0.3.0;sha256sum=3D78e2cebf=
5a46a9b7c7c52d55d4ac4650cabd9135f180092e3f476293bb86696e \
+    gomod://github.com/muesli/termenv;version=3Dv0.16.0;sha256sum=3Dba02d3=
ebd9c1d87e2c2133b1f2bb61a7001b3765196e8016029ce9fe54c5c0fc \
+    gomod://github.com/munnerz/goautoneg;version=3Dv0.0.0-20191010083416-a=
7dc8b61c822;sha256sum=3D3d7ce17916779890be02ea6b3dd6345c3c30c1df502ad9d8b5b=
9b310e636afd9 \
+    gomod://github.com/nats-io/nats.go;version=3Dv1.55.0;sha256sum=3D18e65=
5f24519136d879af6017897a33e7d472174b3e4516306627e3e3acbff5d \
+    gomod://github.com/nats-io/nkeys;version=3Dv0.4.17;sha256sum=3Dce1e359=
845bc074d7485b18217c52c9c57c33eae6ed8057570fbec0a2bf51f66 \
+    gomod://github.com/nats-io/nuid;version=3Dv1.0.1;sha256sum=3D809d144fb=
d16f91651a433e28d2008d339e19dafc450c5995e2ed92f1c17c1f3 \
+    gomod://github.com/nats-io/stan.go;version=3Dv0.10.4;sha256sum=3Dc6ff1=
83709bec0cebf103d6e1397958bc261383ecb57c64fa36b2debd56728df \
+    gomod://github.com/ncw/directio;version=3Dv1.0.5;sha256sum=3D15266d097=
7e1466c6a3d9d436b069df02b8593d7901dbe18a60dd1ac851420f8 \
+    gomod://github.com/nsqio/go-nsq;version=3Dv1.1.0;sha256sum=3D0ee73c83f=
cf6fb9ebb2a7980c490b4ac3fec11463807c418064fc0a89fb5017d \
+    gomod://github.com/oklog/ulid/v2;version=3Dv2.1.2;sha256sum=3D0af1a484=
7c9dcf0084230afbe6d9265f433d9f45e2507ce155e3dbbd312aa7c3 \
+    gomod://github.com/olekukonko/tablewriter;version=3Dv0.0.5;sha256sum=
=3Dba678c0fddd0645293afc2ac50a5943730d755e31059f588f4b4a8c581b65dad \
+    gomod://github.com/pgsty/mc;version=3Dv0.0.0-20261111180825-a37a9f054f=
ba;sha256sum=3D5f16cccbb70d130345e06766d3ab40a28a252017746a4f9fd59ea9278def=
f334 \
+    gomod://github.com/pgsty/silo-console;version=3Dv0.0.0-20261112031746-=
0e7953ff59c4;sha256sum=3Df2fff4bc8f934adb87db038bc87c7e30211387a54bd046434b=
8b134c35b04ade \
+    gomod://github.com/pgsty/silo-pkg/v3;version=3Dv3.16.1;sha256sum=3Db64=
6b3dd7d38cd48643f8d38e7cbd203779bbf5990a7f018cdf43e269514f4ba \
+    gomod://github.com/philhofer/fwd;version=3Dv1.2.1;sha256sum=3D9ec2258d=
5158e79d534c60e4460bb3201eaeaf64ad7f5cce9dc4bea17b877bb4 \
+    gomod://github.com/pierrec/lz4/v4;version=3Dv4.1.33;sha256sum=3Db84847=
6e729bbdf587a80940fa84b45680a63052e6c021201baa38ee61275686 \
+    gomod://github.com/pkg/browser;version=3Dv0.0.0-20240102092130-5ac0b6a=
4141c;sha256sum=3D8524ae36d809564d1f218978593b5c565cf3ee8dccd035d66b336ad0c=
56e60d1 \
+    gomod://github.com/pkg/errors;version=3Dv0.9.1;sha256sum=3Dd4c36b8bcd0=
616290a3913215e0f53b931bd6e00670596f2960df1b44af2bd07 \
+    gomod://github.com/pkg/sftp;version=3Dv1.13.12;sha256sum=3Dff44bd0b698=
800c685fa062a8f9b02e5a74051e1cb88b1a0b12c4f0e4d0ab98a \
+    gomod://github.com/pkg/xattr;version=3Dv0.4.12;sha256sum=3D3657614c6f2=
8f6298164935f48af2515835ae04190ed9f6954b5cdf89b1aee21 \
+    gomod://github.com/posener/complete;version=3Dv1.2.3;sha256sum=3D88b48=
005b995dc6592fa6fda08130488c83f63bcaa4ccb0fb8e926fee63112ec \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.25.0;sha256su=
m=3D677986b15218e6e5f740fd0801a6024726e71bf909ca1a504417eae281df4519 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.6.3;sha256sum=
=3D92f5d9a39b75bdc3f6733563934438148a3c3661420a8f742fea8cbf40d39abe \
+    gomod://github.com/prometheus/common;version=3Dv0.72.1;sha256sum=3D4bc=
895838ac3416153ab67a1459400ca32dfaf8d19220c1bda6133481bcecefd \
+    gomod://github.com/prometheus/procfs;version=3Dv0.23.0;sha256sum=3D324=
b25b3ba7f7c759c4099029912054fa52e3a922d832b18888ed425454d11d0 \
+    gomod://github.com/prometheus/prom2json;version=3Dv1.5.0;sha256sum=3D2=
49c1fb7535c6970214e80ee082432e17b1434f01b79d0d3043cad92f51517ba \
+    gomod://github.com/prometheus/prometheus;version=3Dv0.315.1;sha256sum=
=3D432865bfdd90afce03cea80536b315166e0f6f1463b38322bfa9b8c07ea70161 \
+    gomod://github.com/puzpuzpuz/xsync/v3;version=3Dv3.5.1;sha256sum=3Df7f=
cd1eeb1bc96bc497dc0bca05ed0d64d194fdb1a73460dd42cd2bc42ae00e6 \
+    gomod://github.com/rabbitmq/amqp091-go;version=3Dv1.16.0;sha256sum=3Dc=
11dd38e9a10b508fe33367dfd3c05495b9de1bea2f9ee15172e3c03b9350db9 \
+    gomod://github.com/rcrowley/go-metrics;version=3Dv0.0.0-20250401214520=
-65e299d6c5c9;sha256sum=3Da8c9e9792ad16f31ef8c32232de6243cc02147175661c9f64=
bc7b292f1c4d0cc \
+    gomod://github.com/rivo/uniseg;version=3Dv0.4.7;sha256sum=3Db995e4aa0c=
c1e5779cc61138ac925cb8c1e963e40c80e4b93ee8553812ebb792 \
+    gomod://github.com/rjeczalik/notify;version=3Dv0.9.3;sha256sum=3D1e4de=
b1a7723ed8cff074f6d10299f35f07caf6a90f99ed34f33d0a9cfb1b07a \
+    gomod://github.com/rs/cors;version=3Dv1.11.1;sha256sum=3D0555d9d0c1807=
9e1d472d83044bf9fb2517626f1027d3d9d527c7a4294978500 \
+    gomod://github.com/rs/xid;version=3Dv1.6.0;sha256sum=3D395b1caa8a7e835=
e4721291e629dac4f6608db3918d6fe1eb2ed5e7561b62eb2 \
+    gomod://github.com/safchain/ethtool;version=3Dv0.7.0;sha256sum=3D7a285=
eefd304a1b429db0c40e3a33308811e2e0a640b747703537ab94b34b0da \
+    gomod://github.com/secure-io/sio-go;version=3Dv0.3.1;sha256sum=3D2a0a9=
a8b14859d50f534eeb0499b11e7665767e1f7f64f4d10bd615366f3722a \
+    gomod://github.com/shirou/gopsutil/v3;version=3Dv3.24.5;sha256sum=3D95=
ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
+    gomod://github.com/spiffe/go-spiffe/v2;version=3Dv2.9.0;sha256sum=3Dab=
0cd28d8ab340ee644e2608eebe7392a40d8196a4cf1b7676a2b66fb7d3f56c \
+    gomod://github.com/tidwall/gjson;version=3Dv1.20.1;sha256sum=3Dfd55a3a=
17fbb68a19d33be52d95efb4f2f2d93a185da4e4341c8416cfc51ca7d \
+    gomod://github.com/tidwall/match;version=3Dv1.2.0;sha256sum=3Df35502f3=
dd450fa84ddc7b028310f7fecc86c8112f2397fe7ff7941c5afbcbc1 \
+    gomod://github.com/tidwall/pretty;version=3Dv1.2.2;sha256sum=3D07b70a5=
fc342be8cb14a5287f961bb00225354509bee373cd6b2b0cd7697927e \
+    gomod://github.com/tinylib/msgp;version=3Dv1.6.5;sha256sum=3De6f3afbd5=
05feb10730f985afe2d3012372cffea6c33720e264efa7589b0b416 \
+    gomod://github.com/tklauser/go-sysconf;version=3Dv0.4.0;sha256sum=3D61=
e89253bc4d7091170601be12633dc02e94a3bc30470b081a2449944fa18784 \
+    gomod://github.com/tklauser/numcpus;version=3Dv0.12.0;sha256sum=3D56c2=
2a112976df3a4d8db776b41288658070650ae6382ec86d0a32fc07af0276 \
+    gomod://github.com/unrolled/secure;version=3Dv1.18.0;sha256sum=3Dd7d23=
97bb0f8d2a9d9fac1a969a2cc07ae65af5f65f9887be85ed636d1a534c6 \
+    gomod://github.com/valyala/bytebufferpool;version=3Dv1.0.0;sha256sum=
=3D7f59f32c568539afee9a21a665a4156962b019beaac8404e26ba37af056b4f1e \
+    gomod://github.com/valyala/fastjson;version=3Dv1.6.10;sha256sum=3D9b4e=
c65a79a668f4948baf45f53d127f6c36cd37f78c1f5cfee672bd377afce7 \
+    gomod://github.com/vbauerster/cupwriter;version=3Dv0.0.5;sha256sum=3Dc=
ea8b9b175ff633cb79efe909439e3145c8fd1ed635d06eab97df39939592175 \
+    gomod://github.com/vbauerster/mpb/v8;version=3Dv8.16.3;sha256sum=3D2ec=
d3a8f7298c8cd913ee0f23faa17dcf375c173fe2a15a4aac65a3838a53bb2 \
+    gomod://github.com/xdg/scram;version=3Dv1.0.5;sha256sum=3D5072be9b0e09=
9dcc742d10ab5eab8cc49ec5115c842f779c1da72673638a4699 \
+    gomod://github.com/xdg/stringprep;version=3Dv1.0.3;sha256sum=3D7cb9711=
fd7b3c1518e1fbd4e39be11737d7006a5e4a59f1ceb4ba9c205eb90fa \
+    gomod://github.com/xo/terminfo;version=3Dv1.2.1;sha256sum=3D1c38b09101=
8802bd7a9de9086f42d02816932b8fd77e9849994c199554cbb488 \
+    gomod://github.com/zeebo/xxh3;version=3Dv1.1.0;sha256sum=3D0cd36657902=
317f81f3d31b217ebaca6f98dfb665f1af611d1db0904a689bcd1 \
+    gomod://go.etcd.io/etcd/api/v3;version=3Dv3.7.3;sha256sum=3D4d98288903=
017ca4e12a3faf3040bc544ea09e43b7b12987391d2b74d4f4089a \
+    gomod://go.etcd.io/etcd/client/pkg/v3;version=3Dv3.7.3;sha256sum=3Dd1a=
effeaa1bacdc6ddd76b83fcad1da3fa55868232eff032f29db6b6ff9c6433 \
+    gomod://go.etcd.io/etcd/client/v3;version=3Dv3.7.3;sha256sum=3D3200e4b=
abc13b7bd6fa7e014dd66ede5664108d6d5f0cf9638842e216ac4438c \
+    gomod://go.opentelemetry.io/auto/sdk;version=3Dv1.2.1;sha256sum=3Da08a=
16fc0a7041cdb875f47a260a56000632212c85f65a302a043c76380c8335 \
+    gomod://go.opentelemetry.io/contrib/detectors/gcp;version=3Dv1.47.0;sh=
a256sum=3Db40cf004d028fa22880b20770481bec897d6d390d383daef8576e077bbea6a0a \
+    gomod://go.opentelemetry.io/contrib/instrumentation/google.golang.org/=
grpc/otelgrpc;version=3Dv0.72.0;sha256sum=3D4a714fcf1be92ca6233ec6a719e2565=
f43ec6960fedbdb1195cb7cd112f1ca28 \
+    gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;=
version=3Dv0.72.0;sha256sum=3De9e9f34bc563d5114bc6c2760cf2b3d15ae82b0bbd635=
cd534ae3ccce2ac3300 \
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
+    gomod://go.uber.org/atomic;version=3Dv1.12.0;sha256sum=3D993fa319d6152=
c2d99791b4ea68124da52b3e3045435709a31fb85aa65e82d73 \
+    gomod://go.uber.org/multierr;version=3Dv1.11.0;sha256sum=3D2249b5d2fdc=
e61f6ee661a679d8552599af084a761cbbc871da77641bddce0c3 \
+    gomod://go.uber.org/zap;version=3Dv1.28.0;sha256sum=3D49d6287497537480=
c2e9330e3dee9c38ac793fbf9fd2257dbc4fa5697818919c \
+    gomod://go.yaml.in/yaml/v3;version=3Dv3.0.6;sha256sum=3D5ec6b154ced05b=
5fe8b15aef1287d647a70c9a53f43aa14e42d2bb5aee6cffac \
+    gomod://goftp.io/server/v2;version=3Dv2.0.3;sha256sum=3D3d9a67bf908360=
f30c27b0ea389c54b63234aa8eec9a390fe2904619a6c0c10b \
+    gomod://golang.org/x/crypto;version=3Dv0.58.1-0.20261009181718-2f1f834=
330b2;sha256sum=3D62a5986cbd861e8f9e2e50ac18b95d5adefdc650178eb0cd5c59dd5c9=
c41b462 \
+    gomod://golang.org/x/exp;version=3Dv0.0.0-20261014143641-f0251eb4aa3e;=
sha256sum=3D59f56c3ee46a87131794a9ccd90d9f6430702377e76bdeed0b5a726ab0dce59=
e \
+    gomod://golang.org/x/net;version=3Dv0.62.0;sha256sum=3D50e869800f4921e=
910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/oauth2;version=3Dv0.38.0;sha256sum=3Dd5a749d3b9bc=
1ccaaa21642643771f3164f2f56b0fa024b4fa2fce1ddfa28c90 \
+    gomod://golang.org/x/sync;version=3Dv0.25.0;sha256sum=3Dc27da17d7e217d=
ec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
+    gomod://golang.org/x/sys;version=3Dv0.50.0;sha256sum=3Db115e8a144a7c9d=
1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
+    gomod://golang.org/x/term;version=3Dv0.48.0;sha256sum=3D3f6dfe1b603100=
5d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7 \
+    gomod://golang.org/x/text;version=3Dv0.44.0;sha256sum=3De51c60a7d121a4=
93048b1638023983ce183bd5d70df1db495423ce1415663202 \
+    gomod://golang.org/x/time;version=3Dv0.16.0;sha256sum=3Dac27777be80888=
59ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
+    gomod://google.golang.org/api;version=3Dv0.308.0;sha256sum=3D9b93d50b7=
b06522fc5133979554646f247bae90002b6e996740a1615814be2a7 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20261019180522-ce9=
08d29299b;sha256sum=3D9eb80405a9481cb3ff706ed88848f1d956c2567cc0911f687a7e1=
6df8e977fc3 \
+    gomod://google.golang.org/genproto/googleapis/api;version=3Dv0.0.0-202=
61026165753-2ffab32bce7e;sha256sum=3D6d872eef1873405e3684d392ba85bda1a928f3=
0626989860d902643ab3224033 \
+    gomod://google.golang.org/genproto/googleapis/rpc;version=3Dv0.0.0-202=
61019180522-ce908d29299b;sha256sum=3Debb3873bd63f34cf4d2af26f50bb671546c8ea=
2aff6ced0f4661c2d7e50c2719 \
+    gomod://google.golang.org/grpc;version=3Dv1.85.0;sha256sum=3Dbd1ce6510=
75f55e5bad492f9e1ee7cc013f1b96770981556d2a9cb5ee2c31e1e \
+    gomod://google.golang.org/protobuf;version=3Dv1.36.12;sha256sum=3D68f8=
a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
+    gomod://gopkg.in/ini.v1;version=3Dv1.67.3;sha256sum=3D20ab7e3150a9d0a0=
98b5f642cc2a1ba1886da48ae0ec4080240bf33f7a7086c2 \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.4.0;sha256sum=3Dede49e27c4cca6cd=
d2ec719aed8ea4d363710cceb3d411e7a786fbdec0d391fd \
+"
diff --git a/meta-oe/recipes-extended/minio/minio-licenses.inc b/meta-oe/re=
cipes-extended/minio/minio-licenses.inc
new file mode 100644
index 0000000000..616ccb0864
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio-licenses.inc
@@ -0,0 +1,284 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+LICENSE +=3D "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BS=
D-2-Clause-Views AND BSD-3-Clause AND CC0-1.0 AND EPL-2.0 AND ISC AND LGPL-=
3.0-only WITH LGPL-3.0-linking-exception AND MIT AND MPL-2.0 AND Unlicense"
+
+LIC_FILES_CHKSUM +=3D "\
+    file://pkg/mod/aead.dev/mem@v0.2.0/LICENSE;md5=3Daf3b30f7bec5084599cce=
65e4f6ff63b;spdx=3DMIT \
+    file://pkg/mod/aead.dev/minisign@v0.3.0/LICENSE;md5=3Ddc2090b454a6572c=
d35920c952f1f18c;spdx=3DMIT \
+    file://pkg/mod/aead.dev/mtls@v0.4.0/LICENSE;md5=3Dc446a1e15f69fd9149c2=
2181d1c1e8a9;spdx=3DMIT \
+    file://pkg/mod/cel.dev/expr@v0.25.3/LICENSE;md5=3D3b83ef96387f14655fc8=
54ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth/oauth2adapt@v0.3.1/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth@v0.24.4/LICENSE;md5=3D3b83ef96=
387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/compute/metadata@v0.10.0/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/iam@v1.15.1/LICENSE;md5=3D3b83ef963=
87f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/monitoring@v1.32.1/LICENSE;md5=3D3b=
83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/storage@v1.70.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go@v0.123.0/LICENSE;md5=3D3b83ef96387f=
14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/filippo.io/edwards25519@v1.2.0/LICENSE;md5=3D5d4950ecb7=
b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/!azure!a!d/microsoft-authentication-library-=
for-go@v1.10.1/LICENSE;md5=3De74f78882cab57fd1cc4c5482b9a214a;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azcore@v1.23.3/L=
ICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azidentity@v1.15=
.0/LICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/internal@v1.13.0=
/LICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/azblob@v=
1.8.3/LICENSE.txt;md5=3D261d8686a7cf1ce9570cdc99746659f8;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/internal=
@v0.1.0/LICENSE.txt;md5=3D261d8686a7cf1ce9570cdc99746659f8;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/go-ntlmssp@v0.1.1/LICENSE;md5=3D7f7cc=
56311d298677f304d0ffce374d8;spdx=3DMIT \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/exporter/metric@v0.62.0/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd=
57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operati=
ons-go/internal/resourcemapping@v0.62.0/LICENSE;md5=3D3b83ef96387f14655fc85=
4ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/!i!b!m/sarama@v1.61.1/LICENSE.md;md5=3D05234=
e0c56234d44778615b08bc1a14b;spdx=3DMIT \
+    file://pkg/mod/github.com/!vivid!cortex/ewma@v1.2.0/LICENSE;md5=3D02f9=
c958f7269e29e5a7bcb918fce9d5;spdx=3DMIT \
+    file://pkg/mod/github.com/acarl005/stripansi@v0.0.0-20180116102854-5a7=
1ef0e047d/LICENSE;md5=3D79b5f699d6d4dacfd73b90d3d02967b6;spdx=3DMIT \
+    file://pkg/mod/github.com/alecthomas/participle@v0.7.1/COPYING;md5=3D5=
d5bf78db4b4e33b05aa47e51384f131;spdx=3DMIT \
+    file://pkg/mod/github.com/apache/arrow-go/v18@v18.8.0/LICENSE.txt;md5=
=3D6809686fee171a5b91c0fa6a6600ff14;spdx=3DApache-2.0+AND+BSD-3-Clause+AND+=
MIT \
+    file://pkg/mod/github.com/apache/thrift@v0.25.0/LICENSE;md5=3D62cd1eea=
65d163fffe0873a5c410a7ec;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/github.com/aymanbagabas/go-osc52/v2@v2.0.1/LICENSE;md5=
=3D1a0d772267e294ecc2591f71600b31be;spdx=3DMIT \
+    file://pkg/mod/github.com/beevik/ntp@v1.6.0/LICENSE;md5=3D6eb8be47a6e2=
0b65c54e10079cf78fed;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/beorn7/perks@v1.0.1/LICENSE;md5=3D0d0738f37e=
e8dc0b5f88a32e83c60198;spdx=3DMIT \
+    file://pkg/mod/github.com/buger/jsonparser@v1.6.1/LICENSE;md5=3Db60ae5=
68cc483bde7743064a52388501;spdx=3DMIT \
+    file://pkg/mod/github.com/cespare/xxhash/v2@v2.3.0/LICENSE.txt;md5=3D8=
02da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/bubbles@v1.0.0/LICENSE;md5=3D2=
4297d6ab33df1cd44f034382c99a685;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/bubbletea@v1.3.10/LICENSE;md5=
=3D24297d6ab33df1cd44f034382c99a685;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/colorprofile@v0.4.3/LICENSE;md=
5=3D83ead22f5bc37c4924edf7005d04f8ec;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/harmonica@v0.2.0/LICENSE;md5=
=3Dd426d44680b631f1ea6aa4d015f5626f;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/lipgloss@v1.1.0/LICENSE;md5=3D=
d9906fe5084aa289bb7c18d752aacdbe;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/x/ansi@v0.11.9/LICENSE;md5=3D8=
de487b5d6882617671fc40361af8ce4;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/x/cellbuf@v0.0.15/LICENSE;md5=
=3D8de487b5d6882617671fc40361af8ce4;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/x/term@v0.2.2/LICENSE;md5=3D8d=
e487b5d6882617671fc40361af8ce4;spdx=3DMIT \
+    file://pkg/mod/github.com/cheggaaa/pb@v1.0.30/LICENSE;md5=3De5924c49a4=
9bca5da11266e5cada5dd7;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/clipperhouse/displaywidth@v0.11.0/LICENSE;md=
5=3D5650f352443b7675de3495a7be2c7454;spdx=3DMIT \
+    file://pkg/mod/github.com/clipperhouse/uax29/v2@v2.7.0/LICENSE;md5=3D3=
9b00daa69674119df37aadf8ab34aeb;spdx=3DMIT \
+    file://pkg/mod/github.com/cncf/xds/go@v0.0.0-20260202195803-dba9d589de=
f2/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/coreos/go-oidc/v3@v3.21.0/LICENSE;md5=3Dd279=
4c0df5b907fdace235a619d80314;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/coreos/go-semver@v0.3.1/LICENSE;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/coreos/go-systemd/v22@v22.6.0/LICENSE;md5=3D=
19cbd64715b51267a47bf3750cc6a8a5;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/cosnicolaou/pbzip2@v1.0.6/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/davecgh/go-spew@v1.1.2-0.20180830191138-d8f7=
96af33cc/LICENSE;md5=3Dc06795ed54b2a35ebeeb543cd3a73e56;spdx=3DISC \
+    file://pkg/mod/github.com/dchest/siphash@v1.2.3/LICENSE;md5=3D65d36168=
52dbf7b1a6d4b53b00626032;spdx=3DCC0-1.0 \
+    file://pkg/mod/github.com/docker/go-units@v0.5.0/LICENSE;md5=3D04424bc=
6f5a5be60691b9824d65c2ad8;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/dustin/go-humanize@v1.1.0/LICENSE;md5=3D8c61=
27b79304a5e0a5756d03c7a58766;spdx=3DMIT \
+    file://pkg/mod/github.com/eapache/go-resiliency@v1.7.0/LICENSE;md5=3Db=
5d5c42dfd88384315d2340222c139ab;spdx=3DMIT \
+    file://pkg/mod/github.com/eclipse/paho.mqtt.golang@v1.5.1/LICENSE;md5=
=3Ddcdb33474b60c38efd27356d8f2edec7;spdx=3DEPL-2.0+OR+BSD-3-Clause \
+    file://pkg/mod/github.com/elastic/go-elasticsearch/v7@v7.17.10/LICENSE=
;md5=3Da6900d69ee14408999e1cc0957fe5357;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/go-control-plane/envoy@v1.40.0/LI=
CENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/protoc-gen-validate@v1.3.3/LICENS=
E;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/fatih/color@v1.19.0/LICENSE.md;md5=3D316e6d5=
90bdcde7993fb175662c0dd5a;spdx=3DMIT \
+    file://pkg/mod/github.com/fatih/structs@v1.1.0/LICENSE;md5=3D9ee102d4d=
dee082e91c1fce103a8cfdd;spdx=3DMIT \
+    file://pkg/mod/github.com/felixge/fgprof@v0.9.5/LICENSE.txt;md5=3D3d87=
cdc9fb1dfbad0edc9b8057ad0111;spdx=3DMIT \
+    file://pkg/mod/github.com/felixge/httpsnoop@v1.1.0/LICENSE.txt;md5=3D6=
84da2bf3eed8fc8860e75ad84638225;spdx=3DMIT \
+    file://pkg/mod/github.com/fraugster/parquet-go@v0.12.0/LICENSE;md5=3D3=
b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-asn1-ber/asn1-ber@v1.5.8/LICENSE;md5=3Ddb=
7dfd3c609df968396fa379c3851eb5;spdx=3DMIT \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.9/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.9/json/LICENSE;md5=
=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/go-ldap/ldap/v3@v3.4.15/LICENSE;md5=3Dc7a680=
8207397b21163fe9167c375c09;spdx=3DMIT \
+    file://pkg/mod/github.com/go-logr/logr@v1.4.4/LICENSE;md5=3De3fc50a88d=
0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-logr/stdr@v1.2.2/LICENSE;md5=3D86d3f3a95c=
324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/analysis@v1.0.1/LICENSE;md5=3D3b8=
3ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/errors@v0.22.9/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/jsonpointer@v1.0.2/LICENSE;md5=3D=
86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/jsonreference@v1.0.3/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/loads@v0.25.3/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime/server-middleware@v0.33.4=
/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime@v0.33.4/LICENSE;md5=3D3b8=
3ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime@v0.33.4/middleware/denco/=
LICENSE;md5=3D9191b4cb03404322c952b5e2a69c0914;spdx=3DMIT \
+    file://pkg/mod/github.com/go-openapi/spec@v1.0.1/LICENSE;md5=3D3b83ef9=
6387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/strfmt@v0.27.4/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/cmdutils@v0.29.2/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/conv@v0.29.2/LICENSE;md5=3D3=
b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/fileutils@v0.29.2/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/jsonutils@v0.29.2/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/loading@v0.29.2/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/mangling@v0.29.2/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/netutils@v0.29.2/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/pools@v0.29.2/LICENSE;md5=3D=
3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/stringutils@v0.29.2/LICENSE;=
md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/typeutils@v0.29.2/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag/yamlutils@v0.29.2/LICENSE;md=
5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/swag@v0.29.2/LICENSE;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-openapi/validate@v1.0.1/LICENSE;md5=3D3b8=
3ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-sql-driver/mysql@v1.10.1/LICENSE;md5=3D81=
5ca599c9df247a0c7f619bab123dad;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/go-viper/mapstructure/v2@v2.5.0/LICENSE;md5=
=3D3f7765c3d4f58e1f84c4313cecf0f5bd;spdx=3DMIT \
+    file://pkg/mod/github.com/gobwas/httphead@v0.1.0/LICENSE;md5=3D6c645fd=
7998b851c6258e6feda6e38b1;spdx=3DMIT \
+    file://pkg/mod/github.com/gobwas/pool@v0.2.1/LICENSE;md5=3Da031292df06=
f5159d11738249adc0b6f;spdx=3DMIT \
+    file://pkg/mod/github.com/gobwas/ws@v1.4.0/LICENSE;md5=3D1d9d717a4f334=
cf460508e84abffe47a;spdx=3DMIT \
+    file://pkg/mod/github.com/goccy/go-json@v0.11.2/LICENSE;md5=3D33a07164=
132d795872805bfc53f6097d;spdx=3DMIT \
+    file://pkg/mod/github.com/gogo/protobuf@v1.3.2/LICENSE;md5=3D38be95f95=
200434dc208e2ee3dab5081;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang/snappy@v1.0.0/LICENSE;md5=3Db8b79c7d4=
cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang-jwt/jwt/v4@v4.5.2/LICENSE;md5=3Da21b7=
08d8b320c68979c44ac9dba9b0d;spdx=3DMIT \
+    file://pkg/mod/github.com/golang-jwt/jwt/v5@v5.3.1/LICENSE;md5=3Da21b7=
08d8b320c68979c44ac9dba9b0d;spdx=3DMIT \
+    file://pkg/mod/github.com/gomodule/redigo@v1.9.3/LICENSE;md5=3D2ee4111=
2a44fe7014dce33e26468ba93;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/flatbuffers@v25.12.19+incompatible/LI=
CENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/pprof@v0.0.0-20261016150608-1facf8f91=
b50/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/s2a-go@v0.1.11/LICENSE.md;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/shlex@v0.0.0-20191202100458-e7afc7fbc=
510/COPYING;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=3D88073b6dd8e=
c00fe09da59e0b6dfded1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/googleapis/enterprise-certificate-proxy@v0.3=
.25/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/googleapis/gax-go/v2@v2.27.0/LICENSE;md5=3D0=
dd48ae8103725bd7b401261520cdfbb;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/gorilla/websocket@v1.5.4-0.20250319132907-e0=
64f32e3674/LICENSE;md5=3Dc007b54a1743d596f46b2748d9f8c044;spdx=3DBSD-2-Clau=
se \
+    file://pkg/mod/github.com/grafana/regexp@v0.0.0-20250905093917-f7b3be9=
d1853/LICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.33.0/LICEN=
SE;md5=3Dc510a2a01572b82d27f28fd4d02ca318;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/hashicorp/errwrap@v1.1.0/LICENSE;md5=3Db278a=
92d2c1509760384428817710378;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/hashicorp/go-multierror@v1.1.1/LICENSE;md5=
=3Dd44fdeb607e2d2614db9464dbedd4094;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/hashicorp/go-uuid@v1.0.4/LICENSE;md5=3De8d42=
7fca48575c51b21437a0d7f5d5f;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/inconshreveable/mousetrap@v1.1.0/LICENSE;md5=
=3D7ea8c6c3cf90c1ca8494325e32c35579;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jackc/pgpassfile@v1.0.0/LICENSE;md5=3Dea2961=
e52eec5b1203f8147a49ef985f;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/pgservicefile@v0.0.0-20240606120523-5a=
60cdf6a761/LICENSE;md5=3D209ee38a480b3726bf58105857868aa4;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/pgx/v5@v5.12.0/LICENSE;md5=3D6d996fb72=
1b0bbe83ef9c55fee3f0c97;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/puddle/v2@v2.2.3/LICENSE;md5=3Dbc1309f=
9a9a1700900dd861e88d22c5f;spdx=3DMIT \
+    file://pkg/mod/github.com/jcmturner/aescts/v2@v2.0.0/LICENSE;md5=3De3f=
c50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jcmturner/dnsutils/v2@v2.0.0/LICENSE;md5=3D8=
6d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jcmturner/gofork@v1.7.6/LICENSE;md5=3D5d4950=
ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/jcmturner/gokrb5/v8@v8.4.4/LICENSE;md5=3De3f=
c50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jcmturner/rpc/v2@v2.0.3/LICENSE;md5=3D86d3f3=
a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.8.3/LICENSE;md5=3Ddf=
a583903393a7d3fef6168e278a58ba;spdx=3DMIT \
+    file://pkg/mod/github.com/jessevdk/go-flags@v1.6.1/LICENSE;md5=3D808b7=
0f61299cac3989a0b3f6162c93d;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/json-iterator/go@v1.1.12/LICENSE;md5=3D0b697=
44b481d72d30dbf69f84a451cfd;spdx=3DMIT \
+    file://pkg/mod/github.com/juju/ratelimit@v1.0.2/LICENSE;md5=3D2d1c3037=
4313ae40df7772dc92ef9fd5;spdx=3DLGPL-3.0-only+WITH+LGPL-3.0-linking-excepti=
on \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/LICENSE;md5=3Dd0f=
d9ebda39468b51ff4539c9fbb13a8;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/gzhttp/LICENSE;md=
5=3D69b0fc8968f6bb69f0abba8730fddff9;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/internal/snapref/=
LICENSE;md5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/s2/LICENSE;md5=3D=
2460814a2b25a7277556c2d89de915d1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/snappy/xerial/LIC=
ENSE;md5=3D49edd5648b6349a1af65ea5a69db2753;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/zstd/internal/xxh=
ash/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/cpuid/v2@v2.4.2/LICENSE;md5=3D00d6=
f962401947482d082858f7ba2ff3;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/crc32@v1.3.0/LICENSE;md5=3D5917785=
25c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/filepathx@v1.1.1/LICENSE;md5=3Da53=
474f96933352d94d2a772684f1f46;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/pgzip@v1.3.0/GO_LICENSE;md5=3D5917=
78525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/readahead@v1.4.0/LICENSE;md5=3D42a=
7f8bb0a8aa77348e7e5817f10976a;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/reedsolomon@v1.14.2/LICENSE;md5=3D=
45459e5778af49955ff94660f7f3e3ee;spdx=3DMIT \
+    file://pkg/mod/github.com/kr/fs@v0.1.0/LICENSE;md5=3D591778525c869cdde=
0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/kylelemons/godebug@v1.1.0/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/lestrrat-go/blackmagic@v1.0.4/LICENSE;md5=3D=
8144a188cc06dee37074f74ffc17c90e;spdx=3DMIT \
+    file://pkg/mod/github.com/lestrrat-go/dsig@v1.4.0/LICENSE;md5=3D9badcf=
00edde83118bdbae8ede880e37;spdx=3DMIT \
+    file://pkg/mod/github.com/lestrrat-go/httpcc@v1.0.1/LICENSE;md5=3Dc1d0=
3a9175ab48d85c699b2eb51ae56e;spdx=3DMIT \
+    file://pkg/mod/github.com/lestrrat-go/httprc/v3@v3.0.6/LICENSE;md5=3Db=
32dcc545c67b6bd57b30b946ad44e0b;spdx=3DMIT \
+    file://pkg/mod/github.com/lestrrat-go/jwx/v3@v3.4.0/LICENSE;md5=3Dc946=
89f9bcf3eb6a81ad8f45767d5be3;spdx=3DMIT \
+    file://pkg/mod/github.com/lestrrat-go/option/v2@v2.0.0/LICENSE;md5=3D8=
144a188cc06dee37074f74ffc17c90e;spdx=3DMIT \
+    file://pkg/mod/github.com/lib/pq@v1.12.3/LICENSE;md5=3Dbad73e9e3ade6bc=
f6e394a5b704efddc;spdx=3DMIT \
+    file://pkg/mod/github.com/lithammer/shortuuid/v4@v4.3.0/LICENSE;md5=3D=
1354fc7ae38df97080afb722e3085a42;spdx=3DMIT \
+    file://pkg/mod/github.com/lucasb-eyer/go-colorful@v1.4.1/LICENSE;md5=
=3D00a5466a69069b14448ded7ed1f3125f;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-colorable@v0.1.16/LICENSE;md5=3D24c=
e168f90aec2456a73de1839037245;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-ieproxy@v0.0.12/LICENSE;md5=3D69c6c=
02bbe749fb6fcff63f4ff6b1599;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-isatty@v0.0.24/LICENSE;md5=3Df509be=
add5a11227c27b5d2ad6c9f2c6;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-runewidth@v0.0.29/LICENSE;md5=3D24c=
e168f90aec2456a73de1839037245;spdx=3DMIT \
+    file://pkg/mod/github.com/matttproud/golang_protobuf_extensions@v1.0.4=
/LICENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/miekg/dns@v1.1.73/COPYRIGHT;md5=3D2ba6b7bd91=
e16af46a856eca87db2504;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/minio/cli@v1.24.2/LICENSE;md5=3Dc542707ca9fc=
0b7802407ba62310bd8f;spdx=3DMIT \
+    file://pkg/mod/github.com/minio/crc64nvme@v1.1.1/LICENSE;md5=3D3b83ef9=
6387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/dnscache@v0.1.1/LICENSE;md5=3Dc2ad65bb=
e712885c5abed0ca55178097;spdx=3DMIT \
+    file://pkg/mod/github.com/minio/dperf@v0.7.1/LICENSE;md5=3D4ae09d45eac=
4aa08d013b5f2e01c67f6;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/highwayhash@v1.0.4/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/kms-go/kes@v0.3.1/LICENSE;md5=3D4ae09d=
45eac4aa08d013b5f2e01c67f6;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/kms-go/kms@v0.7.0/LICENSE;md5=3D4ae09d=
45eac4aa08d013b5f2e01c67f6;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/madmin-go/v3@v3.0.110/LICENSE;md5=3Deb=
1e647870add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/md5-simd@v1.1.2/LICENSE;md5=3D3b83ef96=
387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261025165926-32=
0af050c445/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0=
 \
+    file://pkg/mod/github.com/minio/mux@v1.10.1/LICENSE;md5=3Dc30eee78985c=
f2584cded5f89ba3d787;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/minio/pkg/v3@v3.11.0/LICENSE;md5=3Deb1e64787=
0add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/selfupdate@v0.6.0/LICENSE;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/selfupdate@v0.6.0/internal/binarydist/=
License;md5=3Df721c47dd76f8f75a99605e43a12e44f;spdx=3DMIT \
+    file://pkg/mod/github.com/minio/selfupdate@v0.6.0/internal/osext/LICEN=
SE;md5=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/minio/simdjson-go@v0.4.5/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/sio@v0.5.1/LICENSE;md5=3D3b83ef96387f1=
4655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/websocket@v1.6.0/LICENSE;md5=3Dc007b54=
a1743d596f46b2748d9f8c044;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/minio/xxml@v0.0.3/LICENSE;md5=3D5d4950ecb7b2=
6d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/minio/zipindex@v0.5.0/GO_LICENSE;md5=3D3d7ed=
06383c65a3161b36c6a0b0b98f5;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/mitchellh/go-homedir@v1.1.0/LICENSE;md5=3D3f=
7765c3d4f58e1f84c4313cecf0f5bd;spdx=3DMIT \
+    file://pkg/mod/github.com/modern-go/concurrent@v0.0.0-20180306012644-b=
acd9c7ef1dd/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.=
0 \
+    file://pkg/mod/github.com/modern-go/reflect2@v1.0.3-0.20250322232337-3=
5a7c28c31ee/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.=
0 \
+    file://pkg/mod/github.com/muesli/ansi@v0.0.0-20230316100256-276c6243b2=
f6/LICENSE;md5=3D12785123c9c3b5bfe3b39c9a2d17d41e;spdx=3DMIT \
+    file://pkg/mod/github.com/muesli/cancelreader@v0.2.2/LICENSE;md5=3Dab1=
2cc3eb7227b30073651c468c85f68;spdx=3DMIT \
+    file://pkg/mod/github.com/muesli/reflow@v0.3.0/LICENSE;md5=3D16f73cc57=
5bd3ae2372e63dcfb76aeba;spdx=3DMIT \
+    file://pkg/mod/github.com/muesli/termenv@v0.16.0/LICENSE;md5=3D16f73cc=
575bd3ae2372e63dcfb76aeba;spdx=3DMIT \
+    file://pkg/mod/github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc=
8b61c822/LICENSE;md5=3D0c241922fc69330e2e5590de114f3bf5;spdx=3DBSD-3-Clause=
 \
+    file://pkg/mod/github.com/nats-io/nats.go@v1.55.0/LICENSE;md5=3D86d3f3=
a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/nats-io/nkeys@v0.4.17/LICENSE;md5=3D86d3f3a9=
5c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/nats-io/nuid@v1.0.1/LICENSE;md5=3D86d3f3a95c=
324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/nats-io/stan.go@v0.10.4/LICENSE;md5=3D2b42ed=
ef8fa55315f34f2370b4715ca9;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/ncw/directio@v1.0.5/COPYING;md5=3Dbed161b82a=
1ecab65ff7ba3c3b960439;spdx=3DMIT \
+    file://pkg/mod/github.com/nsqio/go-nsq@v1.1.0/LICENSE;md5=3D838c366f69=
b72c5df05c96dff79b35f2;spdx=3DMIT \
+    file://pkg/mod/github.com/oklog/ulid/v2@v2.1.2/LICENSE;md5=3D86d3f3a95=
c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/olekukonko/tablewriter@v0.0.5/LICENSE.md;md5=
=3D0b3be5790ce7a5a6c959f60a5ce4c138;spdx=3DMIT \
+    file://pkg/mod/github.com/pgsty/mc@v0.0.0-20261111180825-a37a9f054fba/=
LICENSE;md5=3Deb1e647870add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-console@v0.0.0-20261112031746-0e7=
953ff59c4/.license.tmpl;md5=3D827e9e66e41a17097098394f08613ed0;spdx=3DAGPL-=
3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.16.1/LICENSE;md5=3Deb1e=
647870add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/philhofer/fwd@v1.2.1/LICENSE.md;md5=3Dcfd452=
e4c91aa5191e3af8f3e4b67a9a;spdx=3DMIT \
+    file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.33/LICENSE;md5=3D09ece85=
f3c312a63b522bfc6ebd44943;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a414=
1c/LICENSE;md5=3D2c6b03e6a9b13bd75b50a8dbeed074da;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/pkg/errors@v0.9.1/LICENSE;md5=3D6fe682a02df5=
2c6653f33bd0f7126b5a;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/pkg/sftp@v1.13.12/LICENSE;md5=3D452fc5cc5a91=
27a0e828d73423d45035;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/pkg/xattr@v0.4.12/LICENSE;md5=3D4efd8bdbab9c=
ff00dcd75f2c3ee4e190;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/posener/complete@v1.2.3/LICENSE.txt;md5=3D67=
78be8533804ed9e25f746e2f0ba0ee;spdx=3DMIT \
+    file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/internal/gi=
thub.com/golang/gddo/LICENSE;md5=3D4c728948788b1a02f33ae4e906546eef;spdx=3D=
BSD-3-Clause \
+    file://pkg/mod/github.com/prometheus/client_model@v0.6.3/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/common@v0.72.1/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/procfs@v0.23.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/prom2json@v1.5.0/LICENSE;md5=3D86=
d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/prometheus@v0.315.1/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/puzpuzpuz/xsync/v3@v3.5.1/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/rabbitmq/amqp091-go@v1.16.0/LICENSE;md5=3Da2=
1a066a96199e1d9d1d6c27fa0f655b;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/rcrowley/go-metrics@v0.0.0-20250401214520-65=
e299d6c5c9/LICENSE;md5=3D1bdf5d819f50f141366dabce3be1460f;spdx=3DBSD-2-Clau=
se-Views \
+    file://pkg/mod/github.com/rivo/uniseg@v0.4.7/LICENSE.txt;md5=3D4393c33=
9bf180cf6e188b6ea32d8b93c;spdx=3DMIT \
+    file://pkg/mod/github.com/rjeczalik/notify@v0.9.3/LICENSE;md5=3D5a41e5=
a7b5e217cf89a431827cb5b6cb;spdx=3DMIT \
+    file://pkg/mod/github.com/rs/cors@v1.11.1/LICENSE;md5=3D04924a837bc661=
a5d288479a17393ff2;spdx=3DMIT \
+    file://pkg/mod/github.com/rs/xid@v1.6.0/LICENSE;md5=3D785017b3cd2e2cd7=
d8fdd30f36d67a93;spdx=3DMIT \
+    file://pkg/mod/github.com/safchain/ethtool@v0.7.0/LICENSE;md5=3D8e1a43=
0c9c6b9fa0c191191e83efa169;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/secure-io/sio-go@v0.3.1/LICENSE;md5=3Daa38a2=
49bb75078740e89ad4b4a8de3c;spdx=3DMIT \
+    file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=3Dae6=
de3dee02712a1e55b280671be53bf;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/spiffe/go-spiffe/v2@v2.9.0/LICENSE;md5=3D86d=
3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/tidwall/gjson@v1.20.1/LICENSE;md5=3Df1ccda76=
a282fada49760e27335f1c28;spdx=3DMIT \
+    file://pkg/mod/github.com/tidwall/match@v1.2.0/LICENSE;md5=3Df1ccda76a=
282fada49760e27335f1c28;spdx=3DMIT \
+    file://pkg/mod/github.com/tidwall/pretty@v1.2.2/LICENSE;md5=3D898bc94f=
87439245e8cf1c5797098e90;spdx=3DMIT \
+    file://pkg/mod/github.com/tinylib/msgp@v1.6.5/LICENSE;md5=3D37acb030ba=
070680be4a9fcb57f2735a;spdx=3DMIT \
+    file://pkg/mod/github.com/tklauser/go-sysconf@v0.4.0/LICENSE;md5=3Dd4e=
b2084b3083d2c275ec52ef4ba9ac1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/tklauser/numcpus@v0.12.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/unrolled/secure@v1.18.0/LICENSE;md5=3Dcaf1d8=
a4786a4f4106d99bfe075649db;spdx=3DMIT \
+    file://pkg/mod/github.com/valyala/bytebufferpool@v1.0.0/LICENSE;md5=3D=
349e11ce5583f07db88dee292d5abeec;spdx=3DMIT \
+    file://pkg/mod/github.com/valyala/fastjson@v1.6.10/LICENSE;md5=3D7780b=
f961575e8d21fbfb56f09632be7;spdx=3DMIT \
+    file://pkg/mod/github.com/vbauerster/cupwriter@v0.0.5/UNLICENSE;md5=3D=
7246f848faa4e9c9fc0ea91122d6e680;spdx=3DUnlicense \
+    file://pkg/mod/github.com/vbauerster/mpb/v8@v8.16.3/UNLICENSE;md5=3D72=
46f848faa4e9c9fc0ea91122d6e680;spdx=3DUnlicense \
+    file://pkg/mod/github.com/xdg/scram@v1.0.5/LICENSE;md5=3D34400b68072d7=
10fecd0a2940a0d1658;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/xdg/stringprep@v1.0.3/LICENSE;md5=3D34400b68=
072d710fecd0a2940a0d1658;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/xo/terminfo@v1.2.1/LICENSE;md5=3D61f81b06203=
0209a0f311e1266386524;spdx=3DMIT \
+    file://pkg/mod/github.com/zeebo/xxh3@v1.1.0/LICENSE;md5=3Daaba05447288=
333a478938c7e45c0cb2;spdx=3DBSD-2-Clause \
+    file://pkg/mod/go.etcd.io/etcd/api/v3@v3.7.3/LICENSE;md5=3D3738c96878f=
a39c8a0413a84fab1a4ad;spdx=3DApache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/pkg/v3@v3.7.3/LICENSE;md5=3D3738=
c96878fa39c8a0413a84fab1a4ad;spdx=3DApache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/v3@v3.7.3/LICENSE;md5=3D3738c968=
78fa39c8a0413a84fab1a4ad;spdx=3DApache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.1/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/contrib/detectors/gcp@v1.47.0/LICEN=
SE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Claus=
e \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/google.gola=
ng.org/grpc/otelgrpc@v0.72.0/LICENSE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7=
;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/ot=
elhttp@v0.72.0/LICENSE;md5=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache=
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
+    file://pkg/mod/go.uber.org/atomic@v1.12.0/LICENSE.txt;md5=3D1caee86519=
456feda989f8a838102b50;spdx=3DMIT \
+    file://pkg/mod/go.uber.org/multierr@v1.11.0/LICENSE.txt;md5=3D721ac51e=
de11efb667ff53a866be23c4;spdx=3DMIT \
+    file://pkg/mod/go.uber.org/zap@v1.28.0/LICENSE;md5=3Da48e22dd4170c1eb0=
95a423a50302852;spdx=3DMIT \
+    file://pkg/mod/go.yaml.in/yaml/v3@v3.0.6/LICENSE;md5=3D3c91c17266710e1=
6afdbb2b6d15c761c;spdx=3DApache-2.0 \
+    file://pkg/mod/goftp.io/server/v2@v2.0.3/LICENSE;md5=3Df13b0a36d112072=
62f14b7acef69dc2c;spdx=3DMIT \
+    file://pkg/mod/golang.org/x/crypto@v0.58.1-0.20261009181718-2f1f834330=
b2/LICENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/exp@v0.0.0-20261014143641-f0251eb4aa3e/LIC=
ENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/oauth2@v0.38.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/term@v0.48.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.308.0/LICENSE;md5=3Da651bb3d8b=
1c412632e28823bb432b40;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.308.0/internal/third_party/uri=
templates/LICENSE;md5=3D4ee4feb2b545c2231749e5c54ace343e;spdx=3DBSD-3-Claus=
e \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-202610=
26165753-2ffab32bce7e/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-202610=
19180522-ce908d29299b/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto@v0.0.0-20261019180522-ce908d=
29299b/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/grpc@v1.85.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=3D02d40=
02e9171d41a8fad93aa7faf3956;spdx=3DBSD-3-Clause \
+    file://pkg/mod/gopkg.in/ini.v1@v1.67.3/LICENSE;md5=3D4e2a8d8f9935d6a76=
6a5879a77ddc24d;spdx=3DApache-2.0 \
+    file://pkg/mod/gopkg.in/yaml.v2@v2.4.0/LICENSE;md5=3De3fc50a88d0a36431=
3df4b21ef20c29e;spdx=3DApache-2.0 \
+"
diff --git a/meta-oe/recipes-extended/minio/minio/modules.txt b/meta-oe/rec=
ipes-extended/minio/minio/modules.txt
deleted file mode 100644
index fbd01e51a9..0000000000
--- a/meta-oe/recipes-extended/minio/minio/modules.txt
+++ /dev/null
@@ -1,208 +0,0 @@
-# github.com/charmbracelet/bubbletea v0.19.3
-## explicit
-# github.com/cheggaaa/pb v1.0.29
-## explicit
-# github.com/dustin/go-humanize v1.0.0
-## explicit
-# github.com/fatih/color v1.13.0
-## explicit
-# github.com/go-ole/go-ole v1.2.6
-## explicit
-# github.com/goccy/go-json v0.8.1
-## explicit
-# github.com/google/shlex v0.0.0-20191202100458-e7afc7fbc510
-## explicit
-# github.com/google/uuid v1.3.0
-## explicit
-# github.com/inconshreveable/mousetrap v1.0.0
-## explicit
-# github.com/json-iterator/go v1.1.12
-## explicit
-# github.com/klauspost/compress v1.13.6
-## explicit
-# github.com/mattn/go-ieproxy v0.0.1
-## explicit
-# github.com/mattn/go-isatty v0.0.14
-## explicit
-# github.com/minio/cli v1.22.0
-## explicit
-# github.com/minio/colorjson v1.0.2
-## explicit
-# github.com/minio/filepath v1.0.0
-## explicit
-# github.com/minio/madmin-go v1.4.3
-## explicit
-# github.com/minio/md5-simd v1.1.2
-## explicit
-# github.com/minio/minio-go/v7 v7.0.30
-## explicit
-# github.com/minio/pkg v1.1.22
-## explicit
-# github.com/minio/selfupdate v0.4.0
-## explicit
-# github.com/minio/sha256-simd v1.0.0
-## explicit
-# github.com/mitchellh/go-homedir v1.1.0
-## explicit
-# github.com/pkg/xattr v0.4.4
-## explicit
-# github.com/posener/complete v1.2.3
-## explicit
-# github.com/prometheus/client_golang v1.12.1
-## explicit
-# github.com/prometheus/prom2json v1.3.1
-## explicit
-# github.com/rjeczalik/notify v0.9.2
-## explicit
-# github.com/rs/xid v1.3.0
-## explicit
-# github.com/secure-io/sio-go v0.3.1
-## explicit
-# github.com/shirou/gopsutil/v3 v3.21.12
-## explicit
-# github.com/tidwall/gjson v1.12.1
-## explicit
-# golang.org/x/crypto v0.0.0-20220525230936-793ad666bf5e
-## explicit
-# golang.org/x/net v0.0.0-20220225172249-27dd8689420f
-## explicit
-# golang.org/x/text v0.3.7
-## explicit
-# gopkg.in/check.v1 v1.0.0-20200902074654-038fdea0a05b
-## explicit
-# gopkg.in/h2non/filetype.v1 v1.0.5
-## explicit
-# gopkg.in/yaml.v2 v2.4.0
-## explicit
-# github.com/charmbracelet/bubbles v0.10.0
-## explicit
-# github.com/charmbracelet/lipgloss v0.4.1-0.20220204041308-bf2912e703f6
-## explicit
-# github.com/gdamore/tcell/v2 v2.4.1-0.20210905002822-f057f0a857a1
-## explicit
-# github.com/golang-jwt/jwt/v4 v4.4.1
-## explicit
-# github.com/navidys/tvxwidgets v0.1.0
-## explicit
-# github.com/olekukonko/tablewriter v0.0.5
-## explicit
-# github.com/prometheus/client_model v0.2.0
-## explicit
-# github.com/rivo/tview v0.0.0-20211202162923-2a6de950f73b
-## explicit
-# github.com/tinylib/msgp v1.1.6
-## explicit
-# golang.org/x/term v0.0.0-20210927222741-03fcf44c2211
-## explicit
-# github.com/beorn7/perks v1.0.1
-## explicit
-# github.com/cespare/xxhash/v2 v2.1.2
-## explicit
-# github.com/containerd/console v1.0.2
-## explicit
-# github.com/coreos/go-semver v0.3.0
-## explicit
-# github.com/coreos/go-systemd/v22 v22.3.2
-## explicit
-# github.com/decred/dcrd/dcrec/secp256k1/v4 v4.0.1
-## explicit
-# github.com/fatih/structs v1.1.0
-## explicit
-# github.com/gdamore/encoding v1.0.0
-## explicit
-# github.com/gogo/protobuf v1.3.2
-## explicit
-# github.com/golang/protobuf v1.5.2
-## explicit
-# github.com/hashicorp/errwrap v1.1.0
-## explicit
-# github.com/hashicorp/go-multierror v1.1.1
-## explicit
-# github.com/klauspost/cpuid/v2 v2.0.9
-## explicit
-# github.com/kr/text v0.2.0
-## explicit
-# github.com/lestrrat-go/backoff/v2 v2.0.8
-## explicit
-# github.com/lestrrat-go/blackmagic v1.0.0
-## explicit
-# github.com/lestrrat-go/httpcc v1.0.0
-## explicit
-# github.com/lestrrat-go/iter v1.0.1
-## explicit
-# github.com/lestrrat-go/jwx v1.2.14
-## explicit
-# github.com/lestrrat-go/option v1.0.0
-## explicit
-# github.com/lucasb-eyer/go-colorful v1.2.0
-## explicit
-# github.com/lufia/plan9stats v0.0.0-20211012122336-39d0f177ccd0
-## explicit
-# github.com/mattn/go-colorable v0.1.12
-## explicit
-# github.com/mattn/go-runewidth v0.0.13
-## explicit
-# github.com/matttproud/golang_protobuf_extensions v1.0.1
-## explicit
-# github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
-## explicit
-# github.com/modern-go/reflect2 v1.0.2
-## explicit
-# github.com/muesli/ansi v0.0.0-20211018074035-2e021307bc4b
-## explicit
-# github.com/muesli/reflow v0.3.0
-## explicit
-# github.com/muesli/termenv v0.11.1-0.20220204035834-5ac8409525e0
-## explicit
-# github.com/niemeyer/pretty v0.0.0-20200227124842-a10e7caefd8e
-## explicit
-# github.com/philhofer/fwd v1.1.1
-## explicit
-# github.com/pkg/errors v0.9.1
-## explicit
-# github.com/power-devops/perfstat v0.0.0-20210106213030-5aafc221ea8c
-## explicit
-# github.com/prometheus/common v0.33.0
-## explicit
-# github.com/prometheus/procfs v0.7.3
-## explicit
-# github.com/rivo/uniseg v0.2.0
-## explicit
-# github.com/sirupsen/logrus v1.8.1
-## explicit
-# github.com/tidwall/match v1.1.1
-## explicit
-# github.com/tidwall/pretty v1.2.0
-## explicit
-# github.com/tklauser/go-sysconf v0.3.9
-## explicit
-# github.com/tklauser/numcpus v0.3.0
-## explicit
-# github.com/yusufpapurcu/wmi v1.2.2
-## explicit
-# go.etcd.io/etcd/api/v3 v3.5.2
-## explicit
-# go.etcd.io/etcd/client/pkg/v3 v3.5.2
-## explicit
-# go.etcd.io/etcd/client/v3 v3.5.2
-## explicit
-# go.uber.org/atomic v1.9.0
-## explicit
-# go.uber.org/multierr v1.7.0
-## explicit
-# go.uber.org/zap v1.19.1
-## explicit
-# golang.org/x/sync v0.0.0-20210220032951-036812b2e83c
-## explicit
-# golang.org/x/sys v0.0.0-20220412211240-33da011f77ad
-## explicit
-# google.golang.org/genproto v0.0.0-20211223182754-3ac035c7e7cb
-## explicit
-# google.golang.org/grpc v1.43.0
-## explicit
-# google.golang.org/protobuf v1.27.1
-## explicit
-# gopkg.in/ini.v1 v1.66.3
-## explicit
-# gopkg.in/yaml.v3 v3.0.1
-## explicit
diff --git a/meta-oe/recipes-extended/minio/minio_2026-11-12.bb b/meta-oe/r=
ecipes-extended/minio/minio_2026-11-12.bb
new file mode 100644
index 0000000000..f99501f6d2
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio_2026-11-12.bb
@@ -0,0 +1,67 @@
+SUMMARY =3D "S3 compatible object storage server"
+DESCRIPTION =3D "Silo is a community maintained fork of the open source Mi=
nIO \
+object storage server, with the web console. It keeps the MinIO S3 API and=
 \
+the MINIO_* configuration variables."
+HOMEPAGE =3D "https://github.com/pgsty/silo"
+SECTION =3D "net"
+
+LICENSE =3D "AGPL-3.0-or-later"
+LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3Deb1e647870add0=
502f8f010b19de32af"
+require ${BPN}-licenses.inc
+
+RELEASE_TAG =3D "RELEASE.${PV}T00-00-00Z"
+SRC_URI =3D "git://github.com/pgsty/silo.git;protocol=3Dhttps;branch=3Dmai=
n;destsuffix=3D${GO_SRCURI_DESTSUFFIX};tag=3D${RELEASE_TAG}"
+SRCREV =3D "44e848fedf8cec3d8c0da4b1aa8422390a2b7a8b"
+require ${BPN}-go-mods.inc
+
+UPSTREAM_CHECK_GITTAGREGEX =3D "^RELEASE\.(?P<pver>\d{4}-\d{2}-\d{2})T"
+
+GO_IMPORT =3D "github.com/minio/minio"
+GO_INSTALL =3D "${GO_IMPORT}"
+GO_LINKSHARED =3D ""
+CGO_ENABLED =3D "0"
+# Without cgo, Go links PIE only on some arches (not arm, x86, riscv64)
+GOBUILDFLAGS:remove:arm =3D "-buildmode=3Dpie"
+GOBUILDFLAGS:remove:x86 =3D "-buildmode=3Dpie"
+GOBUILDFLAGS:remove:riscv64 =3D "-buildmode=3Dpie"
+
+# Extract every module in LIC_FILES_CHKSUM from the module cache, also tho=
se
+# only built on other arches, so do_populate_lic finds all license files
+python go_extract_lic_modules() {
+    import os, re, zipfile
+    cache =3D d.getVar('GOMODCACHE')
+    for mod in sorted(set(re.findall(r'pkg/mod/([^;@]+@[^/;]+)', d.getVar(=
'LIC_FILES_CHKSUM')))):
+        if os.path.isdir(os.path.join(cache, mod)):
+            continue
+        path, ver =3D mod.split('@')
+        with zipfile.ZipFile(os.path.join(cache, 'cache/download', path, '=
@v', ver + '.zip')) as zf:
+            zf.extractall(cache)
+}
+do_compile[prefuncs] +=3D "go_extract_lic_modules"
+GOBUILDFLAGS:append =3D " -tags=3Dkqueue"
+GO_EXTRA_LDFLAGS =3D "-X ${GO_IMPORT}/cmd.Version=3D${PV}T00:00:00Z \
+                    -X ${GO_IMPORT}/cmd.ReleaseTag=3D${RELEASE_TAG} \
+                    -X ${GO_IMPORT}/cmd.CommitID=3D${SRCREV} \
+                    -X ${GO_IMPORT}/cmd.ShortCommitID=3D${@d.getVar('SRCRE=
V')[:12]}"
+
+inherit go-mod go-mod-update-modules systemd useradd
+
+USERADD_PACKAGES =3D "${PN}"
+USERADD_PARAM:${PN} =3D "--system --home-dir ${localstatedir}/lib/silo --n=
o-create-home --shell /sbin/nologin --user-group silo"
+
+do_install() {
+    install -d ${D}${bindir}
+    install -m 0755 ${B}/${GO_BUILD_BINDIR}/minio ${D}${bindir}/silo
+
+    install -d ${D}${sysconfdir}/default
+    install -m 0644 ${S}/src/${GO_IMPORT}/silo.env ${D}${sysconfdir}/defau=
lt/silo
+
+    if ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'true', 'false',=
 d)}; then
+        install -d ${D}${systemd_system_unitdir}
+        install -m 0644 ${S}/src/${GO_IMPORT}/silo.service ${D}${systemd_s=
ystem_unitdir}/silo.service
+    fi
+}
+
+SYSTEMD_SERVICE:${PN} =3D "silo.service"
+SYSTEMD_AUTO_ENABLE:${PN} =3D "disable"
+CONFFILES:${PN} =3D "${sysconfdir}/default/silo"
diff --git a/meta-oe/recipes-extended/minio/minio_git.bb b/meta-oe/recipes-=
extended/minio/minio_git.bb
deleted file mode 100644
index 3b9f785c3a..0000000000
--- a/meta-oe/recipes-extended/minio/minio_git.bb
+++ /dev/null
@@ -1,173 +0,0 @@
-HOMEPAGE =3D "https://github.com/minio/mc"
-SUMMARY =3D "MinIO Client is a replacement for ls, cp, mkdir, diff and rsy=
nc commands for filesystems and object storage."
-DESCRIPTION =3D "MinIO Client (mc) provides a modern alternative to \
-               UNIX commands like ls, cat, cp, mirror, diff, find \
-               etc. It supports filesystems and Amazon S3 compatible \
-               cloud storage service (AWS Signature v2 and v4). \
-"
-
-SRC_URI =3D "git://github.com/minio/mc;branch=3Dmaster;name=3Dmc;protocol=
=3Dhttps \
-           file://modules.txt \
-          "
-
-include src_uri.inc
-
-SRCREV_mc =3D "01b87ecc02ffad47dfe13c2154ac31db3e3115df"
-
-SRCREV_FORMAT .=3D "_mc"
-
-GO_IMPORT =3D "import"
-
-LICENSE =3D "AGPL-3.0-only"
-LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3Deb1e647870add0=
502f8f010b19de32af"
-
-PV =3D "${SRCREV_mc}"
-UPSTREAM_CHECK_COMMITS =3D "1"
-
-inherit go
-inherit goarch
-
-# | ./github.com/minio/mc/main.go:27:(.text+0xd258b8): relocation R_MIPS_H=
I16 against `a local symbol' cannot be used when making a shared object; re=
compile with -fPIC
-COMPATIBLE_HOST:mips =3D "null"
-# ERROR: QA Issue: minio: ELF binary /usr/sbin/mc has relocations in .text=
 [textrel]
-# Needs fixing with go >=3D 1.20.4"
-EXCLUDE_FROM_WORLD =3D "1"
-
-DEPENDS +=3D "rsync-native"
-
-do_compile() {
-=20
-    cd ${S}/src/${GO_IMPORT}
-
-    export GOFLAGS=3D"-mod=3Dvendor"
-    export GOPATH=3D"$GOPATH:${S}/src/import/.gopath:${S}/src/import/vendo=
r"
-    sites=3D"github.com/charmbracelet/bubbletea:github.com/charmbracelet/b=
ubbletea \
-           github.com/cheggaaa/pb:github.com/cheggaaa/pb \
-           github.com/dustin/go-humanize:github.com/dustin/go-humanize \
-           github.com/fatih/color:github.com/fatih/color \
-           github.com/go-ole/go-ole:github.com/go-ole/go-ole \
-           github.com/goccy/go-json:github.com/goccy/go-json \
-           github.com/google/shlex:github.com/google/shlex \
-           github.com/google/uuid:github.com/google/uuid \
-           github.com/inconshreveable/mousetrap:github.com/inconshreveable=
/mousetrap \
-           github.com/json-iterator/go:github.com/json-iterator/go \
-           github.com/klauspost/compress:github.com/klauspost/compress \
-           github.com/mattn/go-ieproxy:github.com/mattn/go-ieproxy \
-           github.com/mattn/go-isatty:github.com/mattn/go-isatty \
-           github.com/minio/cli:github.com/minio/cli \
-           github.com/minio/colorjson:github.com/minio/colorjson \
-           github.com/minio/filepath:github.com/minio/filepath \
-           github.com/minio/madmin-go:github.com/minio/madmin-go \
-           github.com/minio/md5-simd:github.com/minio/md5-simd \
-           github.com/minio/minio-go/v7:github.com/minio/minio-go/v7 \
-           github.com/minio/pkg:github.com/minio/pkg \
-           github.com/minio/selfupdate:github.com/minio/selfupdate \
-           github.com/minio/sha256-simd:github.com/minio/sha256-simd \
-           github.com/mitchellh/go-homedir:github.com/mitchellh/go-homedir=
 \
-           github.com/pkg/xattr:github.com/pkg/xattr \
-           github.com/posener/complete:github.com/posener/complete \
-           github.com/prometheus/client_golang:github.com/prometheus/clien=
t_golang \
-           github.com/prometheus/prom2json:github.com/prometheus/prom2json=
 \
-           github.com/rjeczalik/notify:github.com/rjeczalik/notify \
-           github.com/rs/xid:github.com/rs/xid \
-           github.com/secure-io/sio-go:github.com/secure-io/sio-go \
-           github.com/shirou/gopsutil/v3:github.com/shirou/gopsutil/v3 \
-           github.com/tidwall/gjson:github.com/tidwall/gjson \
-           golang.org/x/crypto:go.googlesource.com/crypto \
-           golang.org/x/net:go.googlesource.com/net \
-           golang.org/x/text:go.googlesource.com/text \
-           gopkg.in/check.v1:gopkg.in/check.v1 \
-           gopkg.in/h2non/filetype.v1:gopkg.in/h2non/filetype.v1 \
-           gopkg.in/yaml.v2:gopkg.in/yaml.v2 \
-           github.com/charmbracelet/bubbles:github.com/charmbracelet/bubbl=
es \
-           github.com/charmbracelet/lipgloss:github.com/charmbracelet/lipg=
loss \
-           github.com/gdamore/tcell/v2:github.com/gdamore/tcell/v2 \
-           github.com/golang-jwt/jwt/v4:github.com/golang-jwt/jwt/v4 \
-           github.com/navidys/tvxwidgets:github.com/navidys/tvxwidgets \
-           github.com/olekukonko/tablewriter:github.com/olekukonko/tablewr=
iter \
-           github.com/prometheus/client_model:github.com/prometheus/client=
_model \
-           github.com/rivo/tview:github.com/rivo/tview \
-           github.com/tinylib/msgp:github.com/tinylib/msgp \
-           golang.org/x/term:go.googlesource.com/term \
-           github.com/beorn7/perks:github.com/beorn7/perks \
-           github.com/cespare/xxhash/v2:github.com/cespare/xxhash/v2 \
-           github.com/containerd/console:github.com/containerd/console \
-           github.com/coreos/go-semver:github.com/coreos/go-semver \
-           github.com/coreos/go-systemd/v22:github.com/coreos/go-systemd/v=
22 \
-           github.com/decred/dcrd/dcrec/secp256k1/v4:github.com/decred/dcr=
d/dcrec/secp256k1/v4//dcrec/secp256k1 \
-           github.com/fatih/structs:github.com/fatih/structs \
-           github.com/gdamore/encoding:github.com/gdamore/encoding \
-           github.com/gogo/protobuf:github.com/gogo/protobuf \
-           github.com/golang/protobuf:github.com/golang/protobuf \
-           github.com/hashicorp/errwrap:github.com/hashicorp/errwrap \
-           github.com/hashicorp/go-multierror:github.com/hashicorp/go-mult=
ierror \
-           github.com/klauspost/cpuid/v2:github.com/klauspost/cpuid/v2 \
-           github.com/kr/text:github.com/kr/text \
-           github.com/lestrrat-go/backoff/v2:github.com/lestrrat-go/backof=
f/v2 \
-           github.com/lestrrat-go/blackmagic:github.com/lestrrat-go/blackm=
agic \
-           github.com/lestrrat-go/httpcc:github.com/lestrrat-go/httpcc \
-           github.com/lestrrat-go/iter:github.com/lestrrat-go/iter \
-           github.com/lestrrat-go/jwx:github.com/lestrrat-go/jwx \
-           github.com/lestrrat-go/option:github.com/lestrrat-go/option \
-           github.com/lucasb-eyer/go-colorful:github.com/lucasb-eyer/go-co=
lorful \
-           github.com/lufia/plan9stats:github.com/lufia/plan9stats \
-           github.com/mattn/go-colorable:github.com/mattn/go-colorable \
-           github.com/mattn/go-runewidth:github.com/mattn/go-runewidth \
-           github.com/matttproud/golang_protobuf_extensions:github.com/mat=
ttproud/golang_protobuf_extensions \
-           github.com/modern-go/concurrent:github.com/modern-go/concurrent=
 \
-           github.com/modern-go/reflect2:github.com/modern-go/reflect2 \
-           github.com/muesli/ansi:github.com/muesli/ansi \
-           github.com/muesli/reflow:github.com/muesli/reflow \
-           github.com/muesli/termenv:github.com/muesli/termenv \
-           github.com/niemeyer/pretty:github.com/niemeyer/pretty \
-           github.com/philhofer/fwd:github.com/philhofer/fwd \
-           github.com/pkg/errors:github.com/pkg/errors \
-           github.com/power-devops/perfstat:github.com/power-devops/perfst=
at \
-           github.com/prometheus/common:github.com/prometheus/common \
-           github.com/prometheus/procfs:github.com/prometheus/procfs \
-           github.com/rivo/uniseg:github.com/rivo/uniseg \
-           github.com/sirupsen/logrus:github.com/sirupsen/logrus \
-           github.com/tidwall/match:github.com/tidwall/match \
-           github.com/tidwall/pretty:github.com/tidwall/pretty \
-           github.com/tklauser/go-sysconf:github.com/tklauser/go-sysconf \
-           github.com/tklauser/numcpus:github.com/tklauser/numcpus \
-           github.com/yusufpapurcu/wmi:github.com/yusufpapurcu/wmi \
-           go.etcd.io/etcd/api/v3:github.com/etcd-io/etcd/api/v3//api \
-           go.etcd.io/etcd/client/pkg/v3:github.com/etcd-io/etcd/api/v3//c=
lient/pkg \
-           go.etcd.io/etcd/client/v3:github.com/etcd-io/etcd/api/v3//clien=
t/v3 \
-           go.uber.org/atomic:go.uber.org/atomic \
-           go.uber.org/multierr:go.uber.org/multierr \
-           go.uber.org/zap:go.uber.org/zap \
-           golang.org/x/sync:go.googlesource.com/sync \
-           golang.org/x/sys:go.googlesource.com/sys \
-           google.golang.org/genproto:google.golang.org/genproto \
-           google.golang.org/grpc:google.golang.org/grpc \
-           google.golang.org/protobuf:google.golang.org/protobuf \
-           gopkg.in/ini.v1:gopkg.in/ini.v1 \
-           gopkg.in/yaml.v3:gopkg.in/yaml.v3"
-    for s in $sites; do
-        site_dest=3D$(echo $s | cut -d: -f1)
-        site_source=3D$(echo $s | cut -d: -f2)
-        mkdir -p vendor.copy/$site_dest
-        [ -n "$(ls -A vendor.copy/$site_dest/*.go 2> /dev/null)" ] && { ec=
ho "[INFO] vendor.fetch/$site_source -> $site_dest: go copy skipped (files =
present)" ; true ; } || { echo "[INFO] $site_dest: copying .go files" ; rsy=
nc -a --exclude=3D'vendor/' --exclude=3D'.git/' vendor.fetch/$site_source/ =
vendor.copy/$site_dest ; }
-    done
-
-    ln -sf vendor.copy vendor
-    # these are bad symlinks, go validates them and breaks the build if th=
ey are present
-    rm -f vendor/go.etcd.io/etcd/client/v3/example_*
-
-    cp ${WORKDIR}/modules.txt vendor/
-
-    ${GO} build -trimpath
-}
-
-do_install() {
-    install -d ${D}/${sbindir}
-    install ${S}/src/${GO_IMPORT}/mc ${D}/${sbindir}/mc
-}
-
-CVE_STATUS_GROUPS +=3D "CVE_STATUS_WRONG_CPE"
-CVE_STATUS_WRONG_CPE[status] =3D "cpe-incorrect: The vulnerability is in m=
inio server, not in minio client-tools"
-CVE_STATUS_WRONG_CPE =3D "CVE-2018-1000538 CVE-2020-11012 CVE-2021-21287 C=
VE-2021-21362 \
-                        CVE-2021-21390 CVE-2021-43858 CVE-2022-35919 CVE-2=
023-28433 \
-                        CVE-2023-28434 CVE-2024-36107 CVE-2026-33419 CVE-2=
026-34204"
diff --git a/meta-oe/recipes-extended/minio/src_uri.inc b/meta-oe/recipes-e=
xtended/minio/src_uri.inc
deleted file mode 100644
index 941e010647..0000000000
--- a/meta-oe/recipes-extended/minio/src_uri.inc
+++ /dev/null
@@ -1,509 +0,0 @@
-# 	github.com/charmbracelet/bubbletea v0.19.3
-# [1] git ls-remote https://github.com/charmbracelet/bubbletea 3dc51789d11=
229a1fb00f137d02b50b04cac372b
-SRCREV_bubbletea =3D "3dc51789d11229a1fb00f137d02b50b04cac372b"
-SRC_URI +=3D "git://github.com/charmbracelet/bubbletea;name=3Dbubbletea;pr=
otocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor=
.fetch/github.com/charmbracelet/bubbletea"
-
-# 	github.com/cheggaaa/pb v1.0.29
-# [1] git ls-remote https://github.com/cheggaaa/pb e2a33cc368a206516cc95f7=
bdd9176db0b83f098
-SRCREV_pb =3D "e2a33cc368a206516cc95f7bdd9176db0b83f098"
-SRC_URI +=3D "git://github.com/cheggaaa/pb;name=3Dpb;protocol=3Dhttps;nobr=
anch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/c=
heggaaa/pb"
-
-# 	github.com/dustin/go-humanize v1.0.0
-# [1] git ls-remote https://github.com/dustin/go-humanize e673fa1ffc912132=
97a60d18a6f513aa74bced52
-SRCREV_go-humanize =3D "e673fa1ffc91213297a60d18a6f513aa74bced52"
-SRC_URI +=3D "git://github.com/dustin/go-humanize;name=3Dgo-humanize;proto=
col=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fe=
tch/github.com/dustin/go-humanize"
-
-# 	github.com/fatih/color v1.13.0
-# [1] git ls-remote https://github.com/fatih/color a05da93ebe62ca9fc6791d3=
376ec4dad01196448
-SRCREV_color =3D "a05da93ebe62ca9fc6791d3376ec4dad01196448"
-SRC_URI +=3D "git://github.com/fatih/color;name=3Dcolor;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/fatih/color"
-
-# 	github.com/go-ole/go-ole v1.2.6
-# [1] git ls-remote https://github.com/go-ole/go-ole 8b1f7f90f6b1728609c96=
94f2cff140d34fd91f8
-SRCREV_go-ole =3D "8b1f7f90f6b1728609c9694f2cff140d34fd91f8"
-SRC_URI +=3D "git://github.com/go-ole/go-ole;name=3Dgo-ole;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github=
.com/go-ole/go-ole"
-
-# 	github.com/goccy/go-json v0.8.1
-# [1] git ls-remote https://github.com/goccy/go-json de89bd3db67f2219c6183=
ec6febe2b5f7a6b06fb
-SRCREV_go-json =3D "de89bd3db67f2219c6183ec6febe2b5f7a6b06fb"
-SRC_URI +=3D "git://github.com/goccy/go-json;name=3Dgo-json;protocol=3Dhtt=
ps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/githu=
b.com/goccy/go-json"
-
-# 	github.com/google/shlex v0.0.0-20191202100458-e7afc7fbc510
-# [1] git ls-remote https://github.com/google/shlex e7afc7fbc51079733e9468=
cdfd1efcd7d196cd1d
-SRCREV_shlex =3D "e7afc7fbc51079733e9468cdfd1efcd7d196cd1d"
-SRC_URI +=3D "git://github.com/google/shlex;name=3Dshlex;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.c=
om/google/shlex"
-
-# 	github.com/google/uuid v1.3.0
-# [1] git ls-remote https://github.com/google/uuid 44b5fee7c49cf3bcdf723f1=
06b36d56ef13ccc88
-SRCREV_uuid =3D "44b5fee7c49cf3bcdf723f106b36d56ef13ccc88"
-SRC_URI +=3D "git://github.com/google/uuid;name=3Duuid;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com=
/google/uuid"
-
-# 	github.com/inconshreveable/mousetrap v1.0.0
-# [1] git ls-remote https://github.com/inconshreveable/mousetrap 76626ae9c=
91c4f2a10f34cad8ce83ea42c93bb75
-SRCREV_mousetrap =3D "76626ae9c91c4f2a10f34cad8ce83ea42c93bb75"
-SRC_URI +=3D "git://github.com/inconshreveable/mousetrap;name=3Dmousetrap;=
protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vend=
or.fetch/github.com/inconshreveable/mousetrap"
-
-# 	github.com/json-iterator/go v1.1.12
-# [1] git ls-remote https://github.com/json-iterator/go 024077e996b0485171=
30b21ea6bf12aa23055d3d
-SRCREV_go =3D "024077e996b048517130b21ea6bf12aa23055d3d"
-SRC_URI +=3D "git://github.com/json-iterator/go;name=3Dgo;protocol=3Dhttps=
;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.=
com/json-iterator/go"
-
-# 	github.com/klauspost/compress v1.13.6
-# [1] git ls-remote https://github.com/klauspost/compress 38d4ba985ac157cb=
858763e016645e14e74c13c4
-SRCREV_compress =3D "38d4ba985ac157cb858763e016645e14e74c13c4"
-SRC_URI +=3D "git://github.com/klauspost/compress;name=3Dcompress;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/klauspost/compress"
-
-# 	github.com/mattn/go-ieproxy v0.0.1
-# [1] git ls-remote https://github.com/mattn/go-ieproxy 439dd0581a2a03b415=
673a2462ad5c21eaabc588
-SRCREV_go-ieproxy =3D "439dd0581a2a03b415673a2462ad5c21eaabc588"
-SRC_URI +=3D "git://github.com/mattn/go-ieproxy;name=3Dgo-ieproxy;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/mattn/go-ieproxy"
-
-# 	github.com/mattn/go-isatty v0.0.14
-# [1] git ls-remote https://github.com/mattn/go-isatty 504425e14f742f1f517=
c4586048b49b37f829c8e
-SRCREV_go-isatty =3D "504425e14f742f1f517c4586048b49b37f829c8e"
-SRC_URI +=3D "git://github.com/mattn/go-isatty;name=3Dgo-isatty;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/mattn/go-isatty"
-
-# 	github.com/minio/cli v1.22.0
-# [1] git ls-remote https://github.com/minio/cli 735b30120ed7535d13933b024=
6f8a75cf80b0f74
-SRCREV_cli =3D "735b30120ed7535d13933b0246f8a75cf80b0f74"
-SRC_URI +=3D "git://github.com/minio/cli;name=3Dcli;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/mi=
nio/cli"
-
-# 	github.com/minio/colorjson v1.0.2
-# [1] git ls-remote https://github.com/minio/colorjson f964b335cdb6cd51dff=
32a726d3d6ab9e1db0633
-SRCREV_colorjson =3D "f964b335cdb6cd51dff32a726d3d6ab9e1db0633"
-SRC_URI +=3D "git://github.com/minio/colorjson;name=3Dcolorjson;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/minio/colorjson"
-
-# 	github.com/minio/filepath v1.0.0
-# [1] git ls-remote https://github.com/minio/filepath a116cb5d2b6396deea35=
d06389e3e9809c887fcf
-SRCREV_filepath =3D "a116cb5d2b6396deea35d06389e3e9809c887fcf"
-SRC_URI +=3D "git://github.com/minio/filepath;name=3Dfilepath;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/git=
hub.com/minio/filepath"
-
-# 	github.com/minio/madmin-go v1.4.3
-# [1] git ls-remote https://github.com/minio/madmin-go 4f71c826739af4ebf73=
308e7f9a849a781859f78
-SRCREV_madmin-go =3D "4f71c826739af4ebf73308e7f9a849a781859f78"
-SRC_URI +=3D "git://github.com/minio/madmin-go;name=3Dmadmin-go;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/minio/madmin-go"
-
-# 	github.com/minio/md5-simd v1.1.2
-# [1] git ls-remote https://github.com/minio/md5-simd 776275e0c9a74ceebbd5=
0fe5c1d61b0c80c608df
-SRCREV_md5-simd =3D "776275e0c9a74ceebbd50fe5c1d61b0c80c608df"
-SRC_URI +=3D "git://github.com/minio/md5-simd;name=3Dmd5-simd;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/git=
hub.com/minio/md5-simd"
-
-# 	github.com/minio/minio-go/v7 v7.0.30
-# [1] git ls-remote https://github.com/minio/minio-go 81c303325bb4426c8977=
6854b2ea4f7936deb11c
-SRCREV_v7 =3D "81c303325bb4426c89776854b2ea4f7936deb11c"
-SRC_URI +=3D "git://github.com/minio/minio-go;name=3Dv7;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/minio/minio-go/v7"
-
-# 	github.com/minio/pkg v1.1.22
-# [1] git ls-remote https://github.com/minio/pkg 3b76bdaec27995a31d0b0a795=
9bbef55bfe0d364
-SRCREV_pkg =3D "3b76bdaec27995a31d0b0a7959bbef55bfe0d364"
-SRC_URI +=3D "git://github.com/minio/pkg;name=3Dpkg;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/mi=
nio/pkg"
-
-# 	github.com/minio/selfupdate v0.4.0
-# [1] git ls-remote https://github.com/minio/selfupdate 9e32fb8d38277355ad=
d4fa3983edb0b376d12bb5
-SRCREV_selfupdate =3D "9e32fb8d38277355add4fa3983edb0b376d12bb5"
-SRC_URI +=3D "git://github.com/minio/selfupdate;name=3Dselfupdate;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/minio/selfupdate"
-
-# 	github.com/minio/sha256-simd v1.0.0
-# [1] git ls-remote https://github.com/minio/sha256-simd 6a57409d8e0fa3ae8=
83aee331b71aaa40d5a7dd9
-SRCREV_sha256-simd =3D "6a57409d8e0fa3ae883aee331b71aaa40d5a7dd9"
-SRC_URI +=3D "git://github.com/minio/sha256-simd;name=3Dsha256-simd;protoc=
ol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fet=
ch/github.com/minio/sha256-simd"
-
-# 	github.com/mitchellh/go-homedir v1.1.0
-# [1] git ls-remote https://github.com/mitchellh/go-homedir af06845cf30047=
01891bf4fdb884bfe4920b3727
-SRCREV_go-homedir =3D "af06845cf3004701891bf4fdb884bfe4920b3727"
-SRC_URI +=3D "git://github.com/mitchellh/go-homedir;name=3Dgo-homedir;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/github.com/mitchellh/go-homedir"
-
-# 	github.com/pkg/xattr v0.4.4
-# [1] git ls-remote https://github.com/pkg/xattr 8725d4ccc0fcef59c8d9f0eaf=
606b3c6f962467a
-SRCREV_xattr =3D "8725d4ccc0fcef59c8d9f0eaf606b3c6f962467a"
-SRC_URI +=3D "git://github.com/pkg/xattr;name=3Dxattr;protocol=3Dhttps;nob=
ranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/=
pkg/xattr"
-
-# 	github.com/posener/complete v1.2.3
-# [1] git ls-remote https://github.com/posener/complete 05b68ffc813dd10c42=
0993cb1cf927b346c057b8
-SRCREV_complete =3D "05b68ffc813dd10c420993cb1cf927b346c057b8"
-SRC_URI +=3D "git://github.com/posener/complete;name=3Dcomplete;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/posener/complete"
-
-# 	github.com/prometheus/client_golang v1.12.1
-# [1] git ls-remote https://github.com/prometheus/client_golang 2e1c4818cc=
fdcf953ce399cadad615ff2bed968c
-SRCREV_client_golang =3D "2e1c4818ccfdcf953ce399cadad615ff2bed968c"
-SRC_URI +=3D "git://github.com/prometheus/client_golang;name=3Dclient_gola=
ng;protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/v=
endor.fetch/github.com/prometheus/client_golang"
-
-# 	github.com/prometheus/prom2json v1.3.1
-# [1] git ls-remote https://github.com/prometheus/prom2json ac13972e54feb2=
f8eafc9a613112cb310f5463dc
-SRCREV_prom2json =3D "ac13972e54feb2f8eafc9a613112cb310f5463dc"
-SRC_URI +=3D "git://github.com/prometheus/prom2json;name=3Dprom2json;proto=
col=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fe=
tch/github.com/prometheus/prom2json"
-
-# 	github.com/rjeczalik/notify v0.9.2
-# [1] git ls-remote https://github.com/rjeczalik/notify 69d839f37b13a8cb7a=
78366f7633a4071cb43be7
-SRCREV_notify =3D "69d839f37b13a8cb7a78366f7633a4071cb43be7"
-SRC_URI +=3D "git://github.com/rjeczalik/notify;name=3Dnotify;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/git=
hub.com/rjeczalik/notify"
-
-# 	github.com/rs/xid v1.3.0
-# [1] git ls-remote https://github.com/rs/xid efa678f304ab65d6d57eedcb0867=
98381ae22206
-SRCREV_xid =3D "efa678f304ab65d6d57eedcb086798381ae22206"
-SRC_URI +=3D "git://github.com/rs/xid;name=3Dxid;protocol=3Dhttps;nobranch=
=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/rs/xi=
d"
-
-# 	github.com/secure-io/sio-go v0.3.1
-# [1] git ls-remote https://github.com/secure-io/sio-go a455d2cd8fcacdfe18=
557d117db15c0629fb7e2c
-SRCREV_sio-go =3D "a455d2cd8fcacdfe18557d117db15c0629fb7e2c"
-SRC_URI +=3D "git://github.com/secure-io/sio-go;name=3Dsio-go;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/git=
hub.com/secure-io/sio-go"
-
-# 	github.com/shirou/gopsutil/v3 v3.21.12
-# [1] git ls-remote https://github.com/shirou/gopsutil 2f8da0a39487ceddf44=
cebe53a1b563b0b7173cc
-SRCREV_v3 =3D "2f8da0a39487ceddf44cebe53a1b563b0b7173cc"
-SRC_URI +=3D "git://github.com/shirou/gopsutil;name=3Dv3;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.c=
om/shirou/gopsutil/v3"
-
-# 	github.com/tidwall/gjson v1.12.1
-# [1] git ls-remote https://github.com/tidwall/gjson db0033701cccc8e2e43b7=
7d03e4f509a48b6b2f2
-SRCREV_gjson =3D "db0033701cccc8e2e43b77d03e4f509a48b6b2f2"
-SRC_URI +=3D "git://github.com/tidwall/gjson;name=3Dgjson;protocol=3Dhttps=
;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.=
com/tidwall/gjson"
-
-# 	golang.org/x/crypto v0.0.0-20220525230936-793ad666bf5e
-# [1] git ls-remote https://go.googlesource.com/crypto 793ad666bf5ec613920=
92b27061be9618e4e219b
-SRCREV_crypto =3D "793ad666bf5ec61392092b27061be9618e4e219b"
-SRC_URI +=3D "git://go.googlesource.com/crypto;name=3Dcrypto;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.g=
ooglesource.com/crypto"
-
-# 	golang.org/x/net v0.0.0-20220225172249-27dd8689420f
-# [1] git ls-remote https://go.googlesource.com/net 27dd8689420fcde0885143=
97d015e4fea5174e0e
-SRCREV_net =3D "27dd8689420fcde088514397d015e4fea5174e0e"
-SRC_URI +=3D "git://go.googlesource.com/net;name=3Dnet;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.googles=
ource.com/net"
-
-# 	golang.org/x/text v0.3.7
-# [1] git ls-remote https://go.googlesource.com/text 3cd4007149f3f883d229d=
707172ed356727aae99
-SRCREV_text =3D "3cd4007149f3f883d229d707172ed356727aae99"
-SRC_URI +=3D "git://go.googlesource.com/text;name=3Dtext;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.googl=
esource.com/text"
-
-# 	gopkg.in/check.v1 v1.0.0-20200902074654-038fdea0a05b
-# [1] git ls-remote https://gopkg.in/check.v1 038fdea0a05bc030b0bfda479dc2=
e08d2220ec74
-SRCREV_check.v1 =3D "038fdea0a05bc030b0bfda479dc2e08d2220ec74"
-SRC_URI +=3D "git://gopkg.in/check.v1;name=3Dcheck.v1;protocol=3Dhttps;nob=
ranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gopkg.in/ch=
eck.v1"
-
-# 	gopkg.in/h2non/filetype.v1 v1.0.5
-# [1] git ls-remote https://gopkg.in/h2non/filetype.v1 8f3142c797f0413f00d=
adaf1bf97dd0b7b1f8d8b
-SRCREV_filetype.v1 =3D "8f3142c797f0413f00dadaf1bf97dd0b7b1f8d8b"
-SRC_URI +=3D "git://gopkg.in/h2non/filetype.v1;name=3Dfiletype.v1;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/gopkg.in/h2non/filetype.v1"
-
-# 	gopkg.in/yaml.v2 v2.4.0
-# [1] git ls-remote https://gopkg.in/yaml.v2 7649d4548cb53a614db133b2a8ac1=
f31859dda8c
-SRCREV_yaml.v2 =3D "7649d4548cb53a614db133b2a8ac1f31859dda8c"
-SRC_URI +=3D "git://gopkg.in/yaml.v2;name=3Dyaml.v2;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gopkg.in/yaml=
.v2"
-
-# 	github.com/charmbracelet/bubbles v0.10.0
-# [1] git ls-remote https://github.com/charmbracelet/bubbles 7714089ad7c81=
898564ebeb7b6876b5844e26ccd
-SRCREV_bubbles =3D "7714089ad7c81898564ebeb7b6876b5844e26ccd"
-SRC_URI +=3D "git://github.com/charmbracelet/bubbles;name=3Dbubbles;protoc=
ol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fet=
ch/github.com/charmbracelet/bubbles"
-
-# 	github.com/charmbracelet/lipgloss v0.4.1-0.20220204041308-bf2912e703f6
-# [1] git ls-remote https://github.com/charmbracelet/lipgloss bf2912e703f6=
ecf88a1b843472afd47ce5002caf
-SRCREV_lipgloss =3D "bf2912e703f6ecf88a1b843472afd47ce5002caf"
-SRC_URI +=3D "git://github.com/charmbracelet/lipgloss;name=3Dlipgloss;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/github.com/charmbracelet/lipgloss"
-
-# 	github.com/gdamore/tcell/v2 v2.4.1-0.20210905002822-f057f0a857a1
-# [1] git ls-remote https://github.com/gdamore/tcell f057f0a857a1b3ac3e4ff=
f8c6cfe8126f8387cd1
-SRCREV_v2 =3D "f057f0a857a1b3ac3e4fff8c6cfe8126f8387cd1"
-SRC_URI +=3D "git://github.com/gdamore/tcell;name=3Dv2;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com=
/gdamore/tcell/v2"
-
-# 	github.com/golang-jwt/jwt/v4 v4.4.1
-# [1] git ls-remote https://github.com/golang-jwt/jwt 0972257eba279bb35788=
2afc11db8218644ad565
-SRCREV_v4 =3D "0972257eba279bb357882afc11db8218644ad565"
-SRC_URI +=3D "git://github.com/golang-jwt/jwt;name=3Dv4;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/golang-jwt/jwt/v4"
-
-# 	github.com/navidys/tvxwidgets v0.1.0
-# [1] git ls-remote https://github.com/navidys/tvxwidgets f017cfd5ce6d4bd7=
fb22529305d7a438c3f1369d
-SRCREV_tvxwidgets =3D "f017cfd5ce6d4bd7fb22529305d7a438c3f1369d"
-SRC_URI +=3D "git://github.com/navidys/tvxwidgets;name=3Dtvxwidgets;protoc=
ol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fet=
ch/github.com/navidys/tvxwidgets"
-
-# 	github.com/olekukonko/tablewriter v0.0.5
-# [1] git ls-remote https://github.com/olekukonko/tablewriter c7d2a8a09b07=
6b70918308a3cd95464b2ae3b5d8
-SRCREV_tablewriter =3D "c7d2a8a09b076b70918308a3cd95464b2ae3b5d8"
-SRC_URI +=3D "git://github.com/olekukonko/tablewriter;name=3Dtablewriter;p=
rotocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendo=
r.fetch/github.com/olekukonko/tablewriter"
-
-# 	github.com/prometheus/client_model v0.2.0
-# [1] git ls-remote https://github.com/prometheus/client_model f44e7adcba5=
ee54c8a94709e6fc300d83245f171
-SRCREV_client_model =3D "f44e7adcba5ee54c8a94709e6fc300d83245f171"
-SRC_URI +=3D "git://github.com/prometheus/client_model;name=3Dclient_model=
;protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/ven=
dor.fetch/github.com/prometheus/client_model"
-
-# 	github.com/rivo/tview v0.0.0-20211202162923-2a6de950f73b
-# [1] git ls-remote https://github.com/rivo/tview 2a6de950f73bdc70658f7e75=
4d4b5593f15c8408
-SRCREV_tview =3D "2a6de950f73bdc70658f7e754d4b5593f15c8408"
-SRC_URI +=3D "git://github.com/rivo/tview;name=3Dtview;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com=
/rivo/tview"
-
-# 	github.com/tinylib/msgp v1.1.6
-# [1] git ls-remote https://github.com/tinylib/msgp 205265da651409c54677b4=
86e350b4d105da6d8b
-SRCREV_msgp =3D "205265da651409c54677b486e350b4d105da6d8b"
-SRC_URI +=3D "git://github.com/tinylib/msgp;name=3Dmsgp;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/tinylib/msgp"
-
-# 	golang.org/x/term v0.0.0-20210927222741-03fcf44c2211
-# [1] git ls-remote https://go.googlesource.com/term 03fcf44c2211dcd5eb775=
10b5f7c1fb02d6ded50
-SRCREV_term =3D "03fcf44c2211dcd5eb77510b5f7c1fb02d6ded50"
-SRC_URI +=3D "git://go.googlesource.com/term;name=3Dterm;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.googl=
esource.com/term"
-
-# 	github.com/beorn7/perks v1.0.1
-# [1] git ls-remote https://github.com/beorn7/perks c49ff274687222a7373c4c=
d83578f1065cf3e143
-SRCREV_perks =3D "c49ff274687222a7373c4cd83578f1065cf3e143"
-SRC_URI +=3D "git://github.com/beorn7/perks;name=3Dperks;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.c=
om/beorn7/perks"
-
-# 	github.com/cespare/xxhash/v2 v2.1.2
-# [1] git ls-remote https://github.com/cespare/xxhash 7ae26c41ed6fb1f8a6c2=
1e05eeff4d91b5e401c4
-SRCREV_v21 =3D "7ae26c41ed6fb1f8a6c21e05eeff4d91b5e401c4"
-SRC_URI +=3D "git://github.com/cespare/xxhash;name=3Dv21;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.c=
om/cespare/xxhash/v2"
-
-# 	github.com/containerd/console v1.0.2
-# [1] git ls-remote https://github.com/containerd/console d5efa7d56fd239f7=
f3dad2ab6685db09359a3618
-SRCREV_console =3D "d5efa7d56fd239f7f3dad2ab6685db09359a3618"
-SRC_URI +=3D "git://github.com/containerd/console;name=3Dconsole;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/containerd/console"
-
-# 	github.com/coreos/go-semver v0.3.0
-# [1] git ls-remote https://github.com/coreos/go-semver 6e25b691b0ebe9657d=
d0ee60d73a9f8716f0c6f5
-SRCREV_go-semver =3D "6e25b691b0ebe9657dd0ee60d73a9f8716f0c6f5"
-SRC_URI +=3D "git://github.com/coreos/go-semver;name=3Dgo-semver;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/coreos/go-semver"
-
-# 	github.com/coreos/go-systemd/v22 v22.3.2
-# [1] git ls-remote https://github.com/coreos/go-systemd 0b40357fd65760243=
a3eceb80a299772c23c8470
-SRCREV_v22 =3D "0b40357fd65760243a3eceb80a299772c23c8470"
-SRC_URI +=3D "git://github.com/coreos/go-systemd;name=3Dv22;protocol=3Dhtt=
ps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/githu=
b.com/coreos/go-systemd/v22"
-
-# 	github.com/decred/dcrd/dcrec/secp256k1/v4 v4.0.1
-# [1] git ls-remote https://github.com/decred/dcrd 75f1b4dac2e43133f3281ac=
63a9ef9eb699200e5
-SRCREV_v41 =3D "75f1b4dac2e43133f3281ac63a9ef9eb699200e5"
-SRC_URI +=3D "git://github.com/decred/dcrd;name=3Dv41;protocol=3Dhttps;nob=
ranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/=
decred/dcrd/dcrec/secp256k1/v4"
-
-# 	github.com/fatih/structs v1.1.0
-# [1] git ls-remote https://github.com/fatih/structs 4966fc68f5b7593aafa6c=
bbba2d65ec6e1416047
-SRCREV_structs =3D "4966fc68f5b7593aafa6cbbba2d65ec6e1416047"
-SRC_URI +=3D "git://github.com/fatih/structs;name=3Dstructs;protocol=3Dhtt=
ps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/githu=
b.com/fatih/structs"
-
-# 	github.com/gdamore/encoding v1.0.0
-# [1] git ls-remote https://github.com/gdamore/encoding 79c592247a62484688=
05a0e297f43a7cac979903
-SRCREV_encoding =3D "79c592247a6248468805a0e297f43a7cac979903"
-SRC_URI +=3D "git://github.com/gdamore/encoding;name=3Dencoding;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/gdamore/encoding"
-
-# 	github.com/gogo/protobuf v1.3.2
-# [1] git ls-remote https://github.com/gogo/protobuf b03c65ea87cdc3521ede2=
9f62fe3ce239267c1bc
-SRCREV_protobuf =3D "b03c65ea87cdc3521ede29f62fe3ce239267c1bc"
-SRC_URI +=3D "git://github.com/gogo/protobuf;name=3Dprotobuf;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gith=
ub.com/gogo/protobuf"
-
-# 	github.com/golang/protobuf v1.5.2
-# [1] git ls-remote https://github.com/golang/protobuf ae97035608a719c7a1c=
1c41bed0ae0744bdb0c6f
-SRCREV_protobuf1 =3D "ae97035608a719c7a1c1c41bed0ae0744bdb0c6f"
-SRC_URI +=3D "git://github.com/golang/protobuf;name=3Dprotobuf1;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/golang/protobuf"
-
-# 	github.com/hashicorp/errwrap v1.1.0
-# [1] git ls-remote https://github.com/hashicorp/errwrap 7b00e5db719c64d14=
dd0caaacbd13e76254d02c0
-SRCREV_errwrap =3D "7b00e5db719c64d14dd0caaacbd13e76254d02c0"
-SRC_URI +=3D "git://github.com/hashicorp/errwrap;name=3Derrwrap;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/hashicorp/errwrap"
-
-# 	github.com/hashicorp/go-multierror v1.1.1
-# [1] git ls-remote https://github.com/hashicorp/go-multierror 9974e9ec576=
96378079ecc3accd3d6f29401b3a0
-SRCREV_go-multierror =3D "9974e9ec57696378079ecc3accd3d6f29401b3a0"
-SRC_URI +=3D "git://github.com/hashicorp/go-multierror;name=3Dgo-multierro=
r;protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/ve=
ndor.fetch/github.com/hashicorp/go-multierror"
-
-# 	github.com/klauspost/cpuid/v2 v2.0.9
-# [1] git ls-remote https://github.com/klauspost/cpuid 6903d4066801a7d800d=
4537ee9eebe81ea97000e
-SRCREV_v212 =3D "6903d4066801a7d800d4537ee9eebe81ea97000e"
-SRC_URI +=3D "git://github.com/klauspost/cpuid;name=3Dv212;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github=
.com/klauspost/cpuid/v2"
-
-# 	github.com/kr/text v0.2.0
-# [1] git ls-remote https://github.com/kr/text 0e5f52c28dd72ab84daeb81b5a5=
1f20fdc35f9c5
-SRCREV_text1 =3D "0e5f52c28dd72ab84daeb81b5a51f20fdc35f9c5"
-SRC_URI +=3D "git://github.com/kr/text;name=3Dtext1;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com/kr=
/text"
-
-# 	github.com/lestrrat-go/backoff/v2 v2.0.8
-# [1] git ls-remote https://github.com/lestrrat-go/backoff c3af762cb9d2bc8=
339e1d5099a4550366a675f60
-SRCREV_v2123 =3D "c3af762cb9d2bc8339e1d5099a4550366a675f60"
-SRC_URI +=3D "git://github.com/lestrrat-go/backoff;name=3Dv2123;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/lestrrat-go/backoff/v2"
-
-# 	github.com/lestrrat-go/blackmagic v1.0.0
-# [1] git ls-remote https://github.com/lestrrat-go/blackmagic 370527f88bbf=
d5be3192a38af3148dbd64f0976f
-SRCREV_blackmagic =3D "370527f88bbfd5be3192a38af3148dbd64f0976f"
-SRC_URI +=3D "git://github.com/lestrrat-go/blackmagic;name=3Dblackmagic;pr=
otocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor=
.fetch/github.com/lestrrat-go/blackmagic"
-
-# 	github.com/lestrrat-go/httpcc v1.0.0
-# [1] git ls-remote https://github.com/lestrrat-go/httpcc e7e8fea419e32f75=
49252ad15ecf17f3a3c1a268
-SRCREV_httpcc =3D "e7e8fea419e32f7549252ad15ecf17f3a3c1a268"
-SRC_URI +=3D "git://github.com/lestrrat-go/httpcc;name=3Dhttpcc;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/lestrrat-go/httpcc"
-
-# 	github.com/lestrrat-go/iter v1.0.1
-# [1] git ls-remote https://github.com/lestrrat-go/iter 628869e97ee3dcc090=
33086e547a5cab96b0d708
-SRCREV_iter =3D "628869e97ee3dcc09033086e547a5cab96b0d708"
-SRC_URI +=3D "git://github.com/lestrrat-go/iter;name=3Diter;protocol=3Dhtt=
ps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/githu=
b.com/lestrrat-go/iter"
-
-# 	github.com/lestrrat-go/jwx v1.2.14
-# [1] git ls-remote https://github.com/lestrrat-go/jwx de7d9bca43812abc4f6=
30320f8632108ccfe34bf
-SRCREV_jwx =3D "de7d9bca43812abc4f630320f8632108ccfe34bf"
-SRC_URI +=3D "git://github.com/lestrrat-go/jwx;name=3Djwx;protocol=3Dhttps=
;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.=
com/lestrrat-go/jwx"
-
-# 	github.com/lestrrat-go/option v1.0.0
-# [1] git ls-remote https://github.com/lestrrat-go/option 7e3467dce320ff45=
667b138ae503367c92deaa0b
-SRCREV_option =3D "7e3467dce320ff45667b138ae503367c92deaa0b"
-SRC_URI +=3D "git://github.com/lestrrat-go/option;name=3Doption;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/lestrrat-go/option"
-
-# 	github.com/lucasb-eyer/go-colorful v1.2.0
-# [1] git ls-remote https://github.com/lucasb-eyer/go-colorful d2b05a0d83c=
ca9d610425691c3253d5f36d0ad06
-SRCREV_go-colorful =3D "d2b05a0d83cca9d610425691c3253d5f36d0ad06"
-SRC_URI +=3D "git://github.com/lucasb-eyer/go-colorful;name=3Dgo-colorful;=
protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vend=
or.fetch/github.com/lucasb-eyer/go-colorful"
-
-# 	github.com/lufia/plan9stats v0.0.0-20211012122336-39d0f177ccd0
-# [1] git ls-remote https://github.com/lufia/plan9stats 39d0f177ccd07bdf5e=
b6f051ab9b09651f05d6f2
-SRCREV_plan9stats =3D "39d0f177ccd07bdf5eb6f051ab9b09651f05d6f2"
-SRC_URI +=3D "git://github.com/lufia/plan9stats;name=3Dplan9stats;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/lufia/plan9stats"
-
-# 	github.com/mattn/go-colorable v0.1.12
-# [1] git ls-remote https://github.com/mattn/go-colorable e1bb79c8d53c38a6=
0962ad4b8f658226cc983710
-SRCREV_go-colorable =3D "e1bb79c8d53c38a60962ad4b8f658226cc983710"
-SRC_URI +=3D "git://github.com/mattn/go-colorable;name=3Dgo-colorable;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/github.com/mattn/go-colorable"
-
-# 	github.com/mattn/go-runewidth v0.0.13
-# [1] git ls-remote https://github.com/mattn/go-runewidth df1ff59654317c1b=
5a3f860ffc47402931932104
-SRCREV_go-runewidth =3D "df1ff59654317c1b5a3f860ffc47402931932104"
-SRC_URI +=3D "git://github.com/mattn/go-runewidth;name=3Dgo-runewidth;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/github.com/mattn/go-runewidth"
-
-# 	github.com/matttproud/golang_protobuf_extensions v1.0.1
-# [1] git ls-remote https://github.com/matttproud/golang_protobuf_extensio=
ns c12348ce28de40eed0136aa2b644d0ee0650e56c
-SRCREV_golang_protobuf_extensions =3D "c12348ce28de40eed0136aa2b644d0ee065=
0e56c"
-SRC_URI +=3D "git://github.com/matttproud/golang_protobuf_extensions;name=
=3Dgolang_protobuf_extensions;protocol=3Dhttps;nobranch=3D1;destsuffix=3D${=
WORKDIR}/${BP}/src/import/vendor.fetch/github.com/matttproud/golang_protobu=
f_extensions"
-
-# 	github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
-# [1] git ls-remote https://github.com/modern-go/concurrent bacd9c7ef1dd9b=
15be4a9909b8ac7a4e313eec94
-SRCREV_concurrent =3D "bacd9c7ef1dd9b15be4a9909b8ac7a4e313eec94"
-SRC_URI +=3D "git://github.com/modern-go/concurrent;name=3Dconcurrent;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/github.com/modern-go/concurrent"
-
-# 	github.com/modern-go/reflect2 v1.0.2
-# [1] git ls-remote https://github.com/modern-go/reflect2 2b33151c9bbc5231=
aea69b8861c540102b087070
-SRCREV_reflect2 =3D "2b33151c9bbc5231aea69b8861c540102b087070"
-SRC_URI +=3D "git://github.com/modern-go/reflect2;name=3Dreflect2;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/github.com/modern-go/reflect2"
-
-# 	github.com/muesli/ansi v0.0.0-20211018074035-2e021307bc4b
-# [1] git ls-remote https://github.com/muesli/ansi 2e021307bc4b4f4766c3fb4=
faf6030b13dc9ec51
-SRCREV_ansi =3D "2e021307bc4b4f4766c3fb4faf6030b13dc9ec51"
-SRC_URI +=3D "git://github.com/muesli/ansi;name=3Dansi;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com=
/muesli/ansi"
-
-# 	github.com/muesli/reflow v0.3.0
-# [1] git ls-remote https://github.com/muesli/reflow 602e329532049c9e33fa8=
c74e352a46fb9486947
-SRCREV_reflow =3D "602e329532049c9e33fa8c74e352a46fb9486947"
-SRC_URI +=3D "git://github.com/muesli/reflow;name=3Dreflow;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github=
.com/muesli/reflow"
-
-# 	github.com/muesli/termenv v0.11.1-0.20220204035834-5ac8409525e0
-# [1] git ls-remote https://github.com/muesli/termenv 5ac8409525e03ee6cd96=
daeae32d47902b88f32a
-SRCREV_termenv =3D "5ac8409525e03ee6cd96daeae32d47902b88f32a"
-SRC_URI +=3D "git://github.com/muesli/termenv;name=3Dtermenv;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gith=
ub.com/muesli/termenv"
-
-# 	github.com/niemeyer/pretty v0.0.0-20200227124842-a10e7caefd8e
-# [1] git ls-remote https://github.com/niemeyer/pretty a10e7caefd8e0d600ce=
a437f5c3613aeb1553d56
-SRCREV_pretty =3D "a10e7caefd8e0d600cea437f5c3613aeb1553d56"
-SRC_URI +=3D "git://github.com/niemeyer/pretty;name=3Dpretty;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gith=
ub.com/niemeyer/pretty"
-
-# 	github.com/philhofer/fwd v1.1.1
-# [1] git ls-remote https://github.com/philhofer/fwd 9bcb9cab1b0394d8516a1=
32ec243ba944efdb644
-SRCREV_fwd =3D "9bcb9cab1b0394d8516a132ec243ba944efdb644"
-SRC_URI +=3D "git://github.com/philhofer/fwd;name=3Dfwd;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/philhofer/fwd"
-
-# 	github.com/pkg/errors v0.9.1
-# [1] git ls-remote https://github.com/pkg/errors 614d223910a179a466c1767a=
985424175c39b465
-SRCREV_errors =3D "614d223910a179a466c1767a985424175c39b465"
-SRC_URI +=3D "git://github.com/pkg/errors;name=3Derrors;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.co=
m/pkg/errors"
-
-# 	github.com/power-devops/perfstat v0.0.0-20210106213030-5aafc221ea8c
-# [1] git ls-remote https://github.com/power-devops/perfstat 5aafc221ea8c1=
ff54b0835cbd5f2386a8410be11
-SRCREV_perfstat =3D "5aafc221ea8c1ff54b0835cbd5f2386a8410be11"
-SRC_URI +=3D "git://github.com/power-devops/perfstat;name=3Dperfstat;proto=
col=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fe=
tch/github.com/power-devops/perfstat"
-
-# 	github.com/prometheus/common v0.33.0
-# [1] git ls-remote https://github.com/prometheus/common 63e75f51cd2368130=
efbd51b95a4e457e64b444e
-SRCREV_common =3D "63e75f51cd2368130efbd51b95a4e457e64b444e"
-SRC_URI +=3D "git://github.com/prometheus/common;name=3Dcommon;protocol=3D=
https;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gi=
thub.com/prometheus/common"
-
-# 	github.com/prometheus/procfs v0.7.3
-# [1] git ls-remote https://github.com/prometheus/procfs f436cbb89ece38bf0=
80d446b3ca27053b305eaac
-SRCREV_procfs =3D "f436cbb89ece38bf080d446b3ca27053b305eaac"
-SRC_URI +=3D "git://github.com/prometheus/procfs;name=3Dprocfs;protocol=3D=
https;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gi=
thub.com/prometheus/procfs"
-
-# 	github.com/rivo/uniseg v0.2.0
-# [1] git ls-remote https://github.com/rivo/uniseg 75711fccf6a3e85bc74c241=
e2dddd06a9bc9e53d
-SRCREV_uniseg =3D "75711fccf6a3e85bc74c241e2dddd06a9bc9e53d"
-SRC_URI +=3D "git://github.com/rivo/uniseg;name=3Duniseg;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.c=
om/rivo/uniseg"
-
-# 	github.com/sirupsen/logrus v1.8.1
-# [1] git ls-remote https://github.com/sirupsen/logrus bdc0db8ead3853c56b7=
cd1ac2ba4e11b47d7da6b
-SRCREV_logrus =3D "bdc0db8ead3853c56b7cd1ac2ba4e11b47d7da6b"
-SRC_URI +=3D "git://github.com/sirupsen/logrus;name=3Dlogrus;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gith=
ub.com/sirupsen/logrus"
-
-# 	github.com/tidwall/match v1.1.1
-# [1] git ls-remote https://github.com/tidwall/match 4c9fc61b493b7aa0a3d34=
7e9190aa78c5bec09cf
-SRCREV_match =3D "4c9fc61b493b7aa0a3d347e9190aa78c5bec09cf"
-SRC_URI +=3D "git://github.com/tidwall/match;name=3Dmatch;protocol=3Dhttps=
;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.=
com/tidwall/match"
-
-# 	github.com/tidwall/pretty v1.2.0
-# [1] git ls-remote https://github.com/tidwall/pretty aaa765e7476acb0028a8=
54b85675801362cbdaa2
-SRCREV_pretty1 =3D "aaa765e7476acb0028a854b85675801362cbdaa2"
-SRC_URI +=3D "git://github.com/tidwall/pretty;name=3Dpretty1;protocol=3Dht=
tps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gith=
ub.com/tidwall/pretty"
-
-# 	github.com/tklauser/go-sysconf v0.3.9
-# [1] git ls-remote https://github.com/tklauser/go-sysconf 746b19d14e19d24=
2c2daa08e0d645c19832c1939
-SRCREV_go-sysconf =3D "746b19d14e19d242c2daa08e0d645c19832c1939"
-SRC_URI +=3D "git://github.com/tklauser/go-sysconf;name=3Dgo-sysconf;proto=
col=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fe=
tch/github.com/tklauser/go-sysconf"
-
-# 	github.com/tklauser/numcpus v0.3.0
-# [1] git ls-remote https://github.com/tklauser/numcpus cc3fdd5f3955d53d50=
d94380963bddd24bd373e2
-SRCREV_numcpus =3D "cc3fdd5f3955d53d50d94380963bddd24bd373e2"
-SRC_URI +=3D "git://github.com/tklauser/numcpus;name=3Dnumcpus;protocol=3D=
https;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gi=
thub.com/tklauser/numcpus"
-
-# 	github.com/yusufpapurcu/wmi v1.2.2
-# [1] git ls-remote https://github.com/yusufpapurcu/wmi 253c5f0cb35e666c4c=
0fc42083824e7c89f0cc8d
-SRCREV_wmi =3D "253c5f0cb35e666c4c0fc42083824e7c89f0cc8d"
-SRC_URI +=3D "git://github.com/yusufpapurcu/wmi;name=3Dwmi;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github=
.com/yusufpapurcu/wmi"
-
-# 	go.etcd.io/etcd/api/v3 v3.5.2
-# [1] git ls-remote https://github.com/etcd-io/etcd 4591a096d4d3c08e577d72=
69851938db0c1da3d4
-SRCREV_v31 =3D "4591a096d4d3c08e577d7269851938db0c1da3d4"
-SRC_URI +=3D "git://github.com/etcd-io/etcd;name=3Dv31;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/github.com=
/etcd-io/etcd/api/v3"
-
-# 	go.uber.org/atomic v1.9.0
-# [1] git ls-remote https://github.com/uber-go/atomic 135466e2d0c8f8adf4d3=
7dc757e3df0ebdd0dfe8
-SRCREV_atomic =3D "135466e2d0c8f8adf4d37dc757e3df0ebdd0dfe8"
-SRC_URI +=3D "git://github.com/uber-go/atomic;name=3Datomic;protocol=3Dhtt=
ps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.ub=
er.org/atomic"
-
-# 	go.uber.org/multierr v1.7.0
-# [1] git ls-remote https://github.com/uber-go/multierr 19d9fff1d3b66750a1=
34671435786579bc994737
-SRCREV_multierr =3D "19d9fff1d3b66750a134671435786579bc994737"
-SRC_URI +=3D "git://github.com/uber-go/multierr;name=3Dmultierr;protocol=
=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch=
/go.uber.org/multierr"
-
-# 	go.uber.org/zap v1.19.1
-# [1] git ls-remote https://github.com/uber-go/zap 2f61e97148e69cd2dd1902b=
03e89ce07cd1218a1
-SRCREV_zap =3D "2f61e97148e69cd2dd1902b03e89ce07cd1218a1"
-SRC_URI +=3D "git://github.com/uber-go/zap;name=3Dzap;protocol=3Dhttps;nob=
ranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.uber.org=
/zap"
-
-# 	golang.org/x/sync v0.0.0-20210220032951-036812b2e83c
-# [1] git ls-remote https://go.googlesource.com/sync 036812b2e83c0ddf193dd=
5a34e034151da389d09
-SRCREV_sync =3D "036812b2e83c0ddf193dd5a34e034151da389d09"
-SRC_URI +=3D "git://go.googlesource.com/sync;name=3Dsync;protocol=3Dhttps;=
nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.googl=
esource.com/sync"
-
-# 	golang.org/x/sys v0.0.0-20220412211240-33da011f77ad
-# [1] git ls-remote https://go.googlesource.com/sys 33da011f77ade50ff5b6a6=
fb4a9a1e6d6b285809
-SRCREV_sys =3D "33da011f77ade50ff5b6a6fb4a9a1e6d6b285809"
-SRC_URI +=3D "git://go.googlesource.com/sys;name=3Dsys;protocol=3Dhttps;no=
branch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/go.googles=
ource.com/sys"
-
-# 	google.golang.org/genproto v0.0.0-20211223182754-3ac035c7e7cb
-# [1] git ls-remote https://github.com/googleapis/go-genproto 3ac035c7e7cb=
d86eb6d8b95be888cf83d73dedd3
-SRCREV_genproto =3D "3ac035c7e7cbd86eb6d8b95be888cf83d73dedd3"
-SRC_URI +=3D "git://github.com/googleapis/go-genproto;name=3Dgenproto;prot=
ocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.f=
etch/google.golang.org/genproto"
-
-# 	google.golang.org/grpc v1.43.0
-# [1] git ls-remote https://github.com/grpc/grpc-go 14c11384b76b67f7b1b32a=
5d18f865762634c0ae
-SRCREV_grpc =3D "14c11384b76b67f7b1b32a5d18f865762634c0ae"
-SRC_URI +=3D "git://github.com/grpc/grpc-go;name=3Dgrpc;protocol=3Dhttps;n=
obranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/google.go=
lang.org/grpc"
-
-# 	google.golang.org/protobuf v1.27.1
-# [1] git ls-remote https://github.com/protocolbuffers/protobuf-go b92717e=
cb630d4a4824b372bf98c729d87311a4d
-SRCREV_protobuf12 =3D "b92717ecb630d4a4824b372bf98c729d87311a4d"
-SRC_URI +=3D "git://github.com/protocolbuffers/protobuf-go;name=3Dprotobuf=
12;protocol=3Dhttps;nobranch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/v=
endor.fetch/google.golang.org/protobuf"
-
-# 	gopkg.in/ini.v1 v1.66.3
-# [1] git ls-remote https://gopkg.in/ini.v1 fcd6cc399e588727c1231f4ea187d1=
b963536bcc
-SRCREV_ini.v1 =3D "fcd6cc399e588727c1231f4ea187d1b963536bcc"
-SRC_URI +=3D "git://gopkg.in/ini.v1;name=3Dini.v1;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gopkg.in/ini.v1"
-
-# 	gopkg.in/yaml.v3 v3.0.1
-# [1] git ls-remote https://gopkg.in/yaml.v3 f6f7691b1fdeb513f56608cd2c32c=
51f8194bf51
-SRCREV_yaml.v3 =3D "f6f7691b1fdeb513f56608cd2c32c51f8194bf51"
-SRC_URI +=3D "git://gopkg.in/yaml.v3;name=3Dyaml.v3;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${WORKDIR}/${BP}/src/import/vendor.fetch/gopkg.in/yaml=
.v3"
