Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28533.1796028418719654895
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qNUH+Cn3;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so4824507b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028418; x=1796633218; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeHJx6Iuxx/Chczg+YZMAGG7xS/Oh2y1BQnEJoaGFAE=;
        b=qNUH+Cn3a9xB/xeOPopQ+CQfygW2wTH+nEvgcl78Dl0G5JyBqpYLRdTopJS2Lnis9R
         1DO6SvfC60n2Y5EdRtM1d60VWlKTz6yYTUtJ2oJoYSoD9ikT0fn0MsL2dtBcTCQC/MjT
         Ci9xCkFerp9p63IqUkngwCCLMz26g+vgzZDaxAiz6ZKxav3vPAoy965coBLkwOvnV3OW
         X3hx+RdA4RnZD77s4eBZCC6tmbAt5RWeBKQE9Q2yItwE9jDC5gfOsayov6oZe0E767mG
         qqs6X9394tMo7kc1UYielvmq28glRP/0zF23N5wWWKF7QchvB9uaXlVBfoX7LzxwaLWl
         ZDVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028418; x=1796633218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qeHJx6Iuxx/Chczg+YZMAGG7xS/Oh2y1BQnEJoaGFAE=;
        b=Meq4etWeE/fg2kaKdG4jGl3TyUYX+qTzyVFRGq13ZHz/tA18eCiS9ZBc3sjpJqiJYZ
         7DNHDHKGqPPtvRKDO+goAJWdUrUNUO3EVSqJ0e97Egb32tlEFQBmIWnr6ZC93XR/HsIs
         VUK0qKxOHV3jO4tSkYYChY2+6rWVoMA+CeYV0AkcO8dRs0Ado3cqz4eM5/R9/5FJIpgv
         m58kHuNIqpAGETKlmLCoPTU+QFySkmV3fHaOKRcgm99t67SkC3L5/ffA0dOKhVd9wnX3
         4Tgv5CS7Q4+qsVUIXfOgLyeiLR4TVxX3xBAxwGYXnPwfX2u7TPfA0vLyuWlgUaO1drRv
         LlDg==
X-Gm-Message-State: APuU4Z+2lyJ5g2lE3IYipHKueuTlcPcA9u8ueoG+igGbHvloWiozDf0R
	4icItFuKpwIcccgpdkqTHCW7Sg7f6fgMcaFpXaMXTIcnnSoghlM21HShPiuXpMyS
X-Gm-Gg: AZFdTZcxztZwvjLv+PcmZoYYrfUIMX17cB6sMDpiryHZeVoqyIfSrXK2MfJakSzS8Yt
	oVFAqlxhCBiyN4P28LBWQwkQa2dg5hpUXws5se9TpIUAEXhZVwf0vsmo6GbXZDwrWlbxBb/7H5A
	cIwBqTpAld17+DngmtSxUK+R6Biw2YZG5YK+0EjK38zWFDE786voWnurfSIWr9qHeX+Omu+9UEx
	mVpdM7Yyu6xN7fW1NegWpAnyhellHGvJ8KmVy3BCUwtp6nsq4oTge1uY5L7ouO7xVso7EqDy9Dx
	I+3VDv6rWJGKTM9WVaMZonBACvaq8XkaTt3KYXYmcKwrWwTynhjSbmFQHfEzUi/fDYuOkcqiWZL
	7J7mbld2bL257hTXoRtR6cW2r/H4FD2hq+bwe5/zp+rG1259afEsd/A+JJtFsULfShX+SM7vgZz
	W/LyQrooyvZwQolHFQM+mIjIsRbY1YrWujZY6Kd2fxx1H0Hy58ulUv2Zx/iVgSqexhp3qEkNhWL
	rpi2jBG7z4eXtSGowk602opvQoOkujuIehF8o5ZcIpaeKAffTLcgUCjWA+CaQ+sPus4vOnWH13v
	3leDXqbrUYGGNw+XbgSIlcrUlZiTYqPaMHf9COeGgF8rI+zJVjodzw/4X/l1LUefh3xr+HrI4d8
	tRhjlcMMtH6Ebvgq983F7cJu3CQyg7y5qL/ZcdndwHIqFOBi8uup+V1b7DM5Qh7JNEy9H77lZQm
	jSHnlPgZdmW4egaUj6FR7hRHt1tfehSc3NrVTLSJbSuFhecuyA8bVjVO2zxnaPuGk1s7KwAH9RY
	1BGvy9MW8QG//zG/7TW8yZ+AaEDBOJscfqA8nwJ86RRMkNWrx++7ftYAr+cDF0YRWIoaJZoK7hS
	Vk1z
X-Received: by 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr31992987b3a.55.1796028417961;
        Mon, 30 Nov 2026 00:46:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 11/72] gphoto2: Fix upstream version check
Date: Mon, 30 Nov 2026 00:45:42 -0800
Message-ID: <20261130084643.1500716-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133448
Content-Type: text/plain; charset="utf-8"

The SourceForge files page also links to /libgphoto/2.5.34/, which the
unanchored regex matched as gphoto2 2.5.34. Anchor it to /gphoto/.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/gphoto2/gphoto2_2.5.32.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/gphoto2/gphoto2_2.5.32.bb b/meta-oe/r=
ecipes-graphics/gphoto2/gphoto2_2.5.32.bb
index 0d313af902..9ee1459f53 100644
--- a/meta-oe/recipes-graphics/gphoto2/gphoto2_2.5.32.bb
+++ b/meta-oe/recipes-graphics/gphoto2/gphoto2_2.5.32.bb
@@ -15,7 +15,7 @@ SRC_URI[gphoto2.sha256sum] =3D "4e379a0f12f72b49ee5ee2283=
ffd806b5d12d099939d75197a
=20
 # Tarballs live in per-version subdirectories, the top level listing has n=
o filenames
 UPSTREAM_CHECK_URI =3D "https://sourceforge.net/projects/gphoto/files/gpho=
to/"
-UPSTREAM_CHECK_REGEX =3D "gphoto/(?P<pver>\d+(\.\d+)+)/"
+UPSTREAM_CHECK_REGEX =3D "/gphoto/(?P<pver>\d+(\.\d+)+)/"
=20
 inherit autotools pkgconfig gettext
=20
