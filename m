Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36358.1796056369470967584
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xzzVijaC;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so16149057c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056369; x=1796661169; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oG8ouWD0DXglcWVCzOZBjzAA1jGc/YoII4+BqS5+AoA=;
        b=xzzVijaCB6pF/PkFTeJErC7ymSfYgmeulosD4cScZxVBi7+7oswDkGw7099mwXhffo
         nk/iENbwWMNkQ/crmpqg13a4OIDirK4kl1G7u+vgLMa21ByD+MNSrtWdIdMP5yQwo3gW
         AsM4gdyrIfmo6AlTdwyCwyoTtXQ9CuKSxbQsnNnHiPoTXI5m4OzAkk6zxF4qtvoGIlwd
         Qh6Dkg9jwI3KjcmHU2EiEERaSTH3/r4phHAYaZHYgN/RjlN6oZSpX1f4F3uzfSwFVqJS
         OFrxnFW4JnQBNMRo4sCg9gbiXL4U9h+0+Z8VxvRrkFXHFs1iH6ZJNAKWXD5JY0lOGerZ
         KcAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056369; x=1796661169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oG8ouWD0DXglcWVCzOZBjzAA1jGc/YoII4+BqS5+AoA=;
        b=SWcw54BUCKheKhZwWMBagFArhEK9B1sa7r8qxhCQMoGezF8n/0eSNL65n5miopKDFK
         9d0HK0b1QKZkNNoGKqqgmEyOHYryEtyONCzhMiZy6d4kNI9p0wWOkpsdgWYXFfTtlnQl
         kL+sCfoM5WoeWOufnKxEmaR7M6UN3MB5AWM5KR0kvdCDGHl3s7j06kKla/6hkkKff1Xn
         Qda242fKYw1RSIwSi6hMqEtI+NbzGgwAHrwGuQdpA1HV7HSJ7+w/gzSApOuibFRYKAx6
         cc/G09OGwpBAPHCgyPOa/J5KpI5NFsEeAL97CPDNa9xm7L9E/TT70cVpnkYXlyIZAlc6
         ppJA==
X-Gm-Message-State: APuU4Z/nGFZtgX81PBiVzhO5YIjCJLQ1IbIC9hcJKP9TO5kDCY6wJygO
	RUrj/rxDDQOhSdGx2GTeT0L0ICtEUx1iHPgVw5qwm8Fx01cxZdtacHiJuqtCDIYc
X-Gm-Gg: AZFdTZfWdcd9h8PEFUHTL9tTJrCh7O4WfI9AtMsE87ePbx4Iht4kn8MkuMyQWkgYLbQ
	H7h0wuvgqQgbKIPv+GwfF/UsXPdgKlnw1K1QlJ7ZiGbk+VQkHvZNbQ/ms/iMoxIoY/pV6zgH+kE
	xiktBK7T15L5Ig+xm3etmUd8PkFWByLlgdVJ5Azz61nDJEkRkjfanbyUHBMbtHJZGTT4+lQSR+J
	RtvEgJ7hNFLinBC3CxJaWadu+oKU0e36K9APGW3tG1QF1oxZQJS3fNNS/CDZivbe7G1O1zz3ly+
	XZNHBhTyB8HCwMn4H2KwpubCNLVTH5ZMooCrYX2s7WXN1AgW0414IfWS36i9xVxa5I9CxaH/TCO
	ioMg2SdIN85gud3ARfWb8fykGQTAqJbT/1qqoQ/q+OogGgNy9fNtUOnovKS54KgcG4tcRSmZqV4
	hzJR6Mxu17RlMIL3m7gLRec8VjGzgkrcg70P2wyvmU82a6sJ0SyjUZTHbML7o9xJZUBXrwMp3fL
	GHP1dsY3+4xEazQK1+AyWeYL3LDUAbDMIljAHVCo8Zp7noCJE3inL3ztURobaWGlziLRhZWjoLf
	Ffny29MnC16S1LzlHMf6M04TKCOdjP29Wm428vzgoJi/5xlzV6RcSapvTUM939TnJiQstNNZ/zk
	/MupyYJRaK9N23AuiBLcHTPBdcCDNt04+Bu7lsXVxJhoaaSky8g3H6YRjW5wWofZuh+Tp7tpf/d
	na60CS2f4bp2r1vsfHNKqjMFpCCKP3AYJLMRBkhmE/7p1WTc1pu1IzphUMBh1IIeuEKGABSyL3n
	wjGr0O0dWf1Y+ArL/0j1uP+zaPDK7ePKHSvXPKwJTVfgwJN6aCfydTTs4DWLOxTzeE5O5yL3N+j
	E67dYgtDUmP3KQKp39f/Inp+PA==
X-Received: by 2002:a05:7022:1583:b0:16e:c820:b20d with SMTP id a92af1059eb24-1b5567b2204mr35042509c88.5.1796056368596;
        Mon, 30 Nov 2026 08:32:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm96878070c88.5.2026.11.30.08.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-filesystems][PATCH] ntfs-3g-ntfsprogs: Upgrade 2026.9.28 -> 2026.11.23
Date: Mon, 30 Nov 2026 08:32:45 -0800
Message-ID: <20261130163245.1629613-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133568
Content-Type: text/plain; charset="utf-8"

Security release: validates attribute list entries, MFT record header
areas and mapping pair run lengths, among other fixes for security and
non-security bugs; fixes many compiler warnings and supports recent
libfuse versions.

The release tag is not on the edge branch (or any other branch) yet, so
fetch it with nobranch=3D1.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ntfsprogs_2026.9.28.bb =3D> ntfs-3g-ntfsprogs_2026.11.23.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntf=
sprogs_2026.9.28.bb =3D> ntfs-3g-ntfsprogs_2026.11.23.bb} (92%)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g=
-ntfsprogs_2026.9.28.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfs=
progs/ntfs-3g-ntfsprogs_2026.11.23.bb
similarity index 92%
rename from meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-=
ntfsprogs_2026.9.28.bb
rename to meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-nt=
fsprogs_2026.11.23.bb
index 795afa3b6b..ec4b8e8919 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfspr=
ogs_2026.9.28.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfspr=
ogs_2026.11.23.bb
@@ -6,10 +6,10 @@ LICENSE =3D "GPL-2.0-only AND LGPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D59530bdf33659b29e73d4adb9f9f655=
2 \
                     file://COPYING.LIB;md5=3Df30a9716ef3762e3467a2f62bf790=
f0a"
=20
-SRC_URI =3D "git://github.com/tuxera/ntfs-3g;protocol=3Dhttps;branch=3Dedg=
e;tag=3D${PV} \
+SRC_URI =3D "git://github.com/tuxera/ntfs-3g;protocol=3Dhttps;nobranch=3D1=
;tag=3D${PV} \
            file://0001-libntfs-3g-Makefile.am-fix-install-failed-while-hos=
t.patch \
            "
-SRCREV =3D "7f0f841fc52cf719106c5c93bafe465004e36816"
+SRCREV =3D "a0cd6f5ade9a496caa967f748ad75f7fa99323b5"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "(?P<pver>\d+(\.\d+)+)"
=20
