Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28751.1796028481640504175
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=c+KhxTup;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso4147973a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028481; x=1796633281; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=miA52FQc/egZTBSy7tnU/a9ycR13L1jQWYltRD6fAZ4=;
        b=c+KhxTupXhWUOjRnNeHuxe4SRQXAienRspGPK92f7Do/gcanrg4ctBbzapy6DRkbct
         A6QSHx0wpMEu0r0Xrm2aob728mOCRL8s/rCV3sCEmjBQXYJcZEKRbQLnF1gUHLRj5nLR
         Yo+PH+zQ0X+Eh36ys0Vtc1f+FPmFrpiZ6uzQQtLh4vPrbE7+7erQXWqPeQcPah8izAMV
         NKgSsOoz8ds65Z8COBOY9bR0cPf3aUR7EVZ1oY13J14XykszE0OnnagZButjUuCnLnGn
         TZqkMn5DmJBeCLbQMW+kuppOVqVzizYlL/mvJnIoQeZPHhglNHywVdE83BmWazIVMBYO
         OaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028481; x=1796633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=miA52FQc/egZTBSy7tnU/a9ycR13L1jQWYltRD6fAZ4=;
        b=IRk8MDo3kaJSLbhBKbomjvu5scue/udvtCvrxn4CxiQV5QsRQj433EY4zkJ9UYRnvO
         09QZ7zcXLN/TYFo1hdoyHLXdiVX7aCszxjtT0DzsjxCd8ISCaHqGy2AIJGr2tTtsMx6H
         YbZrM9iK4nHeVsNOWAPkgzi7Vt5GmsYyf3xwEPISwXuNKeQL0iVrN7e6Zn2VMJiUD7Xk
         nK7pb3oWpLRIoRD76WAvKyVv4T+OBPJoOJTQ+0XpkISDP7RRxbzI3QUJZCiiO29qepVL
         dJw8WhQd+hmL7xnP7b/hjAeu6YnwOiQ6Y9YJSGW4mivU+7Mm4WVoG1UB1oodrRByNWEo
         CPVg==
X-Gm-Message-State: APuU4Z/7aDREYwJCgnmPg1aF/GXFKjki5AnF7l3BH5gGbuoJ8QqCJdOQ
	yZm3WSuvl6ouFwG/SsBhnYlHITtNGa6rc5el/MLHpYZUpR5tUgW2xjfYzNmiQaop
X-Gm-Gg: AZFdTZeC2PXQE5xpZhoasHojxX/yWZiJTzA5hx6vAcnNXiOJbVsU0arwqtF613xtAPc
	s7wkKLHvIx1kryPc8Zw0xiE55txrSbpG7IPLxv0I8Ov3GpiZZNJvKxKAovFJuNdQF2d4UnfyEj5
	6hGSB4mC8DNK8b3DnmMgdHgUJrtPIBtUucDKFqtaZ91KlADktOjdQ/deYvaLEHmVthtvuVeF26H
	ud0JhtZOf8avf5KhjkUxgTvG/xgUbn9t5YPks3IGDC6pGfMA9bLkkZPw8yxT8BdLJKvJYD4mTPq
	gAhcxWJT3pNnnZi/CNRQ+4iq+ok0VIiLwWWWLTiBvyQFCmbn9wXW448YIpQUk9FV2Kf3CtQVtvQ
	ByXV4HbHGWIiJBTzBRIMEAyCpCevJx5xB32oUFLC20gY/qN9zwxDdWJzu0++CX+AYsBJGGTC6JN
	ig5LzjnwcbrCBbR3YJKMqW/mDgoZG4NyHrJ0dieps+wDIvTDpf1y9HmivKDdyOMqlYgYR2Ntg0J
	F3WsWBLOJ28lV/VNxUiLYKxaluVkyW1rsd4t7vINEPUj+FMnkyqsTbxtz9IbzdSZZRRxj+9Mu77
	hQpMNFO9Wq9ZHO51lkROkLzl0MXdSseoRUZsaqvLmIa74795+GDR1hr29PSWot1ev30q2aOI8Pp
	2ejg1J+4v4mLBWtvCuBjJk4lPim0V21DHyBC467C//4nlt3H4Tv1AHjTQMCwEC+84LzCCpAYTWc
	JXV660mtaqt1yS9miD+M5lMS+xa9DoeANVadDEwQdTylAwp8nRSdbv/eUl4j3kK7N87j5bQlaGQ
	0HaNYojekI8ELahoUiMLlZsniusNM7GwP5RiHg60Vd7tmYOFn2INGBvJf0NJ95VDaQwe9yIOEfh
	KOivdl6d+VqVYwwMbwLtvkwJUQ==
X-Received: by 2002:a05:6300:68c2:20b0:408:e99c:f59d with SMTP id adf61e73a8af0-408e99cf5e8mr12162258637.9.1796028479391;
        Mon, 30 Nov 2026 00:47:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 71/72] influxdb: upgrade 1.8.10 -> 1.13.2
Date: Mon, 30 Nov 2026 00:46:42 -0800
Message-ID: <20261130084643.1500716-72-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133509
Content-Type: text/plain; charset="utf-8"

Notable changes in the 1.x series since 1.8.10:
- influxd links the Rust core of Flux (libflux) through cgo; it is
  built by the new libflux recipe.
- 1.13.1: mTLS for the HTTP, OpenTSDB and subscriber services with
  certificate reload on SIGHUP, adaptive TSI series-id-set cache sizing,
  a hardening-enabled option that restricts Flux HTTP requests to public
  addresses (SSRF), gzip level for influxd backup, partial SHOW
  MEASUREMENTS results and per-user query/write statistics.
- 1.13.2: fixes an unimplemented interface member; built with Go 1.26.
- Many TSI, storage engine and security fixes in 1.11 and 1.12.

Recipe changes:
- Build the v1.13.2 tag on the 1.13 branch.
- Drop both patches; go.mod already has xxhash v2 and a newer x/term.
- Regenerate the go-mods and licenses includes with go-mod-update-modules,
  and resolve the licenses it could not identify from their texts.
  LICENSE no longer uses the old GO_MOD_LICENSES variable.
- Install the systemd unit and start script from their new location
  under .circleci/packages and remove .circleci from the -dev source copy
  afterwards; upstream no longer ships a logrotate file.
- Set GO_LINKSHARED =3D "": linking influxd with -linkshared fails with
  "cannot target DYNIMPORT sym in section-relative reloc".

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-dbs/influxdb/influxdb-go-mods.inc | 959 ++++++++++++++++--
 .../influxdb/influxdb-licenses.inc            | 223 +++-
 ...1.2-xxhash-to-fix-build-with-go-1.17.patch |  39 -
 ...e-for-mips-ispeed-ospeed-termios-abs.patch |  31 -
 ...{influxdb_1.8.10.bb =3D> influxdb_1.13.2.bb} |  40 +-
 5 files changed, 1096 insertions(+), 196 deletions(-)
 delete mode 100644 meta-oe/recipes-dbs/influxdb/influxdb/0001-Use-v2.1.2-x=
xhash-to-fix-build-with-go-1.17.patch
 delete mode 100644 meta-oe/recipes-dbs/influxdb/influxdb/0001-patch-term-m=
odule-for-mips-ispeed-ospeed-termios-abs.patch
 rename meta-oe/recipes-dbs/influxdb/{influxdb_1.8.10.bb =3D> influxdb_1.13=
.2.bb} (57%)

diff --git a/meta-oe/recipes-dbs/influxdb/influxdb-go-mods.inc b/meta-oe/re=
cipes-dbs/influxdb/influxdb-go-mods.inc
index e151404cbf..121e4a0e12 100644
--- a/meta-oe/recipes-dbs/influxdb/influxdb-go-mods.inc
+++ b/meta-oe/recipes-dbs/influxdb/influxdb-go-mods.inc
@@ -1,4 +1,12 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
 SRC_URI +=3D "\
+    gomod://cel.dev/expr;version=3Dv0.25.1;sha256sum=3D12652bea2461aa29004=
d23052d3a08cb5911ab0a652469ef5da6efb37c12ee87 \
+    gomod://cloud.google.com/go;version=3Dv0.121.0;sha256sum=3Db21cc2760f7=
d9dbea1dcb59f1f07f573becf0dfccea034971574b050932b9da4 \
     gomod://cloud.google.com/go;version=3Dv0.26.0;mod=3D1;sha256sum=3D2218=
a34f20b971bc195216d4195f57520a2acbd85de7fc31acfc440266704c11 \
     gomod://cloud.google.com/go;version=3Dv0.34.0;mod=3D1;sha256sum=3D2218=
a34f20b971bc195216d4195f57520a2acbd85de7fc31acfc440266704c11 \
     gomod://cloud.google.com/go;version=3Dv0.38.0;mod=3D1;sha256sum=3D2115=
5eedc3e4c7a09c719ce23c703fbf14c34aca42ed00dc08774de6ebbe8007 \
@@ -8,200 +16,827 @@ SRC_URI +=3D "\
     gomod://cloud.google.com/go;version=3Dv0.45.1;mod=3D1;sha256sum=3Df28e=
a146073455ff066562f179cb4c72b25af2184426ddcf3bfb1af124776ddc \
     gomod://cloud.google.com/go;version=3Dv0.46.3;mod=3D1;sha256sum=3D64f2=
031d564d3d50eb8773e3866b24e0a091a786e23896e39478ce707d2548e0 \
     gomod://cloud.google.com/go;version=3Dv0.50.0;mod=3D1;sha256sum=3Df710=
997b557b3134858e81f67e2e35f1b2e0778bcad832e91e6bd42c04a7f5b7 \
-    gomod://cloud.google.com/go;version=3Dv0.51.0;sha256sum=3Dba38c6913a7e=
daa1fec645b89eb8a6d14e16b15ff7429baf75b58cd748daee11 \
+    gomod://cloud.google.com/go;version=3Dv0.51.0;mod=3D1;sha256sum=3D414e=
2c698dbba12937c6a89528da15d637c21bcc30a54979c08d803e8020bf69 \
+    gomod://cloud.google.com/go;version=3Dv0.52.0;mod=3D1;sha256sum=3Ddde7=
2a3986639abe9a06553cf5400b218c526848b67a9dc195c4e5adc2d59f58 \
+    gomod://cloud.google.com/go;version=3Dv0.53.0;mod=3D1;sha256sum=3D0d32=
083811468d566c728b2e653a37f94ec5cff6d78f7c49b6fa7c9ad28a48c0 \
+    gomod://cloud.google.com/go;version=3Dv0.56.0;mod=3D1;sha256sum=3D4080=
1ced22d8fdc1171a93c7cf5c079aea213025b7551868b8f7df6e4fbc2f78 \
+    gomod://cloud.google.com/go/auth;version=3Dv0.16.0;sha256sum=3D4f1e639=
b7506a95b2d336869118e43b1bc527d954a6b5de87eb456976bcf27e2 \
+    gomod://cloud.google.com/go/auth/oauth2adapt;version=3Dv0.2.8;sha256su=
m=3D4cd64264bafc4dd05f645452d6e1485adf92309130bd82b4c595db10cd534963 \
     gomod://cloud.google.com/go/bigquery;version=3Dv1.0.1;mod=3D1;sha256su=
m=3D9922124dda0e269efc15364ea263bf99a420b1a7363871007eb1cbc2d1b1dc7c \
     gomod://cloud.google.com/go/bigquery;version=3Dv1.3.0;mod=3D1;sha256su=
m=3Df92395d952ec23b089398afb97a3d46faed20ed75ba34541884371487b8cb221 \
-    gomod://cloud.google.com/go/bigtable;version=3Dv1.2.0;sha256sum=3D90b6=
5a7512757a564edeb57cfb52cb827ee95ff5d372eeeee57cbb89c4e7231e \
+    gomod://cloud.google.com/go/bigquery;version=3Dv1.4.0;mod=3D1;sha256su=
m=3D7c867975b1cfc061d88569880fc83dcf86b222ef12baef3d0b160f68bd79e054 \
+    gomod://cloud.google.com/go/bigquery;version=3Dv1.66.2;sha256sum=3D748=
e90205d136b5b5df1c9649059c0f0ac160b900497459d6abbf2a5637d9f7b \
+    gomod://cloud.google.com/go/bigtable;version=3Dv1.2.0;mod=3D1;sha256su=
m=3D5a53c9255a4ee6a86924cfcd21e083f6b176cdc49ea8f5d14f71c6be951a11da \
+    gomod://cloud.google.com/go/bigtable;version=3Dv1.35.0;sha256sum=3D91f=
a35edc936907d36331bf86d33d4b2dfc691e3f833a07edb43fa42f5795a56 \
+    gomod://cloud.google.com/go/compute/metadata;version=3Dv0.9.0;sha256su=
m=3Df97e35d1c96239b8574054a77e312c95d2c82a89c21daf46ffeaea6d5fc59eca \
     gomod://cloud.google.com/go/datastore;version=3Dv1.0.0;mod=3D1;sha256s=
um=3D034c52fb5392837f8db275485fb0e95d10e6cd2530dd3cb673d7d3509e16b2e6 \
+    gomod://cloud.google.com/go/datastore;version=3Dv1.1.0;mod=3D1;sha256s=
um=3D623fca78549ba43b9ce5d1ed4eb1e28dc89328fa7133979405ee309dbd2db7c0 \
+    gomod://cloud.google.com/go/iam;version=3Dv1.5.0;sha256sum=3D4d0c80cae=
20005a2beccf5ed7fbe4b938e73927f91ee141ecf11607c3e9d72e0 \
+    gomod://cloud.google.com/go/longrunning;version=3Dv0.6.6;sha256sum=3Da=
6567373553e75e7cffb28ef455b328708c0a03a4a98d7826bc357c2a5b339cf \
+    gomod://cloud.google.com/go/monitoring;version=3Dv1.24.0;sha256sum=3D2=
6768cb7a2b43c3978b1a6c55bc7347767e10de4187e1a241cadde95b3bc58ec \
     gomod://cloud.google.com/go/pubsub;version=3Dv1.0.1;mod=3D1;sha256sum=
=3D481fb7960d80b38b317af6c8ad838987218a7f2980d91b42f6c7e1668860cc49 \
     gomod://cloud.google.com/go/pubsub;version=3Dv1.1.0;mod=3D1;sha256sum=
=3Dad12956be8e71bfd2c5d98f9fd01350078663af746037c931189817a14aee368 \
+    gomod://cloud.google.com/go/pubsub;version=3Dv1.2.0;mod=3D1;sha256sum=
=3D399c1f276d8ffed9e0148ba2b1f93c9c42b515d40b8535d44be4a3762421701e \
     gomod://cloud.google.com/go/storage;version=3Dv1.0.0;mod=3D1;sha256sum=
=3Da34b5cd9695eab34b01f87f2d9de3a05d0f47dfb2bc123092dd4510c9ec71215 \
     gomod://cloud.google.com/go/storage;version=3Dv1.5.0;mod=3D1;sha256sum=
=3Dd7a134aaa1077c33a4bbd57a912e50e148e4d00029668c096aef4664e801f25b \
+    gomod://cloud.google.com/go/storage;version=3Dv1.6.0;mod=3D1;sha256sum=
=3D2f2a844d4cf3743032534e108615ecf9648e6d9021cd7ade1be851593a4d76e2 \
     gomod://collectd.org;version=3Dv0.3.0;sha256sum=3D18974a8911a7e89cdeb3=
5f25daddf37eb5026fd42a54a4116fa0fd5af457ae4c \
     gomod://dmitri.shuralyov.com/gpu/mtl;version=3Dv0.0.0-20190408044501-6=
66a987793e9;mod=3D1;sha256sum=3Dfac4c5d8f682f9ec97721b2fc9fd53062ab170b2d2b=
7fab8ffc10ae183a1951e \
-    gomod://github.com/BurntSushi/toml;version=3Dv0.3.1;sha256sum=3D815c6e=
594745f2d8842ff9a4b0569c6695e6cdfd5e07e5b3d98d06b72ca41e3c \
+    gomod://filippo.io/edwards25519;version=3Dv1.1.1;sha256sum=3D7e620dc84=
053ca8bf68180bbeada20ff586b1b9ebd8398039a5f7d5da17d3bb3 \
+    gomod://github.com/99designs/go-keychain;version=3Dv0.0.0-201910080502=
51-8e49817e8af4;mod=3D1;sha256sum=3D60d6e53377c4341cf21e4bf312f975abf8d0b4e=
364b480b44e8c94487755ae95 \
+    gomod://github.com/99designs/keyring;version=3Dv1.2.2;mod=3D1;sha256su=
m=3Da464efcfd78de076198c0f39a2c981bd22cddbee74fbbe5b1310d0327e4372f1 \
+    gomod://github.com/Azure/azure-sdk-for-go;version=3Dv41.3.0+incompatib=
le;mod=3D1;sha256sum=3Da78d7cbf692d1dae9991790e02028dc4986614ed9927eb33143f=
402786b8a1d3 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/azcore;version=3Dv1.21.0=
;sha256sum=3D763cf24cc12852b7bab952ac524a30bc7a6047ce6c446397a5b85234f72fcc=
c2 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/azidentity;version=3Dv1.=
13.1;sha256sum=3D98012cfee26379a030c430ee2218c396201a9f9a35f17867c6f5c8a7cb=
6839a5 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/internal;version=3Dv1.11=
.2;sha256sum=3D88c28c7f95f1ab392d5bf5e98569b30b834721978e2d7d4dc2eed1bc08f6=
f4e8 \
+    gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/azblob;version=
=3Dv1.3.2;sha256sum=3D649f5ad61885c7f242a5e4a43ad36a696095693baf01565a02d52=
6a0b9ebe80e \
+    gomod://github.com/Azure/go-autorest/autorest;version=3Dv0.10.0;mod=3D=
1;sha256sum=3D72240c587357492655e5fa0169ad88c8387d7cbc55d936429f2b392d8c958=
08d \
+    gomod://github.com/Azure/go-autorest/autorest;version=3Dv0.9.0;mod=3D1=
;sha256sum=3D04d867b7c6ea1f0578251da7aff5bd85eff4b2b16b75e24fb0f6b5bfc706a5=
be \
+    gomod://github.com/Azure/go-autorest/autorest/adal;version=3Dv0.5.0;mo=
d=3D1;sha256sum=3D377ced2eaad7dea0c83c03e9b9a45aa658186e06aecb4693c662e5062=
508e64f \
+    gomod://github.com/Azure/go-autorest/autorest/adal;version=3Dv0.8.2;mo=
d=3D1;sha256sum=3D7643e3435c0d19d2de0dfe6252e7eb78a0af21ab72b72d1ce4fb0d7d1=
99f3e62 \
+    gomod://github.com/Azure/go-autorest/autorest/adal;version=3Dv0.8.3;mo=
d=3D1;sha256sum=3D7643e3435c0d19d2de0dfe6252e7eb78a0af21ab72b72d1ce4fb0d7d1=
99f3e62 \
+    gomod://github.com/Azure/go-autorest/autorest/date;version=3Dv0.1.0;mo=
d=3D1;sha256sum=3D6075983a0f81ce24c0a701131c824b5932f43451984786cd9df964535=
a1e0406 \
+    gomod://github.com/Azure/go-autorest/autorest/date;version=3Dv0.2.0;mo=
d=3D1;sha256sum=3D6fb2fb94f1a9cb9359a1f7748a524dc63ddba054e5901fdb68f3a0bad=
18d0b68 \
+    gomod://github.com/Azure/go-autorest/autorest/mocks;version=3Dv0.1.0;m=
od=3D1;sha256sum=3D2060210371241d562bafc465d1a37c42f069161c959b734b76465731=
3942a764 \
+    gomod://github.com/Azure/go-autorest/autorest/mocks;version=3Dv0.2.0;m=
od=3D1;sha256sum=3D2060210371241d562bafc465d1a37c42f069161c959b734b76465731=
3942a764 \
+    gomod://github.com/Azure/go-autorest/autorest/mocks;version=3Dv0.3.0;m=
od=3D1;sha256sum=3D2e1229553fa7cc6ae0ec083dc2582ad2308a5bafbb46f0d69412883d=
5c50f93a \
+    gomod://github.com/Azure/go-autorest/autorest/to;version=3Dv0.3.0;mod=
=3D1;sha256sum=3D3e7a9d10ba663966e2c93e77b2256a3dfd95a9bfdbc21f5bc36aa109c7=
bbc849 \
+    gomod://github.com/Azure/go-autorest/autorest/validation;version=3Dv0.=
2.0;mod=3D1;sha256sum=3D09890f34205600ee173ec5416a15b6a5f2962a31db1a0a9933c=
b645f01fe5e58 \
+    gomod://github.com/Azure/go-autorest/logger;version=3Dv0.1.0;mod=3D1;s=
ha256sum=3D3dee4ca609250a52f227690597c50167e2fa65b5dbd2dd915398fb7ae8cea898=
 \
+    gomod://github.com/Azure/go-autorest/tracing;version=3Dv0.5.0;mod=3D1;=
sha256sum=3Db84c74b9bdeb56221788152932f7c554796eafa6f393556ee5dd09f1bb070e4=
2 \
+    gomod://github.com/AzureAD/microsoft-authentication-library-for-go;ver=
sion=3Dv1.6.0;sha256sum=3Db5bd3c20f1152ee71546ed7d11466878f85cef9dee35b47ad=
6218e621d9cc4dc \
+    gomod://github.com/BurntSushi/toml;version=3Dv0.3.1;mod=3D1;sha256sum=
=3D28021b4180a59c3993607a95b18e230dd0bc6bea5242ffe8ea8bbfb4f4f7b4d7 \
+    gomod://github.com/BurntSushi/toml;version=3Dv1.4.0;sha256sum=3Dd9274d=
5bffdb7ff09889055b42d9e123783565ee776d63a7315219ec15a98276 \
     gomod://github.com/BurntSushi/xgb;version=3Dv0.0.0-20160522181843-27f1=
22750802;mod=3D1;sha256sum=3D96ebde202b092f6f4d1f3930bc07cf18a5699998ddea51=
b94fe858113b29a8d8 \
     gomod://github.com/DATA-DOG/go-sqlmock;version=3Dv1.3.3;mod=3D1;sha256=
sum=3D00e8125ff56d73bc6bf8e38cda57c149409941b2241d5062c9a381aab7831169 \
-    gomod://github.com/Masterminds/goutils;version=3Dv1.1.1;mod=3D1;sha256=
sum=3D4efa82512d1b88c438c122671324c4b968b5a55af04388c7bcf100a6c4b1974d \
+    gomod://github.com/DATA-DOG/go-sqlmock;version=3Dv1.4.1;sha256sum=3Dfe=
11397cc3551d3d4b015f2759862ce980d9930b3d807f8375a89b5180ae9f8e \
+    gomod://github.com/DataDog/datadog-go;version=3Dv3.2.0+incompatible;mo=
d=3D1;sha256sum=3D5deca8a8fe39c63aba49666bc8ed0e86f6099bacd09766ecf0741e13f=
edc58a3 \
+    gomod://github.com/JohnCGriffin/overflow;version=3Dv0.0.0-202110192000=
55-46fa312c352c;mod=3D1;sha256sum=3D5a00241170d04d21d338e30c40e35a68b87de8e=
642cde94b9fd05e2f7ddcf73c \
+    gomod://github.com/Knetic/govaluate;version=3Dv3.0.1-0.20171022003610-=
9aa49832a739+incompatible;mod=3D1;sha256sum=3D899f4687f5cc79342b7506d4fb4ea=
25894ce3498b243527b100f7bac1e06974d \
     gomod://github.com/Masterminds/semver;version=3Dv1.4.2;mod=3D1;sha256s=
um=3D605d713a315efd052466e8bd9da87300a99467ca3dd100ff1420d1b11ef9cb2e \
-    gomod://github.com/Masterminds/semver;version=3Dv1.5.0;mod=3D1;sha256s=
um=3D605d713a315efd052466e8bd9da87300a99467ca3dd100ff1420d1b11ef9cb2e \
-    gomod://github.com/Masterminds/sprig;version=3Dv2.22.0+incompatible;mo=
d=3D1;sha256sum=3D017f8af3e32471252c43d9b9059d7167c08359a550f167843ff26b2dc=
15d8df4 \
+    gomod://github.com/Masterminds/semver/v3;version=3Dv3.3.1;mod=3D1;sha2=
56sum=3D7462a48cd90958d6fc79f674abb7ec89fa477a1cf4f292994ecb72a043c57d03 \
+    gomod://github.com/Masterminds/sprig;version=3Dv2.16.0+incompatible;mo=
d=3D1;sha256sum=3D017f8af3e32471252c43d9b9059d7167c08359a550f167843ff26b2dc=
15d8df4 \
+    gomod://github.com/NYTimes/gziphandler;version=3Dv0.0.0-20170623195520=
-56545f4a5d46;mod=3D1;sha256sum=3Dde20b164cd2fb554eebe0cb408112134eb936a423=
c460d83bb21adbe894bbc9a \
     gomod://github.com/OneOfOne/xxhash;version=3Dv1.2.2;mod=3D1;sha256sum=
=3D97b65e32b325125aebe8c37c28709e308c5a1c664e1a77ddf7c4b1b0b96d773b \
+    gomod://github.com/PuerkitoBio/purell;version=3Dv1.0.0;mod=3D1;sha256s=
um=3De3198936fc76b8ca0f2d45ebe2f481d9309b1e52f23aad4d0161ea148baa9fe2 \
+    gomod://github.com/PuerkitoBio/purell;version=3Dv1.1.0;mod=3D1;sha256s=
um=3De3198936fc76b8ca0f2d45ebe2f481d9309b1e52f23aad4d0161ea148baa9fe2 \
+    gomod://github.com/PuerkitoBio/purell;version=3Dv1.1.1;mod=3D1;sha256s=
um=3De3198936fc76b8ca0f2d45ebe2f481d9309b1e52f23aad4d0161ea148baa9fe2 \
+    gomod://github.com/PuerkitoBio/urlesc;version=3Dv0.0.0-20160726150825-=
5bd2802263f2;mod=3D1;sha256sum=3Dd05a76d35350c47ddd6fe7c253c99cc8ace5af5ac2=
03cfe005520b329fd3148e \
+    gomod://github.com/PuerkitoBio/urlesc;version=3Dv0.0.0-20170810143723-=
de5bf2ad4578;mod=3D1;sha256sum=3Dd05a76d35350c47ddd6fe7c253c99cc8ace5af5ac2=
03cfe005520b329fd3148e \
+    gomod://github.com/SAP/go-hdb;version=3Dv1.15.2;sha256sum=3Dca0f637341=
7f087de8ccc1f63437acdce1baedf8531a974e97709ae281b07d33 \
+    gomod://github.com/Shopify/sarama;version=3Dv1.19.0;mod=3D1;sha256sum=
=3D37e33edd7b119a0dae8785a69abd9c7d4279c257192c41b1ec5dfe23bf1754f0 \
+    gomod://github.com/Shopify/toxiproxy;version=3Dv2.1.4+incompatible;mod=
=3D1;sha256sum=3D56327a2121672aea72d644ac7e625e7fa99f48435e53f12b08508813cc=
f89f45 \
+    gomod://github.com/VividCortex/gohistogram;version=3Dv1.0.0;mod=3D1;sh=
a256sum=3D892874a2329b50f1e53d525b0a45172bc7912876246482a1315ecb7d77587dbd \
+    gomod://github.com/afex/hystrix-go;version=3Dv0.0.0-20180502004556-fa1=
af6a1f4f5;mod=3D1;sha256sum=3D72d80527e8a9d5f8049fd78019a7697d46085b10629a4=
cbfa92c5bb0bc39aadb \
+    gomod://github.com/agnivade/levenshtein;version=3Dv1.0.1;mod=3D1;sha25=
6sum=3D77fea8b946bdc93d2e5a54e60911bbb05148e0941c9bc5f992ab2ca9d8ad1721 \
     gomod://github.com/ajstarks/svgo;version=3Dv0.0.0-20180226025133-644b8=
db467af;mod=3D1;sha256sum=3Db1bd5b7c4211b630297aa62c55249c9ddd3b68e0c7b4a2c=
ce2d13cf79e4bcaa6 \
     gomod://github.com/alecthomas/template;version=3Dv0.0.0-20160405071501=
-a0175ee3bccc;mod=3D1;sha256sum=3Dc02193cdaff23f70224597390832f568250af384f=
98dc4378aeb5bf8fec690fc \
+    gomod://github.com/alecthomas/template;version=3Dv0.0.0-20190718012654=
-fb15b899a751;mod=3D1;sha256sum=3Dc02193cdaff23f70224597390832f568250af384f=
98dc4378aeb5bf8fec690fc \
     gomod://github.com/alecthomas/units;version=3Dv0.0.0-20151022065526-2e=
fee857e7cf;mod=3D1;sha256sum=3D3827e93d732af56cc9c1a033f29599c1397330de452b=
b51663d9891c79982f50 \
-    gomod://github.com/andreyvit/diff;version=3Dv0.0.0-20170406064948-c7f1=
8ee00883;mod=3D1;sha256sum=3D879be5498c39a57e4e344d3975351d8f859383f4b6c93e=
aa4c4e91bdd75ee3f5 \
-    gomod://github.com/apache/arrow/go/arrow;version=3Dv0.0.0-201910241318=
54-af6fa24be0db;sha256sum=3D4bd8443c24bc06843c0270df4f08f98b3eee6116604ff16=
d14dce34b242783cf \
-    gomod://github.com/benbjohnson/tmpl;version=3Dv1.1.0;mod=3D1;sha256sum=
=3De888691d1675c709727ca17989a8f99a72f60d3aa65c8b0843ecf032d76537d2 \
+    gomod://github.com/alecthomas/units;version=3Dv0.0.0-20190717042225-c3=
de453c63f4;mod=3D1;sha256sum=3D3827e93d732af56cc9c1a033f29599c1397330de452b=
b51663d9891c79982f50 \
+    gomod://github.com/alecthomas/units;version=3Dv0.0.0-20190924025748-f6=
5c72e2690d;mod=3D1;sha256sum=3D2e6ccd14b325b93d0d58e43a780fcc1523b9cd6f6654=
9ff4cc284fe6d210869c \
+    gomod://github.com/andreyvit/diff;version=3Dv0.0.0-20170406064948-c7f1=
8ee00883;sha256sum=3Dd39614ff930006640ec15865bca0bb6bf8e1ed145bccf30bab08b8=
8c1d90f670 \
+    gomod://github.com/andybalholm/brotli;version=3Dv1.2.0;mod=3D1;sha256s=
um=3D9836ed7059e6b6be9d42e666c866deea8646d5815216fcf6216966074744cb1f \
+    gomod://github.com/antihax/optional;version=3Dv0.0.0-20180407024304-ca=
021399b1a6;mod=3D1;sha256sum=3D1cca4e3d94620fcc61d09c9f87a60bce0e0dcb80be57=
2f4b189140adb95a70d8 \
+    gomod://github.com/antihax/optional;version=3Dv1.0.0;mod=3D1;sha256sum=
=3Dd2c22137f5621027f874b122546cf1587229df8618f9615ba9fe4e630e280beb \
+    gomod://github.com/aokoli/goutils;version=3Dv1.0.1;mod=3D1;sha256sum=
=3D4b1c709e3a5c84b2cc49975e4ab92568c3823e32503341711e4cc21aa2ca028c \
+    gomod://github.com/apache/arrow/go/arrow;version=3Dv0.0.0-201910241318=
54-af6fa24be0db;mod=3D1;sha256sum=3D93d907944519f788c8b42b0cd3890f183df14a7=
0798849fbcee34c3e4cc39486 \
+    gomod://github.com/apache/arrow/go/v15;version=3Dv15.0.2;sha256sum=3D8=
7b75aac27b395f651f232b4b89c184a6ab23a65596acc46b4efacb116f98adf \
+    gomod://github.com/apache/arrow/go/v16;version=3Dv16.1.0;mod=3D1;sha25=
6sum=3Da788ae8ea84f3f19d762955157df3e8f539a5e4e0a3c56098e4a7de3363465fc \
+    gomod://github.com/apache/arrow-go/v18;version=3Dv18.4.0;sha256sum=3Df=
946dd9d175c59f1f570d69ba1352867c9d96ff51446542fe375a744bd4f292b \
+    gomod://github.com/apache/thrift;version=3Dv0.12.0;mod=3D1;sha256sum=
=3D2e8135cd64ecbe21fb03de7581d6d905c3aa674297cbb104106141dc7377bf5c \
+    gomod://github.com/apache/thrift;version=3Dv0.13.0;mod=3D1;sha256sum=
=3D2e8135cd64ecbe21fb03de7581d6d905c3aa674297cbb104106141dc7377bf5c \
+    gomod://github.com/apache/thrift;version=3Dv0.22.0;mod=3D1;sha256sum=
=3Dc1c828d4380178a2152c72aad0e464e31dbae797b1d252cc4a435286aecd5f64 \
+    gomod://github.com/armon/circbuf;version=3Dv0.0.0-20150827004946-bbbad=
097214e;mod=3D1;sha256sum=3D2422a1e1f3bb9468429f36e06bce454781336a4097262f7=
4f5dda5a754e9be78 \
+    gomod://github.com/armon/go-metrics;version=3Dv0.0.0-20180917152333-f0=
300d1749da;mod=3D1;sha256sum=3Dcb8265b0849445b145451e6f128ff289359f6fa6b33f=
855244d0faada87bdeeb \
+    gomod://github.com/armon/go-metrics;version=3Dv0.3.3;mod=3D1;sha256sum=
=3Dd4ff3bbf71086c1a31a036203bbca18df4bdca12d56b8f4aac055c0c31ad9106 \
+    gomod://github.com/armon/go-radix;version=3Dv0.0.0-20180808171621-7fdd=
fc383310;mod=3D1;sha256sum=3D2dcdaf62ec29f7afa0d38534d48f5a97fa3e027343b0f8=
bf661aedb710214fd6 \
+    gomod://github.com/aryann/difflib;version=3Dv0.0.0-20170710044230-e206=
f873d14a;mod=3D1;sha256sum=3Dce30f4f19e6589bc456d7ffd3e512a41ce5e83d630f00d=
53debfc2f50d58a77b \
+    gomod://github.com/asaskevich/govalidator;version=3Dv0.0.0-20180720115=
003-f9ffefc3facf;mod=3D1;sha256sum=3D6931d37930dbbc51ea9e8bc3c05562e7ff0e87=
b37ba45cc8b8b69328e73019db \
+    gomod://github.com/asaskevich/govalidator;version=3Dv0.0.0-20190424111=
038-f61b66f89f4a;mod=3D1;sha256sum=3D6931d37930dbbc51ea9e8bc3c05562e7ff0e87=
b37ba45cc8b8b69328e73019db \
+    gomod://github.com/asaskevich/govalidator;version=3Dv0.0.0-20200108200=
545-475eaeb16496;mod=3D1;sha256sum=3D613922b96273f5123c6a30498ebfc93e28c9ee=
2fdbb13a31177c6147eeff3482 \
+    gomod://github.com/aws/aws-lambda-go;version=3Dv1.13.3;mod=3D1;sha256s=
um=3D95405c85dc7dce0d6fd78139359778185ed0e102a70ede9a68bd66dedaf34fe6 \
+    gomod://github.com/aws/aws-sdk-go;version=3Dv1.27.0;mod=3D1;sha256sum=
=3Dccd19ae88986dbfe52e2aea68913d8b622b38b71d570da7c4dbf2c76f0cdb904 \
+    gomod://github.com/aws/aws-sdk-go;version=3Dv1.30.12;mod=3D1;sha256sum=
=3Dd78f72c70745bcbf5cef2e9f543743d006589f51119c8c61da89b89161ec707f \
+    gomod://github.com/aws/aws-sdk-go-v2;version=3Dv0.18.0;mod=3D1;sha256s=
um=3D3b96452f3d5a4c4f666dff0d1743ecb38ec4c89ee5e59aec8a255e285d6c352b \
+    gomod://github.com/aws/aws-sdk-go-v2;version=3Dv1.41.4;sha256sum=3D584=
f71074c169439fb140d3dd58d9ba77df2d51a8d807a974b1f992cd2e7c51f \
+    gomod://github.com/aws/aws-sdk-go-v2/aws/protocol/eventstream;version=
=3Dv1.6.2;sha256sum=3De3659f1b7817708d45416ca52eef5a40339bbb063aa7ba1c9f831=
15ff219cec1 \
+    gomod://github.com/aws/aws-sdk-go-v2/config;version=3Dv1.32.12;sha256s=
um=3D8a049a414b7f75e631e185d858fa6d45aea11e05c539120d58a1646f73920ab7 \
+    gomod://github.com/aws/aws-sdk-go-v2/credentials;version=3Dv1.19.12;sh=
a256sum=3D6dd37115d8f9d5b7c244cc402ba68a60ee8d29ba32752f2af6a4efae36faaddd \
+    gomod://github.com/aws/aws-sdk-go-v2/feature/ec2/imds;version=3Dv1.18.=
20;sha256sum=3De5a7871e5f41eb3afeb62a563028b2f36b1a7008bfe77c721d7093f0861e=
bc26 \
+    gomod://github.com/aws/aws-sdk-go-v2/feature/s3/manager;version=3Dv1.1=
6.22;sha256sum=3Dae31c77e051f95b175d77036a6e6a324f2471fe69e31d54d545c98c1e0=
aaaf78 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/configsources;version=3D=
v1.4.20;sha256sum=3De8323d1d82f4a1c8cd2707e73865be8a76b6ed015afe4d620705920=
1facc9255 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/endpoints/v2;version=3Dv=
2.7.20;sha256sum=3Df3fb65a40cb73712564c53e4b4735040b405dae0915ec25a9e4f2e17=
2c660b05 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/ini;version=3Dv1.8.6;sha=
256sum=3D6b9c292ffe13c666c320ef442ab9840390a10aec8518c18c0cf95de2d7d5c4da \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/v4a;version=3Dv1.3.8;sha=
256sum=3Dd8f1b72fbf2aaef404b87206670b554317d94f466689017da82f7856aed399d4 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/athena;version=3Dv1.57.3;=
sha256sum=3De68f2d0b48af087b5979461050a66fc8c7b5e75d40b32384e6e798377b918b5=
0 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding;=
version=3Dv1.13.7;sha256sum=3D558754d94ba1c0cafd668d578e619e7bc4d1c5e70244e=
a467fbd7f9050c0adda \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/checksum;version=
=3Dv1.3.10;sha256sum=3Dfefb8b3c2dc0a57862273feb2c0cb2e82460776a162353077fc2=
00d6ce933ff3 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/presigned-url;ve=
rsion=3Dv1.13.20;sha256sum=3D0a4464f36b97741ad45a4d79226339ff1cedf5a0af875b=
1279307551343e7900 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/s3shared;version=
=3Dv1.17.8;sha256sum=3D7b4d5304aca1e63ddfe1c2d4ac98b5171630b09ae3bf0b929f91=
e932373e2c05 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/s3;version=3Dv1.54.4;sha2=
56sum=3Dd0bc38747d936a8b7d79d371d5ca40dd647f8d774f0ff26c4fe377ddc40f4422 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/signin;version=3Dv1.0.8;s=
ha256sum=3D44f594b897b98a50726124ee18c41df39697a1456645a40f03f47c5f2e0f28a5=
 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/sso;version=3Dv1.30.13;sh=
a256sum=3Da82a728d435aa500588fa639291ccdb676ed9a4a403f91cc5a3e175d0f63646c \
+    gomod://github.com/aws/aws-sdk-go-v2/service/ssooidc;version=3Dv1.35.1=
7;sha256sum=3D79a9e2cc83141096c5de61663b4958eff717885136f69a7a2d30cccc4cb38=
db4 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/sts;version=3Dv1.41.9;sha=
256sum=3D9728cf8fb9a8dfc08f4af78a546c3c935e804ab64e007f3f9f9d3735b4511fe8 \
+    gomod://github.com/aws/smithy-go;version=3Dv1.24.2;sha256sum=3D2486172=
0feaa5169b5d3d2e1911386255b991ac6dca8972205f0d824edb8a51c \
+    gomod://github.com/benbjohnson/immutable;version=3Dv0.4.3;sha256sum=3D=
b2e9debf869a631d9101498b70c5dde070371c871660b7f608ceb95f9da592ef \
+    gomod://github.com/benbjohnson/tmpl;version=3Dv1.0.0;mod=3D1;sha256sum=
=3D9959f99094a10a53d6f8d32d12e42e883c5b1d584a09cd8eadc72672b74bc342 \
     gomod://github.com/beorn7/perks;version=3Dv0.0.0-20180321164747-3a771d=
992973;mod=3D1;sha256sum=3Dcc4d1faad75965fa69eb13120bf956827719005ff3ecdc70=
4b36fb58fb1fd16e \
-    gomod://github.com/beorn7/perks;version=3Dv1.0.0;sha256sum=3Da7ec6164e=
31ea8e10c601abb9793753ec43cb218283b226800c134fb23cea409 \
+    gomod://github.com/beorn7/perks;version=3Dv1.0.0;mod=3D1;sha256sum=3Dc=
0dc6e5b72a5cd23c6f76390a1efca27e568b9b94f3cabe5df35a4fa61862484 \
+    gomod://github.com/beorn7/perks;version=3Dv1.0.1;sha256sum=3D25bd9e2d9=
4aca770e6dbc1f53725f84f6af4432f631d35dd2c46f96ef0512f1a \
+    gomod://github.com/bgentry/speakeasy;version=3Dv0.1.0;mod=3D1;sha256su=
m=3Dddcc290dbdf013f4aac95f19d37fe35df7a4cad7b02f27e530a88935cfeb2c38 \
     gomod://github.com/bmizerany/pat;version=3Dv0.0.0-20170815010413-6226e=
a591a40;sha256sum=3Ded04bed4d193e25371ebc6524984da4af9ece5c107fcc82d5aa4914=
b726706d2 \
-    gomod://github.com/c-bata/go-prompt;version=3Dv0.2.2;sha256sum=3Dffe76=
5d86d90afdf8519def13cb027c94a1fbafea7a18e9625210786663436c4 \
+    gomod://github.com/boltdb/bolt;version=3Dv1.3.1;mod=3D1;sha256sum=3Dd1=
b476390f5d4952ee46abc76fd725f58d79bb9d46adf84f828476539ebd119c \
+    gomod://github.com/bonitoo-io/go-sql-bigquery;version=3Dv0.3.4-1.4.0;s=
ha256sum=3D44b0e33b6573e46aa1c15837a8d9433a1e07ca232be3ea89879cad11bdfea617=
 \
+    gomod://github.com/c-bata/go-prompt;version=3Dv0.2.2;mod=3D1;sha256sum=
=3Da8311981bb1a63883dec45209c701c05c79a1984a42d143fb33323bfd4b6af8e \
+    gomod://github.com/casbin/casbin/v2;version=3Dv2.1.2;mod=3D1;sha256sum=
=3D9b079f9889711bfd3132c7af13d1a3155a316caa9f4f79547bd0b610ff45e9c4 \
+    gomod://github.com/cenkalti/backoff;version=3Dv0.0.0-20181003080854-62=
661b46c409;mod=3D1;sha256sum=3D41d7319b70378af7cb977378fae5719e9b1936c19026=
eb2454515d676a5a460e \
+    gomod://github.com/cenkalti/backoff;version=3Dv2.2.1+incompatible;mod=
=3D1;sha256sum=3D41d7319b70378af7cb977378fae5719e9b1936c19026eb2454515d676a=
5a460e \
     gomod://github.com/census-instrumentation/opencensus-proto;version=3Dv=
0.2.1;mod=3D1;sha256sum=3Ddae64639296402235b55587d14d2640615eb3736fa840e432=
7d3c15db63cc345 \
+    gomod://github.com/cespare/xxhash;version=3Dv1.1.0;mod=3D1;sha256sum=
=3D9ae45651a15a665cda784dba0316a0043aa1996598e6efbb91c1b09361be51a5 \
+    gomod://github.com/cespare/xxhash/v2;version=3Dv2.1.0;mod=3D1;sha256su=
m=3Dc60684e5f13266d1f56a091152fb37389545306038ecdfb6875208ec37aee975 \
+    gomod://github.com/cespare/xxhash/v2;version=3Dv2.1.1;mod=3D1;sha256su=
m=3Da090f8eaaf59cc2adf163299ebefe797e1dca3f6add2c8e88a6a3b90ba538b02 \
+    gomod://github.com/cespare/xxhash/v2;version=3Dv2.3.0;sha256sum=3D145a=
26cdc7c49db566017b807c4989ee7f7ddeb569423e9cb99f995fac3621d3 \
     gomod://github.com/chzyer/logex;version=3Dv1.1.10;mod=3D1;sha256sum=3D=
f7d3104eac4c5674dc4847cf5b1193c2e03bd24fe521243a34d72c709ad83a3a \
     gomod://github.com/chzyer/readline;version=3Dv0.0.0-20180603132655-297=
2be24d48e;mod=3D1;sha256sum=3D900b797c531f2df182e431a895ecd3109aacfedfdddab=
23a48f7c0a9d5a75659 \
     gomod://github.com/chzyer/test;version=3Dv0.0.0-20180213035817-a1ea475=
d72b1;mod=3D1;sha256sum=3Dd075c4e4b6624ea6f8031883c8d66ff430abc2ffe1fb4e89c=
3b9115699f29c3b \
+    gomod://github.com/circonus-labs/circonus-gometrics;version=3Dv2.3.1+i=
ncompatible;mod=3D1;sha256sum=3Dd265e594e624d5c8477c1b7b8363f356f74f05935d8=
d6d314520d0369bbe4b52 \
+    gomod://github.com/circonus-labs/circonusllhist;version=3Dv0.1.3;mod=
=3D1;sha256sum=3D43397c98639eedf692cc4de8dd068d255e24a00efae8a5781c27087059=
d861f3 \
+    gomod://github.com/clbanning/x2j;version=3Dv0.0.0-20191024224557-82524=
9438eec;mod=3D1;sha256sum=3Deae54b77f96157e18b9543ec6b52ad219503ab5b6c4a3ba=
ffecdf3d42bd2db10 \
     gomod://github.com/client9/misspell;version=3Dv0.3.4;mod=3D1;sha256sum=
=3Dd1bc362dddd96fb3a43ed4b92aaab70aa6c7ef5a500d7f09564e3eb24abcf0b8 \
+    gomod://github.com/cncf/udpa/go;version=3Dv0.0.0-20191209042840-269d4d=
468f6f;mod=3D1;sha256sum=3D05f5d4a77a84be45dedc80ebac5a38ef2fd1c6ff3faedad9=
c00eb31231181218 \
+    gomod://github.com/cncf/xds/go;version=3Dv0.0.0-20251210132809-ee656c7=
534f5;sha256sum=3Dcca4463a6b46441356c204b8580aed55a0df97e8289cfc04be7986cdf=
3a8011c \
+    gomod://github.com/cockroachdb/datadriven;version=3Dv0.0.0-20190809214=
429-80d97fb3cbaa;mod=3D1;sha256sum=3D612b07ef797ecc2f6b8fa67b9971e0ae8b55f3=
68e6071aee8ba8a2d4b9886c88 \
+    gomod://github.com/codahale/hdrhistogram;version=3Dv0.0.0-201610100254=
55-3a0bb77429bd;mod=3D1;sha256sum=3D000111e0d0c5cd67ea27953f66b63ebf9e8ff9a=
bcb5dad38db252a5a5008bc23 \
+    gomod://github.com/coreos/go-semver;version=3Dv0.2.0;mod=3D1;sha256sum=
=3Dee50112db8a41c9d7c852cb88ea4a087f21d68e367a8f76ad6ee0fb79ac6bd1c \
+    gomod://github.com/coreos/go-systemd;version=3Dv0.0.0-20180511133405-3=
9ca1b05acc7;mod=3D1;sha256sum=3Ddceb172eab082cca6a93107d9fbdde58e1d213fcab1=
bb81277c58da738177dcd \
+    gomod://github.com/coreos/pkg;version=3Dv0.0.0-20160727233714-3ac0863d=
7acf;mod=3D1;sha256sum=3Dde9c7cc27ab754a735823fcb5dc083feee901b0eec50497db4=
d86deb49c16421 \
+    gomod://github.com/cpuguy83/go-md2man/v2;version=3Dv2.0.0-201903142330=
15-f79a8a8ca69d;mod=3D1;sha256sum=3D9fdffae95a612bcbaac3119d0e7eeaffb2fbffc=
933c39c493b1979f6a8999aaa \
+    gomod://github.com/creack/pty;version=3Dv1.1.7;mod=3D1;sha256sum=3D5ec=
31d31b68c8b9854e121e09d579444eb7708b2b815a078bfa452c2e25b7b14 \
+    gomod://github.com/creack/pty;version=3Dv1.1.9;mod=3D1;sha256sum=3Deab=
0705bc4a18dd315c27a4e3dba8f20a9e123065fa20633966332b5cccf7731 \
+    gomod://github.com/cyberdelia/templates;version=3Dv0.0.0-2014112802304=
6-ca7fffd4298c;mod=3D1;sha256sum=3Da29cddd7b93ce1e56e1c5bdf6c40e29b7d7cb8b3=
bfa697dad4e57088a13901af \
+    gomod://github.com/danieljoos/wincred;version=3Dv1.2.2;mod=3D1;sha256s=
um=3Dcd5c1ab44ba9eb76f9cb5b2b7590a5fafe1ed4cfe3aee7681bf6d3df10ad3769 \
     gomod://github.com/dave/jennifer;version=3Dv1.2.0;mod=3D1;sha256sum=3D=
1180e88419e32eb9371b0cbf45dbe58f511d50b3ce55465ee067fb29e2287325 \
     gomod://github.com/davecgh/go-spew;version=3Dv1.1.0;mod=3D1;sha256sum=
=3Dbcb29393251237b79a17b6c19bf29134f43e8f438c3198988fcd461a1cdf05cc \
     gomod://github.com/davecgh/go-spew;version=3Dv1.1.1;mod=3D1;sha256sum=
=3Dbcb29393251237b79a17b6c19bf29134f43e8f438c3198988fcd461a1cdf05cc \
-    gomod://github.com/dgrijalva/jwt-go/v4;version=3Dv4.0.0-preview1;sha25=
6sum=3D9453f2b0484885c192b0c777195f911b599d1a424def0eb9387ef619d5bd7f4a \
+    gomod://github.com/davecgh/go-spew;version=3Dv1.1.2-0.20180830191138-d=
8f796af33cc;mod=3D1;sha256sum=3Dbcb29393251237b79a17b6c19bf29134f43e8f438c3=
198988fcd461a1cdf05cc \
+    gomod://github.com/deepmap/oapi-codegen;version=3Dv1.6.0;sha256sum=3Da=
89ac7cc533495fb5aa9caf2f763394af143928bf38a351495d93e220744dc4e \
+    gomod://github.com/dgrijalva/jwt-go;version=3Dv3.2.0+incompatible;mod=
=3D1;sha256sum=3D6b196a07ed67358f012b73ab67c9b74959a47a0f8d2be25df73cea03cc=
83539d \
     gomod://github.com/dgryski/go-bitstream;version=3Dv0.0.0-2018041303501=
1-3522498ce2c8;sha256sum=3D52765898078b5dca28ebced04b05cff943a3b3538a371c16=
568c97f05d669f23 \
+    gomod://github.com/dgryski/go-sip13;version=3Dv0.0.0-20190329191031-25=
c5027a8c7b;mod=3D1;sha256sum=3Dcdf8aa7ff101d3a769b3d0fc9e05a4c128e33ac69cf0=
2486b5c19c80c28e7077 \
+    gomod://github.com/docker/go-units;version=3Dv0.3.3;mod=3D1;sha256sum=
=3Ded45577dfb3562bc693dced91b172f710f1a9089c40808529f447348754e0c58 \
+    gomod://github.com/docker/go-units;version=3Dv0.4.0;mod=3D1;sha256sum=
=3Ded45577dfb3562bc693dced91b172f710f1a9089c40808529f447348754e0c58 \
+    gomod://github.com/docker/spdystream;version=3Dv0.0.0-20160310174837-4=
49fdfce4d96;mod=3D1;sha256sum=3Dae46bfa46aef267b3384c7a7b76807f5dddb6ade597=
c68cd18e561cd23415e0d \
+    gomod://github.com/docopt/docopt-go;version=3Dv0.0.0-20180111231733-ee=
0de3bc6815;mod=3D1;sha256sum=3D823910dbd11e54957ae687f7abbcdc3343471d63accb=
b3fb691d743779466e49 \
+    gomod://github.com/dustin/go-humanize;version=3Dv0.0.0-20171111073723-=
bb3d318650d4;mod=3D1;sha256sum=3D149e3cc4c5086fe06604be0bf16260f3881bd7af82=
b41e48d9291ebb5a0cd83b \
     gomod://github.com/dustin/go-humanize;version=3Dv1.0.0;mod=3D1;sha256s=
um=3D149e3cc4c5086fe06604be0bf16260f3881bd7af82b41e48d9291ebb5a0cd83b \
-    gomod://github.com/eclipse/paho.mqtt.golang;version=3Dv1.2.0;sha256sum=
=3Dd36337c4b5a2752b91bcd437bd74e0907bf6c9e6c611dab88407bcca8462e918 \
+    gomod://github.com/dustin/go-humanize;version=3Dv1.0.1;sha256sum=3D319=
404ea84c8a4e2d3d83f30988b006e7dd04976de3e1a1a90484ad94679fa46 \
+    gomod://github.com/dvsekhvalnov/jose2go;version=3Dv1.7.0;mod=3D1;sha25=
6sum=3D6e179ed1a50b16dbb8cf9492d4c5036f068e5e13df953df9e3a1f1712ffb662e \
+    gomod://github.com/eapache/go-resiliency;version=3Dv1.1.0;mod=3D1;sha2=
56sum=3D2c68ef0ad66ea9234354e46bf07f64aa0f15eba832a2c307584974a02c36537f \
+    gomod://github.com/eapache/go-xerial-snappy;version=3Dv0.0.0-201808141=
74437-776d5712da21;mod=3D1;sha256sum=3D02edae9e541b91b90afeaae9fb794aa973df=
5e5d027945c8607648cfc6abfc60 \
+    gomod://github.com/eapache/queue;version=3Dv1.1.0;mod=3D1;sha256sum=3D=
dc4787163082589551dde06c91cf036390df265033ee27ec975cc9151705ef03 \
+    gomod://github.com/eclipse/paho.mqtt.golang;version=3Dv1.2.0;mod=3D1;s=
ha256sum=3De630d01e97a6cae79f6eafd691241c0787f163eb263076e4e0d178182e61818b=
 \
+    gomod://github.com/eclipse/paho.mqtt.golang;version=3Dv1.5.1;sha256sum=
=3Ddd4c27b9a61246c44fdca52ce7cb6d7bf16a904e12ed72929976c19a25b78a65 \
+    gomod://github.com/edsrzf/mmap-go;version=3Dv1.0.0;mod=3D1;sha256sum=
=3Dd73d2b22dc3172b9f7c013197f3b711a63b0ffd4a41702ab67f45cef1786906c \
+    gomod://github.com/elastic/go-sysinfo;version=3Dv1.8.1;sha256sum=3D43b=
02479c96554cf32394aae236195572fbb8ef594841b9e99a116f9087f1446 \
+    gomod://github.com/elastic/go-windows;version=3Dv1.0.0;mod=3D1;sha256s=
um=3Df0fd64a808b3c445f33a8a8edc3a1106575e11514c2636956cc758e339708c11 \
+    gomod://github.com/elazarl/goproxy;version=3Dv0.0.0-20170405201442-c4f=
c26588b6e;mod=3D1;sha256sum=3Ddefc0ef967d0e1107b493dcecf55f4909009113e0e2a6=
0a1e124910dcb05f065 \
+    gomod://github.com/emicklei/go-restful;version=3Dv0.0.0-20170410110728=
-ff4f55a20633;mod=3D1;sha256sum=3D2467d385fdb260eb3e598cbdbb9eea33e5854dcc9=
2ffc0d446bb21c00939fa1b \
+    gomod://github.com/envoyproxy/go-control-plane;version=3Dv0.6.9;mod=3D=
1;sha256sum=3Dc4326634aa185fa3153774e5189b9b04ef5374e6d7f8ba28cf9e3c74c8fc8=
548 \
+    gomod://github.com/envoyproxy/go-control-plane;version=3Dv0.9.0;mod=3D=
1;sha256sum=3D2e0f3c5940c6930bce03f0c8cd1724dd93d4d30c6b1c5ae2ee4e3039f0215=
c07 \
     gomod://github.com/envoyproxy/go-control-plane;version=3Dv0.9.1-0.2019=
1026205805-5f8ba28d4473;mod=3D1;sha256sum=3D2e0f3c5940c6930bce03f0c8cd1724d=
d93d4d30c6b1c5ae2ee4e3039f0215c07 \
+    gomod://github.com/envoyproxy/go-control-plane;version=3Dv0.9.4;mod=3D=
1;sha256sum=3D6309f752f7d45b74c97e3f8e0e54fc47e604d965b528e60fa68a46317ecb4=
4dc \
+    gomod://github.com/envoyproxy/go-control-plane/envoy;version=3Dv1.36.0=
;sha256sum=3Ddc628978da6002143e63a5bfe042c2b50e27bc3a40216f1d443548985f0f6b=
5a \
     gomod://github.com/envoyproxy/protoc-gen-validate;version=3Dv0.1.0;mod=
=3D1;sha256sum=3Dc8e2e1bf931ad31ab4a5a32673eff764398fbf9cbc6c31bbf005c7c904=
fc69aa \
+    gomod://github.com/envoyproxy/protoc-gen-validate;version=3Dv1.3.0;sha=
256sum=3Dd91626b3a9a6b6a3b90dd85e92d922444f0a6c225c0caf9395f0abe49fad2aee \
+    gomod://github.com/evanphx/json-patch;version=3Dv4.2.0+incompatible;mo=
d=3D1;sha256sum=3D2d2a0f38908322f9e9d6896efbc148d615e30ec5f43a2d6d664c2be7c=
91cdc74 \
+    gomod://github.com/fatih/color;version=3Dv1.15.0;mod=3D1;sha256sum=3D5=
f4e6535dbf33d1c495718ecebdc9dcd54a6b540adf1ad4a2b3ae0870de29b89 \
+    gomod://github.com/fatih/color;version=3Dv1.7.0;mod=3D1;sha256sum=3D4c=
3949e65c12a24e0bbb2d52118bc048e6980c29bc49402c59658ade035198a3 \
+    gomod://github.com/fatih/color;version=3Dv1.9.0;mod=3D1;sha256sum=3Dc1=
3ad20dd1ccdd163e424c1b5c6ca3681ed37c2a2800d2d25736b5f755b430ed \
+    gomod://github.com/felixge/httpsnoop;version=3Dv1.0.4;sha256sum=3D75aa=
471311265e9860df0e523400b4650ed0c1a33262786a421f07226792e494 \
     gomod://github.com/fogleman/gg;version=3Dv1.2.1-0.20190220221249-04036=
32d5b90;mod=3D1;sha256sum=3D4bad40c896fc9d7d557ba4f711d8c3b7312a6c9ad57ff5b=
f1116a70d427b68dd \
+    gomod://github.com/franela/goblin;version=3Dv0.0.0-20200105215937-c9ff=
befa60db;mod=3D1;sha256sum=3D1b24b2963cd811244fd13103bd8cec656acc9476e6946b=
33d4508732176ac18e \
+    gomod://github.com/franela/goreq;version=3Dv0.0.0-20171204163338-bcd34=
c9993f8;mod=3D1;sha256sum=3Da16c694f506eb2bb91832d10f759170e30ab971de78ddba=
b1c371194376f5e84 \
+    gomod://github.com/frankban/quicktest;version=3Dv1.11.0;mod=3D1;sha256=
sum=3D0a786535c57970fc1d8b31ef4fdd36c0cf49ee1b8faec060e57b134558b0fb9c \
+    gomod://github.com/frankban/quicktest;version=3Dv1.11.2;mod=3D1;sha256=
sum=3D0a786535c57970fc1d8b31ef4fdd36c0cf49ee1b8faec060e57b134558b0fb9c \
+    gomod://github.com/frankban/quicktest;version=3Dv1.13.0;mod=3D1;sha256=
sum=3D8294fb3cd11b0a1994840e5eacca4d482e395b05a5ebb2342f0a48824af97d42 \
+    gomod://github.com/fsnotify/fsnotify;version=3Dv1.4.7;mod=3D1;sha256su=
m=3Dea2d0a6a0e84f5d39d0c05711a55dafb1d56a974a1a9187fb24e8657196c5454 \
+    gomod://github.com/gabriel-vasile/mimetype;version=3Dv1.4.7;sha256sum=
=3D16030ea4c0858b642f69b065c2981d47805891f47ddd5b903e4c64835454635d \
+    gomod://github.com/getkin/kin-openapi;version=3Dv0.53.0;mod=3D1;sha256=
sum=3D746903a36c1ea75ba3bd2bfe2e28f019b75dfef99fe8fe3b0392dfc21279d22c \
+    gomod://github.com/ghodss/yaml;version=3Dv0.0.0-20150909031657-73d445a=
93680;mod=3D1;sha256sum=3D78a1ae1e7f0cdb8547e903fd0aeda6d3d67a18a63e0bd19bf=
b4b689184410bcc \
+    gomod://github.com/ghodss/yaml;version=3Dv1.0.0;mod=3D1;sha256sum=3D78=
a1ae1e7f0cdb8547e903fd0aeda6d3d67a18a63e0bd19bfb4b689184410bcc \
+    gomod://github.com/globalsign/mgo;version=3Dv0.0.0-20180905125535-1ca0=
a4f7cbcb;mod=3D1;sha256sum=3D06c31b319f5833a7b0c4ee73497b7ba2bc8c762cddfd1d=
e59fa7e18273b5f5ad \
+    gomod://github.com/globalsign/mgo;version=3Dv0.0.0-20181015135952-eeef=
decb41b8;mod=3D1;sha256sum=3D06c31b319f5833a7b0c4ee73497b7ba2bc8c762cddfd1d=
e59fa7e18273b5f5ad \
     gomod://github.com/glycerine/go-unsnap-stream;version=3Dv0.0.0-2018032=
3001048-9f0cb55181dd;sha256sum=3D9a66d6f9bb1a268f4b824d6fe7adcd55dc17ed5046=
83bdf2dbf67b32028d9b88 \
     gomod://github.com/glycerine/goconvey;version=3Dv0.0.0-20190410193231-=
58a59202ab31;mod=3D1;sha256sum=3D82d583d3550eed8a512f18072e007031eb8f52eb20=
29a159d6779025abf08467 \
+    gomod://github.com/go-chi/chi;version=3Dv4.1.0+incompatible;sha256sum=
=3D10ad68c0fc51cede1a7f59b36ba6d05c90f080d27c0de36f04900baffc2896e0 \
+    gomod://github.com/go-chi/chi/v5;version=3Dv5.0.0;mod=3D1;sha256sum=3D=
1611352c9494b46cd25b641f4065bfab2b8b6e6e32c45e61718a5f0abca7710d \
     gomod://github.com/go-gl/glfw;version=3Dv0.0.0-20190409004039-e6da0acd=
62b1;mod=3D1;sha256sum=3D510b2d54bf2c8b48ef87c5d05576f8771224c7e7ee2a85a5a9=
7ea01925603eb7 \
     gomod://github.com/go-gl/glfw/v3.3/glfw;version=3Dv0.0.0-2019112521170=
4-12ad95a8df72;mod=3D1;sha256sum=3Dd5636e44afa30d498cbad7330102f0cec8de5db5=
c6a70376e69c6cfe3e1435ca \
+    gomod://github.com/go-gl/glfw/v3.3/glfw;version=3Dv0.0.0-2020022204350=
3-6f7a984d4dc4;mod=3D1;sha256sum=3Dd5636e44afa30d498cbad7330102f0cec8de5db5=
c6a70376e69c6cfe3e1435ca \
+    gomod://github.com/go-jose/go-jose/v4;version=3Dv4.1.3;sha256sum=3Dec0=
19b110f6cdc3f55f067f52573be4474d5051b9b7c7fc11eb846b13c56beb4 \
+    gomod://github.com/go-kit/kit;version=3Dv0.10.0;mod=3D1;sha256sum=3D7e=
62081d7936dae7a46b4e45b073b4bf65f8f5bba6aecb7b257ea3d009059ac7 \
     gomod://github.com/go-kit/kit;version=3Dv0.8.0;mod=3D1;sha256sum=3D807=
c52d36bed2dbf7c6dc993567a386e6bd1307396a335ef2ef9ec8ce7b5c2db \
+    gomod://github.com/go-kit/kit;version=3Dv0.9.0;mod=3D1;sha256sum=3D807=
c52d36bed2dbf7c6dc993567a386e6bd1307396a335ef2ef9ec8ce7b5c2db \
     gomod://github.com/go-logfmt/logfmt;version=3Dv0.3.0;mod=3D1;sha256sum=
=3D79398bccbcbc130ad00f98a99ce69ffe5cacc3458bf4d332f1589bf99babd948 \
     gomod://github.com/go-logfmt/logfmt;version=3Dv0.4.0;mod=3D1;sha256sum=
=3D496161c9b253bfd71dfdb40233c322786d55e9e42953785c3be4838983fe7e79 \
-    gomod://github.com/go-sql-driver/mysql;version=3Dv1.4.1;sha256sum=3Df1=
28045df19d340743a155ef282116130d27e27cbc62de160b6072c751b435ba \
+    gomod://github.com/go-logfmt/logfmt;version=3Dv0.5.0;mod=3D1;sha256sum=
=3De23d20d0d9d1e72e042c6e234195b9f8ef5621da7f8b9860d6a318d799c960d1 \
+    gomod://github.com/go-logr/logr;version=3Dv0.1.0;mod=3D1;sha256sum=3D6=
1ba2d2b85d5127fabd5f673e229a2b12e0e9947f078db6925eb53c74b717b8c \
+    gomod://github.com/go-logr/logr;version=3Dv1.2.2;mod=3D1;sha256sum=3D5=
19b1d6da5eeef675b4a1857d628f05f110a2b8cb3c423b715fea80d0975a518 \
+    gomod://github.com/go-logr/logr;version=3Dv1.4.3;sha256sum=3D523d7a358=
7fe73f61ef41c8bc627f7d7f38de8104d46278154b307e60770ad70 \
+    gomod://github.com/go-logr/stdr;version=3Dv1.2.2;sha256sum=3D9dd6893bf=
700198485ae699640b49bc1efbc6c73b37cb5792a0476e1fd8f7fef \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.0.0-20180825180245=
-b006789cd277;mod=3D1;sha256sum=3D3d85b86cd431f74fdd20aef55bcd3ad6c68e712a0=
b2fe5bb2a4908ba4876ffbd \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.17.0;mod=3D1;sha25=
6sum=3D3f9864befd73212376024b213dd6072ba28688638dda2f980d05c230527b0593 \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.18.0;mod=3D1;sha25=
6sum=3D3f9864befd73212376024b213dd6072ba28688638dda2f980d05c230527b0593 \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.19.10;mod=3D1;sha2=
56sum=3Db0c55545ddd08f8161f8ce839832af6b3c2147d2d2c73fd837c2f4167c50f4dc \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.19.2;mod=3D1;sha25=
6sum=3D412333e20c698532a2e0fe92612fc597810a74e58adae12d610a327791944d1a \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.19.4;mod=3D1;sha25=
6sum=3D412333e20c698532a2e0fe92612fc597810a74e58adae12d610a327791944d1a \
+    gomod://github.com/go-openapi/analysis;version=3Dv0.19.5;mod=3D1;sha25=
6sum=3D8fe4c97b47c971f4af186eaab668ece408031d553dfaab7be9ad64e794d8ee97 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.17.0;mod=3D1;sha256s=
um=3Dc2cf1611cd6c8643f42f3bcd77340276b136a0b5d627253791d0e671f3a3d280 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.18.0;mod=3D1;sha256s=
um=3Dc2cf1611cd6c8643f42f3bcd77340276b136a0b5d627253791d0e671f3a3d280 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.19.2;mod=3D1;sha256s=
um=3Dfbb04092098ba104df1c7da24e0c89d6819a095233d7c4d50165947fc6688ae6 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.19.3;mod=3D1;sha256s=
um=3Dfbb04092098ba104df1c7da24e0c89d6819a095233d7c4d50165947fc6688ae6 \
+    gomod://github.com/go-openapi/errors;version=3Dv0.19.4;mod=3D1;sha256s=
um=3Dfbb04092098ba104df1c7da24e0c89d6819a095233d7c4d50165947fc6688ae6 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.0.0-20160704185=
906-46af16f9f7b1;mod=3D1;sha256sum=3Df0dc844c197d291bcdf5af38130a0c6a3f5aa7=
76cdeb65f5523010e1e81ccd66 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.17.0;mod=3D1;sh=
a256sum=3D42109eb990ba7d7ac74122bba22fc40accb022c4639f38d9695ed1e961a9fa78 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.18.0;mod=3D1;sh=
a256sum=3D42109eb990ba7d7ac74122bba22fc40accb022c4639f38d9695ed1e961a9fa78 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.19.2;mod=3D1;sh=
a256sum=3Dbf887affffd22ea2ef8e580661b8842c1b208a5b454f11d1adffb29c7406de90 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.19.3;mod=3D1;sh=
a256sum=3Daf45b842f1c041f389cb5d65ea34792824ef2c50294bfe0e479e9359919dea76 \
+    gomod://github.com/go-openapi/jsonpointer;version=3Dv0.19.5;mod=3D1;sh=
a256sum=3Daf45b842f1c041f389cb5d65ea34792824ef2c50294bfe0e479e9359919dea76 \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv0.0.0-201607041=
90145-13c6e3589ad9;mod=3D1;sha256sum=3D9137af75836560c1ed47d4fa96c88df763d7=
9929f5a8a529b37aaaa656689d4b \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv0.17.0;mod=3D1;=
sha256sum=3Dfa789359e0e201b04816ae6c5fb8bbb5c82cae436cbf4d9854ace6c1080689e=
e \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv0.18.0;mod=3D1;=
sha256sum=3Dfa789359e0e201b04816ae6c5fb8bbb5c82cae436cbf4d9854ace6c1080689e=
e \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv0.19.2;mod=3D1;=
sha256sum=3D4f7263ac8a6dac32aae10945bb2cfc9deede9eeb341e7d131def51dd673e81b=
7 \
+    gomod://github.com/go-openapi/jsonreference;version=3Dv0.19.3;mod=3D1;=
sha256sum=3D312d68af7064630199da80930d602f6adfa6fe7f8d5190e8ea4e573c4b8bf34=
8 \
+    gomod://github.com/go-openapi/loads;version=3Dv0.17.0;mod=3D1;sha256su=
m=3D4285ae1a75b3d7142811650d806a004cc432b2b6faca598edd263fffa896756a \
+    gomod://github.com/go-openapi/loads;version=3Dv0.18.0;mod=3D1;sha256su=
m=3D4285ae1a75b3d7142811650d806a004cc432b2b6faca598edd263fffa896756a \
+    gomod://github.com/go-openapi/loads;version=3Dv0.19.0;mod=3D1;sha256su=
m=3D4285ae1a75b3d7142811650d806a004cc432b2b6faca598edd263fffa896756a \
+    gomod://github.com/go-openapi/loads;version=3Dv0.19.2;mod=3D1;sha256su=
m=3D4be01004c4634dba47bdc9f938faff7c8b94734c0a38fdc65d9bf7be3d38f791 \
+    gomod://github.com/go-openapi/loads;version=3Dv0.19.3;mod=3D1;sha256su=
m=3D15b02fab0f6b47f1ef588deb84a622c75426a78adf4a438408f4ee1d758eb2ae \
+    gomod://github.com/go-openapi/loads;version=3Dv0.19.4;mod=3D1;sha256su=
m=3D1f6259bf9cb2dceda05c55609ba301d424378c1770759652b5b0b0278998eeb0 \
+    gomod://github.com/go-openapi/loads;version=3Dv0.19.5;mod=3D1;sha256su=
m=3D8d732bee5842adde5ca6cc91088ea710eabb22563c55be959f55d93cf0d087fe \
+    gomod://github.com/go-openapi/runtime;version=3Dv0.0.0-20180920151709-=
4f900dc2ade9;mod=3D1;sha256sum=3Dd4979cdc00b40ca32970620f2d9fbadd1b0d42b3d4=
4bf315a88fe3240550c4d2 \
+    gomod://github.com/go-openapi/runtime;version=3Dv0.19.0;mod=3D1;sha256=
sum=3Dcc07a3a43cdcd3ec085e92544c3b2fa082a46ba495ef41a87d2c0e4f192e5125 \
+    gomod://github.com/go-openapi/runtime;version=3Dv0.19.15;mod=3D1;sha25=
6sum=3D2fb6d828395a7ad4a8c0ea432875a0b271b8b4983df4c3f9928a7ea8c3443633 \
+    gomod://github.com/go-openapi/runtime;version=3Dv0.19.4;mod=3D1;sha256=
sum=3D9d66e81ca41867a84b6db1739fce4392d34f67335ed0728fbed11c70235a1bf1 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.0.0-20160808142527-6ac=
ed65f8501;mod=3D1;sha256sum=3D28144f3534af9e1c456b8b79213e6d20fc4dd55d2b856=
101ad039afc08cb4f24 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.17.0;mod=3D1;sha256sum=
=3D7668b04e9f236f81c57cdfff77f3c0bddfb98ff3e677048402f162f5ebe20151 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.18.0;mod=3D1;sha256sum=
=3D7668b04e9f236f81c57cdfff77f3c0bddfb98ff3e677048402f162f5ebe20151 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.19.2;mod=3D1;sha256sum=
=3D9ea6064c7a2ba5a8169bc8e9a8f16e1fa62b345223ccab110e677a78929d6d29 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.19.3;mod=3D1;sha256sum=
=3Dcdd2b0c7a0b7ca49c5887460021ebb0c5cb297e74f18a43dd422d4596c307d14 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.19.6;mod=3D1;sha256sum=
=3D45f7e0fddcf3ad2aa8d82ac6cbb722ecb29d443985f00e98bf1be3ac04937c30 \
+    gomod://github.com/go-openapi/spec;version=3Dv0.19.7;mod=3D1;sha256sum=
=3D45f7e0fddcf3ad2aa8d82ac6cbb722ecb29d443985f00e98bf1be3ac04937c30 \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.17.0;mod=3D1;sha256s=
um=3Dfbeb98a996b6b6f988d8a2c38613376714ff90d313b0c9ef92286c34482b17ea \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.18.0;mod=3D1;sha256s=
um=3Dfbeb98a996b6b6f988d8a2c38613376714ff90d313b0c9ef92286c34482b17ea \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.19.0;mod=3D1;sha256s=
um=3D98f3ce62ec36f2787b6e85b4bbeaf4ab114646c6b3ecb07ebcc74d74881a9bd8 \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.19.2;mod=3D1;sha256s=
um=3De5063ba89290267b2e09dc8604b89942444980f02a585bfa47b2f7baa4b4dc54 \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.19.3;mod=3D1;sha256s=
um=3De5063ba89290267b2e09dc8604b89942444980f02a585bfa47b2f7baa4b4dc54 \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.19.4;mod=3D1;sha256s=
um=3D6d9defdae3cbb48e91d9344646cb42e1d4072a5f1b6dae023089d170c96ff80d \
+    gomod://github.com/go-openapi/strfmt;version=3Dv0.19.5;mod=3D1;sha256s=
um=3D6d9defdae3cbb48e91d9344646cb42e1d4072a5f1b6dae023089d170c96ff80d \
+    gomod://github.com/go-openapi/swag;version=3Dv0.0.0-20160704191624-1d0=
bd113de87;mod=3D1;sha256sum=3D78abe6c7768d70f3647b2120bcb7f6acc6ee7fd71c77d=
b4cc2f0c26376cede9a \
+    gomod://github.com/go-openapi/swag;version=3Dv0.17.0;mod=3D1;sha256sum=
=3D6703337e5f5d594c30d85933c851dd24ab45de66f0922f91eccfb70ab21e3803 \
+    gomod://github.com/go-openapi/swag;version=3Dv0.18.0;mod=3D1;sha256sum=
=3D6703337e5f5d594c30d85933c851dd24ab45de66f0922f91eccfb70ab21e3803 \
+    gomod://github.com/go-openapi/swag;version=3Dv0.19.2;mod=3D1;sha256sum=
=3Da5d119305c8cfafa384f8ccec34b7aa74a63cd4af3013ac8ff05808886ac177e \
+    gomod://github.com/go-openapi/swag;version=3Dv0.19.5;mod=3D1;sha256sum=
=3Da5d119305c8cfafa384f8ccec34b7aa74a63cd4af3013ac8ff05808886ac177e \
+    gomod://github.com/go-openapi/swag;version=3Dv0.19.7;mod=3D1;sha256sum=
=3D080f085a6c10eddc085a3927b3670bca3886baa9649c1d49d776e0c1c54844a9 \
+    gomod://github.com/go-openapi/swag;version=3Dv0.19.9;mod=3D1;sha256sum=
=3D080f085a6c10eddc085a3927b3670bca3886baa9649c1d49d776e0c1c54844a9 \
+    gomod://github.com/go-openapi/validate;version=3Dv0.18.0;mod=3D1;sha25=
6sum=3D90d3720e2404c56d8ec68bbcb07d681804c387f638cb9e0906bc88f26c93d440 \
+    gomod://github.com/go-openapi/validate;version=3Dv0.19.2;mod=3D1;sha25=
6sum=3D87aa4cd3cf8061fea82e325de16250f8098c2ecc98b1ae1bb24fb11248f3aecb \
+    gomod://github.com/go-openapi/validate;version=3Dv0.19.3;mod=3D1;sha25=
6sum=3Dd0388de0008cf16dfcd9076306e98414e775c5299c858c05c91ac5d1c6f515fd \
+    gomod://github.com/go-openapi/validate;version=3Dv0.19.8;mod=3D1;sha25=
6sum=3D06634e53d3a949fa575105d045275233aeee1258b3fa97008f1fb955c61143f3 \
+    gomod://github.com/go-sql-driver/mysql;version=3Dv1.4.0;mod=3D1;sha256=
sum=3Db8df18d0c1663aff23295ccb545f24a3e6c88f0e1c879dff7852bd6e184f7d69 \
+    gomod://github.com/go-sql-driver/mysql;version=3Dv1.4.1;mod=3D1;sha256=
sum=3Db8df18d0c1663aff23295ccb545f24a3e6c88f0e1c879dff7852bd6e184f7d69 \
+    gomod://github.com/go-sql-driver/mysql;version=3Dv1.5.0;mod=3D1;sha256=
sum=3D73d3fd47aab6b0de51a44df27feb1e381b914060da318aed3fed646280474a08 \
+    gomod://github.com/go-sql-driver/mysql;version=3Dv1.9.3;sha256sum=3Dfa=
0066aaca3f8932270d62c75dfdb291a0a1a38505464910de6c83a1332e161e \
     gomod://github.com/go-stack/stack;version=3Dv1.8.0;mod=3D1;sha256sum=
=3D591552a7ca5f4351d9bef6b868f2d85a61ea028271442581f5f487dced196129 \
+    gomod://github.com/gobuffalo/attrs;version=3Dv0.0.0-20190224210810-a94=
11de4debd;mod=3D1;sha256sum=3D057ba58c59d6522608bf1f18b4df2701c7d71bfeca515=
f1562bff31bc4e28067 \
+    gomod://github.com/gobuffalo/depgen;version=3Dv0.0.0-20190329151759-d4=
78694a28d3;mod=3D1;sha256sum=3D86d9bf01a836b892970eda0a2cb432899b801caf313d=
64766c32c5c8aa9f14eb \
+    gomod://github.com/gobuffalo/depgen;version=3Dv0.1.0;mod=3D1;sha256sum=
=3Dedde12dbdcbd09af2cb2cdc28ea89c12217702fcd2f280d551d252dc7451da58 \
+    gomod://github.com/gobuffalo/envy;version=3Dv1.6.15;mod=3D1;sha256sum=
=3D2f0b1e8c2fcd8385b685b1fc0748cfe8bb655cdb8f0106343521f0db1f150eec \
+    gomod://github.com/gobuffalo/envy;version=3Dv1.7.0;mod=3D1;sha256sum=
=3D2f0b1e8c2fcd8385b685b1fc0748cfe8bb655cdb8f0106343521f0db1f150eec \
+    gomod://github.com/gobuffalo/flect;version=3Dv0.1.0;mod=3D1;sha256sum=
=3D53273b16a31d7c4e01c9ff1d93b7c7ba4bceebb374589aacb09d28237f9eae28 \
+    gomod://github.com/gobuffalo/flect;version=3Dv0.1.1;mod=3D1;sha256sum=
=3D8242967564fa4266427cee43a5c0e3f0604137ecba3c16452f43ebdc65c87813 \
+    gomod://github.com/gobuffalo/flect;version=3Dv0.1.3;mod=3D1;sha256sum=
=3D8242967564fa4266427cee43a5c0e3f0604137ecba3c16452f43ebdc65c87813 \
+    gomod://github.com/gobuffalo/genny;version=3Dv0.0.0-20190329151137-277=
23ad26ef9;mod=3D1;sha256sum=3Dc4789642a2280f484f085cefdf9f6a886ae736ac3733d=
3f1a1b3f08071e4eb26 \
+    gomod://github.com/gobuffalo/genny;version=3Dv0.0.0-20190403191548-3ca=
520ef0d9e;mod=3D1;sha256sum=3Df493818dd558d07a3e3547bd0edbe2c05398d1b27c2dd=
70b451a22dd7c54bb2d \
+    gomod://github.com/gobuffalo/genny;version=3Dv0.1.0;mod=3D1;sha256sum=
=3D9155275e8ee99a584d3c9862903c16ac93c80f2f7cb7f4f8f8237f771859eaff \
+    gomod://github.com/gobuffalo/genny;version=3Dv0.1.1;mod=3D1;sha256sum=
=3D03359d26bd3be69d0a97816d56a1bd32f30fe97a13ec666f7410780b70897c72 \
+    gomod://github.com/gobuffalo/gitgen;version=3Dv0.0.0-20190315122116-cc=
086187d211;mod=3D1;sha256sum=3D987007bed53aa3d2cb01eb7560659c78832cc2890fd5=
f5160e292ffd546d6b5e \
+    gomod://github.com/gobuffalo/gogen;version=3Dv0.0.0-20190315121717-8f3=
8393713f5;mod=3D1;sha256sum=3Dd7ce5333fe64876e7380b9753602f03fdb38f902ce4f6=
e27e318ea0206545efd \
+    gomod://github.com/gobuffalo/gogen;version=3Dv0.1.0;mod=3D1;sha256sum=
=3D687193a64a221c90bfec8f032bbdd532ae39fb5e88ea1513c93079c11e51a591 \
+    gomod://github.com/gobuffalo/gogen;version=3Dv0.1.1;mod=3D1;sha256sum=
=3Db8202fc7c52507fe1b1580aa13d515a50b9a528fdfae6b604ce75385d7798a6e \
+    gomod://github.com/gobuffalo/logger;version=3Dv0.0.0-20190315122211-86=
e12af44bc2;mod=3D1;sha256sum=3D6b7e68ec8ac47e8350787e5de2c0116b2ff8d41b701c=
b4f0c2eb1fa6ff69f457 \
+    gomod://github.com/gobuffalo/mapi;version=3Dv1.0.1;mod=3D1;sha256sum=
=3D7fc5b3d94891d5c4db7309e712eeee04749d63304ca4656223c3047901e287ab \
+    gomod://github.com/gobuffalo/mapi;version=3Dv1.0.2;mod=3D1;sha256sum=
=3D7fc5b3d94891d5c4db7309e712eeee04749d63304ca4656223c3047901e287ab \
+    gomod://github.com/gobuffalo/packd;version=3Dv0.0.0-20190315124812-a38=
5830c7fc0;mod=3D1;sha256sum=3D6f953b3dd89a757a7c29a578d855f7b7de81273a72310=
dd93272b94be48447cf \
+    gomod://github.com/gobuffalo/packd;version=3Dv0.1.0;mod=3D1;sha256sum=
=3D6f953b3dd89a757a7c29a578d855f7b7de81273a72310dd93272b94be48447cf \
+    gomod://github.com/gobuffalo/packr/v2;version=3Dv2.0.9;mod=3D1;sha256s=
um=3D46d472363ee16860e930e4c2a1cb3ffb89c1e46a62df673d5cb3c499427787c0 \
+    gomod://github.com/gobuffalo/packr/v2;version=3Dv2.2.0;mod=3D1;sha256s=
um=3D31058212c707ea8f90b1ae68a631474f7887452acc68d082d84e3cc3dddfeb32 \
+    gomod://github.com/gobuffalo/syncx;version=3Dv0.0.0-20190224160051-33c=
29581e754;mod=3D1;sha256sum=3Dce0b511ed61bbe509e6145819b27ee3f297986bec908d=
9069f985d2f8c5c1e73 \
+    gomod://github.com/goccy/go-json;version=3Dv0.10.5;sha256sum=3D96e417d=
4493705f470f7f29858a09cdbe68330f2d7e74cd024fbace4745c0615 \
+    gomod://github.com/godbus/dbus;version=3Dv0.0.0-20190726142602-4481cbc=
300e2;mod=3D1;sha256sum=3D9ad306797abf441bfd561fdd73cda222c9e1a3423488a4258=
d7d215a19ade4bf \
     gomod://github.com/gofrs/uuid;version=3Dv3.3.0+incompatible;sha256sum=
=3D1c6827005e335329e68a0d7617fb6f0bd4fbc6c627ff8d09fd254034e5afb9a8 \
+    gomod://github.com/gogo/googleapis;version=3Dv1.1.0;mod=3D1;sha256sum=
=3D09b79c8ce8a50e317b26826433a22794e968f3356ff6aaeb596f8812a93180d2 \
     gomod://github.com/gogo/protobuf;version=3Dv1.1.1;mod=3D1;sha256sum=3D=
ffc140935ea14be7245f05cc8206e4933a4620965a7ee1108d253564f984026a \
+    gomod://github.com/gogo/protobuf;version=3Dv1.2.0;mod=3D1;sha256sum=3D=
ffc140935ea14be7245f05cc8206e4933a4620965a7ee1108d253564f984026a \
+    gomod://github.com/gogo/protobuf;version=3Dv1.2.1;mod=3D1;sha256sum=3D=
103195f5574e46554bae783769ac46e87745607adfd93b82e05269d27d05d858 \
+    gomod://github.com/gogo/protobuf;version=3Dv1.2.2-0.20190723190241-65a=
cae22fc9d;mod=3D1;sha256sum=3D6db00ac93377da6c673476512fbb2139e21a07d71bc0c=
f654413c351c04ae5a1 \
+    gomod://github.com/gogo/protobuf;version=3Dv1.2.2-0.20190730201129-28a=
6bbf47e48;mod=3D1;sha256sum=3D6db00ac93377da6c673476512fbb2139e21a07d71bc0c=
f654413c351c04ae5a1 \
     gomod://github.com/gogo/protobuf;version=3Dv1.3.1;mod=3D1;sha256sum=3D=
6db00ac93377da6c673476512fbb2139e21a07d71bc0cf654413c351c04ae5a1 \
     gomod://github.com/gogo/protobuf;version=3Dv1.3.2;sha256sum=3Ddd2b73f1=
63c8183941626360196c8f844addd95423d341a0412e1b22d0104ff7 \
     gomod://github.com/golang/freetype;version=3Dv0.0.0-20170609003504-e23=
65dfdc4a0;mod=3D1;sha256sum=3D26d471ad5950334d990718ffb46734113226ef134f19f=
bb87354e3d87dd34853 \
     gomod://github.com/golang/geo;version=3Dv0.0.0-20190916061304-5b978397=
cfec;sha256sum=3D6f930b5f27f80c4eb143ef6896930f049529b5d3e7e61cbdb24e03651f=
e2ae29 \
     gomod://github.com/golang/glog;version=3Dv0.0.0-20160126235308-23def4e=
6c14b;mod=3D1;sha256sum=3D9c9bafc0f52905afaa7164858b3a01a0cc3dc07da23030177=
ce487f727438958 \
+    gomod://github.com/golang/groupcache;version=3Dv0.0.0-20160516000752-0=
2826c3e7903;mod=3D1;sha256sum=3D5117e2bb86f1cc7cc7489f9f2580fa17b2ef1e3a0a3=
46bf64ed8063ca7b87663 \
     gomod://github.com/golang/groupcache;version=3Dv0.0.0-20190702054246-8=
69f871628b6;mod=3D1;sha256sum=3D5117e2bb86f1cc7cc7489f9f2580fa17b2ef1e3a0a3=
46bf64ed8063ca7b87663 \
-    gomod://github.com/golang/groupcache;version=3Dv0.0.0-20191227052852-2=
15e87163ea7;sha256sum=3De31120f82457b2c521be634d14905105d26f2b42206c7ce188c=
3eaacdd95cf6a \
+    gomod://github.com/golang/groupcache;version=3Dv0.0.0-20191227052852-2=
15e87163ea7;mod=3D1;sha256sum=3D5117e2bb86f1cc7cc7489f9f2580fa17b2ef1e3a0a3=
46bf64ed8063ca7b87663 \
+    gomod://github.com/golang/groupcache;version=3Dv0.0.0-20200121045136-8=
c9f03a8e57e;mod=3D1;sha256sum=3D5117e2bb86f1cc7cc7489f9f2580fa17b2ef1e3a0a3=
46bf64ed8063ca7b87663 \
     gomod://github.com/golang/mock;version=3Dv1.1.1;mod=3D1;sha256sum=3D5c=
47c4f981ac63d37f1308647a20d75a148eb2a8f9cc0e7531f030afd0b229e0 \
     gomod://github.com/golang/mock;version=3Dv1.2.0;mod=3D1;sha256sum=3D5c=
47c4f981ac63d37f1308647a20d75a148eb2a8f9cc0e7531f030afd0b229e0 \
     gomod://github.com/golang/mock;version=3Dv1.3.1;mod=3D1;sha256sum=3D96=
20c644035ddf27c5d9dd4450fe51656b173c00d806ebe24a8a59914677b594 \
+    gomod://github.com/golang/mock;version=3Dv1.4.0;mod=3D1;sha256sum=3D45=
bcab2bb4ac3b399320318d399f4aa6f85e4dd4cdef9bf8f9e90ca694818fb4 \
+    gomod://github.com/golang/mock;version=3Dv1.4.3;mod=3D1;sha256sum=3D45=
bcab2bb4ac3b399320318d399f4aa6f85e4dd4cdef9bf8f9e90ca694818fb4 \
+    gomod://github.com/golang/mock;version=3Dv1.6.0;sha256sum=3Dfa25916b54=
6f90da49418f436e3a61e4c5dae898cf3c82b0007b5a6fab74261b \
+    gomod://github.com/golang/protobuf;version=3Dv0.0.0-20161109072736-4bd=
1920723d7;mod=3D1;sha256sum=3Dc0a2031bf277087749d8ccc432449f6b1375787eac864=
1dd2f930074231aafb4 \
     gomod://github.com/golang/protobuf;version=3Dv1.2.0;mod=3D1;sha256sum=
=3Dc0a2031bf277087749d8ccc432449f6b1375787eac8641dd2f930074231aafb4 \
     gomod://github.com/golang/protobuf;version=3Dv1.3.1;mod=3D1;sha256sum=
=3Dc0a2031bf277087749d8ccc432449f6b1375787eac8641dd2f930074231aafb4 \
-    gomod://github.com/golang/protobuf;version=3Dv1.3.2;sha256sum=3Da004ba=
3acb85e012cb9e468e1d445a81cfeeb4b4db7e9802f30aa500a8341851 \
-    gomod://github.com/golang/snappy;version=3Dv0.0.0-20180518054509-2e65f=
85255db;sha256sum=3Dd6de03a940151782d5161eb89c17c818b02ab18c771dd69c36fdc86=
2c13a4910 \
+    gomod://github.com/golang/protobuf;version=3Dv1.3.2;mod=3D1;sha256sum=
=3Dc0a2031bf277087749d8ccc432449f6b1375787eac8641dd2f930074231aafb4 \
+    gomod://github.com/golang/protobuf;version=3Dv1.3.3;mod=3D1;sha256sum=
=3Dd52e12ad0b2848aeb7ab2522c3ef6d7e5762180f556216843612d2618e94f281 \
+    gomod://github.com/golang/protobuf;version=3Dv1.3.5;mod=3D1;sha256sum=
=3Db3ac24e20491d846feaee95088bde0926ce5e2453850250f52474416e6612944 \
+    gomod://github.com/golang/protobuf;version=3Dv1.4.0;mod=3D1;sha256sum=
=3D0d092f7aa2877feb9e55aee2668286ebbf7e3d0711b1702d84c9225e4cca73f8 \
+    gomod://github.com/golang/protobuf;version=3Dv1.4.0-rc.1;mod=3D1;sha25=
6sum=3Deb386ed18bb8d6092974524bd0cda610ad87bee1a4485c9f01bccb713e7dab1e \
+    gomod://github.com/golang/protobuf;version=3Dv1.4.0-rc.1.0.20200221234=
624-67d41d38c208;mod=3D1;sha256sum=3D78c95913aee9dfebd1e84f8b862e98bb1848d1=
d3e9f22aaf909c4ef4f7e7293d \
+    gomod://github.com/golang/protobuf;version=3Dv1.4.0-rc.2;mod=3D1;sha25=
6sum=3De2622048b96cd87173bd9aeb801a1010807a412e89529509e9a5099f1fc69ab4 \
+    gomod://github.com/golang/protobuf;version=3Dv1.4.0-rc.4.0.20200313231=
945-b860323f09d0;mod=3D1;sha256sum=3D1edf9512236391b88764083bde0391fc498647=
38432acfdcdd3229572dc71be1 \
+    gomod://github.com/golang/protobuf;version=3Dv1.5.4;sha256sum=3D9a2f43=
d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
+    gomod://github.com/golang/snappy;version=3Dv0.0.0-20180518054509-2e65f=
85255db;mod=3D1;sha256sum=3Df56debc9765b8492979fefa31209b67c9627d90e2469c61=
59c940daf6d249905 \
+    gomod://github.com/golang/snappy;version=3Dv0.0.1;mod=3D1;sha256sum=3D=
f56debc9765b8492979fefa31209b67c9627d90e2469c6159c940daf6d249905 \
+    gomod://github.com/golang/snappy;version=3Dv1.0.0;sha256sum=3Dd712fef5=
67e361d17e879f80ea53ebfdf529185a6bc74a2aa1996133ddd0a930 \
+    gomod://github.com/golang-jwt/jwt/v4;version=3Dv4.5.2;sha256sum=3Dec5e=
e69a31fd478fc197fddce7c06dad1abe7543095a55c4ee6546ae79d99a0f \
+    gomod://github.com/golang-jwt/jwt/v5;version=3Dv5.3.1;sha256sum=3D5c9a=
74494e2bc746cee56558b5473252af5767f7ea4044caa9ea0fa2a056fec7 \
+    gomod://github.com/golang-sql/civil;version=3Dv0.0.0-20220223132316-b8=
32511892a9;sha256sum=3D996885e1a4ab63cba0eb3f8663ec48d693507da71d5632840932=
d7a630fbc84d \
+    gomod://github.com/golang-sql/sqlexp;version=3Dv0.1.0;sha256sum=3D8021=
5592aa894583e72096d7b585ee0635eb39c36667caeeb4a3c79da6c4f7af \
+    gomod://github.com/golangci/lint-1;version=3Dv0.0.0-20181222135242-d2c=
dd8c08219;mod=3D1;sha256sum=3Dd972ba79d354a4332dfe77f6287c40fa8389330c1d28b=
0142abc45bca4c5278f \
     gomod://github.com/google/btree;version=3Dv0.0.0-20180813153112-4030bb=
1f1f0c;mod=3D1;sha256sum=3Dcf12f487b0c289aca69d62b38fb224ec7ace357f1273da1f=
5fa578e991aa09a2 \
     gomod://github.com/google/btree;version=3Dv1.0.0;mod=3D1;sha256sum=3Dc=
f12f487b0c289aca69d62b38fb224ec7ace357f1273da1f5fa578e991aa09a2 \
-    gomod://github.com/google/flatbuffers;version=3Dv1.11.0;sha256sum=3Dff=
61e5077ecc7d46a2020c1b42e0a6405b50271f396d4dcc50c683345059af76 \
+    gomod://github.com/google/flatbuffers;version=3Dv1.11.0;mod=3D1;sha256=
sum=3Dcb44ac2050197d88d818288a3ef022582e356e63eceed9d4d8f5eacba729ead6 \
+    gomod://github.com/google/flatbuffers;version=3Dv25.9.23+incompatible;=
sha256sum=3D0796eaffede7dc6d4d3139e3afed9f69066bf1c03b7a6135db4bd48ea96f1c7=
d \
     gomod://github.com/google/go-cmp;version=3Dv0.2.0;mod=3D1;sha256sum=3D=
9c2736ea2c03fb1d94b2a1d496aa1a51726c764f158b9f6cde1d7465fc90f412 \
     gomod://github.com/google/go-cmp;version=3Dv0.3.0;mod=3D1;sha256sum=3D=
81df7917c225a9da7604b230d952fa278c60a8832c10d799385d134b05d5b087 \
     gomod://github.com/google/go-cmp;version=3Dv0.3.1;mod=3D1;sha256sum=3D=
81df7917c225a9da7604b230d952fa278c60a8832c10d799385d134b05d5b087 \
-    gomod://github.com/google/go-cmp;version=3Dv0.4.0;sha256sum=3D01fa1bb1=
f0e3e27d3685cb0aab442873dbc2abd9ed77ccb99279a3aaf3a09e04 \
+    gomod://github.com/google/go-cmp;version=3Dv0.4.0;mod=3D1;sha256sum=3D=
4036ab5636aa42bd313296cd3bfcb4c88912760c56a9e6655ae422d8767c80da \
+    gomod://github.com/google/go-cmp;version=3Dv0.5.2;mod=3D1;sha256sum=3D=
4036ab5636aa42bd313296cd3bfcb4c88912760c56a9e6655ae422d8767c80da \
+    gomod://github.com/google/go-cmp;version=3Dv0.5.5;mod=3D1;sha256sum=3D=
4036ab5636aa42bd313296cd3bfcb4c88912760c56a9e6655ae422d8767c80da \
+    gomod://github.com/google/go-cmp;version=3Dv0.7.0;sha256sum=3D64a9ce04=
6f2c320e3783fba0d1f4a15f8a18f0b009b67bf27f7630919db3f539 \
+    gomod://github.com/google/gofuzz;version=3Dv1.0.0;mod=3D1;sha256sum=3D=
fb009c01ee165bbaa85c85e8a3a794ea8e83f80714d4183465dc81d811b54427 \
     gomod://github.com/google/martian;version=3Dv2.1.0+incompatible;mod=3D=
1;sha256sum=3D1db357f56865909a6e939b240d8db1920df6000f610f90b0c3af3a093de60=
7e7 \
     gomod://github.com/google/pprof;version=3Dv0.0.0-20181206194817-3ea856=
7a2e57;mod=3D1;sha256sum=3Dd9b661202fb2d2f0206ad6a8ac63beca5d5335f2b1ce48dd=
b399472df47c56cc \
     gomod://github.com/google/pprof;version=3Dv0.0.0-20190515194954-54271f=
7e092f;mod=3D1;sha256sum=3Dd9b661202fb2d2f0206ad6a8ac63beca5d5335f2b1ce48dd=
b399472df47c56cc \
     gomod://github.com/google/pprof;version=3Dv0.0.0-20191218002539-d4f498=
aebedc;mod=3D1;sha256sum=3Dd5a5ad370ea0eb6892c9d448b5ad031cadc1600f76000a37=
9ff18752a4124356 \
+    gomod://github.com/google/pprof;version=3Dv0.0.0-20200212024743-f11f1d=
f84d12;mod=3D1;sha256sum=3Dd5a5ad370ea0eb6892c9d448b5ad031cadc1600f76000a37=
9ff18752a4124356 \
+    gomod://github.com/google/pprof;version=3Dv0.0.0-20200229191704-1ebb73=
c60ed3;mod=3D1;sha256sum=3Dd5a5ad370ea0eb6892c9d448b5ad031cadc1600f76000a37=
9ff18752a4124356 \
+    gomod://github.com/google/pprof;version=3Dv0.0.0-20200417002340-c6e0a8=
41f49a;mod=3D1;sha256sum=3Dd5a5ad370ea0eb6892c9d448b5ad031cadc1600f76000a37=
9ff18752a4124356 \
     gomod://github.com/google/renameio;version=3Dv0.1.0;mod=3D1;sha256sum=
=3Dba9b5eb0878008a891e16b08c17922b03f92c76a03e7bfe1832635eada1c1a35 \
-    gomod://github.com/google/uuid;version=3Dv1.2.0;mod=3D1;sha256sum=3D73=
da47b6338b00a082fd451aa35a3273d3adc09b8e9bba98dab01091e402af6e \
+    gomod://github.com/google/s2a-go;version=3Dv0.1.9;sha256sum=3Dbf8f4b15=
9d3fc201477822ed2514e4f05f58c764b78ffed73ec0accce5fb7f07 \
+    gomod://github.com/google/uuid;version=3Dv1.0.0;mod=3D1;sha256sum=3D73=
da47b6338b00a082fd451aa35a3273d3adc09b8e9bba98dab01091e402af6e \
+    gomod://github.com/google/uuid;version=3Dv1.1.1;mod=3D1;sha256sum=3D73=
da47b6338b00a082fd451aa35a3273d3adc09b8e9bba98dab01091e402af6e \
+    gomod://github.com/google/uuid;version=3Dv1.1.2;mod=3D1;sha256sum=3D73=
da47b6338b00a082fd451aa35a3273d3adc09b8e9bba98dab01091e402af6e \
+    gomod://github.com/google/uuid;version=3Dv1.6.0;sha256sum=3Dd0f02f3772=
17f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
+    gomod://github.com/googleapis/enterprise-certificate-proxy;version=3Dv=
0.3.6;sha256sum=3D6c44108f588c97a6a08b5ed907c3cc47dce31913f219a6d02b13e463d=
355603c \
     gomod://github.com/googleapis/gax-go/v2;version=3Dv2.0.4;mod=3D1;sha25=
6sum=3Da6540a244d01675556a1aa92431df81c0096f90877157fb399c51eb2fc9a696b \
-    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.0.5;sha256sum=3D8=
46b017e21fc01f408774051d4a10bfccd7c294e10a1ad5d725278889d5f1d42 \
+    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.0.5;mod=3D1;sha25=
6sum=3D87748f342884c2b8973df855c6c4a05f283bf56b59fd477a24d1af65d6903af2 \
+    gomod://github.com/googleapis/gax-go/v2;version=3Dv2.14.1;sha256sum=3D=
9f4409b30e8590e75f9669fc4a66f79ac1a06990e12e804e4b2d95cd27226640 \
+    gomod://github.com/googleapis/gnostic;version=3Dv0.0.0-20170729233727-=
0c5108395e2d;mod=3D1;sha256sum=3D3259b1d786f21f901d4569b104abd2ac81c5ec77aa=
5d106898e159f74b984bf2 \
+    gomod://github.com/googleapis/gnostic;version=3Dv0.4.0;mod=3D1;sha256s=
um=3Da9c4eb157a08f6c0b177174ffdcfe2d263d6a02832846a4d457622a03954bd8c \
+    gomod://github.com/gophercloud/gophercloud;version=3Dv0.1.0;mod=3D1;sh=
a256sum=3Db84327754810c2a2a9430d4e3d55be8cf995b5f644924686642d9c06af0f7ede \
+    gomod://github.com/gophercloud/gophercloud;version=3Dv0.10.0;mod=3D1;s=
ha256sum=3D9c742a142890780b0104be87dc768f3ff3bb6baf14f79e346dafb5008ff43e93=
 \
     gomod://github.com/gopherjs/gopherjs;version=3Dv0.0.0-20181017120253-0=
766667cb4d1;mod=3D1;sha256sum=3D944fb138bc57ae4e8ca52c34753248fdd2efbe060ed=
1e09862c59d59fb0b4feb \
+    gomod://github.com/gorilla/context;version=3Dv1.1.1;mod=3D1;sha256sum=
=3Db3fb84f160bd6b0c5d3514f7a6cb73d7866f786898dd34e4a696df97458df298 \
+    gomod://github.com/gorilla/mux;version=3Dv1.6.2;mod=3D1;sha256sum=3D88=
27ab3a54a02ef60897cdd377ba98fcf0d69b6f61ede1183124b99bf72878a0 \
+    gomod://github.com/gorilla/mux;version=3Dv1.7.3;mod=3D1;sha256sum=3D88=
27ab3a54a02ef60897cdd377ba98fcf0d69b6f61ede1183124b99bf72878a0 \
+    gomod://github.com/gorilla/mux;version=3Dv1.8.0;mod=3D1;sha256sum=3D47=
f94f3829136dccbbaa7f3c4110f740db37ff90dde79e6b336c732e1fda8d9c \
+    gomod://github.com/gorilla/websocket;version=3Dv0.0.0-20170926233335-4=
201258b820c;mod=3D1;sha256sum=3D226ab52ae83ee16301f1552e384c3486eb0243b3451=
cb4c9b07aa9c01550e556 \
+    gomod://github.com/gorilla/websocket;version=3Dv1.5.3;sha256sum=3Ddbbd=
31dd0f08548c5dc43e4c2f12bbba66abff5252b224b1cd06afbb72783a76 \
+    gomod://github.com/gregjones/httpcache;version=3Dv0.0.0-20180305231024=
-9cad4c3443a7;mod=3D1;sha256sum=3D878ae4217f2dce2c57f73d5f738beeb658f4e62ee=
99811647546a35c2b8e8da5 \
+    gomod://github.com/grpc-ecosystem/go-grpc-middleware;version=3Dv1.0.1-=
0.20190118093823-f849b5445de4;mod=3D1;sha256sum=3D916efdd5c8428aec35bf43d32=
edf59b7e37f45e2fa31c2f3685647af90c4d9c6 \
+    gomod://github.com/grpc-ecosystem/go-grpc-prometheus;version=3Dv1.2.0;=
mod=3D1;sha256sum=3D0e04992f863403963baeb57661790fd94c5a355da028018ca6cd32d=
40216353a \
+    gomod://github.com/grpc-ecosystem/grpc-gateway;version=3Dv1.14.4;mod=
=3D1;sha256sum=3D98b7e9773e63d3de62cabf291351542203b6b69527dbe607bc67dc355e=
58aab1 \
+    gomod://github.com/grpc-ecosystem/grpc-gateway;version=3Dv1.16.0;sha25=
6sum=3D377b03aef288b34ed894449d3ddba40d525dd7fb55de6e79045cdf499e7fe565 \
+    gomod://github.com/grpc-ecosystem/grpc-gateway;version=3Dv1.9.5;mod=3D=
1;sha256sum=3D0f4448ca90b2e405302f71531fec4b42df6f60bd77e5031a389419b62561c=
a48 \
+    gomod://github.com/gsterjov/go-libsecret;version=3Dv0.0.0-201610010947=
33-a6f4afe4910c;mod=3D1;sha256sum=3D9056c469e0f3b4fa6733316cf9d853513cd17e7=
eb1e63ad2a36efb7551585360 \
+    gomod://github.com/hashicorp/consul/api;version=3Dv1.3.0;mod=3D1;sha25=
6sum=3D2b9201edd6a378f60879cda2f3a3cea48ebe7f83ae50666c3f9a83bf4adb3569 \
+    gomod://github.com/hashicorp/consul/api;version=3Dv1.4.0;mod=3D1;sha25=
6sum=3D1c004694894be941c367d6ad31fce1574ceb4ebadb42ee56fd0fd4a0d4f4db9e \
+    gomod://github.com/hashicorp/consul/sdk;version=3Dv0.3.0;mod=3D1;sha25=
6sum=3D492d6306db0e2ae22a69f0249bc22323b4c5c1888345ffdbb449fffc59416cae \
+    gomod://github.com/hashicorp/consul/sdk;version=3Dv0.4.0;mod=3D1;sha25=
6sum=3D265343d1d5c3911bf3bc8da98fa89a930c25078b3de54e84f7f7123efab92ba0 \
+    gomod://github.com/hashicorp/errwrap;version=3Dv1.0.0;mod=3D1;sha256su=
m=3D93985e11af40e6301f25d7f83cc4032d2d6d22f338aee277471a89364c700b29 \
+    gomod://github.com/hashicorp/go-cleanhttp;version=3Dv0.5.0;mod=3D1;sha=
256sum=3D3b0ef4f198843e4c9a68f74b456d9ae25c4eb5098c3e52665b19153176c080df \
+    gomod://github.com/hashicorp/go-cleanhttp;version=3Dv0.5.1;mod=3D1;sha=
256sum=3D3b0ef4f198843e4c9a68f74b456d9ae25c4eb5098c3e52665b19153176c080df \
+    gomod://github.com/hashicorp/go-hclog;version=3Dv0.12.0;mod=3D1;sha256=
sum=3Dde92fcc6f26213c8fe4fe6c3fabbaac6101f71e2da0bf8bc9c3aa542038cbcba \
+    gomod://github.com/hashicorp/go-hclog;version=3Dv0.12.2;mod=3D1;sha256=
sum=3Dde92fcc6f26213c8fe4fe6c3fabbaac6101f71e2da0bf8bc9c3aa542038cbcba \
+    gomod://github.com/hashicorp/go-immutable-radix;version=3Dv1.0.0;mod=
=3D1;sha256sum=3D171a92df70eb519629fec3566c37a67ca67dcda669878e523571b78886=
17b487 \
+    gomod://github.com/hashicorp/go-immutable-radix;version=3Dv1.2.0;mod=
=3D1;sha256sum=3D171a92df70eb519629fec3566c37a67ca67dcda669878e523571b78886=
17b487 \
+    gomod://github.com/hashicorp/go-msgpack;version=3Dv0.5.3;mod=3D1;sha25=
6sum=3D3826cb2dc9bffd8d5bad6d17f52fd19fd4db203872abec62b9ebf4057b1fb1d7 \
+    gomod://github.com/hashicorp/go-multierror;version=3Dv1.0.0;mod=3D1;sh=
a256sum=3D4e607899c8ddb9bc93ed33f24d7af119ff10241249d639864821173149e1cbc2 \
+    gomod://github.com/hashicorp/go-retryablehttp;version=3Dv0.5.3;mod=3D1=
;sha256sum=3D660941c82d8c3afcbc307bdb799fa626ca6b708252343c999d1dca1c99f4ed=
fb \
+    gomod://github.com/hashicorp/go-rootcerts;version=3Dv1.0.0;mod=3D1;sha=
256sum=3D8fba020af084e80ed7db009664fe7804b2bfd50efbe440989765b5e98b175382 \
+    gomod://github.com/hashicorp/go-rootcerts;version=3Dv1.0.2;mod=3D1;sha=
256sum=3D35a1cf75e24cb06f2b6013c16fdfbb13b740a8dd289fc33214b0c03b29976513 \
+    gomod://github.com/hashicorp/go-sockaddr;version=3Dv1.0.0;mod=3D1;sha2=
56sum=3Df081fe4e97b8e5de3a816b45676cee98f8f238740c4bc8bf67755a8ad507db1e \
+    gomod://github.com/hashicorp/go-sockaddr;version=3Dv1.0.2;mod=3D1;sha2=
56sum=3Deb69cf0878ce7fd5e7e4713c7a447110ca0fbde7a52dbf13aa84c36618792972 \
+    gomod://github.com/hashicorp/go-syslog;version=3Dv1.0.0;mod=3D1;sha256=
sum=3D628ea5197c3c1c9f1e04c7354d9323d12ccb79b1f8a851f817e3bd04f6828aa6 \
+    gomod://github.com/hashicorp/go-uuid;version=3Dv1.0.0;mod=3D1;sha256su=
m=3D1c4a96ad155de1eab04062a5be4010bb9aaa371252aed524217c2e69c14adecf \
+    gomod://github.com/hashicorp/go-uuid;version=3Dv1.0.1;mod=3D1;sha256su=
m=3D1c4a96ad155de1eab04062a5be4010bb9aaa371252aed524217c2e69c14adecf \
+    gomod://github.com/hashicorp/go-version;version=3Dv1.2.0;mod=3D1;sha25=
6sum=3Deaae97e899a62e9c8e02ac5d173c3ab6834385fc18ef89b6dcbdf6986bab3ed1 \
+    gomod://github.com/hashicorp/go.net;version=3Dv0.0.1;mod=3D1;sha256sum=
=3D9f788c06cdc38f241d7ab6da80f075de30258a64e3bcf1185bb9982fbd629be8 \
     gomod://github.com/hashicorp/golang-lru;version=3Dv0.5.0;mod=3D1;sha25=
6sum=3Decc563d3f4cecb531a6f029401d45ba6c1d04330e104bc4535d84a5187249ab0 \
     gomod://github.com/hashicorp/golang-lru;version=3Dv0.5.1;mod=3D1;sha25=
6sum=3Decc563d3f4cecb531a6f029401d45ba6c1d04330e104bc4535d84a5187249ab0 \
-    gomod://github.com/huandu/xstrings;version=3Dv1.3.2;mod=3D1;sha256sum=
=3D33c7a6cfa483a6d2c3da52bf870469c716fe5948bbc3177868c726e7d73bba00 \
+    gomod://github.com/hashicorp/golang-lru;version=3Dv0.5.4;mod=3D1;sha25=
6sum=3D1618fd16c29c3e3a09499a103e2e32b63c268d8206c901d48da72e281f4e3bbe \
+    gomod://github.com/hashicorp/logutils;version=3Dv1.0.0;mod=3D1;sha256s=
um=3Dabc76131b179f8555c8c18dc3e2061ddefd42b7d7c8cecb2447f0669a27cf944 \
+    gomod://github.com/hashicorp/mdns;version=3Dv1.0.0;mod=3D1;sha256sum=
=3D61acc464cc18bafc762ce7006e30d1fd29ac7dbe152786bfb8eab314c2534e7b \
+    gomod://github.com/hashicorp/mdns;version=3Dv1.0.1;mod=3D1;sha256sum=
=3Dd3828932dc71e786f08ce8b68e0b32cd5255ee488caacb662582e4598f85d5c4 \
+    gomod://github.com/hashicorp/memberlist;version=3Dv0.1.3;mod=3D1;sha25=
6sum=3Db0d2db336e2c8dd64b8f816cefd872c83fb41f338b9f90b2129455ad15cd60d6 \
+    gomod://github.com/hashicorp/memberlist;version=3Dv0.1.4;mod=3D1;sha25=
6sum=3Db0d2db336e2c8dd64b8f816cefd872c83fb41f338b9f90b2129455ad15cd60d6 \
+    gomod://github.com/hashicorp/memberlist;version=3Dv0.2.0;mod=3D1;sha25=
6sum=3Dec2b7d605680655a4d8fed2b923797963b3a01b0dfd5412901bb0201634540ad \
+    gomod://github.com/hashicorp/serf;version=3Dv0.8.2;mod=3D1;sha256sum=
=3D23dcaac47064f8cf4e97fef920ae50d42b87d5deacbef6a4431cfa50c864e9c6 \
+    gomod://github.com/hashicorp/serf;version=3Dv0.9.0;mod=3D1;sha256sum=
=3D71ad48253e525be2fc316d0481fa9f71a14ff1a61c9cb12bcb8a27ef01b13f49 \
+    gomod://github.com/hpcloud/tail;version=3Dv1.0.0;mod=3D1;sha256sum=3D0=
005c9955199580a5b950e2a03416555cc0dd8d362ed9a919b4a266b837e209a \
+    gomod://github.com/huandu/xstrings;version=3Dv1.0.0;mod=3D1;sha256sum=
=3D8621661cc9312d7998b5b3857bc30fe7680717fa102fbd41f456cd520040e57f \
+    gomod://github.com/hudl/fargo;version=3Dv1.3.0;mod=3D1;sha256sum=3D160=
ff5796c02ef94903518e7e07bea578be781cd1c9ffb43b2b35334a147f670 \
     gomod://github.com/ianlancetaylor/demangle;version=3Dv0.0.0-2018110203=
2728-5e5cf60278f6;mod=3D1;sha256sum=3D1d0a9d9779b87484af4fdb9b596e6632989c8=
28a027a16cebaa4d21c9bdb3dea \
-    gomod://github.com/imdario/mergo;version=3Dv0.3.12;mod=3D1;sha256sum=
=3D31bbd3c9d8b390093bf1f10994207cbf5c158797283911af5dad728a344e3af9 \
+    gomod://github.com/imdario/mergo;version=3Dv0.3.4;mod=3D1;sha256sum=3D=
b5bce6ab66c097f3454be93c3d25b7daddf49183f5d5bac776c81c456bbdcb00 \
+    gomod://github.com/imdario/mergo;version=3Dv0.3.5;mod=3D1;sha256sum=3D=
b5bce6ab66c097f3454be93c3d25b7daddf49183f5d5bac776c81c456bbdcb00 \
     gomod://github.com/inconshreveable/mousetrap;version=3Dv1.0.0;mod=3D1;=
sha256sum=3D391daebc93b0df9bb89a89b14bfa60268d9eb9e27623ec415041abababdd005=
c \
-    gomod://github.com/influxdata/flux;version=3Dv0.65.1;sha256sum=3D4e852=
d323259da1c3f3a947e2c81460e922323b67345539f63e5f37f3f51a25c \
-    gomod://github.com/influxdata/influxql;version=3Dv1.1.1-0.202008281444=
57-65d3ef77d385;sha256sum=3D9808223fcf16ac4f384dc1a4c74f97460541d03a3078f21=
cb4c7004275f5f94d \
-    gomod://github.com/influxdata/line-protocol;version=3Dv0.0.0-201805221=
52040-32c6aa80de5e;sha256sum=3D6111b5e459106f7003477186aa2e34423dbe0c539839=
44a07d8b835ff8c7757c \
-    gomod://github.com/influxdata/pkg-config;version=3Dv0.2.8;mod=3D1;sha2=
56sum=3Dcb101f1b8f52a9d96c246dd29d91110d4fe712b2ad9e15bcbe127af5ba64c63f \
+    gomod://github.com/influxdata/athenadriver/v2;version=3Dv2.0.0;sha256s=
um=3D08a48b798626f9c108434a8601b68787b074c1453afed586f7891cc23beba3ef \
+    gomod://github.com/influxdata/flux;version=3Dv0.200.0;sha256sum=3D4c6d=
00e9eee6513aeeec1295359b2a3fa57be0b3b6a47939018242b5bced640c \
+    gomod://github.com/influxdata/flux;version=3Dv0.65.0;mod=3D1;sha256sum=
=3D83adda98ccd5a464d8c48d34ebd93ecda79acd8f1a4cc4e5ac06c3923170ae3d \
+    gomod://github.com/influxdata/gosnowflake/v2;version=3Dv2.0.0;sha256su=
m=3Db417e6f3a7dada550ceae031fc4e5035fd08a3a4ca0ca5401069c8742c67cf08 \
+    gomod://github.com/influxdata/httprouter;version=3Dv1.3.1-0.2019112210=
4820-ee83e2772f69;sha256sum=3Def9333cac30fec1fab0a006632394fd4289a7a9ae559c=
9ed8f45ecf0233cfb4b \
+    gomod://github.com/influxdata/influxdb;version=3Dv1.8.0;mod=3D1;sha256=
sum=3Dbe5c4ed4ec37d90883d90c8db8dbd8baa626f14fba511a688a50ec3bf47c8479 \
+    gomod://github.com/influxdata/influxdb-client-go/v2;version=3Dv2.3.1-0=
.20210518120617-5d1fff431040;sha256sum=3D62ca3e004452948177e4632f2990281206=
fac0d41aedcffb6e75ce18d72186a8 \
+    gomod://github.com/influxdata/influxdb1-client;version=3Dv0.0.0-201912=
09144304-8bf82d3c094d;mod=3D1;sha256sum=3Df66e18e4eb4f3b3055fd8b1ecdfd53a39=
eadc805af6322a27c08fd22b0c4d8da \
+    gomod://github.com/influxdata/influxql;version=3Dv1.1.0;mod=3D1;sha256=
sum=3Df5ca26664f4831de4d8b58c4230a0b789c267ed8f4d699216ec1fcd1fc156d7e \
+    gomod://github.com/influxdata/influxql;version=3Dv1.4.1;sha256sum=3D46=
b7b45733c554882baec601c5a9ed1d1787d5def305c4001f91e434f3356a3e \
+    gomod://github.com/influxdata/line-protocol;version=3Dv0.0.0-201805221=
52040-32c6aa80de5e;mod=3D1;sha256sum=3Db1cc5c487c58d0fbab1f62ba7189fc928bc9=
bd49a6af03783526e581b6f8a391 \
+    gomod://github.com/influxdata/line-protocol;version=3Dv0.0.0-202003272=
22509-2487e7298839;sha256sum=3D5136447167086a6b8ac748f3d74b716940f872403423=
81c1ac64889a085127c1 \
+    gomod://github.com/influxdata/line-protocol/v2;version=3Dv2.0.0-202103=
12151457-c52fdecb625a;mod=3D1;sha256sum=3D56de45744fc3714ac26f755367f92d910=
16804054b851f9bd34cf58bb77dd543 \
+    gomod://github.com/influxdata/line-protocol/v2;version=3Dv2.1.0;mod=3D=
1;sha256sum=3D6f1e8b643a8cb5d9e187134c0fa2ff08fe804cc8c34c01f5ed4c0434176bb=
57e \
+    gomod://github.com/influxdata/line-protocol/v2;version=3Dv2.2.1;sha256=
sum=3Da3a0dc732f3c7e1dce136bfb04f39dc18e222a1b9817aa6f7307f45cf27e435f \
+    gomod://github.com/influxdata/line-protocol-corpus;version=3Dv0.0.0-20=
210519164801-ca6fa5da0184;mod=3D1;sha256sum=3D8962c5ee65fd60ab17ffa3eaf33e8=
283c6557ae6c23bc153fe1eb8f1994ec6fc \
+    gomod://github.com/influxdata/line-protocol-corpus;version=3Dv0.0.0-20=
210922080147-aa28ccfb8937;mod=3D1;sha256sum=3D8dfc6cfdd107cdb9b231c576cd04e=
7edfaf080ca7d15ac2299d78b73f41c1979 \
+    gomod://github.com/influxdata/pkg-config;version=3Dv0.3.0;mod=3D1;sha2=
56sum=3Dd61e60b60e7015374a1e738dc3af4d9096defc2bdb16a890b258ee58def35b15 \
     gomod://github.com/influxdata/promql/v2;version=3Dv2.12.0;mod=3D1;sha2=
56sum=3D2fb1192f95246742bc82ae5736910e4ad6b791d8e4616b998f126ac2dbe7f0b6 \
     gomod://github.com/influxdata/roaring;version=3Dv0.4.13-0.201808091811=
01-fc520f41fab6;sha256sum=3D7b38a79854fee9589bd94c707a3a93697660ad831642d30=
729a2dfbecd57beeb \
-    gomod://github.com/influxdata/tdigest;version=3Dv0.0.0-20181121200506-=
bf2b5ad3c0a9;sha256sum=3D5d6b056d98d1e7e9cd884aea4e73934cc8ea89218eb43ee1d5=
140d3ccb34ed52 \
+    gomod://github.com/influxdata/tdigest;version=3Dv0.0.0-20181121200506-=
bf2b5ad3c0a9;mod=3D1;sha256sum=3Deb912a861b93d94ce716279409b0270a4320819ce9=
79361ea93ec8010db06284 \
+    gomod://github.com/influxdata/tdigest;version=3Dv0.0.2-0.2021021619461=
2-fc98d27c9e8b;sha256sum=3D8428b1a86f73f701ac1f4fba74ba02c5cb6b2adaf8fa1328=
2d5a60e5f3071b0c \
     gomod://github.com/influxdata/usage-client;version=3Dv0.0.0-2016082918=
0054-6d3895376368;sha256sum=3D6a33ba80b3d59a7aeaba3d32a71033f729b6de8e746ab=
6133f97fba9810532df \
+    gomod://github.com/influxdata/vertica-sql-go;version=3Dv1.3.5;sha256su=
m=3Dc4c31ded54b8e671146eaaefcac550611e0bbdae29f0bad0691cddf138df4a75 \
+    gomod://github.com/jackc/pgpassfile;version=3Dv1.0.0;sha256sum=3D1cc79=
fb0b80f54b568afd3f4648dd1c349f746ad7c379df8d7f9e0eb1cac938b \
+    gomod://github.com/jackc/pgservicefile;version=3Dv0.0.0-20240606120523=
-5a60cdf6a761;sha256sum=3Dc9e31c91aebf96eb246bd410d1849cc7666d955a1e20ca2eb=
a1c30b4eb89335f \
+    gomod://github.com/jackc/pgx/v5;version=3Dv5.9.2;sha256sum=3D0e8e84566=
30e580729cd1b06bf402cc6b98b57ec3a867df0e89e6ff27aa361c9 \
+    gomod://github.com/jackc/puddle/v2;version=3Dv2.2.2;sha256sum=3Df1f078=
9098a0bcb5ff3c7024f9ee387a6748446e1bc6713b13a63d763a9fb11e \
+    gomod://github.com/jedib0t/go-pretty/v6;version=3Dv6.2.7;sha256sum=3D9=
86eecbbf00901df23ed4222bbf891c107583cb9bc46d7bcfb310a357c4071b2 \
+    gomod://github.com/jessevdk/go-flags;version=3Dv1.4.0;mod=3D1;sha256su=
m=3D9fff48f350dbc6bb066594e94496defa195e8b55206d261ca5b2f989f6782a2d \
+    gomod://github.com/jmespath/go-jmespath;version=3Dv0.0.0-2018020620154=
0-c2b33e8439af;mod=3D1;sha256sum=3D7ee1d46a3b5185e56571627ef6a029c997f85078=
1bcc487e06c058c0723c8234 \
+    gomod://github.com/jmespath/go-jmespath;version=3Dv0.3.0;mod=3D1;sha25=
6sum=3D65224ca1da4e915539fb55b3d61c5433ce451f90188af1d7d2e7cc291703085c \
+    gomod://github.com/joeshaw/multierror;version=3Dv0.0.0-20140124173710-=
69b34d4ec901;sha256sum=3De31f735c5f42ac65aef51a70ba1a32b5ac34067a7ba0624192=
dd41e5ea03aa1e \
+    gomod://github.com/joho/godotenv;version=3Dv1.3.0;mod=3D1;sha256sum=3D=
e711b6177082ae350fc8c4ee3a06b67e2553d11752c6e803ae59106ea56f3a8f \
+    gomod://github.com/jonboulle/clockwork;version=3Dv0.1.0;mod=3D1;sha256=
sum=3D3cc31801c6bfe4b6c50f1db00f27f7363d64372536eb80c4b7ad9dcf8c9fb6e0 \
+    gomod://github.com/jpillora/backoff;version=3Dv1.0.0;mod=3D1;sha256sum=
=3Dbd54c7ac2f7e662161201749d6283a23465cae73baa38fa5a7ce96277103c67b \
     gomod://github.com/json-iterator/go;version=3Dv1.1.6;mod=3D1;sha256sum=
=3Db19a228769664c12bf25dd18d51c5c53fdaf45c22971a973545f0b0213504e4f \
+    gomod://github.com/json-iterator/go;version=3Dv1.1.7;mod=3D1;sha256sum=
=3D45bc9de2a05f3378f7a9de50b23b0f40683ec10ce9e5eb93336f357edaad7a32 \
+    gomod://github.com/json-iterator/go;version=3Dv1.1.8;mod=3D1;sha256sum=
=3D45bc9de2a05f3378f7a9de50b23b0f40683ec10ce9e5eb93336f357edaad7a32 \
+    gomod://github.com/json-iterator/go;version=3Dv1.1.9;mod=3D1;sha256sum=
=3D45bc9de2a05f3378f7a9de50b23b0f40683ec10ce9e5eb93336f357edaad7a32 \
     gomod://github.com/jstemmer/go-junit-report;version=3Dv0.0.0-201901061=
44839-af01ea7f8024;mod=3D1;sha256sum=3Df84f3cead6a10518963553122db9fe2fd32f=
21a8b2ee21037f03c5d3e793ecb6 \
     gomod://github.com/jstemmer/go-junit-report;version=3Dv0.9.1;mod=3D1;s=
ha256sum=3Da95b0023e341a69205d350697ee18cb5118f968199d2cb06af5c83ed73f97bd4=
 \
-    gomod://github.com/jsternberg/zap-logfmt;version=3Dv1.0.0;sha256sum=3D=
dd33549ed83a5bb7c491b201ac1a615795395ba4234546f20187158734e605ea \
+    gomod://github.com/jsternberg/zap-logfmt;version=3Dv1.0.0;mod=3D1;sha2=
56sum=3De1c3a95577a91674bf67291d9f85f8d5468d3ada5145bba05ad2e880f84adfcb \
+    gomod://github.com/jsternberg/zap-logfmt;version=3Dv1.2.0;sha256sum=3D=
04fcbcf1ef6f09169218324a5b3a8453ffecb62c3669e2102ffc96cf599ef876 \
     gomod://github.com/jtolds/gls;version=3Dv4.20.0+incompatible;mod=3D1;s=
ha256sum=3D36d5a8f7e885fc4a9afc85264f4601186c26ba2396777d523524457ace9f0936=
 \
     gomod://github.com/julienschmidt/httprouter;version=3Dv1.2.0;mod=3D1;s=
ha256sum=3D91419d7ed83ae8ed754f26db1570f05b97ff6a615fbc91cb7fe8148af567fb25=
 \
+    gomod://github.com/julienschmidt/httprouter;version=3Dv1.3.0;mod=3D1;s=
ha256sum=3D6a7d6cc597184a0cb3fdafe2b355d844c7879a3751b7f81dec8ff0216cc7bb7d=
 \
     gomod://github.com/jung-kurt/gofpdf;version=3Dv1.0.3-0.20190309125859-=
24315acbbda5;mod=3D1;sha256sum=3D423bc5735a6cad4fed7132fba639997aa739b90f89=
f4f71f93b297335fbc80d9 \
     gomod://github.com/jwilder/encoding;version=3Dv0.0.0-20170811194829-b4=
e1701a28ef;sha256sum=3D91ab650780db18684a70137cbb34189c171c29a23aab48816c8b=
ca74dbb012e9 \
+    gomod://github.com/karrick/godirwalk;version=3Dv1.10.3;mod=3D1;sha256s=
um=3D78bab1bb6f2e42534cefb0206e9a3d127f2302f89f3501b6af8daa6fbceb30ff \
+    gomod://github.com/karrick/godirwalk;version=3Dv1.8.0;mod=3D1;sha256su=
m=3D4af7c8d3d838288d7e3e47f55ecb74710f0938baeb57c0f70a1b7645dfab1e06 \
+    gomod://github.com/kisielk/errcheck;version=3Dv1.1.0;mod=3D1;sha256sum=
=3D2d5d11bc9682e4c2cdddc8b958174daaab6a7b44f2c76840c7c9760fbd9a2422 \
     gomod://github.com/kisielk/errcheck;version=3Dv1.2.0;mod=3D1;sha256sum=
=3Dba40b7ac886ff2430eee507f0b6cc9c109d9e56ce91ffe527fdde56a9ef5e569 \
     gomod://github.com/kisielk/errcheck;version=3Dv1.5.0;mod=3D1;sha256sum=
=3D107d26460d41b5322b6911c9b5eb233117421943b3a1453ba99f01c4fdf2f8e8 \
     gomod://github.com/kisielk/gotool;version=3Dv1.0.0;mod=3D1;sha256sum=
=3D77aca7bffc0ec29fc9f088d5962ab3128f405d7b10c7ceb9693ff7a08958955d \
-    gomod://github.com/klauspost/compress;version=3Dv1.4.0;sha256sum=3D4af=
2ed530c00d9d09a72af0b4188dac27a38548ebbd953db7f3fb22a7f671a49 \
-    gomod://github.com/klauspost/cpuid;version=3Dv0.0.0-20170728055534-ae7=
887de9fa5;sha256sum=3D7073c12479a7d29db4ddaa4250a029b165fcc43c25987f43525ae=
9ea3e7ab102 \
+    gomod://github.com/klauspost/asmfmt;version=3Dv1.3.2;mod=3D1;sha256sum=
=3D85b72f83775270625accf973366193605e8d1c2d39f7a9c9532b2c67fd8e89ce \
+    gomod://github.com/klauspost/compress;version=3Dv1.18.0;sha256sum=3Dc4=
679e4cbc820a21758199d985be754abf5eb2a38e6f1de95cd70b2e7ef06905 \
+    gomod://github.com/klauspost/compress;version=3Dv1.4.0;mod=3D1;sha256s=
um=3D28a209d31984fd50b6724085eda0425f5d7b40de3b692bd98b296eac29fd1ed0 \
+    gomod://github.com/klauspost/compress;version=3Dv1.9.5;mod=3D1;sha256s=
um=3D28a209d31984fd50b6724085eda0425f5d7b40de3b692bd98b296eac29fd1ed0 \
+    gomod://github.com/klauspost/cpuid;version=3Dv0.0.0-20170728055534-ae7=
887de9fa5;mod=3D1;sha256sum=3D9b443b5b06355eca91f4e773a4df7d8a3bf0c9abad5ff=
472d6973e688e6a9392 \
+    gomod://github.com/klauspost/cpuid/v2;version=3Dv2.2.11;sha256sum=3D11=
af35f23e79ea4598a839f1c2299ce8a4f6e329eda2383e5324e19083a7ddfd \
     gomod://github.com/klauspost/crc32;version=3Dv0.0.0-20161016154125-cb6=
bfca970f6;sha256sum=3D6b632853a19f039138f251f94dbbdfdb72809adc3a02da08e4301=
d3d48275b06 \
     gomod://github.com/klauspost/pgzip;version=3Dv1.0.2-0.20170402124221-0=
bf5dcad4ada;sha256sum=3Ded381fd7fbfbdb0379158426552b772bbaca91d9fee1a112a84=
d4500da072dd5 \
     gomod://github.com/konsorten/go-windows-terminal-sequences;version=3Dv=
1.0.1;mod=3D1;sha256sum=3D6b69dafd3cf64d7b57e978848a7e271a2be0a04d9a2564dd2=
556491d27d0a034 \
+    gomod://github.com/konsorten/go-windows-terminal-sequences;version=3Dv=
1.0.2;mod=3D1;sha256sum=3D6b69dafd3cf64d7b57e978848a7e271a2be0a04d9a2564dd2=
556491d27d0a034 \
     gomod://github.com/kr/logfmt;version=3Dv0.0.0-20140226030751-b84e30acd=
515;mod=3D1;sha256sum=3Deea467153d80336f6174d40d1ca022618c4f3b93610fd620409=
29ffe009ba9a6 \
     gomod://github.com/kr/pretty;version=3Dv0.1.0;mod=3D1;sha256sum=3De3d5=
d46d2f6ac94a666a54b5e867ec16bf199d9f4b700827cd731607efdd109a \
+    gomod://github.com/kr/pretty;version=3Dv0.2.0;mod=3D1;sha256sum=3Dc2ae=
28bd5bb8e8f9076955126768ab7a147952deea9fdbcb373c53cc18870f82 \
+    gomod://github.com/kr/pretty;version=3Dv0.2.1;mod=3D1;sha256sum=3Dc2ae=
28bd5bb8e8f9076955126768ab7a147952deea9fdbcb373c53cc18870f82 \
     gomod://github.com/kr/pty;version=3Dv1.1.1;mod=3D1;sha256sum=3D6da4c9c=
7364446894e5ef877e19f985cd51d671ce6e8f4ca87862b449f6dd7f6 \
+    gomod://github.com/kr/pty;version=3Dv1.1.5;mod=3D1;sha256sum=3Df8b3d34=
bb2bae2cee7f153fa31049f329746f32749efdd3ca696a761547010fd \
     gomod://github.com/kr/text;version=3Dv0.1.0;mod=3D1;sha256sum=3D2fba95=
29e5c13dde62f371ef7383baf04d7132501dac6aa08e910f9ec0bf85c5 \
-    gomod://github.com/kraj/term;version=3Dv0.0.0-20210111231523-7c42fcb0e=
627;sha256sum=3D2844f2df80326fc92738f066fd345085b0cbeee25b57164bd47d53d3818=
87585 \
-    gomod://github.com/kraj/xxhash;version=3Dv1.1.1-0.20211201014032-8254a=
11eab56;sha256sum=3D92170ae7fb1fce0b6a2226b024e94da6b033bac6a57b4d7e14e5318=
6c35336d8 \
-    gomod://github.com/lib/pq;version=3Dv1.0.0;sha256sum=3D8aa4a8870dbd30c=
8b143fe70f121c3ea917b6483251d1384da1b01fc6c6f6c30 \
+    gomod://github.com/kr/text;version=3Dv0.2.0;mod=3D1;sha256sum=3Df63879=
b204f6ce895cea53594b814f5ac0af08486b33b1ca79c657384efbc726 \
+    gomod://github.com/kylelemons/godebug;version=3Dv0.0.0-20160406211939-=
eadb3ce320cb;mod=3D1;sha256sum=3Deff9d132b7b92dce0687585618a0d0cc5ca7073d69=
ab1d186e46acd05712676d \
+    gomod://github.com/kylelemons/godebug;version=3Dv1.1.0;sha256sum=3Ddbb=
d0ce8c2f4932bb03704d73026b21af12bd68d5b8f4798dbf10a487a2b6d13 \
+    gomod://github.com/labstack/echo/v4;version=3Dv4.2.1;mod=3D1;sha256sum=
=3Db136fb7ed4f0ddf71b1a95f402c602c13a07d0720f2926f31f33aea94632279e \
+    gomod://github.com/labstack/gommon;version=3Dv0.3.0;mod=3D1;sha256sum=
=3Db435209e065a0a063091ff08642da82acae678e2448968e77303fe3fd682394e \
+    gomod://github.com/lib/pq;version=3Dv1.0.0;mod=3D1;sha256sum=3D4c8ac83=
a989579853015fde612e6563b26cb67d1b937649bbe0a1877ac249114 \
+    gomod://github.com/lightstep/lightstep-tracer-common/golang/gogo;versi=
on=3Dv0.0.0-20190605223551-bc2310a04743;mod=3D1;sha256sum=3D85e20c08c4217d8=
222d320cc9cf100ea3d30acb489d52e7af4bd849476a2f4dd \
+    gomod://github.com/lightstep/lightstep-tracer-go;version=3Dv0.18.1;mod=
=3D1;sha256sum=3D51aa510551ca5525da55672394a3c03294d3dfffb65395f0b255724c9a=
a74156 \
+    gomod://github.com/lyft/protoc-gen-validate;version=3Dv0.0.13;mod=3D1;=
sha256sum=3Dd39818a343133fe773d2e54fff3b4cbc38ea1fc85d98a58218881a6fe848a87=
3 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.0.0-20160728113105-d5b=
7844b561a;mod=3D1;sha256sum=3D2658252001c26bdfe2d016fd64f66ee7b8cc909889ac4=
b70a35143100e869b31 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.0.0-20180823135443-607=
11f1a8329;mod=3D1;sha256sum=3D2658252001c26bdfe2d016fd64f66ee7b8cc909889ac4=
b70a35143100e869b31 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.0.0-20190312143242-1de=
009706dbe;mod=3D1;sha256sum=3D2658252001c26bdfe2d016fd64f66ee7b8cc909889ac4=
b70a35143100e869b31 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.0.0-20190614124828-94d=
e47d64c63;mod=3D1;sha256sum=3D2658252001c26bdfe2d016fd64f66ee7b8cc909889ac4=
b70a35143100e869b31 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.0.0-20190626092158-b2c=
cc519800e;mod=3D1;sha256sum=3D2658252001c26bdfe2d016fd64f66ee7b8cc909889ac4=
b70a35143100e869b31 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.7.0;mod=3D1;sha256sum=
=3D8f5b54558889cd85947dd1f39670e3775580b48b82b91115c3f2e85e6dd6ed00 \
+    gomod://github.com/mailru/easyjson;version=3Dv0.7.1;mod=3D1;sha256sum=
=3D8f5b54558889cd85947dd1f39670e3775580b48b82b91115c3f2e85e6dd6ed00 \
+    gomod://github.com/markbates/oncer;version=3Dv0.0.0-20181203154359-bf2=
de49a0be2;mod=3D1;sha256sum=3Dcf99cdb86f672d7406c3540ac8ae06d1abc0fec545b94=
9f5e864ebe53740a242 \
+    gomod://github.com/markbates/safe;version=3Dv1.0.1;mod=3D1;sha256sum=
=3D8bd23c2c81af302e7f8033e66bb4baa04f130a255f4ae899cc7bb0381ad64581 \
+    gomod://github.com/matryer/moq;version=3Dv0.0.0-20190312154309-6cfb055=
8e1bd;mod=3D1;sha256sum=3Dc6fba66a0def44848f579dbb9e68d667d4e3d5aac2b32be37=
1af131578c5db4f \
     gomod://github.com/mattn/go-colorable;version=3Dv0.0.9;mod=3D1;sha256s=
um=3D42e24895f7279f25a71f4301827c952047b1d779a6c8d0cc602f6f9a8dfd990a \
-    gomod://github.com/mattn/go-isatty;version=3Dv0.0.4;sha256sum=3D867a0f=
2496147b51a633de2ccda78fe1de790c1a6d00b9eb6d70bcc392426201 \
-    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.3;sha256sum=3D485=
68ed111397ccf7442430dedeb8ccee14c5d7e9060341b5224384c775324dd \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.13;mod=3D1;sha256=
sum=3Dd6743ae2eae65716122f12b42c9f3f83a805c0ae32bd3c553d4a6f1bcb9243a5 \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.2;mod=3D1;sha256s=
um=3Da1161e694ac3bdfebf8550b34d8273fafddbe76fda0c62e85440f71799e56b9d \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.4;mod=3D1;sha256s=
um=3Da1161e694ac3bdfebf8550b34d8273fafddbe76fda0c62e85440f71799e56b9d \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.6;mod=3D1;sha256s=
um=3Dadff3e24384bcd2ecf0c6d6a1a9e4e31065401e9b5d29ce6a120255ab3c02313 \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.7;mod=3D1;sha256s=
um=3Dadff3e24384bcd2ecf0c6d6a1a9e4e31065401e9b5d29ce6a120255ab3c02313 \
+    gomod://github.com/mattn/go-colorable;version=3Dv0.1.8;mod=3D1;sha256s=
um=3Dadff3e24384bcd2ecf0c6d6a1a9e4e31065401e9b5d29ce6a120255ab3c02313 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.10;mod=3D1;sha256sum=
=3Dea6f70fe7e3da2162cdaa8680974085ea49311d7dd68d86cf8e8a1224ea8797e \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.11;mod=3D1;sha256sum=
=3Dfa4f67fef16cdebef54b24e43e01f8ad2a6ddc2db3c42e02caa432491bb39b20 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.12;mod=3D1;sha256sum=
=3D1a062e56c0266d004bea51115acf8c2b597d1407ca55ad56cce01e97ada3da4b \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.16;mod=3D1;sha256sum=
=3D714766ec82d67db895ade8af6b8054ad430c3cea5e15b3a888f23ed2f3e1b863 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.20;sha256sum=3Df2d5f=
89ca451577e17464b9bb596dc0d0ecececb5eaa63622c41b57cd0b7b8cc \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.3;mod=3D1;sha256sum=
=3D7cf699428410e50d5c4cf08c54c091fdc3b46809a18e471abb8cff0604d7a550 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.4;mod=3D1;sha256sum=
=3D7cf699428410e50d5c4cf08c54c091fdc3b46809a18e471abb8cff0604d7a550 \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.8;mod=3D1;sha256sum=
=3D4f775a89be9a80189a826ef22dc303e389557c558f14bfd40b75b5ef2845e56f \
+    gomod://github.com/mattn/go-isatty;version=3Dv0.0.9;mod=3D1;sha256sum=
=3D438a8c82cc76eef9a69d66db89552fc0d098c1b8aed5efcd473172397ddf6c55 \
+    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.13;mod=3D1;sha256=
sum=3D216c93d19310612c81d5c741024989f83897d2333c3a9f967b58b1317587f519 \
+    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.16;sha256sum=3D17=
9d2d900c76ee3560fbeda60d0237a3be6acb734d0cb7423b55e5ccb0cedbca \
+    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.2;mod=3D1;sha256s=
um=3D7243936b0a7aadc7539411eb64063495df65b7a36f42d7ffef2eeba9f8c80acd \
+    gomod://github.com/mattn/go-runewidth;version=3Dv0.0.3;mod=3D1;sha256s=
um=3D7243936b0a7aadc7539411eb64063495df65b7a36f42d7ffef2eeba9f8c80acd \
     gomod://github.com/mattn/go-sqlite3;version=3Dv1.11.0;mod=3D1;sha256su=
m=3D366d4add68d5899014331ab335e46fad7eff728126b2a57caf4111e736b16053 \
     gomod://github.com/mattn/go-tty;version=3Dv0.0.0-20180907095812-13ff12=
04f104;mod=3D1;sha256sum=3Dc2b1007330609a2de88ca462a8a5c6b00355d1e59fb00462=
e763d3be1ce7a195 \
-    gomod://github.com/matttproud/golang_protobuf_extensions;version=3Dv1.=
0.1;sha256sum=3De64dc58023f4b8c4472d05a44f2719b84d6c2cc364cc682820c9f72b233=
c9cdc \
-    gomod://github.com/mitchellh/copystructure;version=3Dv1.1.1;mod=3D1;sh=
a256sum=3D0da554e99b552c9645f14a92155e643fef1774c03d224290c1a318113173c675 \
-    gomod://github.com/mitchellh/reflectwalk;version=3Dv1.0.1;mod=3D1;sha2=
56sum=3D7a5fefd3afb6a309c9c38b51a5448e01cdc9cff07be066e29d53609f3290f2bb \
+    gomod://github.com/matttproud/golang_protobuf_extensions;version=3Dv1.=
0.1;mod=3D1;sha256sum=3D5c9c0086b9b2eb6dc9f27ba1d33b28a66463fe30c2f876ff05b=
7c848e779ea77 \
+    gomod://github.com/microsoft/go-mssqldb;version=3Dv1.9.8;sha256sum=3D8=
2bca05ab7564808b6efefcaa380ad11172922e1cd1be99c62632be91f8e80ef \
+    gomod://github.com/miekg/dns;version=3Dv1.0.14;mod=3D1;sha256sum=3D3a6=
7b7efbd897f2ab1467d39ba5ecb3231f72cf0ad65c290c97c5ba82f8b31ac \
+    gomod://github.com/miekg/dns;version=3Dv1.1.26;mod=3D1;sha256sum=3D6eb=
991a350aa2636f05e9a120a49ddc49ec352a69f6862e2eae898934c16c159 \
+    gomod://github.com/miekg/dns;version=3Dv1.1.29;mod=3D1;sha256sum=3Dc96=
ce78bdedf49fe1da8ee652b351bae4f0e6524c84cc699086583d365a130d5 \
+    gomod://github.com/mileusna/useragent;version=3Dv0.0.0-20190129205925-=
3e331f0949a5;mod=3D1;sha256sum=3Db611bd57b42d7629593a0cd5238962a510f14e371b=
1b87a38492fd330bfbc086 \
+    gomod://github.com/minio/asm2plan9s;version=3Dv0.0.0-20200509001527-cd=
d76441f9d8;mod=3D1;sha256sum=3D858303ab4e814bac17656caad77f037f9d3f1274bacf=
d2d4b1cc12cbca5bedf3 \
+    gomod://github.com/minio/c2goasm;version=3Dv0.0.0-20190812172519-36a3d=
3bbc4f3;mod=3D1;sha256sum=3D9a91ff2ddf2c09588b8faccafca7ca09bbdfdfe9ebcfa20=
bdc15a9ec45f58d04 \
+    gomod://github.com/mitchellh/cli;version=3Dv1.0.0;mod=3D1;sha256sum=3D=
3cc5da610c3952ed59952bb4404c0b3b077e824164e12595caba2df600eb97a1 \
+    gomod://github.com/mitchellh/go-homedir;version=3Dv1.0.0;mod=3D1;sha25=
6sum=3Dec2c40e2ac86bdd92d64a25589ddeef65227789a8f428bede86bdc42064f60f1 \
+    gomod://github.com/mitchellh/go-homedir;version=3Dv1.1.0;mod=3D1;sha25=
6sum=3Dec2c40e2ac86bdd92d64a25589ddeef65227789a8f428bede86bdc42064f60f1 \
+    gomod://github.com/mitchellh/go-testing-interface;version=3Dv1.0.0;mod=
=3D1;sha256sum=3D80403845c970d779ca24661d56ff2babeaf565a359ce233fc708962270=
38f5ee \
+    gomod://github.com/mitchellh/go-wordwrap;version=3Dv1.0.0;mod=3D1;sha2=
56sum=3D91624e7854dc5a40ebe3eb6be814cc928ca8229916c694909eac86ce52e4abad \
+    gomod://github.com/mitchellh/gox;version=3Dv0.4.0;mod=3D1;sha256sum=3D=
fbf66ab67ecf4e16ba966fcd5f2f27ea559dc57a7a47bfcc0333a5f79e0c3b5c \
+    gomod://github.com/mitchellh/iochan;version=3Dv1.0.0;mod=3D1;sha256sum=
=3D56bcfb27da04bd5bd5204fb27c83b576ce173615233d73483c0a5d342c7a17f5 \
+    gomod://github.com/mitchellh/mapstructure;version=3Dv0.0.0-20160808181=
253-ca63d7c062ee;mod=3D1;sha256sum=3D055d5021707f59ba5afbd003e4da4e7fc6e7b0=
dafbcad5a5962615607e872949 \
+    gomod://github.com/mitchellh/mapstructure;version=3Dv1.1.2;mod=3D1;sha=
256sum=3D055d5021707f59ba5afbd003e4da4e7fc6e7b0dafbcad5a5962615607e872949 \
+    gomod://github.com/mitchellh/mapstructure;version=3Dv1.2.2;mod=3D1;sha=
256sum=3Dd12bdf0950c494088fd93604ade1596974054ba165729d6ba133633c27daffe3 \
+    gomod://github.com/modern-go/concurrent;version=3Dv0.0.0-2018022806145=
9-e0a39a4cb421;mod=3D1;sha256sum=3D27a5e9f05c71089b6fd5e119fc1c8ce81f0c16da=
4ec3357157b1d85e2ba85ae2 \
     gomod://github.com/modern-go/concurrent;version=3Dv0.0.0-2018030601264=
4-bacd9c7ef1dd;mod=3D1;sha256sum=3D27a5e9f05c71089b6fd5e119fc1c8ce81f0c16da=
4ec3357157b1d85e2ba85ae2 \
+    gomod://github.com/modern-go/reflect2;version=3Dv0.0.0-20180701023420-=
4b7aa43c6742;mod=3D1;sha256sum=3Db455521ad42d16fab08ef1d7488c22ef240c94a868=
47360ad3a16719a087132b \
     gomod://github.com/modern-go/reflect2;version=3Dv1.0.1;mod=3D1;sha256s=
um=3Db455521ad42d16fab08ef1d7488c22ef240c94a86847360ad3a16719a087132b \
+    gomod://github.com/montanaflynn/stats;version=3Dv0.0.0-20171201202039-=
1bf9dbcd8cbe;mod=3D1;sha256sum=3D6da6860d49dcd9a3741618dfd37db6ecd6ca78bb89=
82d50e64a551536b3a9cf0 \
     gomod://github.com/mschoch/smat;version=3Dv0.0.0-20160514031455-90eade=
e771ae;mod=3D1;sha256sum=3D5e5d258752b478283e0150c10e037de69333a12cc5277ecb=
26337bd9cd98b7d2 \
+    gomod://github.com/mtibben/percent;version=3Dv0.2.1;mod=3D1;sha256sum=
=3D3af1a7a81a8c3d611c024a213ba2d8e8cc1785664e6c97eb5d2acffcb0b5df59 \
+    gomod://github.com/munnerz/goautoneg;version=3Dv0.0.0-20120707110453-a=
547fc61f48d;mod=3D1;sha256sum=3D90d8fdca000e05d751cfafb1546f4a1440a5696ab06=
c8c91c365cf9bbbc8bcef \
     gomod://github.com/mwitkow/go-conntrack;version=3Dv0.0.0-2016112909585=
7-cc309e4a2223;mod=3D1;sha256sum=3D3f15a518f37228f2d08c6b43762d43869a5ab8ae=
7ba3b5124bf961035e71cc18 \
+    gomod://github.com/mwitkow/go-conntrack;version=3Dv0.0.0-2019071606494=
5-2f068394615f;mod=3D1;sha256sum=3D3f15a518f37228f2d08c6b43762d43869a5ab8ae=
7ba3b5124bf961035e71cc18 \
+    gomod://github.com/mxk/go-flowrate;version=3Dv0.0.0-20140419014527-cca=
7078d478f;mod=3D1;sha256sum=3Dcfefa730be45c0135474d10062e109e38743e488a0357=
257bc266310310098ea \
+    gomod://github.com/nats-io/jwt;version=3Dv0.3.0;mod=3D1;sha256sum=3D5b=
50f9eeefc3c0617e7c201c45e3e209e111c5b102ea45487dd08500161924b9 \
+    gomod://github.com/nats-io/jwt;version=3Dv0.3.2;mod=3D1;sha256sum=3D28=
0008edab68692ffdfebd4d9c556ead6b2569fac374c1baff62246b6f510bf9 \
+    gomod://github.com/nats-io/nats-server/v2;version=3Dv2.1.2;mod=3D1;sha=
256sum=3D6f612a4a953b3b1907e5294bca048171cfd59cedccc37ab39382b4489e2ef694 \
+    gomod://github.com/nats-io/nats.go;version=3Dv1.9.1;mod=3D1;sha256sum=
=3Dae1cbf98c77dbf50ca5768dbb5e991a74a955108f1f7761ce0440e154ae4c118 \
+    gomod://github.com/nats-io/nkeys;version=3Dv0.1.0;mod=3D1;sha256sum=3D=
fe422201c683714a86c1b60cdcbdf00fb85eb695b8212722033cb4ea264acb95 \
+    gomod://github.com/nats-io/nkeys;version=3Dv0.1.3;mod=3D1;sha256sum=3D=
fe422201c683714a86c1b60cdcbdf00fb85eb695b8212722033cb4ea264acb95 \
+    gomod://github.com/nats-io/nuid;version=3Dv1.0.1;mod=3D1;sha256sum=3D3=
78731d5cd58fb77d06d08e2fb908405ce3ae82176b7c52a7214c132803fdfb5 \
+    gomod://github.com/niemeyer/pretty;version=3Dv0.0.0-20200227124842-a10=
e7caefd8e;mod=3D1;sha256sum=3D8f1401890801165bbd3da1758c6c96438f12aa3248666=
ac1581c18a864244d47 \
+    gomod://github.com/oklog/oklog;version=3Dv0.3.2;mod=3D1;sha256sum=3D41=
6e950df753081b0aeaa02a85aec7850375d12921fb757ccf95278523841506 \
+    gomod://github.com/oklog/run;version=3Dv1.0.0;mod=3D1;sha256sum=3D6dbb=
8d34d8de6e7597efe7a4211ab894df81c322c99694a7dcd4ba87860394f0 \
+    gomod://github.com/oklog/run;version=3Dv1.1.0;mod=3D1;sha256sum=3Dab08=
ef5ea8071299e8e64b7b30fe56c582c2fcf118d5565d5a87bbf165e3ae79 \
+    gomod://github.com/oklog/ulid;version=3Dv1.3.1;mod=3D1;sha256sum=3D03a=
f0e0ae87c3a091d5151b21d4f1281dee79dee02f0755a3ceb1126759a5884 \
+    gomod://github.com/olekukonko/tablewriter;version=3Dv0.0.0-20170122224=
234-a0225b3f23b5;mod=3D1;sha256sum=3D69a6ca37cecc4494ad8781a54a6dea2f38ed9a=
7b1d4d0b4bead9b5a86b4d5c9c \
+    gomod://github.com/onsi/ginkgo;version=3Dv0.0.0-20170829012221-11459a8=
86d9c;mod=3D1;sha256sum=3Dedfaa65a8835fd58b75c994930a210417b77add7c697c906f=
bf591cc22fe1ee6 \
+    gomod://github.com/onsi/ginkgo;version=3Dv1.10.1;mod=3D1;sha256sum=3De=
dfaa65a8835fd58b75c994930a210417b77add7c697c906fbf591cc22fe1ee6 \
+    gomod://github.com/onsi/ginkgo;version=3Dv1.6.0;mod=3D1;sha256sum=3Ded=
faa65a8835fd58b75c994930a210417b77add7c697c906fbf591cc22fe1ee6 \
+    gomod://github.com/onsi/ginkgo;version=3Dv1.7.0;mod=3D1;sha256sum=3Ded=
faa65a8835fd58b75c994930a210417b77add7c697c906fbf591cc22fe1ee6 \
+    gomod://github.com/onsi/gomega;version=3Dv0.0.0-20170829124025-dcabb60=
a477c;mod=3D1;sha256sum=3D73f757c57e749cb08b2fd072bd45f3056c21e92b3d6c8557b=
74ef7bde928f2cf \
+    gomod://github.com/onsi/gomega;version=3Dv1.4.3;mod=3D1;sha256sum=3Dad=
8a30c923c467e015efecb0b4c8f897bfd35ea3d5c6bfd802b53e9807c67730 \
+    gomod://github.com/onsi/gomega;version=3Dv1.7.0;mod=3D1;sha256sum=3Dad=
8a30c923c467e015efecb0b4c8f897bfd35ea3d5c6bfd802b53e9807c67730 \
+    gomod://github.com/op/go-logging;version=3Dv0.0.0-20160315200505-970db=
520ece7;mod=3D1;sha256sum=3D30e8e43f95ef0014e5cda88f3940378b61b6a8df8fec15f=
93a34575593543021 \
+    gomod://github.com/opentracing/basictracer-go;version=3Dv1.0.0;mod=3D1=
;sha256sum=3Dca0979fe141286653ad005aacd323fb476baf6a7b0db70db9296359bf5fafb=
b4 \
     gomod://github.com/opentracing/opentracing-go;version=3Dv1.0.2;mod=3D1=
;sha256sum=3D5b59c67ddd6e8f240a0008f739d14875c1af800b8e1b23d95c10c8bea49655=
d7 \
-    gomod://github.com/opentracing/opentracing-go;version=3Dv1.0.3-0.20180=
606204148-bd9c31933947;sha256sum=3D9f713f45fe865453738633a69f35c8279ecb88f1=
30ca2a140a7b44385656f776 \
+    gomod://github.com/opentracing/opentracing-go;version=3Dv1.0.3-0.20180=
606204148-bd9c31933947;mod=3D1;sha256sum=3D5b59c67ddd6e8f240a0008f739d14875=
c1af800b8e1b23d95c10c8bea49655d7 \
+    gomod://github.com/opentracing/opentracing-go;version=3Dv1.1.0;mod=3D1=
;sha256sum=3D5b59c67ddd6e8f240a0008f739d14875c1af800b8e1b23d95c10c8bea49655=
d7 \
+    gomod://github.com/opentracing/opentracing-go;version=3Dv1.2.0;sha256s=
um=3D9b1a75e9a454a0cf01a26c18e48cd321e3b300943ac5adb9098ba033dbd40db5 \
+    gomod://github.com/opentracing-contrib/go-observer;version=3Dv0.0.0-20=
170622124052-a52f23424492;mod=3D1;sha256sum=3Da34af907ca22347c61135b9e2c703=
e776b1c2bc08474f89b24f4bdbb18f7c13d \
+    gomod://github.com/opentracing-contrib/go-stdlib;version=3Dv0.0.0-2019=
0519235532-cf7a6c988dc9;mod=3D1;sha256sum=3Ddc9a596971964cdaf176056afe53326=
c48be6f16309a2d5ee40a852ff9e2e056 \
+    gomod://github.com/openzipkin/zipkin-go;version=3Dv0.1.6;mod=3D1;sha25=
6sum=3D16e5712dd198549ff7321577f60e7d7761361aaf90bff79b548c246787b054dc \
+    gomod://github.com/openzipkin/zipkin-go;version=3Dv0.2.1;mod=3D1;sha25=
6sum=3Dce94d2c3c4a1510c29729d9c9925dde9637ee60c216d4f7f8f46b7a7d847444f \
+    gomod://github.com/openzipkin/zipkin-go;version=3Dv0.2.2;mod=3D1;sha25=
6sum=3Dce94d2c3c4a1510c29729d9c9925dde9637ee60c216d4f7f8f46b7a7d847444f \
+    gomod://github.com/openzipkin-contrib/zipkin-go-opentracing;version=3D=
v0.4.5;mod=3D1;sha256sum=3D39b10992c329a9130bd359aefd4dc3c8212c88af01df3015=
0f9d1df97d26a98f \
+    gomod://github.com/pact-foundation/pact-go;version=3Dv1.0.4;mod=3D1;sh=
a256sum=3Df4ca16f6db7ab0ff61d19dac5a9798a57a31591b15535c8cbb66b4f311ebadc1 \
+    gomod://github.com/pascaldekloe/goe;version=3Dv0.0.0-20180627143212-57=
f6aae5913c;mod=3D1;sha256sum=3D07772a11d813fab617f99018f06ec1521579e9c72b15=
364028f0d8af2e486a0c \
+    gomod://github.com/pascaldekloe/goe;version=3Dv0.1.0;mod=3D1;sha256sum=
=3D07772a11d813fab617f99018f06ec1521579e9c72b15364028f0d8af2e486a0c \
     gomod://github.com/paulbellamy/ratecounter;version=3Dv0.2.0;mod=3D1;sh=
a256sum=3D775c317e0e805101aacf9509f43a700e945f81a5348fd963b4db1a47d7c1b3bd \
+    gomod://github.com/pborman/uuid;version=3Dv1.2.0;mod=3D1;sha256sum=3D8=
b838ab393bb3cd2150fe8b0fbcb4b4dc5f0b8f5e7b7e356365f5099c3bf697c \
+    gomod://github.com/pelletier/go-toml;version=3Dv1.4.0;mod=3D1;sha256su=
m=3Df5b13a858360d260e834579418f3a2d7fba9775190ca2f94015f87c4a99b16be \
+    gomod://github.com/performancecopilot/speed;version=3Dv3.0.0+incompati=
ble;mod=3D1;sha256sum=3Dd26ea69e9383004915deeaf66169d247c6245fcc68938a1eab9=
701dd301ca8b7 \
+    gomod://github.com/peterbourgon/diskv;version=3Dv2.0.1+incompatible;mo=
d=3D1;sha256sum=3Df2c09b1b5e33a9d641a99d85e6f9fb8f3697d31c37e6a0b8d607e2a8d=
78bc7ab \
     gomod://github.com/peterh/liner;version=3Dv1.0.1-0.20180619022028-8c12=
71fcf47f;sha256sum=3D0d96c450f9c55a8102f4ae7fd8a583ebfaeba23e3939d6b6284306=
a82a21430f \
     gomod://github.com/philhofer/fwd;version=3Dv1.0.0;sha256sum=3Db4e79b1f=
5fdfe8c44bf6dae3dd593c62862930114411a30968f304084de1d0b3 \
+    gomod://github.com/pierrec/lz4;version=3Dv1.0.2-0.20190131084431-473cd=
7ce01a1;mod=3D1;sha256sum=3D39e63a6a188463af1082b0690caab34702a89a047ebac02=
678f6523b7db2bd55 \
     gomod://github.com/pierrec/lz4;version=3Dv2.0.5+incompatible;mod=3D1;s=
ha256sum=3D2a50cf1993308244414372349e500770dde0671ee259159cf305f4b1f84ebae9=
 \
+    gomod://github.com/pierrec/lz4/v4;version=3Dv4.1.22;sha256sum=3D83fe99=
98c04d49294e6dfe1ef1c122c03e2e9fe5d14425f4d4da84d5948204e2 \
+    gomod://github.com/pkg/browser;version=3Dv0.0.0-20240102092130-5ac0b6a=
4141c;sha256sum=3D8524ae36d809564d1f218978593b5c565cf3ee8dccd035d66b336ad0c=
56e60d1 \
     gomod://github.com/pkg/errors;version=3Dv0.8.0;mod=3D1;sha256sum=3Ddf2=
8c6a823f181d76179697177c0c5943c6ffb38f3c10b2dc53be360ee7d4589 \
     gomod://github.com/pkg/errors;version=3Dv0.8.1;mod=3D1;sha256sum=3Ddf2=
8c6a823f181d76179697177c0c5943c6ffb38f3c10b2dc53be360ee7d4589 \
     gomod://github.com/pkg/errors;version=3Dv0.9.1;sha256sum=3Dd4c36b8bcd0=
616290a3913215e0f53b931bd6e00670596f2960df1b44af2bd07 \
+    gomod://github.com/pkg/profile;version=3Dv1.2.1;mod=3D1;sha256sum=3D59=
b364e19d4603dbfb0bda301a97398fd3b1104d676d67876ae704c10b62cae4 \
+    gomod://github.com/pkg/profile;version=3Dv1.6.0;mod=3D1;sha256sum=3D06=
e06bf5a848984f859db21818e6345dbd43fb74915837404bc01b61c7e7c016 \
+    gomod://github.com/pkg/term;version=3Dv0.0.0-20180730021639-bffc007b7f=
d5;mod=3D1;sha256sum=3D4f2bc3690a2ea0467265a0dc3ef1758e8568f3444af6623feac8=
81f55073ee3d \
+    gomod://github.com/planetscale/vtprotobuf;version=3Dv0.6.1-0.202403190=
94008-0393e58bdf10;mod=3D1;sha256sum=3De94bb181f3ef78dec16609d3c2d276c75c56=
68694bdc97b72bac22c84528debb \
     gomod://github.com/pmezard/go-difflib;version=3Dv1.0.0;mod=3D1;sha256s=
um=3D74b2e766eb215377864d587badf57e95521f692d2a7860b3c7759093f9c9bec2 \
+    gomod://github.com/pmezard/go-difflib;version=3Dv1.0.1-0.2018122610544=
2-5d4384ee4fb2;mod=3D1;sha256sum=3D74b2e766eb215377864d587badf57e95521f692d=
2a7860b3c7759093f9c9bec2 \
+    gomod://github.com/posener/complete;version=3Dv1.1.1;mod=3D1;sha256sum=
=3D7c1359966651053afec11e00be379f917018439f27ff380189100490f3a47343 \
+    gomod://github.com/prometheus/alertmanager;version=3Dv0.20.0;mod=3D1;s=
ha256sum=3D888226307ad4eab1c381b94c79b8778c16aa69abcd372bf60ec91088fd728e8e=
 \
     gomod://github.com/prometheus/client_golang;version=3Dv0.9.1;mod=3D1;s=
ha256sum=3Daa78fc9a1301ae94f44703846ddddf254defec30356e3f1300bbb4db0eb3db65=
 \
-    gomod://github.com/prometheus/client_golang;version=3Dv1.0.0;sha256sum=
=3Df6f37b8178ced8795d16d9a1f8291f36485edbc5baf89d9e457aa21708893b09 \
+    gomod://github.com/prometheus/client_golang;version=3Dv0.9.3-0.2019012=
7221311-3c4408c8b829;mod=3D1;sha256sum=3D499846d18f9bf9840a978b38cfa054bd5e=
8d22b698d6d9c7ffa261c6f4ac871a \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.0.0;mod=3D1;s=
ha256sum=3Dc40de1800d9751d32d7d2593d98bf1a3984dc9470d828745e22bf516cbafd8c0=
 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.19.1;sha256su=
m=3D918154e4bad6d83dc5efb4856fd14c12e6fa543d5b0d6296fea8794465001829 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.2.1;mod=3D1;s=
ha256sum=3Ddec2cc57d28dadee833eeb1f8ecb00da76b7e10bb282f4d42c6c0a0364968ba2=
 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.3.0;mod=3D1;s=
ha256sum=3D9e1c4878c398ed438242f89cfafde6a44cb48f22db8731c53547c5105cc3cec3=
 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.4.0;mod=3D1;s=
ha256sum=3Dcb433bd7f1d8c1e5b4dd3018cdb7e0841a5ab799725c4c0e000ecaa69dc8921b=
 \
+    gomod://github.com/prometheus/client_golang;version=3Dv1.5.1;mod=3D1;s=
ha256sum=3Dcb433bd7f1d8c1e5b4dd3018cdb7e0841a5ab799725c4c0e000ecaa69dc8921b=
 \
     gomod://github.com/prometheus/client_model;version=3Dv0.0.0-2018071210=
5110-5c3871d89910;mod=3D1;sha256sum=3D9ecd481d10e3f3b86ba0755986a85852028b8=
6f2ba597965d3d3672b2f2fb738 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.0.0-2019011517=
1406-56726106282f;mod=3D1;sha256sum=3D9ecd481d10e3f3b86ba0755986a85852028b8=
6f2ba597965d3d3672b2f2fb738 \
     gomod://github.com/prometheus/client_model;version=3Dv0.0.0-2019012923=
3127-fd36f4220a90;mod=3D1;sha256sum=3D8ae247f8b1ced742fbc4aa7ebc6b6c935172e=
aafa61a2be52ba0bd41286db031 \
-    gomod://github.com/prometheus/client_model;version=3Dv0.0.0-2019081215=
4241-14fe0d1b01d4;sha256sum=3D5d4719be47f4f69ab5bf36a04c75eb078a0f69b43a335=
f400c2d688ac9e61795 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.0.0-2019081215=
4241-14fe0d1b01d4;mod=3D1;sha256sum=3D8ae247f8b1ced742fbc4aa7ebc6b6c935172e=
aafa61a2be52ba0bd41286db031 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.1.0;mod=3D1;sh=
a256sum=3D8ae247f8b1ced742fbc4aa7ebc6b6c935172eaafa61a2be52ba0bd41286db031 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.2.0;mod=3D1;sh=
a256sum=3D8ae247f8b1ced742fbc4aa7ebc6b6c935172eaafa61a2be52ba0bd41286db031 \
+    gomod://github.com/prometheus/client_model;version=3Dv0.6.2;sha256sum=
=3D67017b19f220c6ab91ecfdd10a93824e2a8b09fcb6390054dbdc49df3354a9ca \
+    gomod://github.com/prometheus/common;version=3Dv0.2.0;mod=3D1;sha256su=
m=3Daad8503b85be2616008ba40f3e63277fc9653bd9c148c3d510000f173a16bdba \
     gomod://github.com/prometheus/common;version=3Dv0.4.1;mod=3D1;sha256su=
m=3Daad8503b85be2616008ba40f3e63277fc9653bd9c148c3d510000f173a16bdba \
-    gomod://github.com/prometheus/common;version=3Dv0.6.0;sha256sum=3D6fb7=
4cce1a5bd84cf36954493d6157b1bd2231b20ba2587c224df9737b579314 \
+    gomod://github.com/prometheus/common;version=3Dv0.53.0;sha256sum=3Df6c=
f32f6fd92968fcea6f74e2100fe2775f80175aa418426ee5a1b7a00959bbf \
+    gomod://github.com/prometheus/common;version=3Dv0.6.0;mod=3D1;sha256su=
m=3Dee3f3e2c6b799ca39d4a8d2b355873496962d56dbcfafa8ffdfe3190f99ac122 \
+    gomod://github.com/prometheus/common;version=3Dv0.7.0;mod=3D1;sha256su=
m=3Dab0adee7f7c9a40a29f1063f18b66db97b6cf6d09d75019eb742ed0359847639 \
+    gomod://github.com/prometheus/common;version=3Dv0.9.1;mod=3D1;sha256su=
m=3D3dd9002d4351fd53cedcfb755b924fca8e86148c6313a670113b95e92256ea2f \
     gomod://github.com/prometheus/procfs;version=3Dv0.0.0-20181005140218-1=
85b4288413d;mod=3D1;sha256sum=3D52ded709607588200eff4bcfbd61fce32bb0c3f0efd=
d32d846e3ea150b196352 \
-    gomod://github.com/prometheus/procfs;version=3Dv0.0.2;sha256sum=3Dd5e9=
430b0a3209ccd75569f7c6f9c9fcfc48f554557f44562352adab9c617464 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.0-20190117184657-b=
f6a532e95b1;mod=3D1;sha256sum=3D52ded709607588200eff4bcfbd61fce32bb0c3f0efd=
d32d846e3ea150b196352 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.0-20190425082905-8=
7a4384529e0;mod=3D1;sha256sum=3D28218c2e5063d74fabb5b62d160b133b1634761922e=
d7a0e7372144aab4b7f75 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.11;mod=3D1;sha256s=
um=3D8a8c2701effece09f441adef941916d84216ea25a129528b19ba7360e05e9bbd \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.2;mod=3D1;sha256su=
m=3D28218c2e5063d74fabb5b62d160b133b1634761922ed7a0e7372144aab4b7f75 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.5;mod=3D1;sha256su=
m=3D95d3e92f6d1e80ea27792c483d748cf0a23a71d1c6f3828ac3f0c93db09c25b4 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.0.8;mod=3D1;sha256su=
m=3De312b9bdea92499677ecbdcb713419fd2b72eca025050ea0941393d9b7daa107 \
+    gomod://github.com/prometheus/procfs;version=3Dv0.15.0;sha256sum=3D6e6=
bb2aeb13fe5596e06b735b1129e1e88e5ccc3cadc1d1ccdb4882ba65f91ee \
+    gomod://github.com/prometheus/prometheus;version=3Dv0.0.0-202006090901=
29-a6600f564e3c;sha256sum=3Dd76d01979c0b70ebb7f7ab9d424922d0c4a2e0f6b0a5a94=
2120e676fc2b8a6a3 \
+    gomod://github.com/rcrowley/go-metrics;version=3Dv0.0.0-20181016184325=
-3113b8401b8a;mod=3D1;sha256sum=3De65376fbfb93110d799cc1e2d1d06f606f423434e=
9aaf65c8e13591ecd935483 \
     gomod://github.com/retailnext/hllpp;version=3Dv1.0.1-0.20180308014038-=
101a6d2f8b52;mod=3D1;sha256sum=3D57ec187307e4b0d0457a8a28a6a32f683e4cfa374d=
2449fa72838a18b1230e2e \
+    gomod://github.com/rivo/uniseg;version=3Dv0.2.0;mod=3D1;sha256sum=3D6c=
7318a27a8d5473a8eb661e75fb00528176e0efc59310ed277ca13bd12a53f1 \
+    gomod://github.com/rivo/uniseg;version=3Dv0.4.7;sha256sum=3Db995e4aa0c=
c1e5779cc61138ac925cb8c1e963e40c80e4b93ee8553812ebb792 \
+    gomod://github.com/rogpeppe/fastuuid;version=3Dv0.0.0-20150106093220-6=
724a57986af;mod=3D1;sha256sum=3Dcc8ce64bb7829b9cd74bf1d8a90beb116fdd7b943a3=
bbff484ceab0a35c829b1 \
+    gomod://github.com/rogpeppe/fastuuid;version=3Dv1.2.0;mod=3D1;sha256su=
m=3D6df13891d67344ca0c8d6e8d7d392f24674bf3d9b39d9393b4073e4909755a0c \
+    gomod://github.com/rogpeppe/go-internal;version=3Dv1.1.0;mod=3D1;sha25=
6sum=3D33b55e839b0754283c3eeec1f33e16cc66432dffb8b8a96d24f536d01e51495b \
+    gomod://github.com/rogpeppe/go-internal;version=3Dv1.2.2;mod=3D1;sha25=
6sum=3D33b55e839b0754283c3eeec1f33e16cc66432dffb8b8a96d24f536d01e51495b \
     gomod://github.com/rogpeppe/go-internal;version=3Dv1.3.0;mod=3D1;sha25=
6sum=3D33b55e839b0754283c3eeec1f33e16cc66432dffb8b8a96d24f536d01e51495b \
+    gomod://github.com/rs/cors;version=3Dv1.6.0;mod=3D1;sha256sum=3Da004ab=
82c39c8a8291d03ff829c4fa95e06e864fa001d99102805e1179e8cf07 \
+    gomod://github.com/russross/blackfriday/v2;version=3Dv2.0.1;mod=3D1;sh=
a256sum=3Dc39547cce6e866e8cfa395d2937bce30801cd07f0b901c2133248f1fba12f58d \
+    gomod://github.com/ryanuber/columnize;version=3Dv0.0.0-20160712163229-=
9b3edd62028f;mod=3D1;sha256sum=3D4be3d0de19837b596052653c6688849da251ea54b9=
b84db5bf053805631a189d \
+    gomod://github.com/ryanuber/columnize;version=3Dv2.1.0+incompatible;mo=
d=3D1;sha256sum=3D4be3d0de19837b596052653c6688849da251ea54b9b84db5bf0538056=
31a189d \
+    gomod://github.com/samuel/go-zookeeper;version=3Dv0.0.0-20190923202752=
-2cc03de413da;mod=3D1;sha256sum=3D5cf2816315c1d95198450355153708b7adf81012f=
1da8b80ae77037155b23132 \
+    gomod://github.com/satori/go.uuid;version=3Dv0.0.0-20160603004225-b111=
a074d5ef;mod=3D1;sha256sum=3D4179602495a0a2456cd6ad14a9964b3372683eb17998c2=
87462eca379007c4ff \
+    gomod://github.com/satori/go.uuid;version=3Dv1.2.1-0.20181028125025-b2=
ce2384e17b;mod=3D1;sha256sum=3D4179602495a0a2456cd6ad14a9964b3372683eb17998=
c287462eca379007c4ff \
+    gomod://github.com/sean-/seed;version=3Dv0.0.0-20170313163322-e2103e2c=
3529;mod=3D1;sha256sum=3D13322d50770f4e621832d65c467ed80fe7249077442bb1fcee=
3d23d4a779560f \
     gomod://github.com/segmentio/kafka-go;version=3Dv0.1.0;mod=3D1;sha256s=
um=3D02ca00937516b509446c5eb0bd0a4e613b76388af2a65e58f9669434ca0668b6 \
-    gomod://github.com/segmentio/kafka-go;version=3Dv0.2.0;sha256sum=3Db2a=
88eb5b65fbb75dac0ba5e721cd2cb8e39275d1702a0f97e3c4807d78e8b48 \
+    gomod://github.com/segmentio/kafka-go;version=3Dv0.2.0;mod=3D1;sha256s=
um=3D02ca00937516b509446c5eb0bd0a4e613b76388af2a65e58f9669434ca0668b6 \
+    gomod://github.com/segmentio/kafka-go;version=3Dv0.4.50;sha256sum=3Dff=
52ab1dc5be4dfc6c4eb16f698c84fb225393bd698b1f6ef950bd909412f36b \
     gomod://github.com/sergi/go-diff;version=3Dv1.0.0;mod=3D1;sha256sum=3D=
3c33ca6c34b55597876e1b3ec55b717f899d94d66ad78d6f084b48e6e19b406e \
+    gomod://github.com/sergi/go-diff;version=3Dv1.1.0;sha256sum=3Da9c0203d=
5188745f59c29e170e8b1a7e7c8bd007634bce75932ffac042e43eac \
+    gomod://github.com/shopspring/decimal;version=3Dv1.4.0;sha256sum=3D751=
d4cd3460984afc72973d2a0df56ed9b10499c5cd0508d7f2207245d9e3315 \
+    gomod://github.com/shurcooL/httpfs;version=3Dv0.0.0-20190707220628-8d4=
bc4ba7749;mod=3D1;sha256sum=3D98e25ebeb4ae6d300a0e0bc094afc8a92cdf9c41fc727=
6d0f6924a68a23fadbc \
+    gomod://github.com/shurcooL/sanitized_anchor_name;version=3Dv1.0.0;mod=
=3D1;sha256sum=3D18887f766f60a925371e5c4d6629957d5eaded191d950c3ce9abfd7b45=
d832fc \
+    gomod://github.com/shurcooL/vfsgen;version=3Dv0.0.0-20181202132449-6a9=
ea43bcacd;mod=3D1;sha256sum=3Dd47511b137a2827dc6ed8a279af6b48802ce2d5544af3=
9bb4cb4686c81beb0f5 \
     gomod://github.com/sirupsen/logrus;version=3Dv1.2.0;mod=3D1;sha256sum=
=3Dd67049652749abc6560f22dee3a27aab795a32ee2c7e078a54615a61b7abb99b \
+    gomod://github.com/sirupsen/logrus;version=3Dv1.4.0;mod=3D1;sha256sum=
=3Dd67049652749abc6560f22dee3a27aab795a32ee2c7e078a54615a61b7abb99b \
+    gomod://github.com/sirupsen/logrus;version=3Dv1.4.1;mod=3D1;sha256sum=
=3D219855a87fbdc6db059e210407557f24621981b1f17505a924a55832ac709113 \
+    gomod://github.com/sirupsen/logrus;version=3Dv1.4.2;mod=3D1;sha256sum=
=3D6c6bbbca5fad7ea9b863d9ec99c30caa77805785405b21e70d75783b5194c678 \
     gomod://github.com/smartystreets/assertions;version=3Dv0.0.0-201809271=
80507-b2de0cb4f26d;mod=3D1;sha256sum=3D75ccd8771f23a04379e7631044c4fb70b49b=
27a09650299752ee712f08a6add7 \
     gomod://github.com/smartystreets/goconvey;version=3Dv1.6.4;mod=3D1;sha=
256sum=3D37e964c8dc1be33116055227dc75838037c5b5cbbe1b7923d6c6270d0eeafd05 \
+    gomod://github.com/soheilhy/cmux;version=3Dv0.1.4;mod=3D1;sha256sum=3D=
d6fb3ba9e76d7a5060b0a20e4b7c564ef0b1decffa0508402849b15ecb702643 \
+    gomod://github.com/sony/gobreaker;version=3Dv0.4.1;mod=3D1;sha256sum=
=3Da905d61194bb9128d93d73063dcaa8d88c0b41f32e3f290c6feb848283402525 \
     gomod://github.com/spaolacci/murmur3;version=3Dv0.0.0-20180118202830-f=
09979ecbc72;mod=3D1;sha256sum=3D55565ffdc59d315a952774815afa98668ab9011e8cc=
11e35be5243e63a23260d \
+    gomod://github.com/spf13/afero;version=3Dv1.2.2;mod=3D1;sha256sum=3Df2=
7ecf29ca0d7b1235923010b2920e1cc49f833579ba4b339b9ead8fc67d246d \
     gomod://github.com/spf13/cast;version=3Dv1.3.0;mod=3D1;sha256sum=3Db98=
f2c1774e0b7c0c5747531a6a0c6c8c25a37cf397ff05f1971bbdd97d52fae \
     gomod://github.com/spf13/cobra;version=3Dv0.0.3;mod=3D1;sha256sum=3D41=
ec7f1a12f7934ac349ac6b87d99bc43a8ec4405ef968f3bf0bd0a32625d76a \
+    gomod://github.com/spf13/pflag;version=3Dv0.0.0-20170130214245-9ff6c69=
23cff;mod=3D1;sha256sum=3Dc0119b5dfbbf3c0cb02b168ce0fcc19e7edefa73c9844c460=
9ebcb57f4394d14 \
+    gomod://github.com/spf13/pflag;version=3Dv1.0.1;mod=3D1;sha256sum=3Dc0=
119b5dfbbf3c0cb02b168ce0fcc19e7edefa73c9844c4609ebcb57f4394d14 \
     gomod://github.com/spf13/pflag;version=3Dv1.0.3;mod=3D1;sha256sum=3Dc0=
119b5dfbbf3c0cb02b168ce0fcc19e7edefa73c9844c4609ebcb57f4394d14 \
+    gomod://github.com/spf13/pflag;version=3Dv1.0.5;mod=3D1;sha256sum=3D16=
c6dfc0eb58eb3c9113ce197d460c6725c647e4688ac26d31c8ed69f1ebbc68 \
+    gomod://github.com/spf13/pflag;version=3Dv1.0.6;sha256sum=3Dd8dac1115c=
17fa667a93d50f34ddf37648eeb6b92446f429c6120777aa839678 \
+    gomod://github.com/spiffe/go-spiffe/v2;version=3Dv2.6.0;sha256sum=3Db9=
0f378c70e2c985f61893ca20bf3e8258bb4f66920af759276d330513d0d7d6 \
+    gomod://github.com/streadway/amqp;version=3Dv0.0.0-20190404075320-75d8=
98a42a94;mod=3D1;sha256sum=3D3257a50df450ac99f64b13e0ff703da31e8f299aa6f387=
ee0592bb6508638b45 \
+    gomod://github.com/streadway/amqp;version=3Dv0.0.0-20190827072141-edfb=
9018d271;mod=3D1;sha256sum=3D3257a50df450ac99f64b13e0ff703da31e8f299aa6f387=
ee0592bb6508638b45 \
+    gomod://github.com/streadway/handy;version=3Dv0.0.0-20190108123426-d5a=
cb3125c2a;mod=3D1;sha256sum=3D3665b97dd1ef3b06c2282e8ce8d38c5788004b089f14c=
8a240ba6479c89d53f1 \
     gomod://github.com/stretchr/objx;version=3Dv0.1.0;mod=3D1;sha256sum=3D=
1350354d52d2287a62336ecc0d56232d4c47699af9bba49c67c2b48254da98f1 \
     gomod://github.com/stretchr/objx;version=3Dv0.1.1;mod=3D1;sha256sum=3D=
1350354d52d2287a62336ecc0d56232d4c47699af9bba49c67c2b48254da98f1 \
+    gomod://github.com/stretchr/objx;version=3Dv0.2.0;mod=3D1;sha256sum=3D=
27e3901c232f819e8d6e0b322c166732b8140b3977c0665925b5566138e87fec \
+    gomod://github.com/stretchr/testify;version=3Dv1.11.1;mod=3D1;sha256su=
m=3D5846af204043f29df285026109bf32db6519c3d7e1d5c3a65fefb174f9d81d33 \
     gomod://github.com/stretchr/testify;version=3Dv1.2.0;mod=3D1;sha256sum=
=3D4ab463f68c370041f950c10cab5104903d4598c50cf824f9aad1b7b7f69255af \
     gomod://github.com/stretchr/testify;version=3Dv1.2.2;mod=3D1;sha256sum=
=3D4ab463f68c370041f950c10cab5104903d4598c50cf824f9aad1b7b7f69255af \
     gomod://github.com/stretchr/testify;version=3Dv1.3.0;mod=3D1;sha256sum=
=3Dab063d5154a8e8730bced4c52698e5770eb50bfae347bebc35eca488b8e3f6e3 \
     gomod://github.com/stretchr/testify;version=3Dv1.4.0;mod=3D1;sha256sum=
=3D6b0c7b71030d4fc55d4e6e6e24c0bfc025621341f76141e3aec0044c4ce89950 \
+    gomod://github.com/stretchr/testify;version=3Dv1.5.1;mod=3D1;sha256sum=
=3De3a11c2a6c5fe06f8a221e7289684917ac49ad01233f81b51c8360773707e700 \
     gomod://github.com/stretchr/testify;version=3Dv1.7.0;mod=3D1;sha256sum=
=3Dfff8168d98e6a07156c454a1b6e925509f3177e96c155516d7f96b4079cca3bf \
-    gomod://github.com/tinylib/msgp;version=3Dv1.0.2;sha256sum=3D5450d0cd1=
2c3718b80d4106c7245597fca21c291cb90c025456f91595bd73717 \
+    gomod://github.com/tidwall/pretty;version=3Dv1.0.0;mod=3D1;sha256sum=
=3Df14f0004e8383f262ada3f77115900f05092e032438ae347b2c08535f660a422 \
+    gomod://github.com/tinylib/msgp;version=3Dv1.0.2;mod=3D1;sha256sum=3Df=
3e6b06df1897b8d461b2238f1a99fc84cbbac14755f14858dda8ba36c3a3267 \
+    gomod://github.com/tinylib/msgp;version=3Dv1.1.0;sha256sum=3D61bd58489=
c555b30abffbe1175565b6f8460583349118e9ee12025fd17b67ea4 \
+    gomod://github.com/tmc/grpc-websocket-proxy;version=3Dv0.0.0-201708151=
81823-89b8d40f7ca8;mod=3D1;sha256sum=3Ddfbb7dd33d983c465d37c72dae6f7d96510e=
8fe54f58b53e3b67052265d948e6 \
+    gomod://github.com/tv42/httpunix;version=3Dv0.0.0-20150427012821-b75d8=
614f926;mod=3D1;sha256sum=3Ddccb98af4b371cf1bb27e948f6b97d9e9e45d6fc62bc28d=
e62e656bd24318b6f \
+    gomod://github.com/twmb/murmur3;version=3Dv1.1.8;sha256sum=3D3423d5e98=
437bc13aabc1f6233215ec3bab5a546cc012d734b9c9ecfe720d289 \
+    gomod://github.com/uber/jaeger-client-go;version=3Dv2.23.0+incompatibl=
e;mod=3D1;sha256sum=3D752fafddced514bbc98351a54743836c8947c58d1613d2909243e=
70b0311ada7 \
+    gomod://github.com/uber/jaeger-client-go;version=3Dv2.28.0+incompatibl=
e;sha256sum=3Dae000bc5e5ab6bf1d6b4aeb0ded8f979a1adf492a52e006482d69083de172=
cb0 \
+    gomod://github.com/uber/jaeger-lib;version=3Dv2.2.0+incompatible;mod=
=3D1;sha256sum=3D968ad79424e16ebc1687474e154a4081c1a7dbcda08a3a9a64380e65cd=
171fc1 \
+    gomod://github.com/uber/jaeger-lib;version=3Dv2.4.1+incompatible;sha25=
6sum=3Db43fc0c89c3c54498ae6108453ca2af987e074680742dd79bdceda94685a7efb \
+    gomod://github.com/uber-go/tally/v4;version=3Dv4.1.17;sha256sum=3D4dd8=
2a08895dadce92fec0f87716bf9172fefdbfc8756744b023dac85f5b7651 \
+    gomod://github.com/urfave/cli;version=3Dv1.20.0;mod=3D1;sha256sum=3D02=
2dc959fde1be99bb1a3c065567c56b24f729ed326a9f0182e15ab60925cf79 \
+    gomod://github.com/urfave/cli;version=3Dv1.22.1;mod=3D1;sha256sum=3D31=
88cd88d08533258874c821761fda91ece6fc11daa2a2e6de9f38af5ecb3d28 \
+    gomod://github.com/valyala/bytebufferpool;version=3Dv1.0.0;mod=3D1;sha=
256sum=3Df8c294ccf118b92b1ade907508967bfe0f80a357426e1a07e52fa8cb3e577acd \
+    gomod://github.com/valyala/fasttemplate;version=3Dv1.0.1;mod=3D1;sha25=
6sum=3D5dd36ef381ebfccc4bd66a5d67ef2473dbeaa2fcf47c395076f035245281a73a \
+    gomod://github.com/valyala/fasttemplate;version=3Dv1.2.1;mod=3D1;sha25=
6sum=3Dc6ae2aa5b434e9c34b0fd7469bfe88ada9fa619af0b3effb7c20b41b30b4cf8b \
+    gomod://github.com/vektah/gqlparser;version=3Dv1.1.2;mod=3D1;sha256sum=
=3D63229b2d0ee30794a4c7e678d29c463884bd299e26e36da273c25d1fa4bcc1ae \
     gomod://github.com/willf/bitset;version=3Dv1.1.3;mod=3D1;sha256sum=3Dc=
81e024c074979c357c2e44138e3636bdfbc3f3b904ad6296711835f79510b15 \
+    gomod://github.com/willf/bitset;version=3Dv1.1.9;mod=3D1;sha256sum=3Dc=
81e024c074979c357c2e44138e3636bdfbc3f3b904ad6296711835f79510b15 \
+    gomod://github.com/xdg/scram;version=3Dv0.0.0-20180814205039-7eeb5667e=
42c;mod=3D1;sha256sum=3D6c97dd06cfb637f1e546f9756f4703de2d22b4447b739c46949=
0cabe955422b5 \
+    gomod://github.com/xdg/stringprep;version=3Dv0.0.0-20180714160509-73f8=
eece6fdc;mod=3D1;sha256sum=3D07e0f6bf5b76b4e5eef8315275a4a4c021755bbb8e4686=
cb45a4fd56783b9d2e \
+    gomod://github.com/xiang90/probing;version=3Dv0.0.0-20190116061207-43a=
291ad63a2;mod=3D1;sha256sum=3D0a99bbebf28ac2db075cc89afba745ee3135f432174f6=
c9b069014b83c5542d3 \
     gomod://github.com/xlab/treeprint;version=3Dv0.0.0-20180616005107-d6fb=
6747feb6;sha256sum=3D68f7825262c0b29754dfc7723cb2dfa22a9587d420057c4efe68ec=
b5e8e00370 \
+    gomod://github.com/xwb1989/sqlparser;version=3Dv0.0.0-20180606152119-1=
20387863bf2;sha256sum=3D9ebb970f2006a76b86f8cfb4fe58e3618d6a37055dd1f70a4f1=
415d428dba728 \
+    gomod://github.com/yuin/goldmark;version=3Dv1.1.25;mod=3D1;sha256sum=
=3De2c763f861ada05c6150c32f804bca31c96a18b944320e0ee9bbf0d6c6075ad7 \
     gomod://github.com/yuin/goldmark;version=3Dv1.1.27;mod=3D1;sha256sum=
=3De2c763f861ada05c6150c32f804bca31c96a18b944320e0ee9bbf0d6c6075ad7 \
     gomod://github.com/yuin/goldmark;version=3Dv1.2.1;mod=3D1;sha256sum=3D=
e2c763f861ada05c6150c32f804bca31c96a18b944320e0ee9bbf0d6c6075ad7 \
+    gomod://github.com/yuin/goldmark;version=3Dv1.3.5;mod=3D1;sha256sum=3D=
dab1d663b860ebe545fcdcec24e5f933d517bd2019af68d7a6b5a8764aa61b0f \
+    gomod://github.com/zeebo/xxh3;version=3Dv1.0.2;sha256sum=3D190e5ef1f67=
2e9321a1580bdd31c6440fde6044ca8168d2b489cf50cdc4f58a6 \
+    gomod://go.etcd.io/bbolt;version=3Dv1.3.3;mod=3D1;sha256sum=3Db2240d98=
7ddb363cfd9f93c9ed53f9af5f4d79f00e59113c8375afc1b91c4b6f \
+    gomod://go.etcd.io/etcd;version=3Dv0.0.0-20191023171146-3cf2f69b5738;m=
od=3D1;sha256sum=3D02aebc2b2348f4782dabefc83fadd80119fc35035946b78cb00964a8=
919e0fbe \
+    gomod://go.mongodb.org/mongo-driver;version=3Dv1.0.3;mod=3D1;sha256sum=
=3Db5b9a105ffadadc601acdb8d6d9442064adccaefd213481eac7ec99d9bbbb5f5 \
+    gomod://go.mongodb.org/mongo-driver;version=3Dv1.1.1;mod=3D1;sha256sum=
=3Db5b9a105ffadadc601acdb8d6d9442064adccaefd213481eac7ec99d9bbbb5f5 \
+    gomod://go.mongodb.org/mongo-driver;version=3Dv1.1.2;mod=3D1;sha256sum=
=3Db5b9a105ffadadc601acdb8d6d9442064adccaefd213481eac7ec99d9bbbb5f5 \
+    gomod://go.mongodb.org/mongo-driver;version=3Dv1.3.0;mod=3D1;sha256sum=
=3D2e6e8b3fb5b2f9d668bcde3f885c346cef755fc61758a00a397c5d88b161c8f2 \
+    gomod://go.mongodb.org/mongo-driver;version=3Dv1.3.2;mod=3D1;sha256sum=
=3D2e6e8b3fb5b2f9d668bcde3f885c346cef755fc61758a00a397c5d88b161c8f2 \
+    gomod://go.opencensus.io;version=3Dv0.20.1;mod=3D1;sha256sum=3D8766ca1=
9e8c175773a47938fd5d94fb4cbfff2468f8e73dcdcae3ab9df27f12e \
+    gomod://go.opencensus.io;version=3Dv0.20.2;mod=3D1;sha256sum=3D8766ca1=
9e8c175773a47938fd5d94fb4cbfff2468f8e73dcdcae3ab9df27f12e \
     gomod://go.opencensus.io;version=3Dv0.21.0;mod=3D1;sha256sum=3D89e0925=
da03a5af98879b3cfb5d969b3764554b29edcb43844ecbf12d615c542 \
     gomod://go.opencensus.io;version=3Dv0.22.0;mod=3D1;sha256sum=3D9380576=
a0acb3b28afa896d2cc44cbdbcf5667f9bdcd8d59edfcbb651a713e0f \
-    gomod://go.opencensus.io;version=3Dv0.22.2;sha256sum=3D484089733701e0d=
2ec3a9da762c25d2d5b499195d210d4d9745a9017727a1334 \
+    gomod://go.opencensus.io;version=3Dv0.22.2;mod=3D1;sha256sum=3De042fde=
b685f09bcb5f778d4f63953f3a6a70f4c1004fbd1a92c99cdb81fc39c \
+    gomod://go.opencensus.io;version=3Dv0.22.3;mod=3D1;sha256sum=3De042fde=
b685f09bcb5f778d4f63953f3a6a70f4c1004fbd1a92c99cdb81fc39c \
+    gomod://go.opentelemetry.io/auto/sdk;version=3Dv1.2.1;sha256sum=3Da08a=
16fc0a7041cdb875f47a260a56000632212c85f65a302a043c76380c8335 \
+    gomod://go.opentelemetry.io/contrib/instrumentation/google.golang.org/=
grpc/otelgrpc;version=3Dv0.60.0;sha256sum=3D98e86c034717a2e69b5137bfb2a7ee2=
13f5b2220ecb28c42c6effd428eac691d \
+    gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;=
version=3Dv0.60.0;sha256sum=3D0192a852a8c6b4fccd55a0400bda162a83a4935102ebd=
ec5fcf56ef1e7d94a51 \
+    gomod://go.opentelemetry.io/otel;version=3Dv1.40.0;sha256sum=3D8a28492=
1d3c8f46b65a5c42105243e2d38a12edd592aa103b5e20a02bc96fa57 \
+    gomod://go.opentelemetry.io/otel/metric;version=3Dv1.40.0;sha256sum=3D=
0901b93d559714f6fb0be2af7795f46fcfa49e6a04765b54231a07330621388b \
+    gomod://go.opentelemetry.io/otel/sdk;version=3Dv1.40.0;sha256sum=3Df9e=
fa73532d2644edda9a9f4a92c6941aed00bccf4d3801bc5771e250edad805 \
+    gomod://go.opentelemetry.io/otel/sdk/metric;version=3Dv1.40.0;sha256su=
m=3D25f84a504723feec88a7313e5c088c967cceb2b432e5038ba2cb22ce01e32517 \
+    gomod://go.opentelemetry.io/otel/trace;version=3Dv1.40.0;sha256sum=3D7=
4c0bcedeb905aee6ef6b753141b7b5b38f817cd2dc6c7c5ced80929ea0408a2 \
+    gomod://go.uber.org/atomic;version=3Dv1.11.0;sha256sum=3D8109325abe174=
88245878b07f3c35b10ba7d1aa3310f792968f5b9deba432e2c \
     gomod://go.uber.org/atomic;version=3Dv1.3.2;mod=3D1;sha256sum=3Ddcff30=
98f14452022e7a84a52624be8082b87728f8ccf0baad7e06a3a285f3b7 \
     gomod://go.uber.org/atomic;version=3Dv1.5.0;mod=3D1;sha256sum=3D782efe=
5cb1f88f104ab69bb7b2c099dc5ea88e64dec62a6fbe03dba7f53f1733 \
-    gomod://go.uber.org/atomic;version=3Dv1.5.1;sha256sum=3D2fc25453731e5b=
eabdb52d1f5de6efe388cc110069e4e4e136e7c5f412b81335 \
+    gomod://go.uber.org/atomic;version=3Dv1.6.0;mod=3D1;sha256sum=3D782efe=
5cb1f88f104ab69bb7b2c099dc5ea88e64dec62a6fbe03dba7f53f1733 \
     gomod://go.uber.org/multierr;version=3Dv1.1.0;mod=3D1;sha256sum=3Dff6c=
97e57138fc150113ae9431c1dbb64827186cb6af4a78dba70d369d081aac \
-    gomod://go.uber.org/multierr;version=3Dv1.4.0;sha256sum=3D9c5d3ad17e1b=
e690008a26be25a39f07264d917b4ff7273b4795584aaa1894a3 \
+    gomod://go.uber.org/multierr;version=3Dv1.10.0;sha256sum=3D4f9b84b659d=
ea0f46b036655fd3bd81a608de982fe2456e38637dc9eb24faf0d \
+    gomod://go.uber.org/multierr;version=3Dv1.3.0;mod=3D1;sha256sum=3D1dc2=
cea1cb6094bcb35ad7770b6eac1d39dc4044ebaedbfa718a47e52b7dcee3 \
     gomod://go.uber.org/tools;version=3Dv0.0.0-20190618225709-2cfd321de3ee=
;mod=3D1;sha256sum=3Db30974af981689ea010e489f2fd046fe75a46f109951cb879525f6=
e710849812 \
-    gomod://go.uber.org/zap;version=3Dv1.9.1;sha256sum=3D4123895f26d6efdf3=
fd20524dd24724ae137cc96d83fe094267406df11837c52 \
+    gomod://go.uber.org/zap;version=3Dv1.10.0;mod=3D1;sha256sum=3De28ef1b7=
6ac60f1897f36c50e704fc28c1283d59ae39b0c7dde6878e5cd4bdd6 \
+    gomod://go.uber.org/zap;version=3Dv1.13.0;mod=3D1;sha256sum=3Daff065f5=
dc3976d52c064fe0da7c535e10cb6378dc8a5c1ecbcad3fbb9523944 \
+    gomod://go.uber.org/zap;version=3Dv1.27.0;sha256sum=3Db994b96ff0bb504a=
3d58288ab88b9f3c6604689ea1afb69d25b509769705a6c2 \
+    gomod://go.uber.org/zap;version=3Dv1.9.1;mod=3D1;sha256sum=3De28ef1b76=
ac60f1897f36c50e704fc28c1283d59ae39b0c7dde6878e5cd4bdd6 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20180505025534-4ec37c66ab=
ab;mod=3D1;sha256sum=3D5d01144d948412591d8f11d49f7a74fadace58e12d7366cf0af9=
92147e52486d \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20180904163835-0709b304e7=
93;mod=3D1;sha256sum=3D5d01144d948412591d8f11d49f7a74fadace58e12d7366cf0af9=
92147e52486d \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20181029021203-45a5f77698=
d3;mod=3D1;sha256sum=3D5d01144d948412591d8f11d49f7a74fadace58e12d7366cf0af9=
92147e52486d \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190211182817-74369b46fc=
67;mod=3D1;sha256sum=3D5d01144d948412591d8f11d49f7a74fadace58e12d7366cf0af9=
92147e52486d \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20190308221718-c2843e01d9=
a2;mod=3D1;sha256sum=3D33ed070a5a66e0960685ac5386440e1b59899e74d8a38a118068=
5e72a2195ded \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190320223903-b7391e95e5=
76;mod=3D1;sha256sum=3D33ed070a5a66e0960685ac5386440e1b59899e74d8a38a118068=
5e72a2195ded \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190422162423-af44ce270e=
df;mod=3D1;sha256sum=3Db9489bf48de3551f57868f35d44753705bbb573942ee50075911=
d0147d94adf3 \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20190510104115-cbcb750295=
29;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190530122614-20be4c3c3e=
d5;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20190605123033-f99c8df09e=
b5;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190611184440-5c40567a22=
f8;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190617133340-57b3e21c3d=
56;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190701094942-4def268fd1=
a4;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20190923035154-9ee001bba3=
92;mod=3D1;sha256sum=3D6a69415ab4710e7227372341cf3852a619bc860d68d421cd86b6=
62b70747ac3f \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20191011191535-87dc89f015=
50;mod=3D1;sha256sum=3D3ab9f01f4610fe7b39bd85d68e8d97825351e7e282c39cda4145=
7c2a276f3be3 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20191202143827-86a70503ff=
7e;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20191206172530-e9b2fee464=
13;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20200220183623-bac4c82f69=
75;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20200422194213-44a6062868=
25;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
     gomod://golang.org/x/crypto;version=3Dv0.0.0-20200622213623-75b288015a=
c9;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
-    gomod://golang.org/x/crypto;version=3Dv0.0.0-20210322153248-0c34fe9e7d=
c2;sha256sum=3D2d8c67019031583297a020f2fea24f726808f6bbf9374fcc4ec609c47b6c=
a2e7 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20200820211705-5c72a88397=
1a;mod=3D1;sha256sum=3Db2b12d09f81915fbcf4226009e50f9efda8bd3757d2055d8ec07=
977e65bc6618 \
+    gomod://golang.org/x/crypto;version=3Dv0.0.0-20201221181555-eec23a3978=
ad;mod=3D1;sha256sum=3Dd7b8733c10ad7270bb6df3131a7dbd4cb69336aad6198c039fd6=
c4d5e129df1b \
+    gomod://golang.org/x/crypto;version=3Dv0.52.0;sha256sum=3Da4dca44f467a=
3d8745aef41147c7bc6a90cdcfda9c42ae0585888bf046c7941e \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20180321215751-8460e604b9de;=
mod=3D1;sha256sum=3D9ff1d07ca8c09458450eb5f4076aa0390ef5c7db0c7a942150e8825=
8a78b5383 \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20180807140117-3d87b88a115f;=
mod=3D1;sha256sum=3D9ff1d07ca8c09458450eb5f4076aa0390ef5c7db0c7a942150e8825=
8a78b5383 \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20190121172915-509febef88a4;=
mod=3D1;sha256sum=3D9ff1d07ca8c09458450eb5f4076aa0390ef5c7db0c7a942150e8825=
8a78b5383 \
@@ -212,6 +847,10 @@ SRC_URI +=3D "\
     gomod://golang.org/x/exp;version=3Dv0.0.0-20191030013958-a1ab85dbe136;=
mod=3D1;sha256sum=3D216515d46656a348a831b48d80b07b77e8a1bc8d0efea2b80a1a16f=
fb4397821 \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20191129062945-2f5052295587;=
mod=3D1;sha256sum=3D3c05e70b6cad2b075bcb9b525e665a28b0b4f7419c50d0acc8d8cdb=
7213d3caa \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20191227195350-da58074b4299;=
mod=3D1;sha256sum=3D3c05e70b6cad2b075bcb9b525e665a28b0b4f7419c50d0acc8d8cdb=
7213d3caa \
+    gomod://golang.org/x/exp;version=3Dv0.0.0-20200119233911-0405dc783f0a;=
mod=3D1;sha256sum=3D3c05e70b6cad2b075bcb9b525e665a28b0b4f7419c50d0acc8d8cdb=
7213d3caa \
+    gomod://golang.org/x/exp;version=3Dv0.0.0-20200207192155-f17229e696bd;=
mod=3D1;sha256sum=3D9bf9e7ced60a80327cd20b5c4e23521c16c0ff2b2816ed8449bc453=
423b3df0b \
+    gomod://golang.org/x/exp;version=3Dv0.0.0-20200224162631-6cc2880d07d6;=
mod=3D1;sha256sum=3D8c97edcf8e1ef917f77be65fc81b5b56d9ec9397d2250fbfc7a3d44=
ae631b918 \
+    gomod://golang.org/x/exp;version=3Dv0.0.0-20250408133849-7e4ce0ab07d0;=
sha256sum=3D2d49e384cac0121dd56d7acba9d396f69e05203a5a9931c47879984f333c396=
3 \
     gomod://golang.org/x/image;version=3Dv0.0.0-20180708004352-c73c2afc3b8=
1;mod=3D1;sha256sum=3D750f3c9741e41fe464879a60b1df257f3a311aff01d19f43f4987=
dba30007098 \
     gomod://golang.org/x/image;version=3Dv0.0.0-20190227222117-0694c2d4d06=
7;mod=3D1;sha256sum=3D9b905a7a8c84ce9e164760c09071b95301e8d3d402ed962173f12=
f92b8ad62fc \
     gomod://golang.org/x/image;version=3Dv0.0.0-20190802002840-cff245a6509=
b;mod=3D1;sha256sum=3D4fa94ad41d9c4b097044b0b7fc21ca03d78e070e9ec10a6c9c311=
f05d0d51d00 \
@@ -223,19 +862,32 @@ SRC_URI +=3D "\
     gomod://golang.org/x/lint;version=3Dv0.0.0-20190909230951-414d861bb4ac=
;mod=3D1;sha256sum=3D79df4350b922a8d193782e5600f88280a2b9d41781bfb3760c09bf=
52ad3023bf \
     gomod://golang.org/x/lint;version=3Dv0.0.0-20190930215403-16217165b5de=
;mod=3D1;sha256sum=3D79df4350b922a8d193782e5600f88280a2b9d41781bfb3760c09bf=
52ad3023bf \
     gomod://golang.org/x/lint;version=3Dv0.0.0-20191125180803-fdd1cda4f05f=
;mod=3D1;sha256sum=3Deb2c1c22b22583cbdd897a8b5ac9f9bf4888cd7ac3fa0008102221=
e128c0e679 \
+    gomod://golang.org/x/lint;version=3Dv0.0.0-20200130185559-910be7a94367=
;mod=3D1;sha256sum=3D4be743c2c22d63cc685d604114b0ab9312ab1f1c35266441e50331=
7b78b7cf50 \
+    gomod://golang.org/x/lint;version=3Dv0.0.0-20200302205851-738671d3881b=
;mod=3D1;sha256sum=3D4be743c2c22d63cc685d604114b0ab9312ab1f1c35266441e50331=
7b78b7cf50 \
     gomod://golang.org/x/mobile;version=3Dv0.0.0-20190312151609-d3739f865f=
a6;mod=3D1;sha256sum=3Db29b62b9fccb08272a7a27ba8cb6c4c8eba7e6d060ee7ab33722=
677902f22c18 \
     gomod://golang.org/x/mobile;version=3Dv0.0.0-20190719004257-d2bd2a29d0=
28;mod=3D1;sha256sum=3D6bb86972375503a74822f0750f14d8e60e82ed73bf079522b8f5=
64ad2077eaed \
     gomod://golang.org/x/mod;version=3Dv0.0.0-20190513183733-4bf6d317e70e;=
mod=3D1;sha256sum=3Dac221647647b0b59618b2e312ba252fc36d6e5cf33d0f2ca64f1fac=
65a1d6034 \
     gomod://golang.org/x/mod;version=3Dv0.1.0;mod=3D1;sha256sum=3D14244b61=
ad6d46ffffc42b90a2b570c49d99aa3db1753062284d7dcf7d4d3e4a \
     gomod://golang.org/x/mod;version=3Dv0.1.1-0.20191105210325-c90efee705e=
e;mod=3D1;sha256sum=3Dd76bbdea81d196d09858967a67ac805dacecdd1fb30c5001a187d=
24c129b1597 \
+    gomod://golang.org/x/mod;version=3Dv0.1.1-0.20191107180719-034126e5016=
b;mod=3D1;sha256sum=3Dd76bbdea81d196d09858967a67ac805dacecdd1fb30c5001a187d=
24c129b1597 \
     gomod://golang.org/x/mod;version=3Dv0.2.0;mod=3D1;sha256sum=3Db288f088=
fd851885a6d348339e2f588e58a94e6c76e5e634ae1d67c2749eb413 \
     gomod://golang.org/x/mod;version=3Dv0.3.0;mod=3D1;sha256sum=3Db288f088=
fd851885a6d348339e2f588e58a94e6c76e5e634ae1d67c2749eb413 \
+    gomod://golang.org/x/mod;version=3Dv0.35.0;mod=3D1;sha256sum=3D875118d=
8f4ff92209b30f2243e7e3521a29eaedeaff777e1fdc3a4ea26f0c268 \
+    gomod://golang.org/x/mod;version=3Dv0.4.2;mod=3D1;sha256sum=3Db288f088=
fd851885a6d348339e2f588e58a94e6c76e5e634ae1d67c2749eb413 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20170114055629-f2499483f923;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20180724234803-3673e40ba225;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20180826012351-8a410e7b638d;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20180906233101-161cd47e91fd;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20181005035420-146acd28ed58;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20181023162649-9b4f9f5ad519;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20181114220301-adae6a3d119a;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20181201002055-351d144fa1fc;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20181220203305-927f97764cc3;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190108225652-1e06a53dbb7e;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190125091013-d26f9f9a57f3;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190213061140-3a22650c66bd;=
mod=3D1;sha256sum=3D3e08f487ddda1851b891df5b1d04bb1a01b84d6d702aa82d9efbccd=
e0aa7df81 \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190311183353-d8887717615a;=
mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282aba85=
8c7f7fa4d \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190320064053-1272bf9dcd53;=
mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282aba85=
8c7f7fa4d \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190404232315-eb5bcb51f2a3;=
mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282aba85=
8c7f7fa4d \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190501004415-9ce7a6920f09;=
mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282aba85=
8c7f7fa4d \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190503192946-f4e77d36d62c;=
mod=3D1;sha256sum=3Df7046769daac02beb57cbcc481280df59fb403c96fe8262282aba85=
8c7f7fa4d \
@@ -243,62 +895,151 @@ SRC_URI +=3D "\
     gomod://golang.org/x/net;version=3Dv0.0.0-20190613194153-d28f0bde5980;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190620200207-3b0461eec859;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
     gomod://golang.org/x/net;version=3Dv0.0.0-20190724013045-ca1201d0de80;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190813141303-74dc4d7220e7;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190827160401-ba9fcec4b297;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20190923162816-aa69164e4478;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20191002035440-2ec189313ef0;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20191004110552-13f9640d40b9;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20191126235420-ef20fe5d7933;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
     gomod://golang.org/x/net;version=3Dv0.0.0-20191209160850-c0dbc17a3553;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200114155413-6afb5195e5aa;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200202094626-16171245cfb2;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200222125558-5a598a2470a0;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
     gomod://golang.org/x/net;version=3Dv0.0.0-20200226121028-0de0cce0169b;=
mod=3D1;sha256sum=3De6efdaf78a29503f080cf6d2615e289cfb1d9e3ab7d570f53668eca=
2b4ab41da \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200324143707-d3edc9973b7e;=
mod=3D1;sha256sum=3D8b201486a1108f485943bf9bb67c78cde9aff4dcba53323bd3e28f2=
885041e09 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200421231249-e086a090c8fd;=
mod=3D1;sha256sum=3D8b201486a1108f485943bf9bb67c78cde9aff4dcba53323bd3e28f2=
885041e09 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20200822124328-c89045814202;=
mod=3D1;sha256sum=3Dd8c9dbbdfd59f4ab080c62199f9364d10b463e4efdba91a582fbaef=
42ce7512f \
     gomod://golang.org/x/net;version=3Dv0.0.0-20201021035429-f5854403a974;=
mod=3D1;sha256sum=3D66fc44a0644a506da780f7a22a5d73dd025d44a6e58740b62d27f74=
d7c3a4948 \
-    gomod://golang.org/x/net;version=3Dv0.0.0-20210226172049-e18ecbb05110;=
sha256sum=3D17ae555c0bec70b583d84ec7a099db3fdc5b3b688cb2814f8c388d174e7ada1=
5 \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20210119194325-5f4716e94777;=
mod=3D1;sha256sum=3Dfef5896d103a0bce5055fdb5e96e830944334792437865347718edc=
eb633348a \
+    gomod://golang.org/x/net;version=3Dv0.0.0-20210405180319-a5a99cb37ef4;=
mod=3D1;sha256sum=3Df6b0f9968f5a7d986fcb57ebe2a14095118bbd1cbf6785d003f7afd=
711dcb1bd \
+    gomod://golang.org/x/net;version=3Dv0.55.0;sha256sum=3D21c29cd58b7a02d=
e60a3cb5122d8f59bc3c96d4750f9c1bb77a270a64eb42e61 \
     gomod://golang.org/x/oauth2;version=3Dv0.0.0-20180821212333-d2e6202438=
be;mod=3D1;sha256sum=3Dcbbb618da87d4f943b54bfd4f4d3a2fff3610298f04fbeeb3db3=
88cb075f351a \
     gomod://golang.org/x/oauth2;version=3Dv0.0.0-20190226205417-e64efc72b4=
21;mod=3D1;sha256sum=3D869f44e4ecd5cda53165510a308515670dd7edc92005e8079ca0=
a5c864529b2b \
     gomod://golang.org/x/oauth2;version=3Dv0.0.0-20190604053449-0f29369cfe=
45;mod=3D1;sha256sum=3D869f44e4ecd5cda53165510a308515670dd7edc92005e8079ca0=
a5c864529b2b \
     gomod://golang.org/x/oauth2;version=3Dv0.0.0-20191202225959-858c2ad4c8=
b6;mod=3D1;sha256sum=3D869f44e4ecd5cda53165510a308515670dd7edc92005e8079ca0=
a5c864529b2b \
-    gomod://golang.org/x/oauth2;version=3Dv0.0.0-20200107190931-bf48bf16ab=
8d;sha256sum=3D661e4c30b15e488b434b19085567e581eb7bde892f04a0a3ab7ef94c0028=
f133 \
+    gomod://golang.org/x/oauth2;version=3Dv0.0.0-20200107190931-bf48bf16ab=
8d;mod=3D1;sha256sum=3D869f44e4ecd5cda53165510a308515670dd7edc92005e8079ca0=
a5c864529b2b \
+    gomod://golang.org/x/oauth2;version=3Dv0.34.0;sha256sum=3Da854cbb047b8=
fdb0849b8c266e798189e63f42515035d239027a0849e88b11b8 \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20180314180146-1d60e4601c6f=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20181108010431-42b317875d0f=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20181221193216-37e7f081c4d4=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20190227155943-e225da77a7e6=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
+    gomod://golang.org/x/sync;version=3Dv0.0.0-20190412183630-56d357773e84=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20190423024810-112230192c58=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
     gomod://golang.org/x/sync;version=3Dv0.0.0-20190911185100-cd5d95a43a6e=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
-    gomod://golang.org/x/sync;version=3Dv0.0.0-20201020160332-67f06af15bc9=
;sha256sum=3Da62c30f9e46c28636239041d7bfa1583a24378bc408554ec0670196cbac985=
8e \
+    gomod://golang.org/x/sync;version=3Dv0.0.0-20200317015054-43a5402ce75a=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
+    gomod://golang.org/x/sync;version=3Dv0.0.0-20201020160332-67f06af15bc9=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
+    gomod://golang.org/x/sync;version=3Dv0.0.0-20210220032951-036812b2e83c=
;mod=3D1;sha256sum=3D421f6139686d5891f3dc5a563d0995780d3279f65cad4d225cea52=
686794161c \
+    gomod://golang.org/x/sync;version=3Dv0.20.0;sha256sum=3D7179d4d68800f6=
fdcadb9d4bbf11cbb5df9b40360c89305c203fe20723cbd375 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20170830134202-bb24a47a89ea;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20180816055513-1c9583448a9c;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20180823144017-11551d06cbcc;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20180830151530-49385e6e1522;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20180905080454-ebe1bf3edb33;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20180909124046-d0be0721c37e;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20181026203630-95b1ffbd15a5;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20181107165924-66b7b1311ac8;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20181116152217-5ac8a444bdc5;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20181122145206-62eef0e2fa9b;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190209173611-3b5209105503;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190215142949-d0b11bdaac8a;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190222072716-a9d3bda3a223;=
mod=3D1;sha256sum=3D8969115e4a39108848324e79a1bd8a8445230e6e3aaccbe9f8057fb=
50fffc8c1 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190312061237-fead79001313;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190321052220-f7bb7a8bee54;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190403152447-81d4e9dc473e;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190412213103-97732733099d;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190419153524-e8e3143a4f4a;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190422165155-953cdadca894;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190502145724-3ef323f4f1fd;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190507160741-ecd444e8653b;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190531175056-4c3a928424d2;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190606165138-5da285871e9c;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190616124812-15dcb6c0061f;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190624142023-c5567b49c5d0;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20190726091711-fc99dfbffb4e;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190813064441-fde4db37ae7a;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190826190057-c7b8b68b1456;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190922100055-0a153f010e69;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20190924154521-2837fb4f24fe;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191001151750-bb3f8db39f24;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191008105621-543471e840be;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191010194322-b09406accb47;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191026070338-33540a1f6037;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191128015809-6d18c012aee9;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20191204072324-ce4227a45e2e;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20191220142924-d4481acd189f;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20191228213918-04cbcbbfeed8;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200106162015-b016eb3dc98e;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20200107162124-548cf772de50;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200113162924-86b910548bc1;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200116001909-b77594299b42;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200122134326-e047566fdf82;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200124204421-9fbb57f87de9;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200202164722-d101bd2416d5;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200212091648-12a6c2dcc1e4;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200223170610-d5e6a3e2c0ae;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200323222414-85ca7c5b95cd;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200331124033-c3d80250170d;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200420163511-1957bb5e6d1f;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20200826173525-f9321e4c35a6;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
     gomod://golang.org/x/sys;version=3Dv0.0.0-20200930185726-fdedc70b468f;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
-    gomod://golang.org/x/sys;version=3Dv0.0.0-20201119102817-f84b799fce68;=
sha256sum=3D2681eb52677683be3760258aafe13c91c1c83888442e9c6545334ae97a02b38=
6 \
-    gomod://golang.org/x/term;version=3Dv0.0.0-20201126162022-7de9c90e9dd1=
;sha256sum=3D475a86f11dd148b474ce405c5dbdd5f6bcae056c3e44e52445a45926dd69a5=
52 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20201119102817-f84b799fce68;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20210124154548-22da62e12c0c;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20210330210617-4fbd30eecc44;=
mod=3D1;sha256sum=3D181979e8bd57d2d9e064182da86c9a6111aa69755e888f08431ece4=
742aec343 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20210510120138-977fb7262007;=
mod=3D1;sha256sum=3Df033333096fe198f3151deed93f2deba74e50bbfe7739134045bc3b=
7ce4a5024 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20220520151302-bc2c85ada10a;=
mod=3D1;sha256sum=3Df033333096fe198f3151deed93f2deba74e50bbfe7739134045bc3b=
7ce4a5024 \
+    gomod://golang.org/x/sys;version=3Dv0.0.0-20220811171246-fbc7d0a398ab;=
mod=3D1;sha256sum=3Df033333096fe198f3151deed93f2deba74e50bbfe7739134045bc3b=
7ce4a5024 \
+    gomod://golang.org/x/sys;version=3Dv0.1.0;mod=3D1;sha256sum=3Df0333330=
96fe198f3151deed93f2deba74e50bbfe7739134045bc3b7ce4a5024 \
+    gomod://golang.org/x/sys;version=3Dv0.45.0;sha256sum=3De51c1c88045b4ed=
be48ad810122131381ff541c89edbd97ef833ed6653b59e6a \
+    gomod://golang.org/x/sys;version=3Dv0.6.0;mod=3D1;sha256sum=3Df0333330=
96fe198f3151deed93f2deba74e50bbfe7739134045bc3b7ce4a5024 \
+    gomod://golang.org/x/telemetry;version=3Dv0.0.0-20260409153401-be6f6cb=
8b1fa;mod=3D1;sha256sum=3Da2582abdc85078a28339e5e4ae52623e22d876ca8934efe74=
c9969b27ff971d0 \
+    gomod://golang.org/x/term;version=3Dv0.0.0-20201117132131-f5c789dd3221=
;mod=3D1;sha256sum=3Dbe95e45a793860e61e60b5d4373946d73b25d6e1d42e4455a8acde=
f6c665ef84 \
+    gomod://golang.org/x/term;version=3Dv0.0.0-20201126162022-7de9c90e9dd1=
;mod=3D1;sha256sum=3D4cbab14f7706771b271d995a1b3cc131fe5a246aadc7ee6d1ba6f0=
bd894781fa \
+    gomod://golang.org/x/term;version=3Dv0.43.0;sha256sum=3D0d12dd77f2c620=
f236e59421d604f6bcd1f9212a4083a1c0ec13425c67bc6e81 \
+    gomod://golang.org/x/text;version=3Dv0.0.0-20160726164857-2910a502d2bf=
;mod=3D1;sha256sum=3D36879d586fd8001e84da8787190a11e4f78749e2a81dfe8b9b6931=
899fff31cf \
+    gomod://golang.org/x/text;version=3Dv0.0.0-20170915032832-14c0d48ead0c=
;mod=3D1;sha256sum=3D36879d586fd8001e84da8787190a11e4f78749e2a81dfe8b9b6931=
899fff31cf \
     gomod://golang.org/x/text;version=3Dv0.3.0;mod=3D1;sha256sum=3D36879d5=
86fd8001e84da8787190a11e4f78749e2a81dfe8b9b6931899fff31cf \
     gomod://golang.org/x/text;version=3Dv0.3.1-0.20180807135948-17ff2d5776=
d2;mod=3D1;sha256sum=3D36879d586fd8001e84da8787190a11e4f78749e2a81dfe8b9b69=
31899fff31cf \
     gomod://golang.org/x/text;version=3Dv0.3.2;mod=3D1;sha256sum=3D6c3c7ad=
f2b0ad7143d913f4698d1908422369a5e6f198620f97f3e52f9a1b8dd \
-    gomod://golang.org/x/text;version=3Dv0.3.3;sha256sum=3D8a896da346baf94=
ab4f24b0e396df0b79393c93aa05c50ef07cddd561a1ff8d7 \
+    gomod://golang.org/x/text;version=3Dv0.3.3;mod=3D1;sha256sum=3Dfbb7a88=
ed140515e790eca7a10ffd319c9786b11c6a6c7e59f80f7fb37bb4542 \
+    gomod://golang.org/x/text;version=3Dv0.3.5;mod=3D1;sha256sum=3Dfbb7a88=
ed140515e790eca7a10ffd319c9786b11c6a6c7e59f80f7fb37bb4542 \
+    gomod://golang.org/x/text;version=3Dv0.37.0;sha256sum=3Db8d475c17835ab=
602b91f1147684ceb5dbf4060e72e5dfb2e0e33efc9312a982 \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20180412165947-fbb02b2291d2=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
     gomod://golang.org/x/time;version=3Dv0.0.0-20181108054448-85acf8d2951c=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
-    gomod://golang.org/x/time;version=3Dv0.0.0-20190308202827-9d24e82272b4=
;sha256sum=3D6b30eea8bfe0e7fed30cb4ac1e5a683c10b34942c9bedaf01b5a7643ca9fce=
9f \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20190308202827-9d24e82272b4=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20191024005414-555d28b269f0=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20200416051211-89c76fbcd5d1=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20201208040808-7e3f01d25324=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
+    gomod://golang.org/x/time;version=3Dv0.0.0-20210220033141-f8bda1e9f3ba=
;mod=3D1;sha256sum=3D38e2bcf9a8f563a15c2fba57e4c22a5963a38a95766521ad2b6f3c=
9cf8718fcc \
+    gomod://golang.org/x/time;version=3Dv0.11.0;sha256sum=3Da94a0e3766428c=
1b0acb6f33d8e97f162403530d993938c1741088f6d2a4cd13 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20180221164845-07fd8470d63=
5;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20180525024113-a5b4c53f6e8=
b;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20180828015842-6cd1fcedba5=
2;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20180917221912-90fa682c2a6=
e;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20181011042414-1f849cf54d0=
9;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20181030221726-6c7e314b656=
3;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190114222345-bf090417da8=
b;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190125232054-d66bd3c5d5a=
6;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190206041539-40960b6deb8=
e;mod=3D1;sha256sum=3Da0e02f0678fe62dc3c4b4bc77fa912c9b70de10fa9f7cf2f7aad0=
337392b52af \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190226205152-f727befe758=
c;mod=3D1;sha256sum=3D2503823869125550d3f88bdef72820024fe27b141f44b81fc3b4f=
59ef78370eb \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190311212946-11955173bdd=
d;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190312151545-0bb0c0a6e84=
6;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190312170243-e65039ee413=
8;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190328211700-ab21143f238=
4;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190329151228-23e29df326f=
e;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190416151739-9c9e1878f42=
1;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190420181800-aa740d48078=
9;mod=3D1;sha256sum=3D029638674bdf4fce7437ebc25cda0c8172674ec534b1d2edeb0b4=
74c7d618f00 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190425150028-36563e24a26=
2;mod=3D1;sha256sum=3D135189df02315d75d62e27551d1accad1db5bd3c1a2a8756f63a6=
9f73b1b5217 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190506145303-2d16b83fe98=
c;mod=3D1;sha256sum=3D135189df02315d75d62e27551d1accad1db5bd3c1a2a8756f63a6=
9f73b1b5217 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190524140312-2c0ae700613=
5;mod=3D1;sha256sum=3D135189df02315d75d62e27551d1accad1db5bd3c1a2a8756f63a6=
9f73b1b5217 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190531172133-b3315ee88b7=
d;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190606124116-d0a3d012864=
b;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190614205625-5aca471b1d5=
9;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190617190820-da514acc477=
4;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190621195816-6e04913cbba=
c;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190628153133-6cdbf07be9d=
0;mod=3D1;sha256sum=3D7eeccd01252b0a8983093e5b905aac5a041528477e1348f54b8aa=
35b6bb3406f \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190813034749-528a2984e27=
1;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190816200558-6889da9d547=
9;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20190907020128-2ca718005c1=
8;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20190911174233-4f2ddba30af=
f;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191012152004-8de300cfc20=
a;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191029041327-9cc4af7d6b2=
c;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
@@ -307,65 +1048,161 @@ SRC_URI +=3D "\
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191115202509-3a792d9c32b=
2;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191119224855-298f0cb1881=
e;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191125144606-a911d9008d1=
f;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20191130070609-6e064ea0cf2=
d;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20191203134012-c197fd4bf37=
1;mod=3D1;sha256sum=3D88d479265f886f5e598d76c003d0f257b42dbf1b895d820a12b5a=
b0b3501aca1 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20191216052735-49a3e744a42=
5;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191216173652-a0e659d5136=
1;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20191227053925-7b8e75db28f=
4;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200103221440-774c71fcf11=
4;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20200108203644-89082a38417=
8;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200117161641-43d50277825=
c;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200122220014-bf1340f18c4=
a;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200130002326-2f3ba24bd6e=
7;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200204074204-1cc6d1ef6c7=
4;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200207183749-b753a1ba74f=
a;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200212150539-ea181f53ac5=
6;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200224181240-023911ca70b=
2;mod=3D1;sha256sum=3D5ea469c803b6ef8d41d1561b9e301a003fdd93976468bda5574b2=
6b056ea7f49 \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200331025713-a30bf2db82d=
4;mod=3D1;sha256sum=3D41afaaf65d8565744181b640e41774106a7d773b3d68f55d7272f=
5446500d42b \
+    gomod://golang.org/x/tools;version=3Dv0.0.0-20200422205258-72e4a01eba4=
3;mod=3D1;sha256sum=3Def6e2f94244214971780f9ba31d90806928ad410c82b04d8888f8=
15341f7a667 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20200619180055-7c47624df98=
f;mod=3D1;sha256sum=3Def6e2f94244214971780f9ba31d90806928ad410c82b04d8888f8=
15341f7a667 \
     gomod://golang.org/x/tools;version=3Dv0.0.0-20210106214847-113979e3529=
a;mod=3D1;sha256sum=3D25d72c03e7aa571136087ebafc9e83d004d0bd8cd3864d78c2f58=
13e122aba81 \
+    gomod://golang.org/x/tools;version=3Dv0.1.1;mod=3D1;sha256sum=3D036976=
05374ee3b0fa9b502ea456d9c6ae1835dac22e35baa2a99c4058a0fe31 \
+    gomod://golang.org/x/tools;version=3Dv0.44.0;sha256sum=3De92174a8ef7a2=
e0e5f3779989f78a3d32fc75081296446ffaac81b91636794da \
     gomod://golang.org/x/xerrors;version=3Dv0.0.0-20190717185122-a985d3407=
aa7;mod=3D1;sha256sum=3Daa5e3ec9bb7b9f681609efac019d9de1a7ba7719248ff1eaa27=
e78882db3d7f5 \
     gomod://golang.org/x/xerrors;version=3Dv0.0.0-20191011141410-1b5146add=
898;mod=3D1;sha256sum=3Daa5e3ec9bb7b9f681609efac019d9de1a7ba7719248ff1eaa27=
e78882db3d7f5 \
     gomod://golang.org/x/xerrors;version=3Dv0.0.0-20191204190536-9bdfabe68=
543;mod=3D1;sha256sum=3Daa5e3ec9bb7b9f681609efac019d9de1a7ba7719248ff1eaa27=
e78882db3d7f5 \
     gomod://golang.org/x/xerrors;version=3Dv0.0.0-20200804184101-5ec99f83a=
ff1;mod=3D1;sha256sum=3Daa5e3ec9bb7b9f681609efac019d9de1a7ba7719248ff1eaa27=
e78882db3d7f5 \
+    gomod://golang.org/x/xerrors;version=3Dv0.0.0-20240903120638-7835f813f=
4da;sha256sum=3D07ee9f680118861ee732ce0df4553b834383b87e0519fb9a0990c51d7ab=
d6885 \
     gomod://gonum.org/v1/gonum;version=3Dv0.0.0-20180816165407-929014505bf=
4;mod=3D1;sha256sum=3Dac99c793cbdcb073b40b2c2a0c3d1fa41a369cb0c90641129f7ff=
288caa8734e \
     gomod://gonum.org/v1/gonum;version=3Dv0.0.0-20181121035319-3f7ecaa7e8c=
a;mod=3D1;sha256sum=3Dac99c793cbdcb073b40b2c2a0c3d1fa41a369cb0c90641129f7ff=
288caa8734e \
+    gomod://gonum.org/v1/gonum;version=3Dv0.16.0;sha256sum=3Dee1800f8323d1=
edd76d6864d67a5d00c79f9a3d56afea46f6a3e7f1328e5d790 \
     gomod://gonum.org/v1/gonum;version=3Dv0.6.0;mod=3D1;sha256sum=3Dc2bee7=
8bf072ce54e4b4c640d1954546f7fcaefdb3bad41e58d78c3454297f14 \
     gomod://gonum.org/v1/netlib;version=3Dv0.0.0-20181029234149-ec6d1f5cef=
e6;mod=3D1;sha256sum=3Dc73aaea6dda7a0b162895d58892cd128b8b2c99ef46bfd3d6f2d=
1e4f360bed26 \
     gomod://gonum.org/v1/netlib;version=3Dv0.0.0-20190313105609-8cb42192e0=
e0;mod=3D1;sha256sum=3Dc73aaea6dda7a0b162895d58892cd128b8b2c99ef46bfd3d6f2d=
1e4f360bed26 \
     gomod://gonum.org/v1/plot;version=3Dv0.0.0-20190515093506-e2840ee46a6b=
;mod=3D1;sha256sum=3D4a2de528e2eebbc818e5ce5a3161e48d20c06ee67896e852a8d039=
9a56e1bec6 \
     gomod://google.golang.org/api;version=3Dv0.13.0;mod=3D1;sha256sum=3D97=
3cc763222678ba1dc9cb995f8878452ea2d6f23b3fa9321f9eae965d7e0be3 \
     gomod://google.golang.org/api;version=3Dv0.14.0;mod=3D1;sha256sum=3D97=
3cc763222678ba1dc9cb995f8878452ea2d6f23b3fa9321f9eae965d7e0be3 \
-    gomod://google.golang.org/api;version=3Dv0.15.0;sha256sum=3De6a7a980ad=
1161a3db060cbeff23ec339d6db40a8c8b619b1aa47cee6662b5da \
+    gomod://google.golang.org/api;version=3Dv0.15.0;mod=3D1;sha256sum=3D97=
3cc763222678ba1dc9cb995f8878452ea2d6f23b3fa9321f9eae965d7e0be3 \
+    gomod://google.golang.org/api;version=3Dv0.17.0;mod=3D1;sha256sum=3D87=
d9a1b7856f2894ed987d76d1e83add1a4b4f813c33550cc44652809131807e \
+    gomod://google.golang.org/api;version=3Dv0.18.0;mod=3D1;sha256sum=3D87=
d9a1b7856f2894ed987d76d1e83add1a4b4f813c33550cc44652809131807e \
+    gomod://google.golang.org/api;version=3Dv0.20.0;mod=3D1;sha256sum=3D87=
d9a1b7856f2894ed987d76d1e83add1a4b4f813c33550cc44652809131807e \
+    gomod://google.golang.org/api;version=3Dv0.22.0;mod=3D1;sha256sum=3D87=
d9a1b7856f2894ed987d76d1e83add1a4b4f813c33550cc44652809131807e \
+    gomod://google.golang.org/api;version=3Dv0.230.0;sha256sum=3D1bcf4edb2=
59533acb2c515c3bab3c96281a3eb898ae7be504f899523465c8a93 \
+    gomod://google.golang.org/api;version=3Dv0.3.1;mod=3D1;sha256sum=3D73a=
355b6a507966847bda880cf0602ec13c6ded18df73079f767ec07dca373b0 \
     gomod://google.golang.org/api;version=3Dv0.4.0;mod=3D1;sha256sum=3D00b=
c4a4f32637440ecbcef4fe7f6350a6b22427f0e5b295a4a0fdf31b4733a16 \
     gomod://google.golang.org/api;version=3Dv0.7.0;mod=3D1;sha256sum=3D387=
1181ef7ba28d0215e5a9d73759d5de9925d92a7f5af9049c06f0bc1869d19 \
     gomod://google.golang.org/api;version=3Dv0.8.0;mod=3D1;sha256sum=3De14=
497a566705dd0f1e18f83b743528a1012ec04b13dafa442d2a22534c82007 \
     gomod://google.golang.org/api;version=3Dv0.9.0;mod=3D1;sha256sum=3De14=
497a566705dd0f1e18f83b743528a1012ec04b13dafa442d2a22534c82007 \
     gomod://google.golang.org/appengine;version=3Dv1.1.0;mod=3D1;sha256sum=
=3Dd0fb3f328a95259ddeeb7ef934f2abae0327c6a052ff1ab05a2b882178a953b8 \
+    gomod://google.golang.org/appengine;version=3Dv1.2.0;mod=3D1;sha256sum=
=3Df95b808fed2c6febb23a8d11e92743583b37861584d302349ada5ae02a3874dd \
     gomod://google.golang.org/appengine;version=3Dv1.4.0;mod=3D1;sha256sum=
=3Df95b808fed2c6febb23a8d11e92743583b37861584d302349ada5ae02a3874dd \
     gomod://google.golang.org/appengine;version=3Dv1.5.0;mod=3D1;sha256sum=
=3Df95b808fed2c6febb23a8d11e92743583b37861584d302349ada5ae02a3874dd \
     gomod://google.golang.org/appengine;version=3Dv1.6.1;mod=3D1;sha256sum=
=3Deb12ff9c7531b7cdcf71f61de880814bd84f022f57426eb12cea040eb0ccf116 \
     gomod://google.golang.org/appengine;version=3Dv1.6.5;mod=3D1;sha256sum=
=3D476fc776d2906c32b6d6f30691df098cd4a70ad57967b3818faa444319cd9294 \
+    gomod://google.golang.org/appengine;version=3Dv1.6.6;mod=3D1;sha256sum=
=3D476fc776d2906c32b6d6f30691df098cd4a70ad57967b3818faa444319cd9294 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20180817151627-c66=
870c02cf8;mod=3D1;sha256sum=3D4379a64312660353b2dadb20fd55d9968674bbc2bbcf0=
9d50c0aba80111a64b2 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190307195333-5fe=
7a883aa19;mod=3D1;sha256sum=3D02391a258568bcc52b07763ac46781b1495255f2edaa5=
f28be1e432da0326b47 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190418145605-e7d=
98fc518a7;mod=3D1;sha256sum=3D02391a258568bcc52b07763ac46781b1495255f2edaa5=
f28be1e432da0326b47 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190425155659-357=
c62f0e4bb;mod=3D1;sha256sum=3D02391a258568bcc52b07763ac46781b1495255f2edaa5=
f28be1e432da0326b47 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190502173448-54a=
fdca5d873;mod=3D1;sha256sum=3D02391a258568bcc52b07763ac46781b1495255f2edaa5=
f28be1e432da0326b47 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20190530194941-fb2=
25487d101;mod=3D1;sha256sum=3Dbaaaca9cb64388f00ffa58577531953185290e0aaddbd=
0b2e296226b0b29919f \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190716160619-c50=
6a9f90610;mod=3D1;sha256sum=3D4b8edb9554439c665a29e584eda81870cbb699092227d=
97ba8fa9641538d541d \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190801165951-fa6=
94d86fc64;mod=3D1;sha256sum=3D4b8edb9554439c665a29e584eda81870cbb699092227d=
97ba8fa9641538d541d \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190819201941-24f=
a4b261c55;mod=3D1;sha256sum=3D4b8edb9554439c665a29e584eda81870cbb699092227d=
97ba8fa9641538d541d \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20190911173649-177=
4047e7e51;mod=3D1;sha256sum=3D88d410dc5fd1d1839fc54601883e42324966cb8719aae=
ecdf15aae04f4adba21 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20190927181202-20e=
1ac93f88c;mod=3D1;sha256sum=3D88d410dc5fd1d1839fc54601883e42324966cb8719aae=
ecdf15aae04f4adba21 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20191108220845-16a=
3f7862a1a;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20191115194625-c23=
dd37a84c9;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20191216164720-4f7=
9533eabd1;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
     gomod://google.golang.org/genproto;version=3Dv0.0.0-20191230161307-f3c=
370f40bfb;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
-    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200108215221-bd8=
f9a0ef82f;sha256sum=3Defe927990fde064df1467d68121b817cf438679dd50ab84a84ccb=
cda1f9a64b2 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200108215221-bd8=
f9a0ef82f;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200115191322-ca5=
a22157cba;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200122232147-045=
2cf42e150;mod=3D1;sha256sum=3D1b3643365a3c9de351b9ee9f6e02c2f39bcaef56e2bc2=
f52bda0369e34400821 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200204135345-fa8=
e72b47b90;mod=3D1;sha256sum=3D67837ce45540aa505f0a7447e205ea33c7df67277ac9b=
b35339c468886dde86d \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200212174721-66e=
d5ce911ce;mod=3D1;sha256sum=3Dfbd05816c9b7b0f8e4efa837a4255eea84a28e52ff181=
0f8072923878fecf703 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200224152610-e50=
cd9704f63;mod=3D1;sha256sum=3Dfbd05816c9b7b0f8e4efa837a4255eea84a28e52ff181=
0f8072923878fecf703 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200331122359-1ee=
6d9798940;mod=3D1;sha256sum=3Dfbd05816c9b7b0f8e4efa837a4255eea84a28e52ff181=
0f8072923878fecf703 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200420144010-e5e=
8543f8aeb;mod=3D1;sha256sum=3Dfbd05816c9b7b0f8e4efa837a4255eea84a28e52ff181=
0f8072923878fecf703 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20200513103714-09d=
ca8ec2884;mod=3D1;sha256sum=3Dfbd05816c9b7b0f8e4efa837a4255eea84a28e52ff181=
0f8072923878fecf703 \
+    gomod://google.golang.org/genproto;version=3Dv0.0.0-20250303144028-a0a=
f3efb3deb;sha256sum=3D9c7fefb3cde8b2dd6fd21226284a53e096b47be1aafd60c9e702b=
d20b337695f \
+    gomod://google.golang.org/genproto/googleapis/api;version=3Dv0.0.0-202=
51202230838-ff82c1b0f217;sha256sum=3Db4372ac21c7316d4885e04d9fe5110277edb58=
a3b8ab6345ccfef23e1e972544 \
+    gomod://google.golang.org/genproto/googleapis/rpc;version=3Dv0.0.0-202=
51202230838-ff82c1b0f217;sha256sum=3D29f02d8e0e2f6e9cc0ee24abc29989e5e44d16=
8eec35c12046efee3fea201aef \
+    gomod://google.golang.org/grpc;version=3Dv1.17.0;mod=3D1;sha256sum=3D8=
1ec9af7e06cc5de4070b0f8d318c0161452388cbe76874c78e0d16e5d1a9e0d \
     gomod://google.golang.org/grpc;version=3Dv1.19.0;mod=3D1;sha256sum=3D7=
1de2597fd082e882ef08965ba0c3ee19d38f2df25920733cd434cf80a27ac35 \
+    gomod://google.golang.org/grpc;version=3Dv1.20.0;mod=3D1;sha256sum=3D2=
cd57f173cbed7271a08ef6bada566704e59f8bff4e955bb0e24c97e85bc2eff \
     gomod://google.golang.org/grpc;version=3Dv1.20.1;mod=3D1;sha256sum=3D5=
ed0b35e304a3f2b0a763cc23f30d5f750bcf33da9a33aa7959a4829adfa886d \
+    gomod://google.golang.org/grpc;version=3Dv1.21.0;mod=3D1;sha256sum=3D5=
65328b92f572d2c91063ffbd2f0d80630779b69b0a1da2a934319459797e3fe \
     gomod://google.golang.org/grpc;version=3Dv1.21.1;mod=3D1;sha256sum=3D5=
65328b92f572d2c91063ffbd2f0d80630779b69b0a1da2a934319459797e3fe \
+    gomod://google.golang.org/grpc;version=3Dv1.22.1;mod=3D1;sha256sum=3D5=
87c9b854d7f5f0181487c854a24fc4c01982e5641d302ce1d0f3d041951cb8b \
     gomod://google.golang.org/grpc;version=3Dv1.23.0;mod=3D1;sha256sum=3D5=
87c9b854d7f5f0181487c854a24fc4c01982e5641d302ce1d0f3d041951cb8b \
-    gomod://google.golang.org/grpc;version=3Dv1.26.0;sha256sum=3D997df5096=
971bc48741f86a33ede95f47a13a5bce4f649103b0b5cf2cd0447ca \
+    gomod://google.golang.org/grpc;version=3Dv1.23.1;mod=3D1;sha256sum=3D5=
87c9b854d7f5f0181487c854a24fc4c01982e5641d302ce1d0f3d041951cb8b \
+    gomod://google.golang.org/grpc;version=3Dv1.24.0;mod=3D1;sha256sum=3D0=
fc7ac8883ec9c43fbed5eadbde2d62bed663172f23c8a065c318838d97ba78a \
+    gomod://google.golang.org/grpc;version=3Dv1.25.1;mod=3D1;sha256sum=3D3=
c4690179945744ec5b01279df99be86153fd386d6fa6b8ef9888ace428cb182 \
+    gomod://google.golang.org/grpc;version=3Dv1.26.0;mod=3D1;sha256sum=3D8=
ad8b97a2a43c2c76572c43a01c469a6e8ec3b049e739a8d3353c9c2ee4cd3d6 \
+    gomod://google.golang.org/grpc;version=3Dv1.27.0;mod=3D1;sha256sum=3D8=
ad8b97a2a43c2c76572c43a01c469a6e8ec3b049e739a8d3353c9c2ee4cd3d6 \
+    gomod://google.golang.org/grpc;version=3Dv1.27.1;mod=3D1;sha256sum=3D8=
ad8b97a2a43c2c76572c43a01c469a6e8ec3b049e739a8d3353c9c2ee4cd3d6 \
+    gomod://google.golang.org/grpc;version=3Dv1.28.0;mod=3D1;sha256sum=3De=
a5a6722f5c6528912a821ca2210d9979e88eb94e4966662b3b7b2605d70b519 \
+    gomod://google.golang.org/grpc;version=3Dv1.29.0;mod=3D1;sha256sum=3D9=
344c773d2ccf14c8bff7e2f9c55f07fc2c1e0d90eb9ac2fccbe6dc7e6dde10d \
+    gomod://google.golang.org/grpc;version=3Dv1.33.1;mod=3D1;sha256sum=3D7=
e56c2383c6f9d9dba76e9183e69621be3da99fb24f579c794bf7637696d083b \
+    gomod://google.golang.org/grpc;version=3Dv1.79.3;sha256sum=3D91e4c27a4=
c29ed867049d1eadbb29fb7cc6cd58c364ca2004d22bbaaafcafb9f \
+    gomod://google.golang.org/protobuf;version=3Dv0.0.0-20200109180630-ec0=
0e32a8dfd;mod=3D1;sha256sum=3Da23990efb67ee10bb16d1d1936109cefa4e4262ae3da8=
d0748efb691614dbb78 \
+    gomod://google.golang.org/protobuf;version=3Dv0.0.0-20200221191635-4d8=
936d0db64;mod=3D1;sha256sum=3Da6d950dd2a7eb82e51cf459d3f61f614b09d730adb9e8=
094d5bf96b043f38174 \
+    gomod://google.golang.org/protobuf;version=3Dv0.0.0-20200228230310-ab0=
ca4ff8a60;mod=3D1;sha256sum=3D3b808d19947fb29e4db24ed5cb88941afc1927f538d80=
ad6f880ae4664a5d016 \
+    gomod://google.golang.org/protobuf;version=3Dv1.20.1-0.20200309200217-=
e05f789c0967;mod=3D1;sha256sum=3D420ec9fba7793b96dff1c5ae9983656e72e1c0bd1d=
14dda2398aec1b294780ff \
+    gomod://google.golang.org/protobuf;version=3Dv1.21.0;mod=3D1;sha256sum=
=3Da532d488ff1097b330ff2e2929f39ecff8c2fa09dc7650b66ca5430c2d8303fb \
+    gomod://google.golang.org/protobuf;version=3Dv1.36.10;sha256sum=3D9265=
fbe7d073ca8571f1a9c4b8e8f20b244c35ad913346892d688e58fe4b1f22 \
     gomod://gopkg.in/alecthomas/kingpin.v2;version=3Dv2.2.6;mod=3D1;sha256=
sum=3D6f22dc94266475313a2c8a75850cea41345aa5e338119302fca5768b4198b3ec \
     gomod://gopkg.in/check.v1;version=3Dv0.0.0-20161208181325-20d25e280405=
;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c1524ceb=
45ee40c33f \
     gomod://gopkg.in/check.v1;version=3Dv1.0.0-20180628173108-788fd7840127=
;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c1524ceb=
45ee40c33f \
+    gomod://gopkg.in/check.v1;version=3Dv1.0.0-20190902080502-41f04d3bba15=
;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c1524ceb=
45ee40c33f \
+    gomod://gopkg.in/check.v1;version=3Dv1.0.0-20200227125254-8fa46927fb4f=
;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c1524ceb=
45ee40c33f \
+    gomod://gopkg.in/check.v1;version=3Dv1.0.0-20200902074654-038fdea0a05b=
;mod=3D1;sha256sum=3D5c306e0d633cd66a11b40e2e5fbbc6da42110db7d72ea3c1524ceb=
45ee40c33f \
+    gomod://gopkg.in/cheggaaa/pb.v1;version=3Dv1.0.25;mod=3D1;sha256sum=3D=
6425dbadde2049b736c0f916e73501b1009d1bc6d5dace14cdd26b843b6ac33f \
     gomod://gopkg.in/errgo.v2;version=3Dv2.1.0;mod=3D1;sha256sum=3De305204=
248256627966ff85c7dc591cf2d0e7de2094d0f465849f1b62a102748 \
+    gomod://gopkg.in/fsnotify/fsnotify.v1;version=3Dv1.4.7;mod=3D1;sha256s=
um=3Dba83d3689837a752ece2fd2dcb0323d8f95a5230ad83d885005a2b57e0cd75c2 \
+    gomod://gopkg.in/fsnotify.v1;version=3Dv1.4.7;mod=3D1;sha256sum=3D25e8=
db5f993b882b3c6ef286c481937ea5d527df3a92051fd9e4b29b716dbfbc \
+    gomod://gopkg.in/gcfg.v1;version=3Dv1.2.3;mod=3D1;sha256sum=3Df29c5c7f=
1f56e0859bba4935340099bf31354ea5c5c58537e252c94cd9a0df50 \
+    gomod://gopkg.in/inf.v0;version=3Dv0.9.1;mod=3D1;sha256sum=3Dff9196385=
34d3e5b7df9a4283eeb633040e6d206b200a18a47f9c7ff3c4bfabe \
+    gomod://gopkg.in/resty.v1;version=3Dv1.12.0;mod=3D1;sha256sum=3De68d82=
c0bcc9aa906666304cef970e46938cf48fa59916a870b22cd4a3cf267f \
+    gomod://gopkg.in/tomb.v1;version=3Dv1.0.0-20141024135613-dd632973f1e7;=
mod=3D1;sha256sum=3D3663081d0d18fd2eccbdbe45e90193d3194d587441f7afafb33674d=
68702e0aa \
+    gomod://gopkg.in/warnings.v0;version=3Dv0.1.2;mod=3D1;sha256sum=3Dcce6=
c236be750d350cb9126c5b4c4dfe039945fde031eaf83601923bf117bebc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.0.0-20170812160011-eb3733d160e7;=
mod=3D1;sha256sum=3D774ae1fe48464083e78adc82dc80953d3ed15e14c63d86fc97fcf44=
4aceb0d1f \
     gomod://gopkg.in/yaml.v2;version=3Dv2.2.1;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
     gomod://gopkg.in/yaml.v2;version=3Dv2.2.2;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.2.3;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.2.4;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.2.5;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.2.7;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.2.8;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
     gomod://gopkg.in/yaml.v2;version=3Dv2.3.0;mod=3D1;sha256sum=3D88d979d2=
f093d2397f756bc86efa2ca03f73a60d668ceb391b3510029f3f7cfc \
+    gomod://gopkg.in/yaml.v2;version=3Dv2.4.0;sha256sum=3Dede49e27c4cca6cd=
d2ec719aed8ea4d363710cceb3d411e7a786fbdec0d391fd \
     gomod://gopkg.in/yaml.v3;version=3Dv3.0.0-20200313102051-9f266ea9e77c;=
mod=3D1;sha256sum=3D21579860a20306fcf43b1bd234d1fba319499c77611b71c05f9bf3b=
a90dab939 \
+    gomod://gopkg.in/yaml.v3;version=3Dv3.0.0-20200615113413-eeeca48fe776;=
mod=3D1;sha256sum=3D21579860a20306fcf43b1bd234d1fba319499c77611b71c05f9bf3b=
a90dab939 \
+    gomod://gopkg.in/yaml.v3;version=3Dv3.0.1;mod=3D1;sha256sum=3D21579860=
a20306fcf43b1bd234d1fba319499c77611b71c05f9bf3ba90dab939 \
+    gomod://honnef.co/go/tools;version=3Dv0.0.0-20180728063816-88497007e85=
8;mod=3D1;sha256sum=3Db1c60837ea61335f14df64f3194c3cd92e0f628f6064806718950=
f0d7a1dbe9e \
     gomod://honnef.co/go/tools;version=3Dv0.0.0-20190102054323-c2f93a96b09=
9;mod=3D1;sha256sum=3Db1c60837ea61335f14df64f3194c3cd92e0f628f6064806718950=
f0d7a1dbe9e \
     gomod://honnef.co/go/tools;version=3Dv0.0.0-20190106161140-3f1c8253044=
a;mod=3D1;sha256sum=3Db1c60837ea61335f14df64f3194c3cd92e0f628f6064806718950=
f0d7a1dbe9e \
     gomod://honnef.co/go/tools;version=3Dv0.0.0-20190418001031-e561f6794a2=
a;mod=3D1;sha256sum=3Db1c60837ea61335f14df64f3194c3cd92e0f628f6064806718950=
f0d7a1dbe9e \
     gomod://honnef.co/go/tools;version=3Dv0.0.0-20190523083050-ea95bdfd59f=
c;mod=3D1;sha256sum=3Db1c60837ea61335f14df64f3194c3cd92e0f628f6064806718950=
f0d7a1dbe9e \
     gomod://honnef.co/go/tools;version=3Dv0.0.1-2019.2.3;mod=3D1;sha256sum=
=3D592e9c55bb272525a46900c55469feb97adae507e7649beab4dc1350d735f64f \
+    gomod://honnef.co/go/tools;version=3Dv0.0.1-2020.1.3;mod=3D1;sha256sum=
=3Db622b52b2d9085bca4fcba011a6b75f5659cb9c5409e830db55bf1c74364c9a2 \
+    gomod://howett.net/plist;version=3Dv0.0.0-20181124034731-591f970eefbb;=
sha256sum=3D58c94cd949be714c0ee320d1be0cff3116fc829c412b9e7b816b03fb3c85f46=
3 \
+    gomod://k8s.io/api;version=3Dv0.17.5;mod=3D1;sha256sum=3Dfc17f3b4b2974=
994f618d896d16981946881ee56f764a9cf3abe361a98fddaea \
+    gomod://k8s.io/apimachinery;version=3Dv0.17.5;mod=3D1;sha256sum=3D29c5=
591c3fd55598c630fdc8d035a99cd00a7aa35144dc0453205c08662b886e \
+    gomod://k8s.io/client-go;version=3Dv0.17.5;mod=3D1;sha256sum=3D30656d2=
c312fa4a6940b34bf06ee3385bf251f7502ea8fb2d5f9a185fbd3e047 \
+    gomod://k8s.io/gengo;version=3Dv0.0.0-20190128074634-0689ccc1d7d6;mod=
=3D1;sha256sum=3D3946b4b4ae5c148845816bc612e934d5e9acc466ad83ba6e1144ce7403=
7ce7ba \
+    gomod://k8s.io/klog;version=3Dv0.0.0-20181102134211-b9b56d5dfc92;mod=
=3D1;sha256sum=3D8d26097e67f03649be9806957139a4226ef63a6002330a386922963257=
06e6a6 \
+    gomod://k8s.io/klog;version=3Dv0.3.0;mod=3D1;sha256sum=3D8d26097e67f03=
649be9806957139a4226ef63a6002330a38692296325706e6a6 \
+    gomod://k8s.io/klog;version=3Dv1.0.0;mod=3D1;sha256sum=3D4818bc4d88132=
4779d53de5458103fa0853b3de55604ec2770377399bc7bf057 \
+    gomod://k8s.io/klog/v2;version=3Dv2.0.0;mod=3D1;sha256sum=3Df02d22c62c=
b944d6574c8b13b197b3d0a9b485739e828a55538eb65d5e2c928d \
+    gomod://k8s.io/kube-openapi;version=3Dv0.0.0-20200316234421-82d701f24f=
9d;mod=3D1;sha256sum=3D9fdef727e31085fe454952975eddd13d24172c19264bdf18e7fb=
02c3d881b7f1 \
+    gomod://k8s.io/utils;version=3Dv0.0.0-20191114184206-e782cd3c129f;mod=
=3D1;sha256sum=3D81c421ed0419a8cd9be1c0968db76d53d29efb8758822b8dac4a0c6c16=
44bdfc \
+    gomod://k8s.io/utils;version=3Dv0.0.0-20200414100711-2df71ebbae66;mod=
=3D1;sha256sum=3D482fb1496b29a8b6d263f41f7aa28fee5b44599907114fe53057b1eab7=
1e4afb \
     gomod://rsc.io/binaryregexp;version=3Dv0.2.0;mod=3D1;sha256sum=3D03247=
3bbe554a54a445fa855bbb2bfa6234d786f61f1926de96b5aa85e91f13d \
     gomod://rsc.io/pdf;version=3Dv0.1.1;mod=3D1;sha256sum=3Dfe87d9102096c8=
7900d1b4a106d9bd58f60c06809a4ef79d804bff0684f5cbe7 \
+    gomod://rsc.io/quote/v3;version=3Dv3.1.0;mod=3D1;sha256sum=3Db211d9f16=
b5542970f03a2e6249df45038304a37a1a0c41d6ebd1aeb1416a923 \
+    gomod://rsc.io/sampler;version=3Dv1.3.0;mod=3D1;sha256sum=3Da2ae6e8540=
a40b85e57703cc618b99c5b1075386d958e8999a0e2d4c02f3a705 \
+    gomod://sigs.k8s.io/structured-merge-diff/v2;version=3Dv2.0.1;mod=3D1;=
sha256sum=3D7c789495462cd2155e062215bb8c78e44944a6c6e16284c471837f9e1afafae=
a \
+    gomod://sigs.k8s.io/yaml;version=3Dv1.1.0;mod=3D1;sha256sum=3D242d720d=
1c6aefe4a305c3341a80575e19a54517a53b620f8ce28c296e51d3aa \
+    gomod://sourcegraph.com/sourcegraph/appdash;version=3Dv0.0.0-201907310=
80439-ebfcffb1b5c0;mod=3D1;sha256sum=3D5baf87912e9b9c61552498890e47b45b28d0=
3c738b630edf6d7c70c65b0ac462 \
 "
diff --git a/meta-oe/recipes-dbs/influxdb/influxdb-licenses.inc b/meta-oe/r=
ecipes-dbs/influxdb/influxdb-licenses.inc
index 9acfe04717..e09f1d8540 100644
--- a/meta-oe/recipes-dbs/influxdb/influxdb-licenses.inc
+++ b/meta-oe/recipes-dbs/influxdb/influxdb-licenses.inc
@@ -1,68 +1,187 @@
-GO_MOD_LICENSES =3D "Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND EPL-=
1.0 AND ISC AND MIT AND MPL-2.0"
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+LICENSE +=3D "AND Apache-2.0 AND Apache-2.0-with-LLVM-exception AND BSD-2-=
Clause AND BSD-3-Clause AND BSL-1.0 AND EPL-2.0 AND ISC AND MIT AND MPL-2.0=
 AND NCSA AND OpenSSL AND SSLeay-standalone AND ZPL-2.1 AND Zlib AND curl"
=20
 LIC_FILES_CHKSUM +=3D "\
-    file://pkg/mod/cloud.google.com/go/bigtable@v1.2.0/LICENSE;md5=3D3b83e=
f96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/cloud.google.com/go@v0.51.0/LICENSE;md5=3D3b83ef96387f1=
4655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cel.dev/expr@v0.25.1/LICENSE;md5=3D3b83ef96387f14655fc8=
54ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth/oauth2adapt@v0.2.8/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/auth@v0.16.0/LICENSE;md5=3D3b83ef96=
387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/bigquery@v1.66.2/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/bigtable@v1.35.0/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/compute/metadata@v0.9.0/LICENSE;md5=
=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/iam@v1.5.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/longrunning@v0.6.6/LICENSE;md5=3D3b=
83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go/monitoring@v1.24.0/LICENSE;md5=3D3b=
83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/cloud.google.com/go@v0.121.0/LICENSE;md5=3D3b83ef96387f=
14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
     file://pkg/mod/collectd.org@v0.3.0/LICENSE;md5=3D51e2bb425ba79cdbe9788=
9a28f47eea8;spdx=3DISC \
-    file://pkg/mod/github.com/!burnt!sushi/toml@v0.3.1/COPYING;md5=3D9e24c=
0e2a784c1d1fcabb279f4f107e0;spdx=3DMIT \
-    file://pkg/mod/github.com/beorn7/perks@v1.0.0/LICENSE;md5=3D0d0738f37e=
e8dc0b5f88a32e83c60198;spdx=3DMIT \
-    file://pkg/mod/github.com/bmizerany/pat@v0.0.0-20170815010413-6226ea59=
1a40/README.md;md5=3D3b558b273cee6c2b170793783b3d2e13;spdx=3DMIT \
-    file://pkg/mod/github.com/c-bata/go-prompt@v0.2.2/LICENSE;md5=3Df234b2=
c6d7f152e88593827000a76ee1;spdx=3DMIT \
-    file://pkg/mod/github.com/dgrijalva/jwt-go/v4@v4.0.0-preview1/LICENSE;=
md5=3D276f2f3ba3749d25f6a6f5fb852d462e;spdx=3DMIT \
+    file://pkg/mod/filippo.io/edwards25519@v1.1.1/LICENSE;md5=3D5d4950ecb7=
b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/!azure!a!d/microsoft-authentication-library-=
for-go@v1.6.0/LICENSE;md5=3De74f78882cab57fd1cc4c5482b9a214a;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azcore@v1.21.0/L=
ICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/azidentity@v1.13=
.1/LICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/internal@v1.11.2=
/LICENSE.txt;md5=3Da93cb0863fda8e7f177e09f6943951b4;spdx=3DMIT \
+    file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/azblob@v=
1.3.2/LICENSE.txt;md5=3D261d8686a7cf1ce9570cdc99746659f8;spdx=3DMIT \
+    file://pkg/mod/github.com/!burnt!sushi/toml@v1.4.0/COPYING;md5=3D9e24c=
0e2a784c1d1fcabb279f4f107e0;spdx=3DMIT \
+    file://pkg/mod/github.com/!d!a!t!a-!d!o!g/go-sqlmock@v1.4.1/LICENSE;md=
5=3Dbfa71b5b612d2900de8c57a5eda393ac;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/!s!a!p/go-hdb@v1.15.2/LICENSE.md;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/andreyvit/diff@v0.0.0-20170406064948-c7f18ee=
00883/LICENSE;md5=3D574c6c227bafcff755eb1531139e6702;spdx=3DMIT \
+    file://pkg/mod/github.com/apache/arrow/go/v15@v15.0.2/LICENSE.txt;md5=
=3D9046099156f93a7f0ac340571476a58b;spdx=3DApache-2.0+AND+BSD-2-Clause+AND+=
BSD-3-Clause+AND+BSL-1.0+AND+MIT+AND+NCSA+AND+OpenSSL+AND+SSLeay-standalone=
+AND+Zlib+AND+ZPL-2.1+AND+curl \
+    file://pkg/mod/github.com/apache/arrow-go/v18@v18.4.0/LICENSE.txt;md5=
=3D6809686fee171a5b91c0fa6a6600ff14;spdx=3DApache-2.0+AND+Apache-2.0-with-L=
LVM-exception+AND+BSD-3-Clause+AND+MIT \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/aws/protocol/eventstream@v=
1.6.2/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/config@v1.32.12/LICENSE.tx=
t;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/credentials@v1.19.12/LICEN=
SE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/feature/ec2/imds@v1.18.20/=
LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/feature/s3/manager@v1.16.2=
2/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/configsources@v1.=
4.20/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/endpoints/v2@v2.7=
.20/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/ini@v1.8.6/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/v4a@v1.3.8/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/athena@v1.57.3/LIC=
ENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/accept-en=
coding@v1.13.7/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DAp=
ache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/checksum@=
v1.3.10/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.=
0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/presigned=
-url@v1.13.20/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApa=
che-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/s3shared@=
v1.17.8/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.=
0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/s3@v1.54.4/LICENSE=
.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/signin@v1.0.8/LICE=
NSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sso@v1.30.13/LICEN=
SE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/ssooidc@v1.35.17/L=
ICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sts@v1.41.9/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.41.4/LICENSE.txt;md5=3D=
3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.41.4/internal/sync/sing=
leflight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause=
 \
+    file://pkg/mod/github.com/aws/smithy-go@v1.24.2/LICENSE;md5=3D34400b68=
072d710fecd0a2940a0d1658;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/smithy-go@v1.24.2/internal/sync/singlefl=
ight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/benbjohnson/immutable@v0.4.3/LICENSE;md5=3D1=
59f5e78e8edff4a53fba572a579bb77;spdx=3DMIT \
+    file://pkg/mod/github.com/beorn7/perks@v1.0.1/LICENSE;md5=3D0d0738f37e=
e8dc0b5f88a32e83c60198;spdx=3DMIT \
+    file://pkg/mod/github.com/bonitoo-io/go-sql-bigquery@v0.3.4-1.4.0/LICE=
NSE.txt;md5=3D9692a00a1c0bb12a6d8b50f7ead1cdb9;spdx=3DMIT \
+    file://pkg/mod/github.com/cespare/xxhash/v2@v2.3.0/LICENSE.txt;md5=3D8=
02da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/cncf/xds/go@v0.0.0-20251210132809-ee656c7534=
f5/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/deepmap/oapi-codegen@v1.6.0/LICENSE;md5=3D86=
d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/dgryski/go-bitstream@v0.0.0-20180413035011-3=
522498ce2c8/LICENSE;md5=3D94d87602d16546d50e0b7e0930c3dae5;spdx=3DMIT \
-    file://pkg/mod/github.com/eclipse/paho.mqtt.golang@v1.2.0/LICENSE;md5=
=3D3e75bb9ec12a51993bd30e51011b4229;spdx=3DEPL-1.0 \
-    file://pkg/mod/github.com/go-sql-driver/mysql@v1.4.1/LICENSE;md5=3D815=
ca599c9df247a0c7f619bab123dad;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/dustin/go-humanize@v1.0.1/LICENSE;md5=3D8c61=
27b79304a5e0a5756d03c7a58766;spdx=3DMIT \
+    file://pkg/mod/github.com/eclipse/paho.mqtt.golang@v1.5.1/LICENSE;md5=
=3Ddcdb33474b60c38efd27356d8f2edec7;spdx=3DEPL-2.0+OR+BSD-3-Clause \
+    file://pkg/mod/github.com/elastic/go-sysinfo@v1.8.1/LICENSE.txt;md5=3D=
3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/go-control-plane/envoy@v1.36.0/LI=
CENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/envoyproxy/protoc-gen-validate@v1.3.0/LICENS=
E;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/felixge/httpsnoop@v1.0.4/LICENSE.txt;md5=3D6=
84da2bf3eed8fc8860e75ad84638225;spdx=3DMIT \
+    file://pkg/mod/github.com/gabriel-vasile/mimetype@v1.4.7/LICENSE;md5=
=3Ddf3ca1fbe5632f81387306d9558a61c4;spdx=3DMIT \
+    file://pkg/mod/github.com/glycerine/go-unsnap-stream@v0.0.0-2018032300=
1048-9f0cb55181dd/LICENSE;md5=3Dd78fdc63ce651a21b0ea0e983727aa75;spdx=3DMIT=
 \
+    file://pkg/mod/github.com/go-chi/chi@v4.1.0+incompatible/LICENSE;md5=
=3Deef59fdf1c5117072cbf52b79c6ea691;spdx=3DMIT \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.3/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-jose/go-jose/v4@v4.1.3/json/LICENSE;md5=
=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/go-logr/logr@v1.4.3/LICENSE;md5=3De3fc50a88d=
0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-logr/stdr@v1.2.2/LICENSE;md5=3D86d3f3a95c=
324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/go-sql-driver/mysql@v1.9.3/LICENSE;md5=3D815=
ca599c9df247a0c7f619bab123dad;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/goccy/go-json@v0.10.5/LICENSE;md5=3D33a07164=
132d795872805bfc53f6097d;spdx=3DMIT \
     file://pkg/mod/github.com/gofrs/uuid@v3.3.0+incompatible/LICENSE;md5=
=3Dae4ba217c6e20c2d8f48f69966b9121b;spdx=3DMIT \
     file://pkg/mod/github.com/gogo/protobuf@v1.3.2/LICENSE;md5=3D38be95f95=
200434dc208e2ee3dab5081;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/golang/geo@v0.0.0-20190916061304-5b978397cfe=
c/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/golang/groupcache@v0.0.0-20191227052852-215e=
87163ea7/LICENSE;md5=3D19cbd64715b51267a47bf3750cc6a8a5;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/golang/protobuf@v1.3.2/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/golang/snappy@v0.0.0-20180518054509-2e65f852=
55db/LICENSE;md5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/google/flatbuffers@v1.11.0/LICENSE.txt;md5=
=3Da873c5645c184d51e0f9b34e1d7cf559;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/google/go-cmp@v0.4.0/LICENSE;md5=3D4ac66f7de=
a41d8d116cb7fb28aeff2ab;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/googleapis/gax-go/v2@v2.0.5/LICENSE;md5=3D0d=
d48ae8103725bd7b401261520cdfbb;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/influxdata/flux@v0.65.1/LICENSE;md5=3Df39a8d=
10930fb37bd59adabb3b9d0bd6;spdx=3DMIT \
-    file://pkg/mod/github.com/influxdata/influxql@v1.1.1-0.20200828144457-=
65d3ef77d385/LICENSE;md5=3Dba8146ad9cc2a128209983265136e06a;spdx=3DMIT \
+    file://pkg/mod/github.com/golang/mock@v1.6.0/LICENSE;md5=3D3b83ef96387=
f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang/snappy@v1.0.0/LICENSE;md5=3Db8b79c7d4=
cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang-jwt/jwt/v4@v4.5.2/LICENSE;md5=3Da21b7=
08d8b320c68979c44ac9dba9b0d;spdx=3DMIT \
+    file://pkg/mod/github.com/golang-jwt/jwt/v5@v5.3.1/LICENSE;md5=3Da21b7=
08d8b320c68979c44ac9dba9b0d;spdx=3DMIT \
+    file://pkg/mod/github.com/golang-sql/civil@v0.0.0-20220223132316-b8325=
11892a9/LICENSE;md5=3D175792518e4ac015ab6696d16c4f607e;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/golang-sql/sqlexp@v0.1.0/LICENSE;md5=3D4ac66=
f7dea41d8d116cb7fb28aeff2ab;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/google/flatbuffers@v25.9.23+incompatible/LIC=
ENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/go-cmp@v0.7.0/LICENSE;md5=3D4ac66f7de=
a41d8d116cb7fb28aeff2ab;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/google/s2a-go@v0.1.9/LICENSE.md;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=3D88073b6dd8e=
c00fe09da59e0b6dfded1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/googleapis/enterprise-certificate-proxy@v0.3=
.6/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/googleapis/gax-go/v2@v2.14.1/LICENSE;md5=3D0=
dd48ae8103725bd7b401261520cdfbb;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/gorilla/websocket@v1.5.3/LICENSE;md5=3Dc007b=
54a1743d596f46b2748d9f8c044;spdx=3DBSD-2-Clause \
+    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway@v1.16.0/LICENSE.=
txt;md5=3Dc510a2a01572b82d27f28fd4d02ca318;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/influxdata/athenadriver/v2@v2.0.0/LICENSE;md=
5=3D334b815a0114de833ddc2fedb5a24bc4;spdx=3DMIT \
+    file://pkg/mod/github.com/influxdata/flux@v0.200.0/LICENSE;md5=3Df39a8=
d10930fb37bd59adabb3b9d0bd6;spdx=3DMIT \
+    file://pkg/mod/github.com/influxdata/flux@v0.200.0/internal/zoneinfo/L=
ICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/influxdata/gosnowflake/v2@v2.0.0/LICENSE;md5=
=3D0062ac1e15583179da8ee10c036c7d75;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/influxdata/httprouter@v1.3.1-0.2019112210482=
0-ee83e2772f69/LICENSE;md5=3Df85688063699957f6fa44fa2caacd4a1;spdx=3DBSD-3-=
Clause \
+    file://pkg/mod/github.com/influxdata/influxdb-client-go/v2@v2.3.1-0.20=
210518120617-5d1fff431040/LICENSE;md5=3Dd9c113dde7e4204f5f9d358891a4e443;sp=
dx=3DMIT \
+    file://pkg/mod/github.com/influxdata/influxql@v1.4.1/LICENSE;md5=3Dba8=
146ad9cc2a128209983265136e06a;spdx=3DMIT \
+    file://pkg/mod/github.com/influxdata/line-protocol/v2@v2.2.1/LICENSE;m=
d5=3D240fa5366110b23baeed752009395f92;spdx=3DMIT \
+    file://pkg/mod/github.com/influxdata/line-protocol@v0.0.0-202003272225=
09-2487e7298839/LICENSE;md5=3Df39a8d10930fb37bd59adabb3b9d0bd6;spdx=3DMIT \
     file://pkg/mod/github.com/influxdata/roaring@v0.4.13-0.20180809181101-=
fc520f41fab6/LICENSE;md5=3Db13d5600b5dc9e6cfb93ac14d7d6cfbf;spdx=3DApache-2=
.0 \
-    file://pkg/mod/github.com/influxdata/tdigest@v0.0.0-20181121200506-bf2=
b5ad3c0a9/LICENSE;md5=3Dfd9c5bdb98de5b3e7b20f14b1cf17e32;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/influxdata/tdigest@v0.0.2-0.20210216194612-f=
c98d27c9e8b/LICENSE;md5=3Dfd9c5bdb98de5b3e7b20f14b1cf17e32;spdx=3DApache-2.=
0 \
     file://pkg/mod/github.com/influxdata/usage-client@v0.0.0-2016082918005=
4-6d3895376368/LICENSE.txt;md5=3D17cff8e5ad17d1d8c2ac21440e86d366;spdx=3DMI=
T \
-    file://pkg/mod/github.com/jsternberg/zap-logfmt@v1.0.0/LICENSE;md5=3D8=
60d1817101f99a56b547104ebfd4801;spdx=3DMIT \
+    file://pkg/mod/github.com/influxdata/vertica-sql-go@v1.3.5/LICENSE;md5=
=3D6cb89d35ae674679aa1eca6be9186b6c;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jackc/pgpassfile@v1.0.0/LICENSE;md5=3Dea2961=
e52eec5b1203f8147a49ef985f;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/pgservicefile@v0.0.0-20240606120523-5a=
60cdf6a761/LICENSE;md5=3D209ee38a480b3726bf58105857868aa4;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/pgx/v5@v5.9.2/LICENSE;md5=3D6d996fb721=
b0bbe83ef9c55fee3f0c97;spdx=3DMIT \
+    file://pkg/mod/github.com/jackc/puddle/v2@v2.2.2/LICENSE;md5=3Dbc1309f=
9a9a1700900dd861e88d22c5f;spdx=3DMIT \
+    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.2.7/LICENSE;md5=3Ddf=
a583903393a7d3fef6168e278a58ba;spdx=3DMIT \
+    file://pkg/mod/github.com/joeshaw/multierror@v0.0.0-20140124173710-69b=
34d4ec901/LICENSE;md5=3D275e8e18be56c628a8aedd6f03d558fd;spdx=3DMIT \
+    file://pkg/mod/github.com/jsternberg/zap-logfmt@v1.2.0/LICENSE;md5=3D8=
60d1817101f99a56b547104ebfd4801;spdx=3DMIT \
     file://pkg/mod/github.com/jwilder/encoding@v0.0.0-20170811194829-b4e17=
01a28ef/LICENSE;md5=3De75d4fbdba08ce3a518e7aab13042096;spdx=3DMIT \
-    file://pkg/mod/github.com/klauspost/compress@v1.4.0/LICENSE;md5=3D5917=
78525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.18.0/LICENSE;md5=3Dd0f=
d9ebda39468b51ff4539c9fbb13a8;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.18.0/internal/snapref/=
LICENSE;md5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.18.0/s2/LICENSE;md5=3D=
2460814a2b25a7277556c2d89de915d1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.18.0/snappy/LICENSE;md=
5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.18.0/zstd/internal/xxh=
ash/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/cpuid/v2@v2.2.11/LICENSE;md5=3D00d=
6f962401947482d082858f7ba2ff3;spdx=3DMIT \
     file://pkg/mod/github.com/klauspost/crc32@v0.0.0-20161016154125-cb6bfc=
a970f6/LICENSE;md5=3D0f63a5a579a75ddec9f3464b085818a4;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/pgzip@v1.0.2-0.20170402124221-0bf5=
dcad4ada/LICENSE;md5=3D9ea3772c7ca56b5e8cbd5caf795588b5;spdx=3DMIT \
-    file://pkg/mod/github.com/kraj/term@v0.0.0-20210111231523-7c42fcb0e627=
/LICENSE;md5=3Dc11f50de045e1f8eb4502b2f50550720;spdx=3DBSD-2-Clause \
-    file://pkg/mod/github.com/kraj/xxhash@v1.1.1-0.20211201014032-8254a11e=
ab56/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
-    file://pkg/mod/github.com/lib/pq@v1.0.0/LICENSE.md;md5=3D0eab29964025b=
358179aa6d8f7db14bf;spdx=3DMIT \
-    file://pkg/mod/github.com/mattn/go-isatty@v0.0.4/LICENSE;md5=3Df509bea=
dd5a11227c27b5d2ad6c9f2c6;spdx=3DMIT \
-    file://pkg/mod/github.com/mattn/go-runewidth@v0.0.3/LICENSE;md5=3D24ce=
168f90aec2456a73de1839037245;spdx=3DMIT \
-    file://pkg/mod/github.com/matttproud/golang_protobuf_extensions@v1.0.1=
/LICENSE;md5=3De3fc50a88d0a364313df4b21ef20c29e;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/opentracing/opentracing-go@v1.0.3-0.20180606=
204148-bd9c31933947/LICENSE;md5=3Df4e91fcd9abdeb3c904b834127d5cb20;spdx=3DA=
pache-2.0 \
+    file://pkg/mod/github.com/klauspost/pgzip@v1.0.2-0.20170402124221-0bf5=
dcad4ada/GO_LICENSE;md5=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Cla=
use \
+    file://pkg/mod/github.com/kylelemons/godebug@v1.1.0/LICENSE;md5=3D3b83=
ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/mattn/go-isatty@v0.0.20/LICENSE;md5=3Df509be=
add5a11227c27b5d2ad6c9f2c6;spdx=3DMIT \
+    file://pkg/mod/github.com/mattn/go-runewidth@v0.0.16/LICENSE;md5=3D24c=
e168f90aec2456a73de1839037245;spdx=3DMIT \
+    file://pkg/mod/github.com/microsoft/go-mssqldb@v1.9.8/LICENSE.txt;md5=
=3Dd3c9ea087d1f492bcd340739bcfe98a7;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/microsoft/go-mssqldb@v1.9.8/internal/github.=
com/swisscom/mssql-always-encrypted/LICENSE.txt;md5=3D257998dd4a2c0a46d3b8b=
fefe3ef0035;spdx=3DMIT \
+    file://pkg/mod/github.com/opentracing/opentracing-go@v1.2.0/LICENSE;md=
5=3Df4e91fcd9abdeb3c904b834127d5cb20;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/peterh/liner@v1.0.1-0.20180619022028-8c1271f=
cf47f/COPYING;md5=3D7316a33df6826d7cc2854e686cb9279f;spdx=3DMIT \
     file://pkg/mod/github.com/philhofer/fwd@v1.0.0/LICENSE.md;md5=3Dcfd452=
e4c91aa5191e3af8f3e4b67a9a;spdx=3DMIT \
+    file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.22/LICENSE;md5=3D09ece85=
f3c312a63b522bfc6ebd44943;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a414=
1c/LICENSE;md5=3D2c6b03e6a9b13bd75b50a8dbeed074da;spdx=3DBSD-2-Clause \
     file://pkg/mod/github.com/pkg/errors@v0.9.1/LICENSE;md5=3D6fe682a02df5=
2c6653f33bd0f7126b5a;spdx=3DBSD-2-Clause \
-    file://pkg/mod/github.com/prometheus/client_golang@v1.0.0/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/prometheus/client_model@v0.0.0-2019081215424=
1-14fe0d1b01d4/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache=
-2.0 \
-    file://pkg/mod/github.com/prometheus/common@v0.6.0/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/prometheus/common@v0.6.0/internal/bitbucket.=
org/ww/goautoneg/README.txt;md5=3Da33eda65f1bc658f358e1d690c6a93d4;spdx=3DB=
SD-3-Clause \
-    file://pkg/mod/github.com/prometheus/procfs@v0.0.2/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/segmentio/kafka-go@v0.2.0/LICENSE;md5=3D2451=
77e51c68aa2071d537392357ab87;spdx=3DMIT \
-    file://pkg/mod/github.com/tinylib/msgp@v1.0.2/LICENSE;md5=3D37acb030ba=
070680be4a9fcb57f2735a;spdx=3DMIT \
+    file://pkg/mod/github.com/prometheus/client_golang@v1.19.1/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/client_model@v0.6.2/LICENSE;md5=
=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/common@v0.53.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/procfs@v0.15.0/LICENSE;md5=3D86d3=
f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/prometheus/prometheus@v0.0.0-20200609090129-=
a6600f564e3c/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2=
.0 \
+    file://pkg/mod/github.com/rivo/uniseg@v0.4.7/LICENSE.txt;md5=3D4393c33=
9bf180cf6e188b6ea32d8b93c;spdx=3DMIT \
+    file://pkg/mod/github.com/segmentio/kafka-go@v0.4.50/LICENSE;md5=3D245=
177e51c68aa2071d537392357ab87;spdx=3DMIT \
+    file://pkg/mod/github.com/sergi/go-diff@v1.1.0/APACHE-LICENSE-2.0;md5=
=3D2ee41112a44fe7014dce33e26468ba93;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/shopspring/decimal@v1.4.0/LICENSE;md5=3Dd21d=
25475326cf7f1b36eef8c9789801;spdx=3DMIT \
+    file://pkg/mod/github.com/spf13/pflag@v1.0.6/LICENSE;md5=3D1e8b7dc8b90=
6737639131047a590f21d;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/spiffe/go-spiffe/v2@v2.6.0/LICENSE;md5=3D86d=
3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/tinylib/msgp@v1.1.0/LICENSE;md5=3D37acb030ba=
070680be4a9fcb57f2735a;spdx=3DMIT \
+    file://pkg/mod/github.com/twmb/murmur3@v1.1.8/LICENSE;md5=3D30899bc706=
1301c842b697aaa4bb0ecc;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/uber/jaeger-client-go@v2.28.0+incompatible/L=
ICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/uber/jaeger-lib@v2.4.1+incompatible/LICENSE;=
md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/uber-go/tally/v4@v4.1.17/LICENSE;md5=3D84baa=
8fb744f9a930034db312b94522a;spdx=3DMIT \
     file://pkg/mod/github.com/xlab/treeprint@v0.0.0-20180616005107-d6fb674=
7feb6/LICENSE;md5=3D41d2819776299442cbac81ad74bfc094;spdx=3DMIT \
-    file://pkg/mod/go.opencensus.io@v0.22.2/LICENSE;md5=3D175792518e4ac015=
ab6696d16c4f607e;spdx=3DApache-2.0 \
-    file://pkg/mod/go.uber.org/atomic@v1.5.1/LICENSE.txt;md5=3D1caee865194=
56feda989f8a838102b50;spdx=3DMIT \
-    file://pkg/mod/go.uber.org/multierr@v1.4.0/LICENSE.txt;md5=3Df65b21a54=
7112d1bc7b11b90f9b31997;spdx=3DMIT \
-    file://pkg/mod/go.uber.org/zap@v1.9.1/LICENSE.txt;md5=3D5e8153e456a825=
29ea845e0d511abb69;spdx=3DMIT \
-    file://pkg/mod/golang.org/x/crypto@v0.0.0-20210322153248-0c34fe9e7dc2/=
LICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.0.0-20210226172049-e18ecbb05110/LIC=
ENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/oauth2@v0.0.0-20200107190931-bf48bf16ab8d/=
LICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sync@v0.0.0-20201020160332-67f06af15bc9/LI=
CENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sys@v0.0.0-20201119102817-f84b799fce68/LIC=
ENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/term@v0.0.0-20201126162022-7de9c90e9dd1/LI=
CENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/text@v0.3.3/LICENSE;md5=3D5d4950ecb7b26d2c=
5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/time@v0.0.0-20190308202827-9d24e82272b4/LI=
CENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
-    file://pkg/mod/google.golang.org/api@v0.15.0/LICENSE;md5=3Da651bb3d8b1=
c412632e28823bb432b40;spdx=3DBSD-3-Clause \
-    file://pkg/mod/google.golang.org/api@v0.15.0/internal/third_party/urit=
emplates/LICENSE;md5=3D4ee4feb2b545c2231749e5c54ace343e;spdx=3DBSD-3-Clause=
 \
-    file://pkg/mod/google.golang.org/genproto@v0.0.0-20200108215221-bd8f9a=
0ef82f/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/google.golang.org/grpc@v1.26.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/xwb1989/sqlparser@v0.0.0-20180606152119-1203=
87863bf2/LICENSE.md;md5=3D2b42edef8fa55315f34f2370b4715ca9;spdx=3DApache-2.=
0 \
+    file://pkg/mod/github.com/zeebo/xxh3@v1.0.2/LICENSE;md5=3Dacf3e468cbf9=
2b877ec5cdff11749253;spdx=3DBSD-2-Clause \
+    file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.1/LICENSE;md5=3D86d3f=
3a95c324c9479bd8986968f4327;spdx=3DApache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/google.gola=
ng.org/grpc/otelgrpc@v0.60.0/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327=
;spdx=3DApache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/ot=
elhttp@v0.60.0/LICENSE;md5=3D86d3f3a95c324c9479bd8986968f4327;spdx=3DApache=
-2.0 \
+    file://pkg/mod/go.opentelemetry.io/otel/metric@v1.40.0/LICENSE;md5=3D2=
4dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/sdk/metric@v1.40.0/LICENSE;md5=
=3D24dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/sdk@v1.40.0/LICENSE;md5=3D24da=
d3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel/trace@v1.40.0/LICENSE;md5=3D24=
dad3abbe7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.opentelemetry.io/otel@v1.40.0/LICENSE;md5=3D24dad3ab=
be7a8f390afc8ab967bfefa7;spdx=3DApache-2.0+AND+BSD-3-Clause \
+    file://pkg/mod/go.uber.org/atomic@v1.11.0/LICENSE.txt;md5=3D1caee86519=
456feda989f8a838102b50;spdx=3DMIT \
+    file://pkg/mod/go.uber.org/multierr@v1.10.0/LICENSE.txt;md5=3D721ac51e=
de11efb667ff53a866be23c4;spdx=3DMIT \
+    file://pkg/mod/go.uber.org/zap@v1.27.0/LICENSE;md5=3D5e8153e456a82529e=
a845e0d511abb69;spdx=3DMIT \
+    file://pkg/mod/golang.org/x/crypto@v0.52.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/exp@v0.0.0-20250408133849-7e4ce0ab07d0/LIC=
ENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.55.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/oauth2@v0.34.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.20.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.45.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/term@v0.43.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.37.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/time@v0.11.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/tools@v0.44.0/LICENSE;md5=3D7998cb338f82d1=
5c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/xerrors@v0.0.0-20240903120638-7835f813f4da=
/LICENSE;md5=3De828fb91fe88d9e5d620842cf8bd81b0;spdx=3DBSD-3-Clause \
+    file://pkg/mod/gonum.org/v1/gonum@v0.16.0/LICENSE;md5=3Dfabff3dab4b5a6=
c3e29611c973dc3df9;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.230.0/LICENSE;md5=3Da651bb3d8b=
1c412632e28823bb432b40;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/api@v0.230.0/internal/third_party/uri=
templates/LICENSE;md5=3D4ee4feb2b545c2231749e5c54ace343e;spdx=3DBSD-3-Claus=
e \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-202512=
02230838-ff82c1b0f217/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-202512=
02230838-ff82c1b0f217/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto@v0.0.0-20250303144028-a0af3e=
fb3deb/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/grpc@v1.79.3/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/protobuf@v1.36.10/LICENSE;md5=3D02d40=
02e9171d41a8fad93aa7faf3956;spdx=3DBSD-3-Clause \
+    file://pkg/mod/gopkg.in/yaml.v2@v2.4.0/LICENSE;md5=3De3fc50a88d0a36431=
3df4b21ef20c29e;spdx=3DApache-2.0 \
+    file://pkg/mod/howett.net/plist@v0.0.0-20181124034731-591f970eefbb/LIC=
ENSE;md5=3Da20b5c468e726e81fc47c73f16622671;spdx=3DBSD-2-Clause+AND+BSD-3-C=
lause \
 "
diff --git a/meta-oe/recipes-dbs/influxdb/influxdb/0001-Use-v2.1.2-xxhash-t=
o-fix-build-with-go-1.17.patch b/meta-oe/recipes-dbs/influxdb/influxdb/0001=
-Use-v2.1.2-xxhash-to-fix-build-with-go-1.17.patch
deleted file mode 100644
index e31c7be1ec..0000000000
--- a/meta-oe/recipes-dbs/influxdb/influxdb/0001-Use-v2.1.2-xxhash-to-fix-b=
uild-with-go-1.17.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 4ca405e9763fd0ba747ef00edd30648b66992fbb Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Tue, 30 Nov 2021 15:14:39 -0800
-Subject: [PATCH] Use v2.1.2 xxhash to fix build with go 1.17
-
-Fixes
-| # github.com/cespare/xxhash
-| asm: xxhash_amd64.s:120: when dynamic linking, R15 is clobbered by a glo=
bal variable access and is used here: 000
-92 (/mnt/b/yoe/master/build/tmp/work/core2-64-yoe-linux/influxdb/1.8.10-r0=
/build/pkg/mod/github.com/cespare/xxhash@
-v1.1.0/xxhash_amd64.s:120)        ADDQ    R15, AX
-| asm: assembly failed
-
-Upstream-Status: Backport [https://github.com/cespare/xxhash/commit/e7a6b5=
2374f7e2abfb8abb27249d53a1997b09a7]
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- go.mod | 3 ++-
- go.sum | 2 ++
- 2 files changed, 4 insertions(+), 1 deletion(-)
-
---- a/go.mod
-+++ b/go.mod
-@@ -55,3 +55,5 @@ require (
- 	gonum.org/v1/gonum v0.6.0 // indirect
- 	google.golang.org/grpc v1.26.0
- )
-+
-+replace github.com/cespare/xxhash =3D> github.com/kraj/xxhash v1.1.1-0.20=
211201014032-8254a11eab56
---- a/go.sum
-+++ b/go.sum
-@@ -188,6 +188,8 @@ github.com/kr/pretty v0.1.0/go.mod h1:dA
- github.com/kr/pty v1.1.1/go.mod h1:pFQYn66WHrOpPYNljwOMqo10TkYh1fy3cYio2l=
3bCsQ=3D
- github.com/kr/text v0.1.0 h1:45sCR5RtlFHMR4UwH9sdQ5TC8v0qDQCHnXt+kaKSTVE=
=3D
- github.com/kr/text v0.1.0/go.mod h1:4Jbv+DJW3UT/LiOwJeYQe1efqtUx/iVham/4v=
fdArNI=3D
-+github.com/kraj/xxhash v1.1.1-0.20211201014032-8254a11eab56 h1:hCQ0jTkNIn=
Q7PpNeGlSV9s+QMi6nUyyMuz37Bg3TduE=3D
-+github.com/kraj/xxhash v1.1.1-0.20211201014032-8254a11eab56/go.mod h1:XrS=
qR1VqqWfGrhpAt58auRo0WTKS1nRRg3ghfAqPWnc=3D
- github.com/lib/pq v1.0.0 h1:X5PMW56eZitiTeO7tKzZxFCSpbFZJtkMMooicw2us9A=3D
- github.com/lib/pq v1.0.0/go.mod h1:5WUZQaWbwv1U+lTReE5YruASi9Al49XbQIvNi/=
34Woo=3D
- github.com/mattn/go-colorable v0.0.9 h1:UVL0vNpWh04HeJXV0KLcaT7r06gOH2l4O=
W6ddYRUIY4=3D
diff --git a/meta-oe/recipes-dbs/influxdb/influxdb/0001-patch-term-module-f=
or-mips-ispeed-ospeed-termios-abs.patch b/meta-oe/recipes-dbs/influxdb/infl=
uxdb/0001-patch-term-module-for-mips-ispeed-ospeed-termios-abs.patch
deleted file mode 100644
index b05fd3666b..0000000000
--- a/meta-oe/recipes-dbs/influxdb/influxdb/0001-patch-term-module-for-mips=
-ispeed-ospeed-termios-abs.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From f3713628fac72e45223013dcf8e37ac65d17d886 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Mon, 11 Jan 2021 15:16:57 -0800
-Subject: [PATCH] patch term module for mips ispeed/ospeed termios absense
-
-Upstream-Status: Inappropriate [OE-Specific needed on mips]
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- go.mod | 2 ++
- 1 file changed, 2 insertions(+)
-
---- a/go.mod
-+++ b/go.mod
-@@ -56,4 +56,5 @@ require (
- 	google.golang.org/grpc v1.26.0
- )
-=20
-+replace github.com/pkg/term =3D> github.com/kraj/term v0.0.0-202101112315=
23-7c42fcb0e627
- replace github.com/cespare/xxhash =3D> github.com/kraj/xxhash v1.1.1-0.20=
211201014032-8254a11eab56
---- a/go.sum
-+++ b/go.sum
-@@ -188,6 +188,8 @@ github.com/kr/pretty v0.1.0/go.mod h1:dA
- github.com/kr/pty v1.1.1/go.mod h1:pFQYn66WHrOpPYNljwOMqo10TkYh1fy3cYio2l=
3bCsQ=3D
- github.com/kr/text v0.1.0 h1:45sCR5RtlFHMR4UwH9sdQ5TC8v0qDQCHnXt+kaKSTVE=
=3D
- github.com/kr/text v0.1.0/go.mod h1:4Jbv+DJW3UT/LiOwJeYQe1efqtUx/iVham/4v=
fdArNI=3D
-+github.com/kraj/term v0.0.0-20210111231523-7c42fcb0e627 h1:3/XXm86KqrOZEJ=
vEmFlzl3NTFA99n5Pd/cSXl60LmuA=3D
-+github.com/kraj/term v0.0.0-20210111231523-7c42fcb0e627/go.mod h1:BYR4E+N=
OQrH+NhXE71KuBNmyR1lQ+yDvP+O3IIHO5bM=3D
- github.com/kraj/xxhash v1.1.1-0.20211201014032-8254a11eab56 h1:hCQ0jTkNIn=
Q7PpNeGlSV9s+QMi6nUyyMuz37Bg3TduE=3D
- github.com/kraj/xxhash v1.1.1-0.20211201014032-8254a11eab56/go.mod h1:XrS=
qR1VqqWfGrhpAt58auRo0WTKS1nRRg3ghfAqPWnc=3D
- github.com/lib/pq v1.0.0 h1:X5PMW56eZitiTeO7tKzZxFCSpbFZJtkMMooicw2us9A=3D
diff --git a/meta-oe/recipes-dbs/influxdb/influxdb_1.8.10.bb b/meta-oe/reci=
pes-dbs/influxdb/influxdb_1.13.2.bb
similarity index 57%
rename from meta-oe/recipes-dbs/influxdb/influxdb_1.8.10.bb
rename to meta-oe/recipes-dbs/influxdb/influxdb_1.13.2.bb
index 468130c2a0..49086b776c 100644
--- a/meta-oe/recipes-dbs/influxdb/influxdb_1.8.10.bb
+++ b/meta-oe/recipes-dbs/influxdb/influxdb_1.13.2.bb
@@ -1,20 +1,18 @@
 DESCRIPTION =3D "InfluxDB is a time series database designed to handle hig=
h write and query loads."
 HOMEPAGE =3D "https://www.influxdata.com/products/influxdb-overview/"
=20
-LICENSE =3D "MIT AND ${GO_MOD_LICENSES}"
+LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3Df39a8d10930fb3=
7bd59adabb3b9d0bd6"
 require ${BPN}-licenses.inc
=20
 SRC_URI =3D "\
-    git://${GO_IMPORT};protocol=3Dhttps;branch=3D1.8;destsuffix=3D${GO_SRC=
URI_DESTSUFFIX} \
-    file://0001-Use-v2.1.2-xxhash-to-fix-build-with-go-1.17.patch;patchdir=
=3Dsrc/${GO_IMPORT} \
-    file://0001-patch-term-module-for-mips-ispeed-ospeed-termios-abs.patch=
;patchdir=3Dsrc/${GO_IMPORT} \
+    git://${GO_IMPORT};protocol=3Dhttps;branch=3D1.13;tag=3Dv${PV};destsuf=
fix=3D${GO_SRCURI_DESTSUFFIX} \
     file://influxdb \
     file://influxdb.conf \
 "
 require ${BPN}-go-mods.inc
=20
-SRCREV =3D "688e697c51fd5353725da078555adbeff0363d01"
+SRCREV =3D "64ccba8d279e45a625d6b94873209de7335ba6e5"
=20
 # 2.x and 3.x are separate rewrites; this recipe tracks the 1.x series
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>1\.\d+\.\d+)$"
@@ -27,6 +25,26 @@ GO_INSTALL =3D "\
=20
 inherit go-mod pkgconfig systemd update-rc.d useradd
=20
+# The Flux query engine is Rust code linked in through cgo (#cgo pkg-confi=
g: flux)
+DEPENDS +=3D "libflux"
+
+# go -linkshared fails for influxd: cannot target DYNIMPORT sym in section=
-relative reloc
+GO_LINKSHARED =3D ""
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
+
 INITSCRIPT_PACKAGES =3D "${PN}"
 INITSCRIPT_NAME =3D "influxdb"
 INITSCRIPT_PARAMS =3D "defaults"
@@ -40,7 +58,7 @@ do_install:prepend() {
     test -e ${B}/src/${GO_IMPORT}/build.py && rm ${B}/src/${GO_IMPORT}/bui=
ld.py
     test -e ${B}/src/${GO_IMPORT}/build.sh && rm ${B}/src/${GO_IMPORT}/bui=
ld.sh
     rm -rf ${B}/src/${GO_IMPORT}/Dockerfile*
-    rm -rf ${B}/src/${GO_IMPORT}/.circleci ${B}/src/${GO_IMPORT}/scripts/ci
+    rm -rf ${B}/src/${GO_IMPORT}/scripts/ci
 }
=20
 do_install:append() {
@@ -51,17 +69,13 @@ do_install:append() {
     install -d ${D}${sysconfdir}/init.d
     install -m 0755 ${UNPACKDIR}/influxdb ${D}${sysconfdir}/init.d/influxdb
=20
-    if [ "${@bb.utils.filter('DISTRO_FEATURES', 'sysvinit', d)}" ] ; then
-        install -d ${D}${sysconfdir}/logrotate.d
-        install -m 0644 ${S}/src/${GO_IMPORT}/scripts/logrotate ${D}${sysc=
onfdir}/logrotate.d/influxdb
-    fi
-
     if [ "${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)}" ] ; then
         install -d ${D}${systemd_unitdir}/system
-        install -m 0644 ${S}/src/${GO_IMPORT}/scripts/influxdb.service ${D=
}${systemd_system_unitdir}/influxdb.service
+        install -m 0644 ${S}/src/${GO_IMPORT}/.circleci/packages/influxdb/=
fs/lib/systemd/system/influxdb.service ${D}${systemd_system_unitdir}/influx=
db.service
         install -d ${D}${libdir}/influxdb/scripts
-        install -m 0755 ${S}/src/${GO_IMPORT}/scripts/influxd-systemd-star=
t.sh ${D}${libdir}/influxdb/scripts/influxd-systemd-start.sh
+        install -m 0755 ${S}/src/${GO_IMPORT}/.circleci/packages/influxdb/=
fs/usr/lib/influxdb/scripts/influxd-systemd-start.sh ${D}${libdir}/influxdb=
/scripts/influxd-systemd-start.sh
     fi
+    rm -rf ${D}${libdir}/go/src/${GO_IMPORT}/.circleci
=20
     # TODO chown
 }
