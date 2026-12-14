Received: from mailout07.t-online.de (mailout07.t-online.de [194.25.134.83])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.69912.1797231058488302037
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 22:50:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=f_l_k@t-online.de header.s=20260216 header.b=C7Gt49i/;
 spf=pass (domain: t-online.de, ip: 194.25.134.83, mailfrom: f_l_k@t-online.de)
Received: from fwd92.aul.t-online.de (fwd92.aul.t-online.de [10.223.144.118])
	by mailout07.t-online.de (Postfix) with SMTP id 5C3D9E452
	for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:50:56 +0100 (CET)
Received: from localhost.localdomain ([84.154.166.131]) by fwd92.t-online.de
	with (TLSv1.3:TLS_AES_256_GCM_SHA384 encrypted)
	esmtp id 1xczte-1luKyO0; Mon, 14 Dec 2026 07:50:54 +0100
From: Markus Volk <f_l_k@t-online.de>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] fex: upgrade 2607 -> 2612.1
Date: Mon, 14 Dec 2026 07:50:49 +0100
Message-ID: <20261214065049.1375660-1-f_l_k@t-online.de>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
X-TOI-EXPURGATEID: 150726::1797231054-6D7F84F9-0DEC4ACC/0/0 CLEAN NORMAL
X-TOI-MSGID: 65d348fc-f1e8-4cc0-89ec-2be140b8658a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1797231056; i=f_l_k@t-online.de;
	bh=xnn1ku7pELNYZEXKwxjdW3lm4RY2r7kSgF+LO22DzeM=;
	h=From:To:Subject:Date;
	b=C7Gt49i/0PNgWQCpmLnky5vmqbqhqR1cElNf/KYFYYmSxQCl2GR7JdKIHaLP0xICh
	 qbUuc411mz9AyvbPRnrYDz4mU/b6IZIAoD/r2ngzRfq8potMm/LyMUgT0qfW3BTwbb
	 uEG6mK+KajN3hhj1IfpfRDlzkLAf5TuBqnn2wr0kh9UinL6OWhxMM3qFaZvuIly+aR
	 UFhpFjcFgqk473hapuBdKOwGSq051l2y7Oax97HoK5B2dRSosNHzvXiKu9luClpjln
	 4GKpwkM8tFuNtvR6Ro8yYfnvBrTI9TsR5lS9h2m97iEvQ8M73bhycDVD9UwfAAOIwa
	 Hvi9ZRukPzBRA==
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 06:51:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134408
Content-Type: text/plain; charset="utf-8"

FEX refuses GCC, so the recipe sets TOOLCHAIN to clang and depends on
lld-native for -fuse-ld=3Dlld. TUNE_CPU defaults to "native", which tunes
for the build host; set it to none. With clang, CMake scans the C++
sources for modules and needs clang-scan-deps, which the native sysroot
does not have; turn the scan off.

Tested on an RK3399 (Rock Pi 4B Plus) and a Hi3798MV200 (SF8008): x86
programs run through FEXInterpreter and the WoW64 DLL built from the same
source.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
---
 .../fex/{fex_2607.bb =3D> fex_2612.1.bb}              | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-devtools/fex/{fex_2607.bb =3D> fex_2612.1.bb} (90=
%)

diff --git a/meta-oe/recipes-devtools/fex/fex_2607.bb b/meta-oe/recipes-d=
evtools/fex/fex_2612.1.bb
similarity index 90%
rename from meta-oe/recipes-devtools/fex/fex_2607.bb
rename to meta-oe/recipes-devtools/fex/fex_2612.1.bb
index 9d53babc0a..c60c54ec6a 100644
--- a/meta-oe/recipes-devtools/fex/fex_2607.bb
+++ b/meta-oe/recipes-devtools/fex/fex_2612.1.bb
@@ -22,24 +22,25 @@ SRC_URI =3D " \
 "
=20
 SRCREV_FORMAT =3D "fex"
-SRCREV_fex =3D "1cc4b93e7a71c883ec021b71359f136394dc1f3c"
+SRCREV_fex =3D "89de358992ff7d14a789010f320d067866d9697d"
 SRCREV_cpp-optparse =3D "9f94388a339fcbb0bc95c17768eb786c85988f6e"
 SRCREV_fex-drm =3D "3e49836995c1dcb3df709440ad2f270b569c6a5f"
 SRCREV_xxhash =3D "e626a72bc2321cd320e953a0ccf1584cad60f363"
-SRCREV_fmt =3D "407c905e45ad75fc29bf0f9bb7c5c2fd3475976f"
+SRCREV_fmt =3D "c07e2aa4b130b4fd359a1c6455a5201b17af01fa"
 SRCREV_jemalloc-glibc =3D "8436195ad5e1bc347d9b39743af3d29abee59f06"
-SRCREV_rpmalloc =3D "1d85c246cd827ead6865f4f880d4fef53f2b1864"
+SRCREV_rpmalloc =3D "ed227446afce6ff505b312bae1e10a3daaeeea39"
 SRCREV_unordered-dense =3D "3234af2c03549bc85656bfd3a86993bf1cd8aef1"
 SRCREV_range-v3 =3D "ca1388fb9da8e69314dda222dc7b139ca84e092f"
=20
 # fmt is built from the bundled External/fmt submodule rather than the s=
ystem
-# copy: FEX-2607 formats std::byte spans via fmt::join, which its pinned=
 fmt
+# copy: FEX formats std::byte spans via fmt::join, which its pinned fmt
 # 12.1.0 supports but oe-core's newer fmt (12.2.0) rejects. FEX only fal=
ls
 # back to the bundled copy when find_package(fmt) fails, so
 # CMAKE_DISABLE_FIND_PACKAGE_fmt is set below to stop it from picking up
 # fmt-native (a transitive native dependency) from the native sysroot.
 DEPENDS =3D " \
     catch2 \
+    lld-native \
     libdrm  \
     nasm-native \
     vulkan-headers \
@@ -51,15 +52,19 @@ PACKAGECONFIG[qt] =3D "-DBUILD_FEXCONFIG=3DON,-DBUILD=
_FEXCONFIG=3DOFF,qtbase qttools-n
 EXTRA_OECMAKE +=3D " \
 	-DBUILD_TESTING=3DOFF \
 	-DENABLE_CCACHE=3DOFF \
+	-DTUNE_CPU=3Dnone \
 	-DENABLE_VIXL_DISASSEMBLER=3DOFF \
 	-DENABLE_VIXL_SIMULATOR=3DOFF \
 	-DCMAKE_DISABLE_FIND_PACKAGE_fmt=3DON \
+	-DCMAKE_CXX_SCAN_FOR_MODULES=3DOFF \
 	-DDATA_DIRECTORY=3D${datadir} \
 	-DQT_HOST_PATH:PATH=3D${RECIPE_SYSROOT_NATIVE}${prefix_native} \
 "
=20
 inherit cmake ccache pkgconfig
=20
+TOOLCHAIN =3D "clang"
+
 LDFLAGS +=3D "-fuse-ld=3Dlld"
=20
 FILES:${PN} +=3D "${datadir} ${libdir}/binfmt.d ${libdir}/libFEXCore.so"
--=20
2.56.1

