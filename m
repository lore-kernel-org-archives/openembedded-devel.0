Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36144.1796056348461715551
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Mt8H/9KR;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-14394530ec6so5758655c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056348; x=1796661148; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ef4nmtAwFaSRmf05iclTmdbiPyY67UABkorEKNtx9o=;
        b=Mt8H/9KRk/fNTgKonMt8ZOj1aRaDi+smsGwZrCdIAQxdpyoGF25lKK5xrZ1CUioxWM
         FNryIpdBFykVxuA1HL66yIF3Knjjbu5fwvXgoqfBNUbf8yAY08xZAy4l7Ei75XsnZHPO
         ikKMRPunOm9xhbBv+S1l2QcFSecmz0aynVi+WHQlLRoRWsypEYzEEeypfMjDNN501ODK
         7vdHbNMdVrUdhpS7S0Odp7hz7Cuv4kZI1t43vZshWPjY3Rey2v08rL0FAk20V7ppo9wF
         tjiCFLZgLV4wdWC/UfGQ2C6Lir34LmmBJs2clTOL7Ql0XCoA/PGKe0mjPkEY0FCqD+ea
         8KYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056348; x=1796661148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ef4nmtAwFaSRmf05iclTmdbiPyY67UABkorEKNtx9o=;
        b=tGyURrwpOSPDeh3aC2FGnHZvB48Wbo+cd9niEAfticocy62bPqVwB3XzuBZM32ACdu
         a0ZwP2swEW/b7fb3GKyNB07LMU1zJ0WY+EkUMVqkHBodLpoUKWn6EttOK/bhgoP5CX0s
         9ad+yz9wJreApO6s6tkw37PI38y07d+5wi4cz/VaoE+b3NJVQ9xVplLFg8icFqmA2iIX
         zDG4pd4ylBlCyCqMUNxJDVAx3r4MohHXJieyIF1D/G99zTE0aVdsvu0pZ6dt/qcMYtbR
         TZV6w4xW2VbnwOvKbUZ5+KS+N1Xm06WzbmCu11CwE9E+75oiFn9aVNdTBgSMNlM73cei
         v08g==
X-Gm-Message-State: APuU4Z+lvrf+R+MBS2nqkldsQMBj+FVBqlpb8w0vtjz53uVa2nOQt3v3
	MW8wdFLMnXWQRMqcliyyS5DneK11CvNO0pKdqt5ayQlFSO8KZrAp9TgJ1ORziY43
X-Gm-Gg: AZFdTZdkFJBDNZ3kluzmhcJI4K9hVLhrV1XT/lHo1Z6J9lMNTCEd9N28rTXl0sEZZbQ
	fS6pwlWsaM/G+gaE6jboilY8THQOuzuJ5lWPpKOT5hu2AQM21AOaX2uvF1ltIvIzuji9GoS3Ynk
	KD532ugV3KEqY7SUacRrzOHK+u03aoTB1r0hYzyJ7P9BUyaeySPzJhjGLtq3k6Rz7QQ6QmjNFkJ
	D8LCci7nnk8bC7FvoVnhE1SiXimgFAYvXEZTH4s5E83UZCmawapNtfOn3Nn/HStqVqNmWv90mzj
	mMSHRTyrIIJ+C7IQT+0qaO0XhQR01xLlPcwawsVJDoBNt2qSbtSp78TqPKw41mzE4pMDZb9riQz
	myTjURA3O8Acor65whs4KOe/uSrslynlY7bum8BNvB906fgzF3RJCOPgQLSbdcKZ47+a0CJL+dS
	2QpjRVdfNWCvML/aeg5e0kBAb9kIRHC71VfisAaXic/bbHij11rT2bwhxzcRXZ6Q72Tn9xwS32Z
	lcKv2Qntirh1T00UiYloAZZ+wsb0H6yqnZkg9o6rDfmH6j81rmnrGKWt5zPiL+NgZjwVU1mzCY4
	uUQ2HfelspDv2owCfP1JL3stgw7eRHm2QazkCThes/s5Qz+DODc7IxgdOIBFvL9hPu7vTAb1fWB
	WnfIkxQTH0VulrVWJzR+/a7afifPTRnzA5HvhN6wZUF3WnKtY1ucAM5WGgRfV+g7hS0JLzNTw9y
	6W58oDmBETYQSyTywO5Z1MKGR3JMCnokiJfB+mJ5hr1JZOX0V7Ac0J6taZxhrOJn2Yl3OMNWGCD
	I0tbgZDqPGZseWxHuuDCnkpIOXMrQaPw1bPxpvW0tFG3YAYMJfFXyhx8Q8XJ61QOOGvvVELDxrh
	NZwT
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id 5a478bee46e88-386b827e2ffmr24434929eec.34.1796056347743;
        Mon, 30 Nov 2026 08:32:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 5/6] mpd: Upgrade 0.24.20 -> 0.25
Date: Mon, 30 Nov 2026 08:32:17 -0800
Message-ID: <20261130163218.1629289-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133561
Content-Type: text/plain; charset="utf-8"

- Protocol: "window" for "list", new "stringnormalization" command,
  detailed seek errors, cover.jxl album art, "RealUri" song property and
  a limit on filter expression nesting depth.
- Decoders: faad seeking and float output, DSD1024 in dsf, FluidSynth
  "settings", and new psgplay and vgmstream plugins.
- Outputs: ALSA hardware pause, PipeWire reconnect_stream and
  close_on_pause, buffered audio kept on pause for PipeWire and Pulse,
  and a new tinyalsa plugin.
- New DiscSubtitle and ReleaseType tags, $XDG_DATA_HOME/$XDG_STATE_HOME,
  netmasks in host_permissions and a systemd idle inhibitor option.
- Switches to C++23 and requires Meson 1.2.

The mms input plugin was removed upstream; drop its PACKAGECONFIG and
the default entry.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../musicpd/{mpd_0.24.20.bb =3D> mpd_0.25.bb}                  | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.24.20.bb =3D> mpd=
_0.25.bb} (96%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.24.20.bb b/me=
ta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb
similarity index 96%
rename from meta-multimedia/recipes-multimedia/musicpd/mpd_0.24.20.bb
rename to meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb
index 30bdd0577c..0074a8b542 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/mpd_0.24.20.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/mpd_0.25.bb
@@ -21,7 +21,7 @@ DEPENDS +=3D " \
 SRC_URI =3D "git://github.com/MusicPlayerDaemon/MPD;branch=3Dmaster;protoc=
ol=3Dhttps;tag=3Dv${PV} \
            file://mpd.conf.in \
            "
-SRCREV =3D "a4743b29471ce6624100dad5a76929ffa1cb18e9"
+SRCREV =3D "e411a30052b1417523f8d9032ac9a69596ed098b"
=20
=20
 EXTRA_OEMESON +=3D "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', '-D=
systemd=3Denabled -Dsystemd_system_unit_dir=3D${systemd_system_unitdir} -Ds=
ystemd_user_unit_dir=3D${systemd_user_unitdir}', '-Dsystemd=3Ddisabled', d)=
} \
@@ -36,7 +36,7 @@ PACKAGECONFIG ??=3D "${@bb.utils.contains("LICENSE_FLAGS_=
ACCEPTED", "commercial",
                    ${@bb.utils.contains("LICENSE_FLAGS_ACCEPTED", "commerc=
ial", "ffmpeg aac", "", d)} \
                    fifo flac fluidsynth iso9660 \
                    jack libsamplerate httpd \
-                   mms mpg123 modplug sndfile \
+                   mpg123 modplug sndfile \
                    upnp openal opus oss recorder \
                    vorbis wavpack zlib"
=20
@@ -58,7 +58,6 @@ PACKAGECONFIG[jack] =3D "-Djack=3Denabled,-Djack=3Ddisabl=
ed,jack"
 PACKAGECONFIG[lame] =3D "-Dlame=3Denabled,-Dlame=3Ddisabled,lame"
 PACKAGECONFIG[libsamplerate] =3D "-Dlibsamplerate=3Denabled,-Dlibsamplerat=
e=3Ddisabled,libsamplerate0"
 PACKAGECONFIG[mad] =3D "-Dmad=3Denabled,-Dmad=3Ddisabled,libmad"
-PACKAGECONFIG[mms] =3D "-Dmms=3Denabled,-Dmms=3Ddisabled,libmms"
 PACKAGECONFIG[modplug] =3D "-Dmodplug=3Denabled,-Dmodplug=3Ddisabled,libmo=
dplug"
 PACKAGECONFIG[mpg123] =3D "-Dmpg123=3Denabled,-Dmpg123=3Ddisabled,mpg123"
 PACKAGECONFIG[openal] =3D "-Dopenal=3Denabled,-Dopenal=3Ddisabled,openal-s=
oft"
