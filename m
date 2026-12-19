Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10273.1797657078903638709
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wZFjd4yZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so3262841eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657078; x=1798261878; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=42KdktkQXweMZtumYteMExuUE/IntaGTudzMNwCP9yo=;
        b=wZFjd4yZ8wwQWzsNaxl3BuoUB7GaPLi9SRwGLC+ikvt65FpEtyJ9aU63EkkWiHbCOU
         kRSkI2tBJI+vqa+QRZMCurHOzgKwgNrfk3Cu0M89D0mp4z4r20mxMqQaxubmO38pJko8
         Twc9yeN0akNwEiZzh4yi49A69ivUADkndFVE6qkbImUd4LhwS4s/rGnRhd4rNQ3UuvDB
         AmMjmuz2PS83A3gh5Qxa6xitoUUyjUmBt/VwUZQkFPtV8WzxEQu7RsSHrEUJab+5Vq+2
         7LzX0o3ZWKArRCVAh61xUPSJ1SajamdQLlnBPAMxCDb7bEqvKJ0RjeNsBoDyOYUpPHna
         Sflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657078; x=1798261878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42KdktkQXweMZtumYteMExuUE/IntaGTudzMNwCP9yo=;
        b=a+tQijsfKoJTyHCVZh1QOoXfllZ1d2v6rDgKNYVwKFawq7eyh8nFBpRiDFaw7qdqoJ
         xmqMj9jAp2k1gjhFJ9gZTMLntOATdvhgDNe0U4vli0/3Rgq2ug+dtMLgdn+sTMcwelcq
         PHI8JEsb2Ic8IQbROOswN/aRn2q2jZepvXbGL/XOYWzU5gyHTPGgBW6y6DFWJ29aRv0e
         nJzZGkMhudKecobTxIou3m652Wb5tyl0ZXvURBqO0hVpw7E90kVzeAGUKOqbmpw1szRa
         cmtAVV29UNyOYA5UlNn+BAOaoAXP5crptt47hSbM9iP8yo/0WaVu1jnaINZfQb7wbHkA
         T9ug==
X-Gm-Message-State: AB4q+uH+hD7pka9/cmHjlsoDo4ArCu+fzLPvar6+7nOuwXMrCg3vfOVL
	U/Fqz0KQmzey0JWTdReW8VYmbudllxuoxIlGzWkYM/25t0qAxIyWbnm9Q9nir/01WXI=
X-Gm-Gg: AZFdTZdzc3CbNkWPfmCXItB8dWEZ5HI7iZchGrbYJy9+S4+M9KwluMde6Xv4zbjTt06
	MC7AGGzz1Kdg+pWSw3jVDtxA4DXT6uWw+GXkEpN1PXEk8FEngtPaw0AZ+Wqk7zoA2pDRQ+RVCtg
	3v/bdVuVcq4ZdzRFr5GDXb3nQYfHdgfi6PDTThTg8kuK8Wa0w/pcWhnJ1qBI8cUU7zrduZjxQNs
	RCCz2+1oJQ9z0xxruYMUjiDUar3Xa1ik8NPfZAoDjwA+OM3/E4pFfuDuSQ36phJyyjZDhk6bVtj
	W0x6ZV1IOYqRhTkE4DWRTxa6DWwofWbPKIW9zHUE36WBn7sNe3u9KIhlciIt3MDeAPkGM6Yyi0H
	Hmx5mcNdLqFIymQF7hM1rRXvRRkkSWenaF6YnuwHoULqsPdmTu0uc/OoEHlWIXZd9cmtJSmNhpN
	L+Drc1DFE5Uhi9JonJV+8zOPSgTmJFdDcgRLy8dr2CjzGPsRIFHNsLViCvDSuDMbxmKyNbQ9+Ed
	mzSRqV029Mp0sQ9MC0G6IPKZPODV4PNDBD+msmnixD6WtLKTmIPq8JE/uWDXZWDf7HYjg+udZoh
	P08qchIwFxNiP91gJoCGVwSWZZzHyFGiduBGkdR1iVk8ySE+LMmBqwKfJHE+O9dXm3fwGO0cqXs
	L607mW9P8s7vmsGTUn0ayohg1651liSWV1aCT9FbjV+ZLTUa8Fd2LOtAmlmQsrJAegq6yAyxEGW
	ijir24xXwrARz8Emg+ci/Djft1VPDkg1SR8HTcAZtJhbSqx5k3qwBy7fquEg1iB228SrO6+tRjx
	DQjkZQiQCmwExap//Ku6DTrHMNtok6wrY5s6Nqg6/gPDtSJzFoAOHMfKVThzBp+SRPXqTCvacfo
	lttVkuqE674OBjo4mfvG/V2XBg==
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr1236988eec.31.1797657078155;
        Fri, 18 Dec 2026 21:11:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm2270480eec.21.2026.12.18.21.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-filesystems][PATCH] ntfs-3g-ntfsprogs: Upgrade 2026.11.30 -> 2026.12.17
Date: Fri, 18 Dec 2026 21:11:15 -0800
Message-ID: <20261219051116.75040-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134643
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- compress.c: fix two regressions from the implicit truncation fix
  (reading compressed clusters) and undefined behaviour in
  ntfs_compressed_close.
- lowntfs-3g: possible use of an uninitialized value in
  ntfs_fuse_read, nonnegative result on getxattr errors.
- Missing malloc checks in security.c, byteswap fixes for signed
  types in several tools.
- New FS_IOC_[GET|SET]FLAGS and FS_IOC_[GET|SET]FSLABEL ioctls.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-ntfsprogs_2026.11.30.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntfsprogs_2026.11.30.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} (97%)

diff --git a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
similarity index 97%
rename from meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
rename to meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
index f29ef108d3..20b06174d7 100644
--- a/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.11.30.bb
+++ b/meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/ntfs-3g-ntfsprogs_2026.12.17.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=59530bdf33659b29e73d4adb9f9f6552 \
 SRC_URI = "git://github.com/tuxera/ntfs-3g;protocol=https;nobranch=1;tag=${PV} \
            file://0001-libntfs-3g-Makefile.am-fix-install-failed-while-host.patch \
            "
-SRCREV = "76c5f3de5103c50889c7ad1709bb423139489eba"
+SRCREV = "54f904ce9ac2abcbc357bc67cebc9eb521f34279"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
