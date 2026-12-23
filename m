Received: from mailout01.t-online.de (mailout01.t-online.de [194.25.134.80])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10104.1798031876339709295
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:17:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=f_l_k@t-online.de header.s=20260216 header.b=c8ob8rWL;
 spf=pass (domain: t-online.de, ip: 194.25.134.80, mailfrom: f_l_k@t-online.de)
Received: from fwd94.aul.t-online.de (fwd94.aul.t-online.de [10.223.144.120])
	by mailout01.t-online.de (Postfix) with SMTP id CAA92E912
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 14:17:53 +0100 (CET)
Received: from localhost.localdomain ([84.163.32.1]) by fwd94.t-online.de
	with (TLSv1.3:TLS_AES_256_GCM_SHA384 encrypted)
	esmtp id 1xgME3-4A4ws40; Wed, 23 Dec 2026 14:17:51 +0100
From: Markus Volk <f_l_k@t-online.de>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH] fluidsynth: keep SF3 support with the sndfile PACKAGECONFIG
Date: Wed, 23 Dec 2026 14:17:38 +0100
Message-ID: <20261223131738.2003632-1-f_l_k@t-online.de>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
X-TOI-EXPURGATEID: 150726::1798031871-7DFF7C08-BF6A506E/0/0 CLEAN NORMAL
X-TOI-MSGID: 29bb9514-a4a3-4d93-9161-1efdd3706bc6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1798031873; i=f_l_k@t-online.de;
	bh=h79ydlto8mv3G8wgYH/lCOYYmNlfLcZiVKHoDU6hW7I=;
	h=From:To:Subject:Date;
	b=c8ob8rWL98n2xW0wzUFQdWTFNEt2CVtv3iJ3EMsiJR64j86MpvEj9Uc/fnIoByXSE
	 8HQjPhmNeg0ZmH0mf4/NhTKSrfdRa0VdmUT5Z2WJcC5m9LQhaZlDUk5MwLk4sSx04e
	 ZBQkJZYhgQ0uYkCLpWr1eaBXTrX19XHhMQO2bVs+mgfMVuoMqq7/qz2B6f8qX8YvO9
	 WYuKb/oSSkLrpoBDsaYd4Iqh8nIBua1KLJnG8Ex3kkbZJonBy7F1rySRNstx0sWjWQ
	 pimtYvhnOQeajW1kUY4diFTrKmrOtS72Bxlg03V/AWXFibDfMu9F3iJdjKIYsEcrOr
	 8W0LMktjlNaCg==
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 13:18:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134972
Content-Type: text/plain; charset="utf-8"

libsndfile decodes the Ogg Vorbis samples of SF3 soundfonts. When
cross-compiling, FindSndFileLegacy.cmake sets SndFile_WITH_EXTERNAL_LIBS
to FALSE, so SF3 support stays off even when libsndfile has Vorbis
support. Backport the upstream change that sets these defaults only when
the caller has not given the values, and pass
-DSndFile_WITH_EXTERNAL_LIBS=3DON with the sndfile PACKAGECONFIG.

AI-Generated: Uses Claude Code
Signed-off-by: Markus Volk <f_l_k@t-online.de>
---
 ...ndfile-features-given-when-cross-com.patch | 45 +++++++++++++++++++
 .../fluidsynth/fluidsynth_2.6.4.bb            |  3 +-
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 meta-multimedia/recipes-multimedia/fluidsynth/fluidsy=
nth/0004-cmake-keep-the-sndfile-features-given-when-cross-com.patch

diff --git a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth/000=
4-cmake-keep-the-sndfile-features-given-when-cross-com.patch b/meta-multi=
media/recipes-multimedia/fluidsynth/fluidsynth/0004-cmake-keep-the-sndfil=
e-features-given-when-cross-com.patch
new file mode 100644
index 0000000000..e539402646
--- /dev/null
+++ b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth/0004-cmake=
-keep-the-sndfile-features-given-when-cross-com.patch
@@ -0,0 +1,45 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Markus Volk <f_l_k@t-online.de>
+Date: Tue, 22 Dec 2026 00:07:29 +0100
+Subject: [PATCH] cmake: keep the sndfile features given when cross-compi=
ling
+
+FindSndFileLegacy cannot run its test programs when cross-compiling, so
+it sets SndFile_WITH_EXTERNAL_LIBS and SndFile_WITH_MPEG to FALSE. SF3
+support is then disabled even though libsndfile has Ogg/Vorbis support,
+and a cross build has no way to say otherwise: values given on the
+command line are overwritten.
+
+Set the two variables to FALSE only when they are not defined, so that a
+cross build can pass what libsndfile was built with. Say so in the statu=
s
+message, and separate its sentences with spaces.
+
+Upstream-Status: Backport [https://github.com/FluidSynth/fluidsynth/comm=
it/e007fbf1b7d6db09c827a1cc1fb9039d3a2783a7]
+
+Signed-off-by: Markus Volk <f_l_k@t-online.de>
+---
+ cmake_admin/FindSndFileLegacy.cmake | 11 ++++++++---
+ 1 file changed, 8 insertions(+), 3 deletions(-)
+
+diff --git a/cmake_admin/FindSndFileLegacy.cmake b/cmake_admin/FindSndFi=
leLegacy.cmake
+index 8ddda77..909f57a 100644
+--- a/cmake_admin/FindSndFileLegacy.cmake
++++ b/cmake_admin/FindSndFileLegacy.cmake
+@@ -139,10 +139,15 @@ int main() {
+     message(
+       STATUS
+         "Cross-compiling without pkg-config - cannot check for external=
 sndfile libraries."
+-        "If you have the upstream CMake config set CMAKE_FIND_PACKAGE_P=
REFER_CONFIG to true for accurate results."
++        " If you have the upstream CMake config set CMAKE_FIND_PACKAGE_=
PREFER_CONFIG to true for accurate results."
++        " Otherwise set SndFile_WITH_EXTERNAL_LIBS and SndFile_WITH_MPE=
G to what sndfile was built with."
+     )
+-    set(SndFile_WITH_EXTERNAL_LIBS FALSE)
+-    set(SndFile_WITH_MPEG FALSE)
++    if(NOT DEFINED SndFile_WITH_EXTERNAL_LIBS)
++      set(SndFile_WITH_EXTERNAL_LIBS FALSE)
++    endif()
++    if(NOT DEFINED SndFile_WITH_MPEG)
++      set(SndFile_WITH_MPEG FALSE)
++    endif()
+   endif()
+ endif()
+=20
diff --git a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6=
.4.bb b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
index 06437050a8..d679feb063 100644
--- a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
+++ b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
@@ -19,6 +19,7 @@ SRC_URI =3D " \
     git://github.com/Signalsmith-Audio/dsp.git;name=3Dsignalsmith-dsp;su=
bdir=3D${S}/signalsmith-deps/dsp;protocol=3Dhttps;nobranch=3D1 \
     git://github.com/Signalsmith-Audio/hilbert-iir.git;name=3Dsignalsmit=
h-hilbert;subdir=3D${S}/signalsmith-deps/hilbert;protocol=3Dhttps;nobranc=
h=3D1 \
     file://0003-Use-ARM-NEON-accelaration-for-float-multithreaded-se.pat=
ch \
+    file://0004-cmake-keep-the-sndfile-features-given-when-cross-com.pat=
ch \
 "
 SRCREV_FORMAT =3D "fluidsynth"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+(\.\d+)+)$"
@@ -52,6 +53,6 @@ PACKAGECONFIG[profiling] =3D "-Denable-profiling=3DON,-=
Denable-profiling=3DOFF"
 PACKAGECONFIG[pulseaudio] =3D "-Denable-pulseaudio=3DON,-Denable-pulseau=
dio=3DOFF,libpulse"
 PACKAGECONFIG[readline] =3D "-Denable-readline=3DON,-Denable-readline=3D=
OFF,readline"
 PACKAGECONFIG[sdl] =3D "-Denable-sdl3=3DON,-Denable-sdl3=3DOFF,libsdl3"
-PACKAGECONFIG[sndfile] =3D "-Denable-libsndfile=3DON,-Denable-libsndfile=
=3DOFF,libsndfile1"
+PACKAGECONFIG[sndfile] =3D "-Denable-libsndfile=3DON -DSndFile_WITH_EXTE=
RNAL_LIBS=3DON,-Denable-libsndfile=3DOFF,libsndfile1"
 PACKAGECONFIG[systemd] =3D "-Denable-systemd=3DON,-Denable-systemd=3DOFF=
,systemd"
=20
--=20
2.56.1

