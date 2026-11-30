Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28748.1796028474020163190
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rfGLvIyJ;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1223458a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028473; x=1796633273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gte11G8IInDcWsy1l0NZpXO6Yku3UMpADFyqC8MjxeI=;
        b=rfGLvIyJVeFdgOMJOKEFqmEEsfknP9JKDFtungzCKvZPllMBkDbBWnWiZgY8epoSsn
         U5N6B8/peHcn/SDWJwGZvMk8d4thbmt0QTc8Wiqa62Xcc77MLheQsmpTCJCT77f0dKhw
         Ahz5uEfpnWPSw15BuA+mmH4CT8/Hr54gnyNsAxJCJH7KegqVyiKEr4Yj7xWFvQM9VvC9
         60dmN77SsgsqC1OQl0D6PRu7fZccBvkInLMLA1ZXXoXqTIhQIZBif+peot0/RBPVmmpY
         cKpnlT7jptIt5qgT97FvxJhl+h3X7bEx/3f5yTZ2OF3MMd8KL2nxuCOjJU12ZxAWP689
         1UvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028473; x=1796633273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gte11G8IInDcWsy1l0NZpXO6Yku3UMpADFyqC8MjxeI=;
        b=NcbDiHWc6tZU2LyyVpBst4SQqt0VyYlnxBu5SFsBZYiu+891BbWnHBaU0ZvQD/W5wH
         2sj0heyxyInNy82ll+K3U2u49gOukcEWSiTt4ZVWbix8mRPfPDjuKOkCZQIW8FN9zGH3
         G+kM1AwaRyV7y1orwrRrqbWsCl7yu1yUT3wkCYDL6E5CIKT58vqMKmpXsVaM14o6YP89
         TAGKuCxYHRGhEpACndEF41VRjpX/EQ+U2PxBTZQhD1DQy8nIOnnGrN/Grl7T742WpMCl
         e5aBjJZuoQQ883vjOT3wZSCBd2Km8yb0lT/jscH2kqMxj7xD+PPDSSlP30rJqE1JcAKl
         Crgg==
X-Gm-Message-State: APuU4Z+VSOZZCq9Dkp63JcGyO2Uf1uITbUaBr0g+m3m3g5b48lySAYA7
	sGrLaY0i6zzcElzb/2MsNHhFSolJNaax7QLDXHPmUokB6aKW/6BN++oLwt/tQG0Y
X-Gm-Gg: AZFdTZe6V+VaAhZdwfnDXrcUlILgx9GKKdkCO0ci4ero6xLv1FlfFfPmjPkukxisHa4
	bJWIW33i55KSN0WE+uZrL9P7v0NF3lHh+eqANNrhDte+P4EQpkHgZ5zHgWQE44OGYAbb5NNcKCK
	Rx8B0rKQ0JJ3D+0pxBn+g7VH+3zp+7S9/k26MnySMfRSgTGwkCuDVxAwcqSvfXXxSHnwGhEMM2k
	/KnNbI/eaEdjYZTiVECYiY61lyte5bUq9ztieWcM9jzy5D6Eu+uNXJGvk8GApAX7vjWRlZsuLKe
	oL66Xs3PpZgtFvmGzHAtcJp67tR7ZG8LkxMfVr+8J9tsFFFrrK3pGVxm+eDLkWu0Vdl83JLBWjt
	XZS7Mdc48l6rpuFyjqqY6fiP35FxRieGsSmHjr4as41BxxjCislv3ZbCNXQSOd9is+RJqJaR6D1
	YiAKof7rNEkHKxYE5DrhJJjjt0hZWLGYluGhavZawbWcCymq/I4n/GwiApfs6en+YpeFDNzIq//
	8I+KkAeMu+olYyGf36J0IFJezyrGLQvbb+2Z9eZZu64+xnEQOdYAvhhO+BYas/rNKwHL6TeUsV6
	gpsSLQfXjngyHJCUX6VjGAXBXGEiInRNyO3Xj4T4AwWcX6ayAfR8HYuIc9jNykzsih1W/08F2WI
	cZqo/g53+BoLTid8H5YXARrzdLA6CaOCNFAm54lizp1iHONjlllgg/Vb/1hki2KSLpiXRh40hLM
	4CDta968hw2slzewm8GLBFogIfsnGTqSqlhMfUHMvNqVB5jSfxicDvjiKu0d+/9I4hlRG8jSoJc
	+0LDXivCLWZaFKmll1A6Dop3wp8v8XVrp6YIY+mBBtxmDmoj5DrlDrJCZYAxlomInXA0Z5bPDgZ
	OtKevLdY5fzz8GeScJGsMGkzig==
X-Received: by 2002:a05:6a20:a104:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-4014d456c81mr27589671637.19.1796028473143;
        Mon, 30 Nov 2026 00:47:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 66/72] minio-client: Add recipe
Date: Mon, 30 Nov 2026 00:46:37 -0800
Message-ID: <20261130084643.1500716-67-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133503
Content-Type: text/plain; charset="utf-8"

The MinIO client (mc), as maintained by PGSTY at github.com/pgsty/mc
alongside the Silo server, at release RELEASE.2026-11-12T00-00-00Z.
It is installed as /usr/bin/mcli, as in PGSTY's own packages, because
mc clashes with Midnight Commander.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../minio/minio-client-go-mods.inc            | 114 +++++++++++++++++
 .../minio/minio-client-licenses.inc           | 119 ++++++++++++++++++
 .../minio/minio-client_2026-11-12.bb          |  52 ++++++++
 3 files changed, 285 insertions(+)
 create mode 100644 meta-oe/recipes-extended/minio/minio-client-go-mods.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-client-licenses.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-client_2026-11-12.=
bb

diff --git a/meta-oe/recipes-extended/minio/minio-client-go-mods.inc b/meta=
-oe/recipes-extended/minio/minio-client-go-mods.inc
new file mode 100644
index 0000000000..29379620e5
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio-client-go-mods.inc
@@ -0,0 +1,114 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+SRC_URI +=3D "\
+    gomod://github.com/VividCortex/ewma;version=3Dv1.2.0;sha256sum=3Dfacfe=
eec2dac447211e733ed6f190e9068a8a89d770ea40b1d6955fa6cff36cf \
+    gomod://github.com/acarl005/stripansi;version=3Dv0.0.0-20180116102854-=
5a71ef0e047d;sha256sum=3D5169858a54f6f06f3089c45db233290fbaf1ebc2c977664970=
5b6cd9dc58a40c \
+    gomod://github.com/aymanbagabas/go-osc52/v2;version=3Dv2.0.1;sha256sum=
=3D939ebf2a5481f2172e1a5e0c318d05aef5b6d950a960556216c3da7879a927f8 \
+    gomod://github.com/beorn7/perks;version=3Dv1.0.1;sha256sum=3D25bd9e2d9=
4aca770e6dbc1f53725f84f6af4432f631d35dd2c46f96ef0512f1a \
+    gomod://github.com/cespare/xxhash/v2;version=3Dv2.3.0;sha256sum=3D145a=
26cdc7c49db566017b807c4989ee7f7ddeb569423e9cb99f995fac3621d3 \
+    gomod://github.com/charmbracelet/bubbles;version=3Dv1.0.0;sha256sum=3D=
b245dafe1f179d4f0ce17b950ce12ac884ab0c7f69fd2d2f282be68e373d5468 \
+    gomod://github.com/charmbracelet/bubbletea;version=3Dv1.3.10;sha256sum=
=3D8afc524c11d18878b0ac3426fd3318fdf05ad576e65883c597996296c1b27117 \
+    gomod://github.com/charmbracelet/colorprofile;version=3Dv0.4.3;sha256s=
um=3D656472ff48f01a098418a31667f3253cf34e04d4e1cb6c1a0a80f76ad370b689 \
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
+    gomod://github.com/coreos/go-semver;version=3Dv0.3.1;sha256sum=3De7282=
0542b5913afe0a52e956e0b3834e9fbb080641fed183117f862fab74e8a \
+    gomod://github.com/coreos/go-systemd/v22;version=3Dv22.6.0;sha256sum=
=3D7759d251cb9c2f020d8b7b5fa075653cb11cad4861e3e194bf3484267bbabc2f \
+    gomod://github.com/dustin/go-humanize;version=3Dv1.1.0;sha256sum=3Db87=
af6613bff30e9b4f7e7b8e740eabcd921dee3bf0bda563af2278e1be9aaed \
+    gomod://github.com/fatih/color;version=3Dv1.19.0;sha256sum=3D694b4265d=
c678e2a65b196371d5a6ec4eed3739f12a16021dcd2f0c1355d0ec6 \
+    gomod://github.com/fatih/structs;version=3Dv1.1.0;sha256sum=3Da361ecc9=
5ad12000c66ee143d26b2aa0a4e5de3b045fd5d18a52564622a59148 \
+    gomod://github.com/golang/protobuf;version=3Dv1.5.4;sha256sum=3D9a2f43=
d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
+    gomod://github.com/golang-jwt/jwt/v4;version=3Dv4.5.2;sha256sum=3Dec5e=
e69a31fd478fc197fddce7c06dad1abe7543095a55c4ee6546ae79d99a0f \
+    gomod://github.com/google/shlex;version=3Dv0.0.0-20191202100458-e7afc7=
fbc510;sha256sum=3D1bf70bdb4c889b47b1976370832da79060c36cad282f278f27960320=
0623775c \
+    gomod://github.com/google/uuid;version=3Dv1.6.0;sha256sum=3Dd0f02f3772=
17f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
+    gomod://github.com/grafana/regexp;version=3Dv0.0.0-20250905093917-f7b3=
be9d1853;sha256sum=3D79e15003a12157d71a1e851a680586b6a42bb8117005972c616732=
22df4b15cc \
+    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=3Dv2.33.0;sh=
a256sum=3D37dcc2ca4d3be63b766803ac1c077d4acf7ea6591ec7997070f9df4481066a1d \
+    gomod://github.com/hashicorp/errwrap;version=3Dv1.1.0;sha256sum=3D209a=
e99bc039443e28e4d6bb66517d1756d9468b7578d31f1b63a28103d8e18c \
+    gomod://github.com/hashicorp/go-multierror;version=3Dv1.1.1;sha256sum=
=3D972cd841ee51fdeac69c5a301e57f8ea27aebf15fddd7f621d5c240f28c3000c \
+    gomod://github.com/inconshreveable/mousetrap;version=3Dv1.1.0;sha256su=
m=3D526674de624d7db108cfe7653ef110ccdfd97bc85026254224815567928ed243 \
+    gomod://github.com/jedib0t/go-pretty/v6;version=3Dv6.8.3;sha256sum=3Df=
6dfe2ff3f738dd91ba406aaffebdeb81a1b85edb240aec33f64306551373358 \
+    gomod://github.com/juju/ratelimit;version=3Dv1.0.2;sha256sum=3D881dd22=
b8ec7dadbbb1e9d08ed7eb2c1f1ce8b6b4c48f739bb65f4c7d2ec12ed \
+    gomod://github.com/klauspost/compress;version=3Dv1.20.4;sha256sum=3D68=
0860caaacbb74f2010f32e4eb81f14cdc597e8a4633c7316946ab7cca5895a \
+    gomod://github.com/klauspost/cpuid/v2;version=3Dv2.4.2;sha256sum=3D4cd=
77a9cc99022734e2efdaaab8c1b6459c55490d75b954dc4d2560f50b178a3 \
+    gomod://github.com/klauspost/crc32;version=3Dv1.3.0;sha256sum=3D95e490=
929338e405a34537bc66dcb286d196055c4cb34cb526fbe5aef8d7a847 \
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
+    gomod://github.com/minio/cli;version=3Dv1.24.2;sha256sum=3Df5387f89db1=
7177f9373702fed1a34c3665f63bf0fed9f279119c04f178d49ff \
+    gomod://github.com/minio/colorjson;version=3Dv1.0.8;sha256sum=3Da6bf20=
4ad95817dcb32157a7dbfb455350e5091f0050ae873530a27bc5e1a9f1 \
+    gomod://github.com/minio/crc64nvme;version=3Dv1.1.1;sha256sum=3D276041=
e361bdd81dc28d03e3de9f7c80f784c616f0a7fa94fa34855fe2d0aa88 \
+    gomod://github.com/minio/filepath;version=3Dv1.0.0;sha256sum=3D0ebcf3f=
d5327893e82cb3904b43bd2cc0cff8c8ccbde12aef3e5f7c99d45afad \
+    gomod://github.com/minio/madmin-go/v3;version=3Dv3.0.110;sha256sum=3D6=
407ccbc984889cc282eec90b75025cebd80e25c3335e0fc174669f21a213758 \
+    gomod://github.com/minio/md5-simd;version=3Dv1.1.2;sha256sum=3Df829d35=
a6e6897db415af8888c4b074d1a253aee0e8fb7054b4d95477a81c3d6 \
+    gomod://github.com/minio/minio-go/v7;version=3Dv7.4.2-0.20261025165926=
-320af050c445;sha256sum=3D6d89ca3c9c691def7ba446fccb71d88f44b81d25b0131bd92=
69abe86cb05498f \
+    gomod://github.com/minio/pkg/v3;version=3Dv3.11.0;sha256sum=3D03b540f9=
155d2b9acdab545b27bff292940a74b07fc8473bb1839bb6e0bbaed7 \
+    gomod://github.com/mitchellh/go-homedir;version=3Dv1.1.0;sha256sum=3Df=
ffec361fc7e776bb71433560c285ee2982d2c140b8f5bfba0db6033c0ade184 \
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
+    gomod://github.com/olekukonko/tablewriter;version=3Dv0.0.5;sha256sum=
=3Dba678c0fddd0645293afc2ac50a5943730d755e31059f588f4b4a8c581b65dad \
+    gomod://github.com/pgsty/silo-pkg/v3;version=3Dv3.16.1;sha256sum=3Db64=
6b3dd7d38cd48643f8d38e7cbd203779bbf5990a7f018cdf43e269514f4ba \
+    gomod://github.com/philhofer/fwd;version=3Dv1.2.1;sha256sum=3D9ec2258d=
5158e79d534c60e4460bb3201eaeaf64ad7f5cce9dc4bea17b877bb4 \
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
+    gomod://github.com/rivo/uniseg;version=3Dv0.4.7;sha256sum=3Db995e4aa0c=
c1e5779cc61138ac925cb8c1e963e40c80e4b93ee8553812ebb792 \
+    gomod://github.com/rjeczalik/notify;version=3Dv0.9.3;sha256sum=3D1e4de=
b1a7723ed8cff074f6d10299f35f07caf6a90f99ed34f33d0a9cfb1b07a \
+    gomod://github.com/rs/xid;version=3Dv1.6.0;sha256sum=3D395b1caa8a7e835=
e4721291e629dac4f6608db3918d6fe1eb2ed5e7561b62eb2 \
+    gomod://github.com/safchain/ethtool;version=3Dv0.7.0;sha256sum=3D7a285=
eefd304a1b429db0c40e3a33308811e2e0a640b747703537ab94b34b0da \
+    gomod://github.com/secure-io/sio-go;version=3Dv0.3.1;sha256sum=3D2a0a9=
a8b14859d50f534eeb0499b11e7665767e1f7f64f4d10bd615366f3722a \
+    gomod://github.com/shirou/gopsutil/v3;version=3Dv3.24.5;sha256sum=3D95=
ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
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
+    gomod://github.com/valyala/fastjson;version=3Dv1.6.10;sha256sum=3D9b4e=
c65a79a668f4948baf45f53d127f6c36cd37f78c1f5cfee672bd377afce7 \
+    gomod://github.com/vbauerster/cupwriter;version=3Dv0.0.5;sha256sum=3Dc=
ea8b9b175ff633cb79efe909439e3145c8fd1ed635d06eab97df39939592175 \
+    gomod://github.com/vbauerster/mpb/v8;version=3Dv8.16.3;sha256sum=3D2ec=
d3a8f7298c8cd913ee0f23faa17dcf375c173fe2a15a4aac65a3838a53bb2 \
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
+    gomod://go.uber.org/multierr;version=3Dv1.11.0;sha256sum=3D2249b5d2fdc=
e61f6ee661a679d8552599af084a761cbbc871da77641bddce0c3 \
+    gomod://go.uber.org/zap;version=3Dv1.28.0;sha256sum=3D49d6287497537480=
c2e9330e3dee9c38ac793fbf9fd2257dbc4fa5697818919c \
+    gomod://go.yaml.in/yaml/v3;version=3Dv3.0.6;sha256sum=3D5ec6b154ced05b=
5fe8b15aef1287d647a70c9a53f43aa14e42d2bb5aee6cffac \
+    gomod://golang.org/x/crypto;version=3Dv0.58.1-0.20261009181718-2f1f834=
330b2;sha256sum=3D62a5986cbd861e8f9e2e50ac18b95d5adefdc650178eb0cd5c59dd5c9=
c41b462 \
+    gomod://golang.org/x/net;version=3Dv0.62.0;sha256sum=3D50e869800f4921e=
910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/sync;version=3Dv0.25.0;sha256sum=3Dc27da17d7e217d=
ec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
+    gomod://golang.org/x/sys;version=3Dv0.50.0;sha256sum=3Db115e8a144a7c9d=
1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
+    gomod://golang.org/x/term;version=3Dv0.48.0;sha256sum=3D3f6dfe1b603100=
5d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7 \
+    gomod://golang.org/x/text;version=3Dv0.44.0;sha256sum=3De51c60a7d121a4=
93048b1638023983ce183bd5d70df1db495423ce1415663202 \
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
diff --git a/meta-oe/recipes-extended/minio/minio-client-licenses.inc b/met=
a-oe/recipes-extended/minio/minio-client-licenses.inc
new file mode 100644
index 0000000000..3c416d4b44
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio-client-licenses.inc
@@ -0,0 +1,119 @@
+
+# This file has been generated by go-mod-update-modules.bbclass
+#
+# Do not modify it by hand, as the contents will be replaced when
+# running the update-modules task.
+
+LICENSE +=3D "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BS=
D-3-Clause AND LGPL-3.0-only WITH LGPL-3.0-linking-exception AND MIT AND MP=
L-2.0 AND Unlicense"
+
+LIC_FILES_CHKSUM +=3D "\
+    file://pkg/mod/github.com/!vivid!cortex/ewma@v1.2.0/LICENSE;md5=3D02f9=
c958f7269e29e5a7bcb918fce9d5;spdx=3DMIT \
+    file://pkg/mod/github.com/acarl005/stripansi@v0.0.0-20180116102854-5a7=
1ef0e047d/LICENSE;md5=3D79b5f699d6d4dacfd73b90d3d02967b6;spdx=3DMIT \
+    file://pkg/mod/github.com/aymanbagabas/go-osc52/v2@v2.0.1/LICENSE;md5=
=3D1a0d772267e294ecc2591f71600b31be;spdx=3DMIT \
+    file://pkg/mod/github.com/beorn7/perks@v1.0.1/LICENSE;md5=3D0d0738f37e=
e8dc0b5f88a32e83c60198;spdx=3DMIT \
+    file://pkg/mod/github.com/cespare/xxhash/v2@v2.3.0/LICENSE.txt;md5=3D8=
02da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/bubbles@v1.0.0/LICENSE;md5=3D2=
4297d6ab33df1cd44f034382c99a685;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/bubbletea@v1.3.10/LICENSE;md5=
=3D24297d6ab33df1cd44f034382c99a685;spdx=3DMIT \
+    file://pkg/mod/github.com/charmbracelet/colorprofile@v0.4.3/LICENSE;md=
5=3D83ead22f5bc37c4924edf7005d04f8ec;spdx=3DMIT \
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
+    file://pkg/mod/github.com/coreos/go-semver@v0.3.1/LICENSE;md5=3D3b83ef=
96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/coreos/go-systemd/v22@v22.6.0/LICENSE;md5=3D=
19cbd64715b51267a47bf3750cc6a8a5;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/dustin/go-humanize@v1.1.0/LICENSE;md5=3D8c61=
27b79304a5e0a5756d03c7a58766;spdx=3DMIT \
+    file://pkg/mod/github.com/fatih/color@v1.19.0/LICENSE.md;md5=3D316e6d5=
90bdcde7993fb175662c0dd5a;spdx=3DMIT \
+    file://pkg/mod/github.com/fatih/structs@v1.1.0/LICENSE;md5=3D9ee102d4d=
dee082e91c1fce103a8cfdd;spdx=3DMIT \
+    file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=3D939cce1=
ec101726fa754e698ac871622;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/golang-jwt/jwt/v4@v4.5.2/LICENSE;md5=3Da21b7=
08d8b320c68979c44ac9dba9b0d;spdx=3DMIT \
+    file://pkg/mod/github.com/google/shlex@v0.0.0-20191202100458-e7afc7fbc=
510/COPYING;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=3D88073b6dd8e=
c00fe09da59e0b6dfded1;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/grafana/regexp@v0.0.0-20250905093917-f7b3be9=
d1853/LICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.33.0/LICEN=
SE;md5=3Dc510a2a01572b82d27f28fd4d02ca318;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/hashicorp/errwrap@v1.1.0/LICENSE;md5=3Db278a=
92d2c1509760384428817710378;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/hashicorp/go-multierror@v1.1.1/LICENSE;md5=
=3Dd44fdeb607e2d2614db9464dbedd4094;spdx=3DMPL-2.0 \
+    file://pkg/mod/github.com/inconshreveable/mousetrap@v1.1.0/LICENSE;md5=
=3D7ea8c6c3cf90c1ca8494325e32c35579;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.8.3/LICENSE;md5=3Ddf=
a583903393a7d3fef6168e278a58ba;spdx=3DMIT \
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
+    file://pkg/mod/github.com/klauspost/compress@v1.20.4/zstd/internal/xxh=
ash/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/cpuid/v2@v2.4.2/LICENSE;md5=3D00d6=
f962401947482d082858f7ba2ff3;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/crc32@v1.3.0/LICENSE;md5=3D5917785=
25c869cdde0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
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
+    file://pkg/mod/github.com/minio/cli@v1.24.2/LICENSE;md5=3Dc542707ca9fc=
0b7802407ba62310bd8f;spdx=3DMIT \
+    file://pkg/mod/github.com/minio/crc64nvme@v1.1.1/LICENSE;md5=3D3b83ef9=
6387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/madmin-go/v3@v3.0.110/LICENSE;md5=3Deb=
1e647870add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/minio/md5-simd@v1.1.2/LICENSE;md5=3D3b83ef96=
387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261025165926-32=
0af050c445/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0=
 \
+    file://pkg/mod/github.com/minio/pkg/v3@v3.11.0/LICENSE;md5=3Deb1e64787=
0add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/mitchellh/go-homedir@v1.1.0/LICENSE;md5=3D3f=
7765c3d4f58e1f84c4313cecf0f5bd;spdx=3DMIT \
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
+    file://pkg/mod/github.com/olekukonko/tablewriter@v0.0.5/LICENSE.md;md5=
=3D0b3be5790ce7a5a6c959f60a5ce4c138;spdx=3DMIT \
+    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.16.1/LICENSE;md5=3Deb1e=
647870add0502f8f010b19de32af;spdx=3DAGPL-3.0-or-later \
+    file://pkg/mod/github.com/philhofer/fwd@v1.2.1/LICENSE.md;md5=3Dcfd452=
e4c91aa5191e3af8f3e4b67a9a;spdx=3DMIT \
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
+    file://pkg/mod/github.com/rivo/uniseg@v0.4.7/LICENSE.txt;md5=3D4393c33=
9bf180cf6e188b6ea32d8b93c;spdx=3DMIT \
+    file://pkg/mod/github.com/rjeczalik/notify@v0.9.3/LICENSE;md5=3D5a41e5=
a7b5e217cf89a431827cb5b6cb;spdx=3DMIT \
+    file://pkg/mod/github.com/rs/xid@v1.6.0/LICENSE;md5=3D785017b3cd2e2cd7=
d8fdd30f36d67a93;spdx=3DMIT \
+    file://pkg/mod/github.com/safchain/ethtool@v0.7.0/LICENSE;md5=3D8e1a43=
0c9c6b9fa0c191191e83efa169;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/secure-io/sio-go@v0.3.1/LICENSE;md5=3Daa38a2=
49bb75078740e89ad4b4a8de3c;spdx=3DMIT \
+    file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=3Dae6=
de3dee02712a1e55b280671be53bf;spdx=3DBSD-3-Clause \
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
+    file://pkg/mod/github.com/valyala/fastjson@v1.6.10/LICENSE;md5=3D7780b=
f961575e8d21fbfb56f09632be7;spdx=3DMIT \
+    file://pkg/mod/github.com/vbauerster/cupwriter@v0.0.5/UNLICENSE;md5=3D=
7246f848faa4e9c9fc0ea91122d6e680;spdx=3DUnlicense \
+    file://pkg/mod/github.com/vbauerster/mpb/v8@v8.16.3/UNLICENSE;md5=3D72=
46f848faa4e9c9fc0ea91122d6e680;spdx=3DUnlicense \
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
+    file://pkg/mod/go.uber.org/multierr@v1.11.0/LICENSE.txt;md5=3D721ac51e=
de11efb667ff53a866be23c4;spdx=3DMIT \
+    file://pkg/mod/go.uber.org/zap@v1.28.0/LICENSE;md5=3Da48e22dd4170c1eb0=
95a423a50302852;spdx=3DMIT \
+    file://pkg/mod/go.yaml.in/yaml/v3@v3.0.6/LICENSE;md5=3D3c91c17266710e1=
6afdbb2b6d15c761c;spdx=3DApache-2.0 \
+    file://pkg/mod/golang.org/x/crypto@v0.58.1-0.20261009181718-2f1f834330=
b2/LICENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/term@v0.48.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-202610=
26165753-2ffab32bce7e/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-202610=
19180522-ce908d29299b/LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=
=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/grpc@v1.85.0/LICENSE;md5=3D3b83ef9638=
7f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=3D02d40=
02e9171d41a8fad93aa7faf3956;spdx=3DBSD-3-Clause \
+    file://pkg/mod/gopkg.in/ini.v1@v1.67.3/LICENSE;md5=3D4e2a8d8f9935d6a76=
6a5879a77ddc24d;spdx=3DApache-2.0 \
+    file://pkg/mod/gopkg.in/yaml.v2@v2.4.0/LICENSE;md5=3De3fc50a88d0a36431=
3df4b21ef20c29e;spdx=3DApache-2.0 \
+"
diff --git a/meta-oe/recipes-extended/minio/minio-client_2026-11-12.bb b/me=
ta-oe/recipes-extended/minio/minio-client_2026-11-12.bb
new file mode 100644
index 0000000000..7d4c7ca4d5
--- /dev/null
+++ b/meta-oe/recipes-extended/minio/minio-client_2026-11-12.bb
@@ -0,0 +1,52 @@
+SUMMARY =3D "Command line client for S3 compatible object storage"
+DESCRIPTION =3D "mcli is the PGSTY maintained fork of the MinIO client (mc=
), a \
+replacement for ls, cp, mkdir, diff and rsync for filesystems and S3 \
+compatible object storage."
+HOMEPAGE =3D "https://github.com/pgsty/mc"
+SECTION =3D "net"
+
+LICENSE =3D "AGPL-3.0-or-later"
+LIC_FILES_CHKSUM =3D "file://src/${GO_IMPORT}/LICENSE;md5=3Deb1e647870add0=
502f8f010b19de32af"
+require ${BPN}-licenses.inc
+
+RELEASE_TAG =3D "RELEASE.${PV}T00-00-00Z"
+SRC_URI =3D "git://github.com/pgsty/mc.git;protocol=3Dhttps;branch=3Dmain;=
destsuffix=3D${GO_SRCURI_DESTSUFFIX};tag=3D${RELEASE_TAG}"
+SRCREV =3D "a37a9f054fba828a0bbbceb4e9ff247ccf09c28d"
+require ${BPN}-go-mods.inc
+
+UPSTREAM_CHECK_GITTAGREGEX =3D "^RELEASE\.(?P<pver>\d{4}-\d{2}-\d{2})T"
+
+GO_IMPORT =3D "github.com/minio/mc"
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
+GO_EXTRA_LDFLAGS =3D "-X ${GO_IMPORT}/cmd.Version=3D${PV}T00:00:00Z \
+                    -X ${GO_IMPORT}/cmd.ReleaseTag=3D${RELEASE_TAG} \
+                    -X ${GO_IMPORT}/cmd.CommitID=3D${SRCREV} \
+                    -X ${GO_IMPORT}/cmd.ShortCommitID=3D${@d.getVar('SRCRE=
V')[:12]}"
+
+inherit go-mod go-mod-update-modules
+
+# Installed as mcli (like the PGSTY packages) since mc is Midnight Command=
er
+do_install() {
+    install -d ${D}${bindir}
+    install -m 0755 ${B}/${GO_BUILD_BINDIR}/mc ${D}${bindir}/mcli
+}
