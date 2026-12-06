Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.498.1796519042811426327
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pGkPR05s;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5adf7eacdso922473c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519042; x=1797123842; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UZRFm5ZjiyfXM0pLfgbF9kbkJDI+P4yoLohNX6JjqZM=;
        b=pGkPR05syu/0AyBdtPl90wfjwAYa9D+p276jRy1XzDoKYERnOFUKUW0UHMe9lGrUrX
         2Ob213IhB9764dxOHv7ItnKtP+yZfLiJDWd9l+NnIWz6jXktlyGILt3YfeNnyZmVV6lH
         7Bq4ScHbF5iFZuWXAKc/KywPDSg/ZU4p1nB2lQvr5W5Jn1UBtW9yB6pneCFGPCixrtGT
         GyqW4bYeHkBhTm26hPUdaKR1FU96cla3ByPdWx4i3cnZoo0qUXhSjlG+p6U3TerzUByN
         pDPK7LlFkcEyrJAt8nD1Wv7dciAup7McpFkWtSBgmnQUZEx9f2vOkqDN1l3YkW2jBiOY
         laAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519042; x=1797123842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UZRFm5ZjiyfXM0pLfgbF9kbkJDI+P4yoLohNX6JjqZM=;
        b=bL5vD1C7moxIoKZk32/WmfOUGatrWUXGjBZp8pi1J4biamIBdG8FKsz7ZUpUb4tKek
         u5zvuEjJRS57/zDrtC18L/NJ+sZc1IzxLUBBPbY/kyW28/VG/cIxiWZR2AS6JyH+VZ94
         +7AC9zUQDVD8mg6bmMEBBR3poHnIma8v7U0ss8899CP+yOblwVTYf/TQhjwO9inOjnG8
         smpYj3j8tMnwlVzgjoUBH9fL6yRaNiLd0pfpIUqISXRYxVT+hYdGMhvwd1LJgLLAxenK
         X7Ny1tSEAN4sCvGsOx0XhtB7mfwJ3aY20O7qjtGf5hxO1JFIY1AGse+kuIGNzYOAlULn
         eR7w==
X-Gm-Message-State: APuU4Z9GG3762wNt0sck9LDLyrp8cHEZRTxCvFmEXvhzUPK2x40nhqIL
	xrQ5wIQ+tjRHzt5NRIovMweZawWZJW9rL3ncORq5habeukqog3GP2DuW/Jvtgl/H+WDY0g==
X-Gm-Gg: AZFdTZfSdiFoduyez+cZgRyp7QGxFYHKX31tKo86t1zTyAfsf3Fu6qL/7rKrRKJt1n1
	5RAOh3iqJ0LmtXYkrHgaovoox9ABU9NNBA0oJrG9zAERQ/jucRgdZB82rs6Y/XvribmFcPP/ygP
	bzTp42VtigKobg6VSZKrQgBJWAItBhQG3qPdTPnzNmWX6ezjfjekPeEJj7hP7vlfWqpRTL2D127
	iWbIuKHMmPUinuh3xvakoJcdo0djjQJPB3YKPSbjNc8H95usoEwa2IxV/j8RZb0JrxEs8k4Dd3Q
	azYiyh5Ca9BNC1bMFsG/NB4ChRLNShibjj+czghnR0DB6j3Gso5CbbZ5vGggAzC9mNF1GVTwq5f
	khMQ00rmKiRw9A8b0t1g0mfqpaiKhRNjqre88KCxLD5YM2MMLN+2SHmH8MVjn5JTWUCjBwCENGf
	IlCECKHJd5VAisydJPe7z7ShDzoaWNBsV1/dbXi/2tIYxV3CjpX/Ye55tL7EdGY+zKg73FtzATA
	VY8JQJYvTg4StBqh3R9AY+l01Y1FY7FzD/mggPtlhOs7YA/ZIDrgALv0Yw42fRdZRFNnE67dOoM
	CYO4s2eB+yqRbF/iD4izjlV9qbIugcOcdl52RNlpOaHBeiQaxP0thoYIE0TeXMD0R9ZPG3GvYrw
	LtEck1EQ+2S/0Tl6+XGXhPzPDetpinpl8HaCFaiIBiTXpLgbAU8YLUeW6QH/Xxmni5nW2++kyEn
	DmCksry5PYPftZLWBSnN4JUBzlEBm2M8UUmQf6Si0V4ld/mGrXq8vJ8G16wlWHdWpgCrbr5ibSf
	AcwQx/Q6wfDoYiTXbGJ1zHXHB0AUBkHKQFcz/DIh4I0QlokCYVEG9WcupJN01KsIDKQ4cLCJMJY
	zNt7
X-Received: by 2002:a05:701b:4253:20b0:181:73fc:e53 with SMTP id a92af1059eb24-1b5d71254dbmr6288814c88.29.1796519041724;
        Sat, 05 Dec 2026 17:04:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm20716454c88.13.2026.12.05.17.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:04:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/4] minio: Upgrade 2026-11-12 -> 2026-12-06
Date: Sat,  5 Dec 2026 17:03:55 -0800
Message-ID: <20261206010356.1254269-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
References: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134130
Content-Type: text/plain; charset="utf-8"

PGSTY Silo RELEASE.2026-12-06T00-00-00Z:
- Storage: do not panic in healing when CheckParts returns no result;
  persist inline-data cleanup in CleanAbandonedData
- S3: trim whitespace and match aws-chunked case-insensitively in
  Content-Encoding
- Grid: bound WebSocket read reservations, update gobwas/ws
- Embedded Console updates (configuration, Windows download and object
  details filename fixes)
- Go module refresh; juju/ratelimit is no longer a dependency, and the
  paho.mqtt.golang license is now listed as BSD-3-Clause OR EPL-2.0

Regenerate the go-mods and licenses includes with
bitbake -c update_modules.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-extended/minio/minio-go-mods.inc  | 111 ++++++++--------
 .../recipes-extended/minio/minio-licenses.inc | 125 +++++++++---------
 ...inio_2026-11-12.bb => minio_2026-12-06.bb} |   2 +-
 3 files changed, 116 insertions(+), 122 deletions(-)
 rename meta-oe/recipes-extended/minio/{minio_2026-11-12.bb => minio_2026-12-06.bb} (98%)

diff --git a/meta-oe/recipes-extended/minio/minio-go-mods.inc b/meta-oe/recipes-extended/minio/minio-go-mods.inc
index 2b3d3b09fb..ee87d90883 100644
--- a/meta-oe/recipes-extended/minio/minio-go-mods.inc
+++ b/meta-oe/recipes-extended/minio/minio-go-mods.inc
@@ -7,30 +7,30 @@
 SRC_URI += "\
     gomod://aead.dev/mem;version=v0.2.0;sha256sum=2e65ad430191927ecfb7b76bbcb08c4a0651934452551681ca9a8ae4089f65b5 \
     gomod://aead.dev/minisign;version=v0.3.0;sha256sum=b766accc5a5e1961ce2ae0a37ce937eeab9e877a48ec918f557a9c6c4fa528a0 \
-    gomod://aead.dev/mtls;version=v0.4.0;sha256sum=51b322b8a5781293a7d2bc6b83b84ef2957e565b7152eb66b21f3d06fd10294b \
-    gomod://cel.dev/expr;version=v0.25.3;sha256sum=f70839b31938413671e1f9a01e675272fb4707741c569e31684a79143b808155 \
+    gomod://aead.dev/mtls;version=v0.4.1-0.20261124050041-993cb4330d09;sha256sum=5cdfd4d3f201c1b28f88ff7b7e41ecf8f0393373d098973b0dff890786af4044 \
+    gomod://cel.dev/expr;version=v0.26.0;sha256sum=1a509345c8dbd9f5ed1130c57a62faaf1a1c1ec3e54c20b12650ccbd952dcae5 \
     gomod://cloud.google.com/go;version=v0.123.0;sha256sum=e9c9509cf75beb9516795eeb113d01a20e2a71496a66ed736b6ed2a516878d52 \
-    gomod://cloud.google.com/go/auth;version=v0.24.4;sha256sum=d6be3b221d8c544b6913d726420b61382d3a41613c522586ecd204e1bea4fcfd \
+    gomod://cloud.google.com/go/auth;version=v0.24.5;sha256sum=e3d293d460f37ef45262babbf04377ce21988bb1510539a3027ca48a1576da05 \
     gomod://cloud.google.com/go/auth/oauth2adapt;version=v0.3.1;sha256sum=8855fd4b18f5c557517363cb9ddfa9e7c2201428ffcb3056b36bffe4fbf3309c \
     gomod://cloud.google.com/go/compute/metadata;version=v0.10.0;sha256sum=5814f9cc62d49d73e213091485cf977037ec4c219d1d831422c24f2f40735346 \
     gomod://cloud.google.com/go/iam;version=v1.15.1;sha256sum=4bc47493aeac6284680800927a5539655c7997c456cc62d58a555b37c57b7145 \
     gomod://cloud.google.com/go/monitoring;version=v1.32.1;sha256sum=89b18f1a445b641bc38fb1ce3aa9297382b52aed68d4671d3b8454ae46fc0325 \
-    gomod://cloud.google.com/go/storage;version=v1.70.0;sha256sum=3def1dd1938be169fe8581f9952cdaad0b0d1c0a4af5bc4893ee79523089c65b \
+    gomod://cloud.google.com/go/storage;version=v1.71.1;sha256sum=061ad62cd88c8e6006ead25becd0cd4262861cdfd5ccdecee60ae52478751779 \
     gomod://filippo.io/edwards25519;version=v1.2.0;sha256sum=98f2d3ca9b88daa031b0fb2fb521b7ea386af1fed61b6f445a20bef7fa381c17 \
-    gomod://github.com/Azure/azure-sdk-for-go/sdk/azcore;version=v1.23.3;sha256sum=47732460ab9b5cfb89763342002059dad4ef59d333caf1405e0eda737a235697 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/azcore;version=v1.24.1-0.20261130183420-9408f7b8a23f;sha256sum=daf70e9c2489d58ce81b6d184e246494d99844149a6144a63f512ed88af80919 \
     gomod://github.com/Azure/azure-sdk-for-go/sdk/azidentity;version=v1.15.0;sha256sum=818f833ae8f19c24b0f5f8c34f31ef910c5d4280802dda1f43a8a60cc07a6ae4 \
     gomod://github.com/Azure/azure-sdk-for-go/sdk/internal;version=v1.13.0;sha256sum=206818577e4ffcc34cbd55da36e52194226dc3a561817b4df422f42870506113 \
     gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/azblob;version=v1.8.3;sha256sum=c5bbb859cd439a0f6e98937672c000cd10f0c8d775103735686e2686a08aef13 \
     gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/internal;version=v0.1.0;sha256sum=ed9ddcf29aa291539b96dd81e93c66ed556cec018fdee0d93116efcb49e6d4cc \
     gomod://github.com/Azure/go-ntlmssp;version=v0.1.1;sha256sum=3b80d75f2e559d6568163e6da8119cb7118fc60288b0f62c80829ea855e1b4e5 \
     gomod://github.com/AzureAD/microsoft-authentication-library-for-go;version=v1.10.1;sha256sum=adc8dd050c3f5b194f49b40ff9c9138da3e67b112f76c1fb77d8ce650def4e41 \
-    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric;version=v0.62.0;sha256sum=27ccd8bed5ff97b432d000acf58f07859fd72bf06b0605807bd9cc5c9ece0a06 \
-    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/internal/resourcemapping;version=v0.62.0;sha256sum=925faf85c93f3e26ac3d35109b6ed933738ea8c76e1ae63238bf45b9040849b1 \
-    gomod://github.com/IBM/sarama;version=v1.61.1;sha256sum=a5ad3d6018945af59d4c851ee398784561e1c21bf99f870a4ff1fe4a5f3d9082 \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric;version=v0.63.0;sha256sum=4d9a475cd857abf251a753e12461382a1349c0930daa500a79be19426317dc64 \
+    gomod://github.com/GoogleCloudPlatform/opentelemetry-operations-go/internal/resourcemapping;version=v0.63.0;sha256sum=2eef68789a5c52f6e6dfe6101421c2398dd75533c0133157ddcf513c184c4f0a \
+    gomod://github.com/IBM/sarama;version=v1.62.0;sha256sum=fc6b5055950193ea33ae6f6d5cb85c929d5a8ccabbe2448c9a194715ac56a2bf \
     gomod://github.com/VividCortex/ewma;version=v1.2.0;sha256sum=facfeeec2dac447211e733ed6f190e9068a8a89d770ea40b1d6955fa6cff36cf \
     gomod://github.com/acarl005/stripansi;version=v0.0.0-20180116102854-5a71ef0e047d;sha256sum=5169858a54f6f06f3089c45db233290fbaf1ebc2c9776649705b6cd9dc58a40c \
     gomod://github.com/alecthomas/participle;version=v0.7.1;sha256sum=53bb3247c5d0766e4e36d5906655160dae70e1eaaf385c689133cf87dc4090a6 \
-    gomod://github.com/apache/arrow-go/v18;version=v18.8.0;sha256sum=b995518c4b955322340932d1913555ab00003b28e30f4a69c9b0ce9ea5b735e9 \
+    gomod://github.com/apache/arrow-go/v18;version=v18.9.0;sha256sum=069f382ed6752fde5497961a976727abe19fe6f3604de909e0aa290d57e07d92 \
     gomod://github.com/apache/thrift;version=v0.25.0;sha256sum=3e428a2aa278e9eabb5cc3e601e0799f9e2ef1acc9586ba9b2f30dd682838ab7 \
     gomod://github.com/aymanbagabas/go-osc52/v2;version=v2.0.1;sha256sum=939ebf2a5481f2172e1a5e0c318d05aef5b6d950a960556216c3da7879a927f8 \
     gomod://github.com/beevik/ntp;version=v1.6.0;sha256sum=385cb6c9913b2e7614dc29f66c85de12861071f65f16c05eb858672b497891f5 \
@@ -42,7 +42,7 @@ SRC_URI += "\
     gomod://github.com/charmbracelet/colorprofile;version=v0.4.3;sha256sum=656472ff48f01a098418a31667f3253cf34e04d4e1cb6c1a0a80f76ad370b689 \
     gomod://github.com/charmbracelet/harmonica;version=v0.2.0;sha256sum=8494d728916551f0fc9a065fa854dfae2d75c7191ce839bae07de1a6290db40a \
     gomod://github.com/charmbracelet/lipgloss;version=v1.1.0;sha256sum=22512fd8c211302255bb6f57d8018eed9b8d8f6dd51310512901240bde9b061a \
-    gomod://github.com/charmbracelet/x/ansi;version=v0.11.9;sha256sum=9815535699efc21636755cc84dbc92250182246e876e4ea83e87464d871cbf82 \
+    gomod://github.com/charmbracelet/x/ansi;version=v0.11.10;sha256sum=2abd6eca05456475e5b9ae68c28a829cfa00ae16918e0efadba01220a0801df8 \
     gomod://github.com/charmbracelet/x/cellbuf;version=v0.0.15;sha256sum=2c5c421edef869c7f4b7b3fa29530a66897134764d95a750eed59ed5886d84f7 \
     gomod://github.com/charmbracelet/x/term;version=v0.2.2;sha256sum=0452a430f7e6882393f81ba19a70a63709960acb9743e1199a7b04d908e6b506 \
     gomod://github.com/cheggaaa/pb;version=v1.0.30;sha256sum=3ac3eac5f33fb478edbeeffb6072eb85c37d15908e2332c99a153a2d5d8450ba \
@@ -56,9 +56,9 @@ SRC_URI += "\
     gomod://github.com/davecgh/go-spew;version=v1.1.2-0.20180830191138-d8f796af33cc;sha256sum=b4d0923b169b194f0016ec46f3df1ab0c68e27999743e43fe2de59ecb2484128 \
     gomod://github.com/dchest/siphash;version=v1.2.3;sha256sum=291faeb3d0f046d82357675347523408e456d2a53b11036163d08120f8127566 \
     gomod://github.com/docker/go-units;version=v0.5.0;sha256sum=039d53ebe64af1aefa0be94ce42c621a17a3052c58ad15e5b3f357529beeaff6 \
-    gomod://github.com/dustin/go-humanize;version=v1.1.0;sha256sum=b87af6613bff30e9b4f7e7b8e740eabcd921dee3bf0bda563af2278e1be9aaed \
+    gomod://github.com/dustin/go-humanize;version=v1.1.1-0.20261013030903-212246793da0;sha256sum=bd25d0853bfb4e0e489cdec34cf1a4f5c835e0d707b871b08be4a98cc8a42602 \
     gomod://github.com/eapache/go-resiliency;version=v1.7.0;sha256sum=a244568c59d0f83f8a9a0a2efba62dc4be54aa5d191ec90875ee9b583fa69a20 \
-    gomod://github.com/eclipse/paho.mqtt.golang;version=v1.5.1;sha256sum=dd4c27b9a61246c44fdca52ce7cb6d7bf16a904e12ed72929976c19a25b78a65 \
+    gomod://github.com/eclipse/paho.mqtt.golang;version=v1.5.2;sha256sum=2df76571e1739e59fb19452693ca468d06672eae18cb20815582300116cae1a7 \
     gomod://github.com/elastic/go-elasticsearch/v7;version=v7.17.10;sha256sum=dbdf75b44a7721651c8dc5a813cefc6da9edec481e6b89cfa85ae59ae0fd0ba9 \
     gomod://github.com/envoyproxy/go-control-plane/envoy;version=v1.40.0;sha256sum=c44cff219bc2d0ea5def447667fa4b2c50519e0c6a0ae4550f29b3075f53e90e \
     gomod://github.com/envoyproxy/protoc-gen-validate;version=v1.3.3;sha256sum=83a909ec95b94609da1f610a866e0553dd4ac3a7b485f7dc5c734692fa326754 \
@@ -69,16 +69,16 @@ SRC_URI += "\
     gomod://github.com/fraugster/parquet-go;version=v0.12.0;sha256sum=9a5fbc3beee112cee4cca7db7df8336a3991b540c0f0c94cac05e526f407085b \
     gomod://github.com/go-asn1-ber/asn1-ber;version=v1.5.8;sha256sum=f4f9f2f0f67a0c6ff26723d35968026a419b56ab155d24cc5cfdb339c22001b8 \
     gomod://github.com/go-jose/go-jose/v4;version=v4.1.9;sha256sum=75f13f1140b91aba36857582c12b72292de849cddc7ae326eb70a055946e3810 \
-    gomod://github.com/go-ldap/ldap/v3;version=v3.4.15;sha256sum=4a725c44d87915e7b3f0a958cfbf091d9995f7875bc82e2336f666b40ab99978 \
+    gomod://github.com/go-ldap/ldap/v3;version=v3.4.16-0.20261126181651-596b9ca7dc3e;sha256sum=183884c6f626a908436eb9489bc6f4ed9634f67a258b1fdd5724fce9a427396b \
     gomod://github.com/go-logr/logr;version=v1.4.4;sha256sum=3ab107c1d280ce798eaa744efd595982fa709d4023f3f38d24189827483c1710 \
     gomod://github.com/go-logr/stdr;version=v1.2.2;sha256sum=9dd6893bf700198485ae699640b49bc1efbc6c73b37cb5792a0476e1fd8f7fef \
-    gomod://github.com/go-openapi/analysis;version=v1.0.1;sha256sum=21bfff84474eac2116e6cf50aab288c4dbb9755787bd6bb8603b88fd47228328 \
+    gomod://github.com/go-openapi/analysis;version=v1.0.2;sha256sum=1abb21e04c1bdfee53a189f52e929c022aded6ed21cf762a06a287a1593aaf4f \
     gomod://github.com/go-openapi/errors;version=v0.22.9;sha256sum=051d8685c61791cb57083da18eff3639f0a00dc4357c28b1598b675cf29bcc59 \
-    gomod://github.com/go-openapi/jsonpointer;version=v1.0.2;sha256sum=17f1ac86597f72014e1f6d4757b9c05163f7ad5eed211a1144704662e1ea5dd4 \
+    gomod://github.com/go-openapi/jsonpointer;version=v1.0.3;sha256sum=31d0f82facfce7b075460261c5317937195d009526e030df720257b523005676 \
     gomod://github.com/go-openapi/jsonreference;version=v1.0.3;sha256sum=1adc237e7a6db50c84463be19e172add5b9a89228c3a2af946ff53520e647cf1 \
-    gomod://github.com/go-openapi/loads;version=v0.25.3;sha256sum=0fd6f6fb6c7368fdbd9a90dab3186ac034a666f55c85d75eaa98869014d69fd4 \
-    gomod://github.com/go-openapi/runtime;version=v0.33.4;sha256sum=c18d4b38499d6fa3d96577ef67933f1015ff1248d230d018aec40d742b70e60e \
-    gomod://github.com/go-openapi/runtime/server-middleware;version=v0.33.4;sha256sum=90d8c019e389dcc9d352dbd182836e5ac61ffbfbe3487fb8b1892da4309faeab \
+    gomod://github.com/go-openapi/loads;version=v0.25.4;sha256sum=b237af2e4877d2c155222c3edc850e4dfe97ac7ad5a1e375a931f3022c373a6f \
+    gomod://github.com/go-openapi/runtime;version=v0.33.5;sha256sum=a24fca0ccfa54871ebeb56b5464c201060e202d9302d96181989511dffeb6725 \
+    gomod://github.com/go-openapi/runtime/server-middleware;version=v0.33.5;sha256sum=2ea5ae9cf281fd637b1fb593ca9e2d741421f71ad09ed131e678ceae464ae305 \
     gomod://github.com/go-openapi/spec;version=v1.0.1;sha256sum=ca3c4cbdb2db4b86609e3ce26d7c52e64eb5b871c545936e9a133531a0251b86 \
     gomod://github.com/go-openapi/strfmt;version=v0.27.4;sha256sum=cf7554bea11e3dc0d276d20cf6b040656e4e327a0041880517d538990128f58c \
     gomod://github.com/go-openapi/swag;version=v0.29.2;sha256sum=7eb932c6e8d2c65399cb0ce05ac07ed6890e8be8f89f0e14c3633c13b9e6b5c1 \
@@ -93,13 +93,12 @@ SRC_URI += "\
     gomod://github.com/go-openapi/swag/stringutils;version=v0.29.2;sha256sum=f48ab90eedafb4059e96fcb9bb63c9bf47b6a7a03f2c191dcf9d5698e2c9700e \
     gomod://github.com/go-openapi/swag/typeutils;version=v0.29.2;sha256sum=3029ba8a7894271a67db1bb24ebfb8e4945b960234167f0fa9c2fcd3fb13ac8d \
     gomod://github.com/go-openapi/swag/yamlutils;version=v0.29.2;sha256sum=d2dd896648b99f6bd5c09e95c15002da7cedc36339cd53875e8ff1f70429109c \
-    gomod://github.com/go-openapi/validate;version=v1.0.1;sha256sum=846c4f6680e5448f284c3a1cae73f0d6b6a111250abd36ff7ff3dac50b5563e0 \
-    gomod://github.com/go-sql-driver/mysql;version=v1.10.1;sha256sum=540ca42579d19f7e548cda1a47f39cd26e1231577def50078ff9ab4c65b6dd7e \
+    gomod://github.com/go-openapi/validate;version=v1.0.3;sha256sum=783a9db834e39dcfb09f6a457b318625e47dfd33a28f652247ffe379b0e2d4f8 \
+    gomod://github.com/go-sql-driver/mysql;version=v1.10.2;sha256sum=66d947026f7f9c236ae203cf329aeb8aaa943f1ec7ab46280e6a55fe9f14e0b9 \
     gomod://github.com/go-viper/mapstructure/v2;version=v2.5.0;sha256sum=326f8e00f648af4ae8e6e18c606325e4206a92d6ed42f486dc2f4da8e1897547 \
     gomod://github.com/gobwas/httphead;version=v0.1.0;sha256sum=a4646f1d12786fee639c489219e7c667b10f7dc19578a4e7222bd17c5d9bdf8a \
-    gomod://github.com/gobwas/pool;version=v0.2.1;sha256sum=79b505a9f42b141affca1eedd2edc87ae922482d052e16e3b6e5e3c9dcec89e1 \
-    gomod://github.com/gobwas/ws;version=v1.4.0;sha256sum=4c8a4b60d07be4c3a95d1840ff249f590503eebf2184f6c869f3a102a7ad4d0a \
-    gomod://github.com/goccy/go-json;version=v0.11.2;sha256sum=74950d7475e8a68137688472f468bf7756cbd0a171f47a4ce4dba88fe57e60e2 \
+    gomod://github.com/gobwas/ws;version=v1.5.0;sha256sum=7a2a0e465bd59ad7f24dc4d4029e4cade8b31ebea976ccfd8794612f9123ea82 \
+    gomod://github.com/goccy/go-json;version=v0.12.0;sha256sum=7cd9cd84173d9188c075199293c051fcf0d7f14ae468da511140aea17f2b475d \
     gomod://github.com/gogo/protobuf;version=v1.3.2;sha256sum=dd2b73f163c8183941626360196c8f844addd95423d341a0412e1b22d0104ff7 \
     gomod://github.com/golang/protobuf;version=v1.5.4;sha256sum=9a2f43d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
     gomod://github.com/golang/snappy;version=v1.0.0;sha256sum=d712fef567e361d17e879f80ea53ebfdf529185a6bc74a2aa1996133ddd0a930 \
@@ -115,25 +114,24 @@ SRC_URI += "\
     gomod://github.com/googleapis/gax-go/v2;version=v2.27.0;sha256sum=aaa3967d42c6b5b6033eb004f5520352230ab6f71b9636545be284795538d0fc \
     gomod://github.com/gorilla/websocket;version=v1.5.4-0.20250319132907-e064f32e3674;sha256sum=81809e9741b37f386c8d28c9c6a23511f4a2465fd024a690a4c44a439e32e832 \
     gomod://github.com/grafana/regexp;version=v0.0.0-20250905093917-f7b3be9d1853;sha256sum=79e15003a12157d71a1e851a680586b6a42bb8117005972c61673222df4b15cc \
-    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=v2.33.0;sha256sum=37dcc2ca4d3be63b766803ac1c077d4acf7ea6591ec7997070f9df4481066a1d \
+    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=v2.34.0;sha256sum=8c466c5ca5120d5df3ecd8e3c44ef22262b6fd8cea624689685beb885bdba80b \
     gomod://github.com/hashicorp/errwrap;version=v1.1.0;sha256sum=209ae99bc039443e28e4d6bb66517d1756d9468b7578d31f1b63a28103d8e18c \
     gomod://github.com/hashicorp/go-multierror;version=v1.1.1;sha256sum=972cd841ee51fdeac69c5a301e57f8ea27aebf15fddd7f621d5c240f28c3000c \
     gomod://github.com/hashicorp/go-uuid;version=v1.0.4;sha256sum=659ddef02fe428597d7bced5fbaa16de4c75a1a4c15e3ee194438dea6be7fb40 \
     gomod://github.com/inconshreveable/mousetrap;version=v1.1.0;sha256sum=526674de624d7db108cfe7653ef110ccdfd97bc85026254224815567928ed243 \
     gomod://github.com/jackc/pgpassfile;version=v1.0.0;sha256sum=1cc79fb0b80f54b568afd3f4648dd1c349f746ad7c379df8d7f9e0eb1cac938b \
     gomod://github.com/jackc/pgservicefile;version=v0.0.0-20240606120523-5a60cdf6a761;sha256sum=c9e31c91aebf96eb246bd410d1849cc7666d955a1e20ca2eba1c30b4eb89335f \
-    gomod://github.com/jackc/pgx/v5;version=v5.12.0;sha256sum=b779e77008c0a09644e97e76c134a3bbd942e3d40313233a3a4102855b6736b1 \
-    gomod://github.com/jackc/puddle/v2;version=v2.2.3;sha256sum=f81a4ed00dd075d8d2952a424e82a34c417d3da9e82fa614f2da358fd3922aab \
+    gomod://github.com/jackc/pgx/v5;version=v5.13.0;sha256sum=b87acef7be8c955e52f2ce01d606f345102c6f1b631d6e23b32b9114e768618a \
+    gomod://github.com/jackc/puddle/v2;version=v2.2.4;sha256sum=89c0b07384d633a78873e2549b47ffa7713ee7e4a7e7632b3fc8ae9b4b39d80a \
     gomod://github.com/jcmturner/aescts/v2;version=v2.0.0;sha256sum=717a211ad4aac248cf33cadde73059c13f8e9462123a0ab2fed5c5e61f7739d7 \
     gomod://github.com/jcmturner/dnsutils/v2;version=v2.0.0;sha256sum=f9188186b672e547cfaef66107aa62d65054c5d4f10d4dcd1ff157d6bf8c275d \
     gomod://github.com/jcmturner/gofork;version=v1.7.6;sha256sum=b7e42a499d6be8dd07069c031f9291a5615aa0d59660c7e322cff585ce39e8a2 \
     gomod://github.com/jcmturner/gokrb5/v8;version=v8.4.4;sha256sum=8e468a1161302cb12b6e3f16bf31cd3b093f57c14325e11b348df1472860e313 \
     gomod://github.com/jcmturner/rpc/v2;version=v2.0.3;sha256sum=90c595355e5e2c9dc1e1ae71a88491a04c34d8791180098da103217cbf5f5574 \
-    gomod://github.com/jedib0t/go-pretty/v6;version=v6.8.3;sha256sum=f6dfe2ff3f738dd91ba406aaffebdeb81a1b85edb240aec33f64306551373358 \
+    gomod://github.com/jedib0t/go-pretty/v6;version=v6.9.3;sha256sum=db1f0b5ff40efc9e903ba4c17d9fa865b2ec85110ec82f1126e2b7f8a277eaf9 \
     gomod://github.com/jessevdk/go-flags;version=v1.6.1;sha256sum=23decebb5a5114af1a687fbed64d6a674f1e976e70b2b4cdc27f52d0b020cb4b \
     gomod://github.com/json-iterator/go;version=v1.1.12;sha256sum=d001ea57081afd0e378467c8f4a9b6a51259996bb8bb763f78107eaf12f99501 \
-    gomod://github.com/juju/ratelimit;version=v1.0.2;sha256sum=881dd22b8ec7dadbbb1e9d08ed7eb2c1f1ce8b6b4c48f739bb65f4c7d2ec12ed \
-    gomod://github.com/klauspost/compress;version=v1.20.4;sha256sum=680860caaacbb74f2010f32e4eb81f14cdc597e8a4633c7316946ab7cca5895a \
+    gomod://github.com/klauspost/compress;version=v1.20.6-0.20261126150947-fd36c55f3dcc;sha256sum=4df0647b80cb14c8457ef2a07238ee2067066b62fd8e2ca458a06dd73b26b2df \
     gomod://github.com/klauspost/cpuid/v2;version=v2.4.2;sha256sum=4cd77a9cc99022734e2efdaaab8c1b6459c55490d75b954dc4d2560f50b178a3 \
     gomod://github.com/klauspost/crc32;version=v1.3.0;sha256sum=95e490929338e405a34537bc66dcb286d196055c4cb34cb526fbe5aef8d7a847 \
     gomod://github.com/klauspost/filepathx;version=v1.1.1;sha256sum=44827508c5e83436dc00bba246e74a8d3254b0f7c9b9f7780fa4b8ad1cdc67d1 \
@@ -163,13 +161,13 @@ SRC_URI += "\
     gomod://github.com/minio/csvparser;version=v1.0.0;sha256sum=48e6c6e59c10d0cedc32f2c3960a46421ecfabd52513db310fc7090d9035b858 \
     gomod://github.com/minio/dnscache;version=v0.1.1;sha256sum=2505ec227ccdd96f8da64c5e540f015d4ddc3e36774e0cce0a460aa8539dd74b \
     gomod://github.com/minio/dperf;version=v0.7.1;sha256sum=a4500d32b1de7241d1edf1f7f32467bd3dc58433034354fe303a3d719e8a1262 \
-    gomod://github.com/minio/filepath;version=v1.0.0;sha256sum=0ebcf3fd5327893e82cb3904b43bd2cc0cff8c8ccbde12aef3e5f7c99d45afad \
+    gomod://github.com/minio/filepath;version=v1.0.1-0.20261013083817-ecb35e3eaabe;sha256sum=0a70c50ff696d29a8c42b5e9bdc457e95abe01f58563823cc3455daed9b56ddf \
     gomod://github.com/minio/highwayhash;version=v1.0.4;sha256sum=7161afca7e587e4e3b5f76f6b7b9422eb14b2246c13cc1e7d6a7ac374f5f219b \
     gomod://github.com/minio/kms-go/kes;version=v0.3.1;sha256sum=03b7ef45f4cf1a60bd6608b51474ccbcfd4cc22f573fc4ecca3284feef2d0d6a \
-    gomod://github.com/minio/kms-go/kms;version=v0.7.0;sha256sum=ac01024917f26dc68ad08f7b9d72e82ab3f061bbc5e725760d14f3c12cf1f5ac \
+    gomod://github.com/minio/kms-go/kms;version=v0.7.1-0.20260916110123-d6877299b57c;sha256sum=3e71bed3623bd98bc6261a5205f3fb19276dbc54c3da9977b2bded54a4ce85b7 \
     gomod://github.com/minio/madmin-go/v3;version=v3.0.110;sha256sum=6407ccbc984889cc282eec90b75025cebd80e25c3335e0fc174669f21a213758 \
     gomod://github.com/minio/md5-simd;version=v1.1.2;sha256sum=f829d35a6e6897db415af8888c4b074d1a253aee0e8fb7054b4d95477a81c3d6 \
-    gomod://github.com/minio/minio-go/v7;version=v7.4.2-0.20261025165926-320af050c445;sha256sum=6d89ca3c9c691def7ba446fccb71d88f44b81d25b0131bd9269abe86cb05498f \
+    gomod://github.com/minio/minio-go/v7;version=v7.4.2-0.20261201125331-e5ff8843d678;sha256sum=7e75c5a9951cc84d2e2f0fbc79382d399dc5d1c83d275f837d8628bfb6319b2a \
     gomod://github.com/minio/mux;version=v1.10.1;sha256sum=c4a34ddb33c52ff42fc979e3967eb155fdaf781f27c076d4f8c5e68fe758e62c \
     gomod://github.com/minio/pkg/v3;version=v3.11.0;sha256sum=03b540f9155d2b9acdab545b27bff292940a74b07fc8473bb1839bb6e0bbaed7 \
     gomod://github.com/minio/selfupdate;version=v0.6.0;sha256sum=29994faa9d069fa749815e921c6a606fd6fdde23a7ebc7ae8a096db79e84a09b \
@@ -177,7 +175,7 @@ SRC_URI += "\
     gomod://github.com/minio/sio;version=v0.5.1;sha256sum=3c93492e0d6ba5685aed06a48d9ac13269fb2dddc7b4330a3a87d476c80aa648 \
     gomod://github.com/minio/websocket;version=v1.6.0;sha256sum=0d192ed01a85366cc61ae5b63cbd1d3c242647d93d935914cccc31cdf382fc84 \
     gomod://github.com/minio/xxml;version=v0.0.3;sha256sum=eec7f98185f849ac85b798a4a7b2b1cbd5aea8ea360f563b47e715ee7fbb5c6d \
-    gomod://github.com/minio/zipindex;version=v0.5.0;sha256sum=15b8a0aead021bf011ac860cb3b8288adccf9078cdebbdfb84006f80457cbb1b \
+    gomod://github.com/minio/zipindex;version=v0.5.1;sha256sum=f60342ef80a2e61bc8fd6de5453c03c2be9662ed063d14571ff0d13cfe2212c3 \
     gomod://github.com/mitchellh/go-homedir;version=v1.1.0;sha256sum=fffec361fc7e776bb71433560c285ee2982d2c140b8f5bfba0db6033c0ade184 \
     gomod://github.com/modern-go/concurrent;version=v0.0.0-20180306012644-bacd9c7ef1dd;sha256sum=91ef49599bec459869d94ff3dec128871ab66bd2dfa61041f1e1169f9b4a8073 \
     gomod://github.com/modern-go/reflect2;version=v1.0.3-0.20250322232337-35a7c28c31ee;sha256sum=49f3fb0f76b1b98b52b5e6e8eab2a48454eab33904b937625941c28138a7fea4 \
@@ -186,7 +184,7 @@ SRC_URI += "\
     gomod://github.com/muesli/reflow;version=v0.3.0;sha256sum=78e2cebf5a46a9b7c7c52d55d4ac4650cabd9135f180092e3f476293bb86696e \
     gomod://github.com/muesli/termenv;version=v0.16.0;sha256sum=ba02d3ebd9c1d87e2c2133b1f2bb61a7001b3765196e8016029ce9fe54c5c0fc \
     gomod://github.com/munnerz/goautoneg;version=v0.0.0-20191010083416-a7dc8b61c822;sha256sum=3d7ce17916779890be02ea6b3dd6345c3c30c1df502ad9d8b5b9b310e636afd9 \
-    gomod://github.com/nats-io/nats.go;version=v1.55.0;sha256sum=18e655f24519136d879af6017897a33e7d472174b3e4516306627e3e3acbff5d \
+    gomod://github.com/nats-io/nats.go;version=v1.56.0;sha256sum=5b709b0a0bd62acf04afe8f0a585adb368a6755b4e7ecc05018d5c28a606a59a \
     gomod://github.com/nats-io/nkeys;version=v0.4.17;sha256sum=ce1e359845bc074d7485b18217c52c9c57c33eae6ed8057570fbec0a2bf51f66 \
     gomod://github.com/nats-io/nuid;version=v1.0.1;sha256sum=809d144fbd16f91651a433e28d2008d339e19dafc450c5995e2ed92f1c17c1f3 \
     gomod://github.com/nats-io/stan.go;version=v0.10.4;sha256sum=c6ff183709bec0cebf103d6e1397958bc261383ecb57c64fa36b2debd56728df \
@@ -194,24 +192,25 @@ SRC_URI += "\
     gomod://github.com/nsqio/go-nsq;version=v1.1.0;sha256sum=0ee73c83fcf6fb9ebb2a7980c490b4ac3fec11463807c418064fc0a89fb5017d \
     gomod://github.com/oklog/ulid/v2;version=v2.1.2;sha256sum=0af1a4847c9dcf0084230afbe6d9265f433d9f45e2507ce155e3dbbd312aa7c3 \
     gomod://github.com/olekukonko/tablewriter;version=v0.0.5;sha256sum=ba678c0fddd0645293afc2ac50a5943730d755e31059f588f4b4a8c581b65dad \
-    gomod://github.com/pgsty/mc;version=v0.0.0-20261111180825-a37a9f054fba;sha256sum=5f16cccbb70d130345e06766d3ab40a28a252017746a4f9fd59ea9278deff334 \
-    gomod://github.com/pgsty/silo-console;version=v0.0.0-20261112031746-0e7953ff59c4;sha256sum=f2fff4bc8f934adb87db038bc87c7e30211387a54bd046434b8b134c35b04ade \
-    gomod://github.com/pgsty/silo-pkg/v3;version=v3.16.1;sha256sum=b646b3dd7d38cd48643f8d38e7cbd203779bbf5990a7f018cdf43e269514f4ba \
+    gomod://github.com/pandatix/go-abnf;version=v0.5.5;sha256sum=66f3e5a08438d897f3ffe1caec5b57888dc51736370473ddd896dfe809ccf192 \
+    gomod://github.com/pgsty/mc;version=v0.0.0-20261205115855-81296ef3fe79;sha256sum=87dd2c86c4636f6f90e1d73f43ae8b35a58006fcebebcf09cbebff4cc3d3d4b7 \
+    gomod://github.com/pgsty/silo-console;version=v0.0.0-20261205125258-4d0ca60d3c24;sha256sum=2093907272059d165ea6083c55ef22fd6f513c68ac564459d1769ca0c8ed9462 \
+    gomod://github.com/pgsty/silo-pkg/v3;version=v3.17.0;sha256sum=a5682de4197b2d3c69cd3a973d9ed03f44a2539895d4853a749178590df29d88 \
     gomod://github.com/philhofer/fwd;version=v1.2.1;sha256sum=9ec2258d5158e79d534c60e4460bb3201eaeaf64ad7f5cce9dc4bea17b877bb4 \
-    gomod://github.com/pierrec/lz4/v4;version=v4.1.33;sha256sum=b848476e729bbdf587a80940fa84b45680a63052e6c021201baa38ee61275686 \
+    gomod://github.com/pierrec/lz4/v4;version=v4.1.34;sha256sum=8a7eec842cba4a2d54e56b8158ad9bdf37de7b1cb38f9de8437fad4c20419fb6 \
     gomod://github.com/pkg/browser;version=v0.0.0-20240102092130-5ac0b6a4141c;sha256sum=8524ae36d809564d1f218978593b5c565cf3ee8dccd035d66b336ad0c56e60d1 \
     gomod://github.com/pkg/errors;version=v0.9.1;sha256sum=d4c36b8bcd0616290a3913215e0f53b931bd6e00670596f2960df1b44af2bd07 \
-    gomod://github.com/pkg/sftp;version=v1.13.12;sha256sum=ff44bd0b698800c685fa062a8f9b02e5a74051e1cb88b1a0b12c4f0e4d0ab98a \
+    gomod://github.com/pkg/sftp;version=v1.13.13;sha256sum=83005cc2156ae435f0ba5b8a4125868467f6f0eab78c53e15b3ab5ee084c7fe5 \
     gomod://github.com/pkg/xattr;version=v0.4.12;sha256sum=3657614c6f28f6298164935f48af2515835ae04190ed9f6954b5cdf89b1aee21 \
     gomod://github.com/posener/complete;version=v1.2.3;sha256sum=88b48005b995dc6592fa6fda08130488c83f63bcaa4ccb0fb8e926fee63112ec \
     gomod://github.com/prometheus/client_golang;version=v1.25.0;sha256sum=677986b15218e6e5f740fd0801a6024726e71bf909ca1a504417eae281df4519 \
     gomod://github.com/prometheus/client_model;version=v0.6.3;sha256sum=92f5d9a39b75bdc3f6733563934438148a3c3661420a8f742fea8cbf40d39abe \
-    gomod://github.com/prometheus/common;version=v0.72.1;sha256sum=4bc895838ac3416153ab67a1459400ca32dfaf8d19220c1bda6133481bcecefd \
+    gomod://github.com/prometheus/common;version=v0.74.0;sha256sum=54dca5cb458714e856dbfae947ff5b01d56704d53cfa93e17ff4cc699edd55f1 \
     gomod://github.com/prometheus/procfs;version=v0.23.0;sha256sum=324b25b3ba7f7c759c4099029912054fa52e3a922d832b18888ed425454d11d0 \
     gomod://github.com/prometheus/prom2json;version=v1.5.0;sha256sum=249c1fb7535c6970214e80ee082432e17b1434f01b79d0d3043cad92f51517ba \
-    gomod://github.com/prometheus/prometheus;version=v0.315.1;sha256sum=432865bfdd90afce03cea80536b315166e0f6f1463b38322bfa9b8c07ea70161 \
+    gomod://github.com/prometheus/prometheus;version=v0.316.0;sha256sum=16e803646507150e15b974b362620a2197193ab72dd91e48d93fedc2f1a3fc9a \
     gomod://github.com/puzpuzpuz/xsync/v3;version=v3.5.1;sha256sum=f7fcd1eeb1bc96bc497dc0bca05ed0d64d194fdb1a73460dd42cd2bc42ae00e6 \
-    gomod://github.com/rabbitmq/amqp091-go;version=v1.16.0;sha256sum=c11dd38e9a10b508fe33367dfd3c05495b9de1bea2f9ee15172e3c03b9350db9 \
+    gomod://github.com/rabbitmq/amqp091-go;version=v1.17.0;sha256sum=467675ce9ad2df6c7f0736735dbe735c9fbb49cf53d8b79c8a2d170bd1b207b2 \
     gomod://github.com/rcrowley/go-metrics;version=v0.0.0-20250401214520-65e299d6c5c9;sha256sum=a8c9e9792ad16f31ef8c32232de6243cc02147175661c9f64bc7b292f1c4d0cc \
     gomod://github.com/rivo/uniseg;version=v0.4.7;sha256sum=b995e4aa0cc1e5779cc61138ac925cb8c1e963e40c80e4b93ee8553812ebb792 \
     gomod://github.com/rjeczalik/notify;version=v0.9.3;sha256sum=1e4deb1a7723ed8cff074f6d10299f35f07caf6a90f99ed34f33d0a9cfb1b07a \
@@ -221,9 +220,6 @@ SRC_URI += "\
     gomod://github.com/secure-io/sio-go;version=v0.3.1;sha256sum=2a0a9a8b14859d50f534eeb0499b11e7665767e1f7f64f4d10bd615366f3722a \
     gomod://github.com/shirou/gopsutil/v3;version=v3.24.5;sha256sum=95ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
     gomod://github.com/spiffe/go-spiffe/v2;version=v2.9.0;sha256sum=ab0cd28d8ab340ee644e2608eebe7392a40d8196a4cf1b7676a2b66fb7d3f56c \
-    gomod://github.com/tidwall/gjson;version=v1.20.1;sha256sum=fd55a3a17fbb68a19d33be52d95efb4f2f2d93a185da4e4341c8416cfc51ca7d \
-    gomod://github.com/tidwall/match;version=v1.2.0;sha256sum=f35502f3dd450fa84ddc7b028310f7fecc86c8112f2397fe7ff7941c5afbcbc1 \
-    gomod://github.com/tidwall/pretty;version=v1.2.2;sha256sum=07b70a5fc342be8cb14a5287f961bb00225354509bee373cd6b2b0cd7697927e \
     gomod://github.com/tinylib/msgp;version=v1.6.5;sha256sum=e6f3afbd505feb10730f985afe2d3012372cffea6c33720e264efa7589b0b416 \
     gomod://github.com/tklauser/go-sysconf;version=v0.4.0;sha256sum=61e89253bc4d7091170601be12633dc02e94a3bc30470b081a2449944fa18784 \
     gomod://github.com/tklauser/numcpus;version=v0.12.0;sha256sum=56c22a112976df3a4d8db776b41288658070650ae6382ec86d0a32fc07af0276 \
@@ -234,12 +230,12 @@ SRC_URI += "\
     gomod://github.com/vbauerster/mpb/v8;version=v8.16.3;sha256sum=2ecd3a8f7298c8cd913ee0f23faa17dcf375c173fe2a15a4aac65a3838a53bb2 \
     gomod://github.com/xdg/scram;version=v1.0.5;sha256sum=5072be9b0e099dcc742d10ab5eab8cc49ec5115c842f779c1da72673638a4699 \
     gomod://github.com/xdg/stringprep;version=v1.0.3;sha256sum=7cb9711fd7b3c1518e1fbd4e39be11737d7006a5e4a59f1ceb4ba9c205eb90fa \
-    gomod://github.com/xo/terminfo;version=v1.2.1;sha256sum=1c38b091018802bd7a9de9086f42d02816932b8fd77e9849994c199554cbb488 \
+    gomod://github.com/xo/terminfo;version=v1.3.1;sha256sum=6b2d619ee049f5856ad9378237d228c4e7eef3772f01354c07419d299a6d7c83 \
     gomod://github.com/zeebo/xxh3;version=v1.1.0;sha256sum=0cd36657902317f81f3d31b217ebaca6f98dfb665f1af611d1db0904a689bcd1 \
-    gomod://go.etcd.io/etcd/api/v3;version=v3.7.3;sha256sum=4d98288903017ca4e12a3faf3040bc544ea09e43b7b12987391d2b74d4f4089a \
-    gomod://go.etcd.io/etcd/client/pkg/v3;version=v3.7.3;sha256sum=d1aeffeaa1bacdc6ddd76b83fcad1da3fa55868232eff032f29db6b6ff9c6433 \
-    gomod://go.etcd.io/etcd/client/v3;version=v3.7.3;sha256sum=3200e4babc13b7bd6fa7e014dd66ede5664108d6d5f0cf9638842e216ac4438c \
-    gomod://go.opentelemetry.io/auto/sdk;version=v1.2.1;sha256sum=a08a16fc0a7041cdb875f47a260a56000632212c85f65a302a043c76380c8335 \
+    gomod://go.etcd.io/etcd/api/v3;version=v3.7.4;sha256sum=38d6c60162ca0251abc129f46ada168d1697506ab4b6cef107b065026bd0c55d \
+    gomod://go.etcd.io/etcd/client/pkg/v3;version=v3.7.4;sha256sum=a2d8fb8468e52d16d6fa6f527b36f5aeb95748373b4b976ce2f438cc24126799 \
+    gomod://go.etcd.io/etcd/client/v3;version=v3.7.4;sha256sum=4e273814b624f5e9ac3c872eca20c8e1afba78ddc9f54dda8acf5bd5973e27e1 \
+    gomod://go.opentelemetry.io/auto/sdk;version=v1.2.2;sha256sum=16d20367c5d84dfe78844eea134c5bdd4abdf6f42a4ec2be127c22e12ef185b9 \
     gomod://go.opentelemetry.io/contrib/detectors/gcp;version=v1.47.0;sha256sum=b40cf004d028fa22880b20770481bec897d6d390d383daef8576e077bbea6a0a \
     gomod://go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc;version=v0.72.0;sha256sum=4a714fcf1be92ca6233ec6a719e2565f43ec6960fedbdb1195cb7cd112f1ca28 \
     gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;version=v0.72.0;sha256sum=e9e9f34bc563d5114bc6c2760cf2b3d15ae82b0bbd635cd534ae3ccce2ac3300 \
@@ -252,23 +248,24 @@ SRC_URI += "\
     gomod://go.uber.org/atomic;version=v1.12.0;sha256sum=993fa319d6152c2d99791b4ea68124da52b3e3045435709a31fb85aa65e82d73 \
     gomod://go.uber.org/multierr;version=v1.11.0;sha256sum=2249b5d2fdce61f6ee661a679d8552599af084a761cbbc871da77641bddce0c3 \
     gomod://go.uber.org/zap;version=v1.28.0;sha256sum=49d6287497537480c2e9330e3dee9c38ac793fbf9fd2257dbc4fa5697818919c \
+    gomod://go.yaml.in/yaml/v2;version=v2.4.5;sha256sum=8256b49ab7288808bffa9da47ca7508ec4b0fa63b349433d6bcb471e7193e660 \
     gomod://go.yaml.in/yaml/v3;version=v3.0.6;sha256sum=5ec6b154ced05b5fe8b15aef1287d647a70c9a53f43aa14e42d2bb5aee6cffac \
     gomod://goftp.io/server/v2;version=v2.0.3;sha256sum=3d9a67bf908360f30c27b0ea389c54b63234aa8eec9a390fe2904619a6c0c10b \
-    gomod://golang.org/x/crypto;version=v0.58.1-0.20261009181718-2f1f834330b2;sha256sum=62a5986cbd861e8f9e2e50ac18b95d5adefdc650178eb0cd5c59dd5c9c41b462 \
-    gomod://golang.org/x/exp;version=v0.0.0-20261014143641-f0251eb4aa3e;sha256sum=59f56c3ee46a87131794a9ccd90d9f6430702377e76bdeed0b5a726ab0dce59e \
-    gomod://golang.org/x/net;version=v0.62.0;sha256sum=50e869800f4921e910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/crypto;version=v0.59.0;sha256sum=b5cff645013a39d6b3348dce3c53eb452de71309f9a6831c5b12b3f8d6caf1d2 \
+    gomod://golang.org/x/exp;version=v0.0.0-20261113113407-e3970619a1a4;sha256sum=0ecdcbef74fa09f0927b6f48ad7225741c6fb4f26fe8bb24fc69e3ed97a1551f \
+    gomod://golang.org/x/net;version=v0.63.0;sha256sum=e155ed7fbcd5c8b799daca68c0a7bdf31eb793bda052eda207d1faf25863fffc \
     gomod://golang.org/x/oauth2;version=v0.38.0;sha256sum=d5a749d3b9bc1ccaaa21642643771f3164f2f56b0fa024b4fa2fce1ddfa28c90 \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
     gomod://golang.org/x/sys;version=v0.50.0;sha256sum=b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
     gomod://golang.org/x/term;version=v0.48.0;sha256sum=3f6dfe1b6031005d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7 \
     gomod://golang.org/x/text;version=v0.44.0;sha256sum=e51c60a7d121a493048b1638023983ce183bd5d70df1db495423ce1415663202 \
     gomod://golang.org/x/time;version=v0.16.0;sha256sum=ac27777be8088859ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
-    gomod://google.golang.org/api;version=v0.308.0;sha256sum=9b93d50b7b06522fc5133979554646f247bae90002b6e996740a1615814be2a7 \
+    gomod://google.golang.org/api;version=v0.317.0;sha256sum=6c2c881d494d4e6f26ae2bdfb63beb9fe735051ddabd008b0459c9ce479bfd97 \
     gomod://google.golang.org/genproto;version=v0.0.0-20261019180522-ce908d29299b;sha256sum=9eb80405a9481cb3ff706ed88848f1d956c2567cc0911f687a7e16df8e977fc3 \
-    gomod://google.golang.org/genproto/googleapis/api;version=v0.0.0-20261026165753-2ffab32bce7e;sha256sum=6d872eef1873405e3684d392ba85bda1a928f30626989860d902643ab3224033 \
-    gomod://google.golang.org/genproto/googleapis/rpc;version=v0.0.0-20261019180522-ce908d29299b;sha256sum=ebb3873bd63f34cf4d2af26f50bb671546c8ea2aff6ced0f4661c2d7e50c2719 \
+    gomod://google.golang.org/genproto/googleapis/api;version=v0.0.0-20261118221215-c8830f628b3f;sha256sum=2aa139319ba7673c79c92edfeefaec044f43863a6faf0ebba7ed8e01e9a806d4 \
+    gomod://google.golang.org/genproto/googleapis/rpc;version=v0.0.0-20261118221215-c8830f628b3f;sha256sum=1b18694afce44cc916d447c506ece27d97ec9e92db8c2860a88fc0d1576ba794 \
     gomod://google.golang.org/grpc;version=v1.85.0;sha256sum=bd1ce651075f55e5bad492f9e1ee7cc013f1b96770981556d2a9cb5ee2c31e1e \
     gomod://google.golang.org/protobuf;version=v1.36.12;sha256sum=68f8a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
-    gomod://gopkg.in/ini.v1;version=v1.67.3;sha256sum=20ab7e3150a9d0a098b5f642cc2a1ba1886da48ae0ec4080240bf33f7a7086c2 \
+    gomod://gopkg.in/ini.v1;version=v1.68.0;sha256sum=8b22660a246b3154b204b1fa8e5a548bea558f972359478a66f9a2c0c4e92a4e \
     gomod://gopkg.in/yaml.v2;version=v2.4.0;sha256sum=ede49e27c4cca6cdd2ec719aed8ea4d363710cceb3d411e7a786fbdec0d391fd \
 "
diff --git a/meta-oe/recipes-extended/minio/minio-licenses.inc b/meta-oe/recipes-extended/minio/minio-licenses.inc
index 616ccb0864..583da6978c 100644
--- a/meta-oe/recipes-extended/minio/minio-licenses.inc
+++ b/meta-oe/recipes-extended/minio/minio-licenses.inc
@@ -4,35 +4,35 @@
 # Do not modify it by hand, as the contents will be replaced when
 # running the update-modules task.
 
-LICENSE += "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BSD-2-Clause-Views AND BSD-3-Clause AND CC0-1.0 AND EPL-2.0 AND ISC AND LGPL-3.0-only WITH LGPL-3.0-linking-exception AND MIT AND MPL-2.0 AND Unlicense"
+LICENSE += "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BSD-2-Clause-Views AND BSD-3-Clause AND CC0-1.0 AND ISC AND MIT AND MPL-2.0 AND Unlicense AND (BSD-3-Clause OR EPL-2.0)"
 
 LIC_FILES_CHKSUM += "\
     file://pkg/mod/aead.dev/mem@v0.2.0/LICENSE;md5=af3b30f7bec5084599cce65e4f6ff63b;spdx=MIT \
     file://pkg/mod/aead.dev/minisign@v0.3.0/LICENSE;md5=dc2090b454a6572cd35920c952f1f18c;spdx=MIT \
-    file://pkg/mod/aead.dev/mtls@v0.4.0/LICENSE;md5=c446a1e15f69fd9149c22181d1c1e8a9;spdx=MIT \
-    file://pkg/mod/cel.dev/expr@v0.25.3/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/aead.dev/mtls@v0.4.1-0.20261124050041-993cb4330d09/LICENSE;md5=c446a1e15f69fd9149c22181d1c1e8a9;spdx=MIT \
+    file://pkg/mod/cel.dev/expr@v0.26.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/cloud.google.com/go/auth/oauth2adapt@v0.3.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/cloud.google.com/go/auth@v0.24.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth@v0.24.5/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/cloud.google.com/go/compute/metadata@v0.10.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/cloud.google.com/go/iam@v1.15.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/cloud.google.com/go/monitoring@v1.32.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/cloud.google.com/go/storage@v1.70.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/cloud.google.com/go/storage@v1.71.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/cloud.google.com/go@v0.123.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/filippo.io/edwards25519@v1.2.0/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/!azure!a!d/microsoft-authentication-library-for-go@v1.10.1/LICENSE;md5=e74f78882cab57fd1cc4c5482b9a214a;spdx=MIT \
-    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azcore@v1.23.3/LICENSE.txt;md5=a93cb0863fda8e7f177e09f6943951b4;spdx=MIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azcore@v1.24.1-0.20261130183420-9408f7b8a23f/LICENSE.txt;md5=a93cb0863fda8e7f177e09f6943951b4;spdx=MIT \
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azidentity@v1.15.0/LICENSE.txt;md5=a93cb0863fda8e7f177e09f6943951b4;spdx=MIT \
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/internal@v1.13.0/LICENSE.txt;md5=a93cb0863fda8e7f177e09f6943951b4;spdx=MIT \
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/azblob@v1.8.3/LICENSE.txt;md5=261d8686a7cf1ce9570cdc99746659f8;spdx=MIT \
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/internal@v0.1.0/LICENSE.txt;md5=261d8686a7cf1ce9570cdc99746659f8;spdx=MIT \
     file://pkg/mod/github.com/!azure/go-ntlmssp@v0.1.1/LICENSE;md5=7f7cc56311d298677f304d0ffce374d8;spdx=MIT \
-    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operations-go/exporter/metric@v0.62.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operations-go/internal/resourcemapping@v0.62.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/!i!b!m/sarama@v1.61.1/LICENSE.md;md5=05234e0c56234d44778615b08bc1a14b;spdx=MIT \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operations-go/exporter/metric@v0.63.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/!google!cloud!platform/opentelemetry-operations-go/internal/resourcemapping@v0.63.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/!i!b!m/sarama@v1.62.0/LICENSE.md;md5=05234e0c56234d44778615b08bc1a14b;spdx=MIT \
     file://pkg/mod/github.com/!vivid!cortex/ewma@v1.2.0/LICENSE;md5=02f9c958f7269e29e5a7bcb918fce9d5;spdx=MIT \
     file://pkg/mod/github.com/acarl005/stripansi@v0.0.0-20180116102854-5a71ef0e047d/LICENSE;md5=79b5f699d6d4dacfd73b90d3d02967b6;spdx=MIT \
     file://pkg/mod/github.com/alecthomas/participle@v0.7.1/COPYING;md5=5d5bf78db4b4e33b05aa47e51384f131;spdx=MIT \
-    file://pkg/mod/github.com/apache/arrow-go/v18@v18.8.0/LICENSE.txt;md5=6809686fee171a5b91c0fa6a6600ff14;spdx=Apache-2.0+AND+BSD-3-Clause+AND+MIT \
+    file://pkg/mod/github.com/apache/arrow-go/v18@v18.9.0/LICENSE.txt;md5=6809686fee171a5b91c0fa6a6600ff14;spdx=Apache-2.0+AND+BSD-3-Clause+AND+MIT \
     file://pkg/mod/github.com/apache/thrift@v0.25.0/LICENSE;md5=62cd1eea65d163fffe0873a5c410a7ec;spdx=Apache-2.0+AND+BSD-3-Clause \
     file://pkg/mod/github.com/aymanbagabas/go-osc52/v2@v2.0.1/LICENSE;md5=1a0d772267e294ecc2591f71600b31be;spdx=MIT \
     file://pkg/mod/github.com/beevik/ntp@v1.6.0/LICENSE;md5=6eb8be47a6e20b65c54e10079cf78fed;spdx=BSD-2-Clause \
@@ -44,7 +44,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/charmbracelet/colorprofile@v0.4.3/LICENSE;md5=83ead22f5bc37c4924edf7005d04f8ec;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/harmonica@v0.2.0/LICENSE;md5=d426d44680b631f1ea6aa4d015f5626f;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/lipgloss@v1.1.0/LICENSE;md5=d9906fe5084aa289bb7c18d752aacdbe;spdx=MIT \
-    file://pkg/mod/github.com/charmbracelet/x/ansi@v0.11.9/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
+    file://pkg/mod/github.com/charmbracelet/x/ansi@v0.11.10/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/x/cellbuf@v0.0.15/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/x/term@v0.2.2/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/cheggaaa/pb@v1.0.30/LICENSE;md5=e5924c49a49bca5da11266e5cada5dd7;spdx=BSD-3-Clause \
@@ -58,9 +58,9 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/davecgh/go-spew@v1.1.2-0.20180830191138-d8f796af33cc/LICENSE;md5=c06795ed54b2a35ebeeb543cd3a73e56;spdx=ISC \
     file://pkg/mod/github.com/dchest/siphash@v1.2.3/LICENSE;md5=65d3616852dbf7b1a6d4b53b00626032;spdx=CC0-1.0 \
     file://pkg/mod/github.com/docker/go-units@v0.5.0/LICENSE;md5=04424bc6f5a5be60691b9824d65c2ad8;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/dustin/go-humanize@v1.1.0/LICENSE;md5=8c6127b79304a5e0a5756d03c7a58766;spdx=MIT \
+    file://pkg/mod/github.com/dustin/go-humanize@v1.1.1-0.20261013030903-212246793da0/LICENSE;md5=8c6127b79304a5e0a5756d03c7a58766;spdx=MIT \
     file://pkg/mod/github.com/eapache/go-resiliency@v1.7.0/LICENSE;md5=b5d5c42dfd88384315d2340222c139ab;spdx=MIT \
-    file://pkg/mod/github.com/eclipse/paho.mqtt.golang@v1.5.1/LICENSE;md5=dcdb33474b60c38efd27356d8f2edec7;spdx=EPL-2.0+OR+BSD-3-Clause \
+    file://pkg/mod/github.com/eclipse/paho.mqtt.golang@v1.5.2/LICENSE;md5=dcdb33474b60c38efd27356d8f2edec7;spdx=EPL-2.0+OR+BSD-3-Clause \
     file://pkg/mod/github.com/elastic/go-elasticsearch/v7@v7.17.10/LICENSE;md5=a6900d69ee14408999e1cc0957fe5357;spdx=Apache-2.0 \
     file://pkg/mod/github.com/envoyproxy/go-control-plane/envoy@v1.40.0/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/envoyproxy/protoc-gen-validate@v1.3.3/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
@@ -72,17 +72,17 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/go-asn1-ber/asn1-ber@v1.5.8/LICENSE;md5=db7dfd3c609df968396fa379c3851eb5;spdx=MIT \
     file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.9/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.9/json/LICENSE;md5=591778525c869cdde0ab5a1bf283cd81;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/go-ldap/ldap/v3@v3.4.15/LICENSE;md5=c7a6808207397b21163fe9167c375c09;spdx=MIT \
+    file://pkg/mod/github.com/go-ldap/ldap/v3@v3.4.16-0.20261126181651-596b9ca7dc3e/LICENSE;md5=c7a6808207397b21163fe9167c375c09;spdx=MIT \
     file://pkg/mod/github.com/go-logr/logr@v1.4.4/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-logr/stdr@v1.2.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/analysis@v1.0.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-openapi/analysis@v1.0.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/errors@v0.22.9/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/jsonpointer@v1.0.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-openapi/jsonpointer@v1.0.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/jsonreference@v1.0.3/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/loads@v0.25.3/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/runtime/server-middleware@v0.33.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/runtime@v0.33.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/runtime@v0.33.4/middleware/denco/LICENSE;md5=9191b4cb03404322c952b5e2a69c0914;spdx=MIT \
+    file://pkg/mod/github.com/go-openapi/loads@v0.25.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime/server-middleware@v0.33.5/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime@v0.33.5/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-openapi/runtime@v0.33.5/middleware/denco/LICENSE;md5=9191b4cb03404322c952b5e2a69c0914;spdx=MIT \
     file://pkg/mod/github.com/go-openapi/spec@v1.0.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/strfmt@v0.27.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/swag/cmdutils@v0.29.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
@@ -97,13 +97,12 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/go-openapi/swag/typeutils@v0.29.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/swag/yamlutils@v0.29.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/go-openapi/swag@v0.29.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-openapi/validate@v1.0.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-sql-driver/mysql@v1.10.1/LICENSE;md5=815ca599c9df247a0c7f619bab123dad;spdx=MPL-2.0 \
+    file://pkg/mod/github.com/go-openapi/validate@v1.0.3/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/go-sql-driver/mysql@v1.10.2/LICENSE;md5=815ca599c9df247a0c7f619bab123dad;spdx=MPL-2.0 \
     file://pkg/mod/github.com/go-viper/mapstructure/v2@v2.5.0/LICENSE;md5=3f7765c3d4f58e1f84c4313cecf0f5bd;spdx=MIT \
     file://pkg/mod/github.com/gobwas/httphead@v0.1.0/LICENSE;md5=6c645fd7998b851c6258e6feda6e38b1;spdx=MIT \
-    file://pkg/mod/github.com/gobwas/pool@v0.2.1/LICENSE;md5=a031292df06f5159d11738249adc0b6f;spdx=MIT \
-    file://pkg/mod/github.com/gobwas/ws@v1.4.0/LICENSE;md5=1d9d717a4f334cf460508e84abffe47a;spdx=MIT \
-    file://pkg/mod/github.com/goccy/go-json@v0.11.2/LICENSE;md5=33a07164132d795872805bfc53f6097d;spdx=MIT \
+    file://pkg/mod/github.com/gobwas/ws@v1.5.0/LICENSE;md5=1d9d717a4f334cf460508e84abffe47a;spdx=MIT \
+    file://pkg/mod/github.com/goccy/go-json@v0.12.0/LICENSE;md5=33a07164132d795872805bfc53f6097d;spdx=MIT \
     file://pkg/mod/github.com/gogo/protobuf@v1.3.2/LICENSE;md5=38be95f95200434dc208e2ee3dab5081;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=939cce1ec101726fa754e698ac871622;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/golang/snappy@v1.0.0/LICENSE;md5=b8b79c7d4cda128290b98c6a21f9aac6;spdx=BSD-3-Clause \
@@ -119,30 +118,29 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/googleapis/gax-go/v2@v2.27.0/LICENSE;md5=0dd48ae8103725bd7b401261520cdfbb;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/gorilla/websocket@v1.5.4-0.20250319132907-e064f32e3674/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/grafana/regexp@v0.0.0-20250905093917-f7b3be9d1853/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.33.0/LICENSE;md5=c510a2a01572b82d27f28fd4d02ca318;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.34.0/LICENSE;md5=c510a2a01572b82d27f28fd4d02ca318;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/hashicorp/errwrap@v1.1.0/LICENSE;md5=b278a92d2c1509760384428817710378;spdx=MPL-2.0 \
     file://pkg/mod/github.com/hashicorp/go-multierror@v1.1.1/LICENSE;md5=d44fdeb607e2d2614db9464dbedd4094;spdx=MPL-2.0 \
     file://pkg/mod/github.com/hashicorp/go-uuid@v1.0.4/LICENSE;md5=e8d427fca48575c51b21437a0d7f5d5f;spdx=MPL-2.0 \
     file://pkg/mod/github.com/inconshreveable/mousetrap@v1.1.0/LICENSE;md5=7ea8c6c3cf90c1ca8494325e32c35579;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jackc/pgpassfile@v1.0.0/LICENSE;md5=ea2961e52eec5b1203f8147a49ef985f;spdx=MIT \
     file://pkg/mod/github.com/jackc/pgservicefile@v0.0.0-20240606120523-5a60cdf6a761/LICENSE;md5=209ee38a480b3726bf58105857868aa4;spdx=MIT \
-    file://pkg/mod/github.com/jackc/pgx/v5@v5.12.0/LICENSE;md5=6d996fb721b0bbe83ef9c55fee3f0c97;spdx=MIT \
-    file://pkg/mod/github.com/jackc/puddle/v2@v2.2.3/LICENSE;md5=bc1309f9a9a1700900dd861e88d22c5f;spdx=MIT \
+    file://pkg/mod/github.com/jackc/pgx/v5@v5.13.0/LICENSE;md5=6d996fb721b0bbe83ef9c55fee3f0c97;spdx=MIT \
+    file://pkg/mod/github.com/jackc/puddle/v2@v2.2.4/LICENSE;md5=bc1309f9a9a1700900dd861e88d22c5f;spdx=MIT \
     file://pkg/mod/github.com/jcmturner/aescts/v2@v2.0.0/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/dnsutils/v2@v2.0.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/gofork@v1.7.6/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/jcmturner/gokrb5/v8@v8.4.4/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/rpc/v2@v2.0.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.8.3/LICENSE;md5=dfa583903393a7d3fef6168e278a58ba;spdx=MIT \
+    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.9.3/LICENSE;md5=dfa583903393a7d3fef6168e278a58ba;spdx=MIT \
     file://pkg/mod/github.com/jessevdk/go-flags@v1.6.1/LICENSE;md5=808b70f61299cac3989a0b3f6162c93d;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/json-iterator/go@v1.1.12/LICENSE;md5=0b69744b481d72d30dbf69f84a451cfd;spdx=MIT \
-    file://pkg/mod/github.com/juju/ratelimit@v1.0.2/LICENSE;md5=2d1c30374313ae40df7772dc92ef9fd5;spdx=LGPL-3.0-only+WITH+LGPL-3.0-linking-exception \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/gzhttp/LICENSE;md5=69b0fc8968f6bb69f0abba8730fddff9;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/internal/snapref/LICENSE;md5=b8b79c7d4cda128290b98c6a21f9aac6;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/snappy/xerial/LICENSE;md5=49edd5648b6349a1af65ea5a69db2753;spdx=MIT \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/zstd/internal/xxhash/LICENSE.txt;md5=802da049c92a99b4387d3f3d91b00fa9;spdx=MIT \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/gzhttp/LICENSE;md5=69b0fc8968f6bb69f0abba8730fddff9;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/internal/snapref/LICENSE;md5=b8b79c7d4cda128290b98c6a21f9aac6;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/snappy/xerial/LICENSE;md5=49edd5648b6349a1af65ea5a69db2753;spdx=MIT \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/zstd/internal/xxhash/LICENSE.txt;md5=802da049c92a99b4387d3f3d91b00fa9;spdx=MIT \
     file://pkg/mod/github.com/klauspost/cpuid/v2@v2.4.2/LICENSE;md5=00d6f962401947482d082858f7ba2ff3;spdx=MIT \
     file://pkg/mod/github.com/klauspost/crc32@v1.3.0/LICENSE;md5=591778525c869cdde0ab5a1bf283cd81;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/klauspost/filepathx@v1.1.1/LICENSE;md5=a53474f96933352d94d2a772684f1f46;spdx=MIT \
@@ -172,10 +170,10 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/minio/dperf@v0.7.1/LICENSE;md5=4ae09d45eac4aa08d013b5f2e01c67f6;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/minio/highwayhash@v1.0.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/minio/kms-go/kes@v0.3.1/LICENSE;md5=4ae09d45eac4aa08d013b5f2e01c67f6;spdx=AGPL-3.0-or-later \
-    file://pkg/mod/github.com/minio/kms-go/kms@v0.7.0/LICENSE;md5=4ae09d45eac4aa08d013b5f2e01c67f6;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/kms-go/kms@v0.7.1-0.20260916110123-d6877299b57c/LICENSE;md5=4ae09d45eac4aa08d013b5f2e01c67f6;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/minio/madmin-go/v3@v3.0.110/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/minio/md5-simd@v1.1.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261025165926-320af050c445/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261201125331-e5ff8843d678/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/minio/mux@v1.10.1/LICENSE;md5=c30eee78985cf2584cded5f89ba3d787;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/minio/pkg/v3@v3.11.0/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/minio/selfupdate@v0.6.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
@@ -185,7 +183,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/minio/sio@v0.5.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/minio/websocket@v1.6.0/LICENSE;md5=c007b54a1743d596f46b2748d9f8c044;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/minio/xxml@v0.0.3/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/minio/zipindex@v0.5.0/GO_LICENSE;md5=3d7ed06383c65a3161b36c6a0b0b98f5;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/minio/zipindex@v0.5.1/GO_LICENSE;md5=3d7ed06383c65a3161b36c6a0b0b98f5;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/mitchellh/go-homedir@v1.1.0/LICENSE;md5=3f7765c3d4f58e1f84c4313cecf0f5bd;spdx=MIT \
     file://pkg/mod/github.com/modern-go/concurrent@v0.0.0-20180306012644-bacd9c7ef1dd/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/modern-go/reflect2@v1.0.3-0.20250322232337-35a7c28c31ee/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
@@ -194,7 +192,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/muesli/reflow@v0.3.0/LICENSE;md5=16f73cc575bd3ae2372e63dcfb76aeba;spdx=MIT \
     file://pkg/mod/github.com/muesli/termenv@v0.16.0/LICENSE;md5=16f73cc575bd3ae2372e63dcfb76aeba;spdx=MIT \
     file://pkg/mod/github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc8b61c822/LICENSE;md5=0c241922fc69330e2e5590de114f3bf5;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/nats-io/nats.go@v1.55.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/nats.go@v1.56.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nkeys@v0.4.17/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nuid@v1.0.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/stan.go@v0.10.4/LICENSE;md5=2b42edef8fa55315f34f2370b4715ca9;spdx=Apache-2.0 \
@@ -202,25 +200,26 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/nsqio/go-nsq@v1.1.0/LICENSE;md5=838c366f69b72c5df05c96dff79b35f2;spdx=MIT \
     file://pkg/mod/github.com/oklog/ulid/v2@v2.1.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/olekukonko/tablewriter@v0.0.5/LICENSE.md;md5=0b3be5790ce7a5a6c959f60a5ce4c138;spdx=MIT \
-    file://pkg/mod/github.com/pgsty/mc@v0.0.0-20261111180825-a37a9f054fba/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
-    file://pkg/mod/github.com/pgsty/silo-console@v0.0.0-20261112031746-0e7953ff59c4/.license.tmpl;md5=827e9e66e41a17097098394f08613ed0;spdx=AGPL-3.0-or-later \
-    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.16.1/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pandatix/go-abnf@v0.5.5/LICENSE;md5=d3af9189e0a449a8402ddf72567f0748;spdx=MIT \
+    file://pkg/mod/github.com/pgsty/mc@v0.0.0-20261205115855-81296ef3fe79/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-console@v0.0.0-20261205125258-4d0ca60d3c24/.license.tmpl;md5=827e9e66e41a17097098394f08613ed0;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.17.0/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/philhofer/fwd@v1.2.1/LICENSE.md;md5=cfd452e4c91aa5191e3af8f3e4b67a9a;spdx=MIT \
-    file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.33/LICENSE;md5=09ece85f3c312a63b522bfc6ebd44943;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.34/LICENSE;md5=09ece85f3c312a63b522bfc6ebd44943;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a4141c/LICENSE;md5=2c6b03e6a9b13bd75b50a8dbeed074da;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/pkg/errors@v0.9.1/LICENSE;md5=6fe682a02df52c6653f33bd0f7126b5a;spdx=BSD-2-Clause \
-    file://pkg/mod/github.com/pkg/sftp@v1.13.12/LICENSE;md5=452fc5cc5a9127a0e828d73423d45035;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/pkg/sftp@v1.13.13/LICENSE;md5=452fc5cc5a9127a0e828d73423d45035;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/pkg/xattr@v0.4.12/LICENSE;md5=4efd8bdbab9cff00dcd75f2c3ee4e190;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/posener/complete@v1.2.3/LICENSE.txt;md5=6778be8533804ed9e25f746e2f0ba0ee;spdx=MIT \
     file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/internal/github.com/golang/gddo/LICENSE;md5=4c728948788b1a02f33ae4e906546eef;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/prometheus/client_model@v0.6.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/prometheus/common@v0.72.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/prometheus/common@v0.74.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/procfs@v0.23.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/prom2json@v1.5.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/prometheus/prometheus@v0.315.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/prometheus/prometheus@v0.316.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/puzpuzpuz/xsync/v3@v3.5.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/rabbitmq/amqp091-go@v1.16.0/LICENSE;md5=a21a066a96199e1d9d1d6c27fa0f655b;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/rabbitmq/amqp091-go@v1.17.0/LICENSE;md5=a21a066a96199e1d9d1d6c27fa0f655b;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/rcrowley/go-metrics@v0.0.0-20250401214520-65e299d6c5c9/LICENSE;md5=1bdf5d819f50f141366dabce3be1460f;spdx=BSD-2-Clause-Views \
     file://pkg/mod/github.com/rivo/uniseg@v0.4.7/LICENSE.txt;md5=4393c339bf180cf6e188b6ea32d8b93c;spdx=MIT \
     file://pkg/mod/github.com/rjeczalik/notify@v0.9.3/LICENSE;md5=5a41e5a7b5e217cf89a431827cb5b6cb;spdx=MIT \
@@ -230,9 +229,6 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/secure-io/sio-go@v0.3.1/LICENSE;md5=aa38a249bb75078740e89ad4b4a8de3c;spdx=MIT \
     file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=ae6de3dee02712a1e55b280671be53bf;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/spiffe/go-spiffe/v2@v2.9.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/tidwall/gjson@v1.20.1/LICENSE;md5=f1ccda76a282fada49760e27335f1c28;spdx=MIT \
-    file://pkg/mod/github.com/tidwall/match@v1.2.0/LICENSE;md5=f1ccda76a282fada49760e27335f1c28;spdx=MIT \
-    file://pkg/mod/github.com/tidwall/pretty@v1.2.2/LICENSE;md5=898bc94f87439245e8cf1c5797098e90;spdx=MIT \
     file://pkg/mod/github.com/tinylib/msgp@v1.6.5/LICENSE;md5=37acb030ba070680be4a9fcb57f2735a;spdx=MIT \
     file://pkg/mod/github.com/tklauser/go-sysconf@v0.4.0/LICENSE;md5=d4eb2084b3083d2c275ec52ef4ba9ac1;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/tklauser/numcpus@v0.12.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
@@ -243,12 +239,12 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/vbauerster/mpb/v8@v8.16.3/UNLICENSE;md5=7246f848faa4e9c9fc0ea91122d6e680;spdx=Unlicense \
     file://pkg/mod/github.com/xdg/scram@v1.0.5/LICENSE;md5=34400b68072d710fecd0a2940a0d1658;spdx=Apache-2.0 \
     file://pkg/mod/github.com/xdg/stringprep@v1.0.3/LICENSE;md5=34400b68072d710fecd0a2940a0d1658;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/xo/terminfo@v1.2.1/LICENSE;md5=61f81b062030209a0f311e1266386524;spdx=MIT \
+    file://pkg/mod/github.com/xo/terminfo@v1.3.1/LICENSE;md5=61f81b062030209a0f311e1266386524;spdx=MIT \
     file://pkg/mod/github.com/zeebo/xxh3@v1.1.0/LICENSE;md5=aaba05447288333a478938c7e45c0cb2;spdx=BSD-2-Clause \
-    file://pkg/mod/go.etcd.io/etcd/api/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
-    file://pkg/mod/go.etcd.io/etcd/client/pkg/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
-    file://pkg/mod/go.etcd.io/etcd/client/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/api/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/pkg/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/go.opentelemetry.io/contrib/detectors/gcp@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0+AND+BSD-3-Clause \
     file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc@v0.72.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0+AND+BSD-3-Clause \
     file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp@v0.72.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0+AND+BSD-3-Clause \
@@ -261,24 +257,25 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/go.uber.org/atomic@v1.12.0/LICENSE.txt;md5=1caee86519456feda989f8a838102b50;spdx=MIT \
     file://pkg/mod/go.uber.org/multierr@v1.11.0/LICENSE.txt;md5=721ac51ede11efb667ff53a866be23c4;spdx=MIT \
     file://pkg/mod/go.uber.org/zap@v1.28.0/LICENSE;md5=a48e22dd4170c1eb095a423a50302852;spdx=MIT \
+    file://pkg/mod/go.yaml.in/yaml/v2@v2.4.5/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/go.yaml.in/yaml/v3@v3.0.6/LICENSE;md5=3c91c17266710e16afdbb2b6d15c761c;spdx=Apache-2.0 \
     file://pkg/mod/goftp.io/server/v2@v2.0.3/LICENSE;md5=f13b0a36d11207262f14b7acef69dc2c;spdx=MIT \
-    file://pkg/mod/golang.org/x/crypto@v0.58.1-0.20261009181718-2f1f834330b2/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/exp@v0.0.0-20261014143641-f0251eb4aa3e/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.59.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/exp@v0.0.0-20261113113407-e3970619a1a4/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.63.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/oauth2@v0.38.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/term@v0.48.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/google.golang.org/api@v0.308.0/LICENSE;md5=a651bb3d8b1c412632e28823bb432b40;spdx=BSD-3-Clause \
-    file://pkg/mod/google.golang.org/api@v0.308.0/internal/third_party/uritemplates/LICENSE;md5=4ee4feb2b545c2231749e5c54ace343e;spdx=BSD-3-Clause \
-    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-20261026165753-2ffab32bce7e/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-20261019180522-ce908d29299b/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/google.golang.org/api@v0.317.0/LICENSE;md5=a651bb3d8b1c412632e28823bb432b40;spdx=BSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.317.0/internal/third_party/uritemplates/LICENSE;md5=4ee4feb2b545c2231749e5c54ace343e;spdx=BSD-3-Clause \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-20261118221215-c8830f628b3f/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-20261118221215-c8830f628b3f/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/google.golang.org/genproto@v0.0.0-20261019180522-ce908d29299b/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/google.golang.org/grpc@v1.85.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=02d4002e9171d41a8fad93aa7faf3956;spdx=BSD-3-Clause \
-    file://pkg/mod/gopkg.in/ini.v1@v1.67.3/LICENSE;md5=4e2a8d8f9935d6a766a5879a77ddc24d;spdx=Apache-2.0 \
+    file://pkg/mod/gopkg.in/ini.v1@v1.68.0/LICENSE;md5=4e2a8d8f9935d6a766a5879a77ddc24d;spdx=Apache-2.0 \
     file://pkg/mod/gopkg.in/yaml.v2@v2.4.0/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
 "
diff --git a/meta-oe/recipes-extended/minio/minio_2026-11-12.bb b/meta-oe/recipes-extended/minio/minio_2026-12-06.bb
similarity index 98%
rename from meta-oe/recipes-extended/minio/minio_2026-11-12.bb
rename to meta-oe/recipes-extended/minio/minio_2026-12-06.bb
index f99501f6d2..2530761076 100644
--- a/meta-oe/recipes-extended/minio/minio_2026-11-12.bb
+++ b/meta-oe/recipes-extended/minio/minio_2026-12-06.bb
@@ -11,7 +11,7 @@ require ${BPN}-licenses.inc
 
 RELEASE_TAG = "RELEASE.${PV}T00-00-00Z"
 SRC_URI = "git://github.com/pgsty/silo.git;protocol=https;branch=main;destsuffix=${GO_SRCURI_DESTSUFFIX};tag=${RELEASE_TAG}"
-SRCREV = "44e848fedf8cec3d8c0da4b1aa8422390a2b7a8b"
+SRCREV = "a8b3e68743afe89e216d5013ad3a5ede4612b540"
 require ${BPN}-go-mods.inc
 
 UPSTREAM_CHECK_GITTAGREGEX = "^RELEASE\.(?P<pver>\d{4}-\d{2}-\d{2})T"
