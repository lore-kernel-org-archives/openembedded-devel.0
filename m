Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28557.1796028451150718000
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cuwyrFtM;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4843666b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028450; x=1796633250; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fqMqYVVX3wa7g+jUzhgxLw7Oj3BqAcF9xVGdVKZXlVo=;
        b=cuwyrFtMxusQuCzPe4xRTmqdZE2q1I5d3jAffqXRL75gy+qLQy0rqgh4n/Cxd2jd3L
         LEZf+ZwBfzBV5qoWjNx8pxGouYG/q6q1TZx1D16exUTdSuw7qms04SYjZoIFdEbHy7Ku
         jYI5+QNuWteS1S+fWS7Zee3o06voFdvwIsQJQ2LkTgNeX+icet2DmfBNvTCl2f2GC3P+
         KwgF6nGAFhdEilc3d16jUA8rHs1sOTN37hgjjQWmJc7LRm0Dq9Tl9z1P2Xjsb6sLyAqi
         0LgTrcxXOWoYZil2hLHBPN+IDXIwWtKNS/sdmNNvg1lTlpNasBrZyiH2imr5Jv1Oofeu
         zcyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028450; x=1796633250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fqMqYVVX3wa7g+jUzhgxLw7Oj3BqAcF9xVGdVKZXlVo=;
        b=c1YsD+PjCr0ySQbFyOH/XamctB+IR0QIFz1UJOrTchwqcPt/Knctzudcrd+/m3188Y
         ISIrCbSDoxZwqTCx80gDXU6g7k1l2WKszwItbuxsKH16yKEyI7UVgbTMI+ZATcmOfETA
         +znDhPCxmlDnyHGxorCON57aQK3Hzzg0VuxgVKew1aV11um7nj5Di7iXyRu8GPjabkQT
         hOnoGkPtYwKsTVUv8rnva0HWxPH63W2rVAl7sPZSuilNMrDi5kJt3sifjO0GuI9Oyw+6
         7GFdidPddklJ0X3UqD5lAr96+7f3ik7kKAdv655aPVyl253zICjyI3HEbtaMgnQ6a2QX
         tmzQ==
X-Gm-Message-State: APuU4Z+q5yfckNN1k50LbTLah+tx8dSnSbpfgPzBy39uCu2AxzF+bTiP
	rvENtVNfqn/XgP5EHZ4zVfdGbuKeoDz4TDycKpOLfjIdMBy09Vhcx7TtWgl9wduT
X-Gm-Gg: AZFdTZeW6+MeZQZK2FsZs0AaOfxW5Wq5rlwk3FZOb7zXf56CVbDhddGSYwFKO9hbpyz
	VaKSHEDJFnV7YxK5QsOGgWg/uMtC+QL7fxJyl7uAd7L947ejZFpSpPxOcnBiwZ49XoCfuMUe3dd
	MLtaDKgM1Y1g244C9+5k39YILqrriDaPtGj5E+9sZR94xYk4HIShdcBDORRwc0r9su/z78Ss/1d
	cV7jac/uU01Qx0vnBL3En0+mOPibv8ay6ODjKqvNTKLs/Gai1+ZPsBCNxATGB5tgFn47GnmvVLt
	ZDJAiQDXbtYdIR3XV9aj/uDhoR19vQOkQy4WDTB0WyJ06Y6j2OVmz3EwXZ5Fmn5FeYLuo64wZmS
	oH79DLDhLEEE32dg0fMfFn+q1512dDbz6di4TREg99mF5RkXQ4eBWwAwXa5WMN8Bu4L1cku/TeL
	uRvLae54vOWGbdx4UEnISvQwDp2DMyKkdfmN6W6IkR7Jm2peGFLmC9alToVkUJOloKYy0nvhoZV
	A23micinlhvQsXUhW9nyydE6HXsU4CsuPGjGX+3IkbovibnDNmjScaanBumws9nOYxz0fanGp8B
	i/Rm/rOXOmnaYtgmgcgw9enLJ1F/KCfvEI5cN7Tg/6R2kMyiIjYx5LpRxa7TLF8N1eLyINLFX9b
	Ers4IDJmTrWf56IquYezL1Uj+LpS4Wun5tsyDFrpRdGjEkDx6besofPSU0wS1WsLfHIKWPFb4eS
	YqGgjJ0NaOkY57/ahs+99I1lsbHZ3oA2Sp4wctUUc1Q9i2ogJgTRZ0ucm3xyulMEJqPxonAi1+x
	INvC6Ifse+tjWK17VLOEggeXkMUNLPI9BxzTEnZrCww5doSbuJ7Yrd21pq6aWhTfvD4slwKxDH9
	6tNOuSXAK/1anWOaegroP3AvCg==
X-Received: by 2002:a05:6a00:3c92:b0:89e:cfbb:e8af with SMTP id d2e1a72fcca58-8c8792a49a2mr28024485b3a.6.1796028450465;
        Mon, 30 Nov 2026 00:47:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 43/72] yavta: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:14 -0800
Message-ID: <20261130084643.1500716-44-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133480
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 3bf1c3bfc25a (2026-02-12) to a6bb840d777a (2026-11-05), 2 =
commits.

The repository moved to git.ideasonboard.com/camera/yavta; the old
URL only redirects over HTTP, which the git fetcher cannot clone.

Adds 12-bit packed and 14-bit unpacked/packed bayer formats.

License-Update: COPYING.GPL replaced with the current GPL-2.0 text from
gnu.org (whitespace and FSF address); the license is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb b/meta-oe/rec=
ipes-multimedia/v4l2apps/yavta_git.bb
index 03d3303bc9..49d0fb5ad5 100644
--- a/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb
+++ b/meta-oe/recipes-multimedia/v4l2apps/yavta_git.bb
@@ -1,10 +1,10 @@
 SUMMARY =3D "Yet Another V4L2 Test Application"
 LICENSE =3D "GPL-2.0-only"
-LIC_FILES_CHKSUM =3D "file://COPYING.GPL;md5=3D751419260aa954499f7abaabaa8=
82bbe"
+LIC_FILES_CHKSUM =3D "file://COPYING.GPL;md5=3D570a9b3749dd0463a1778803b12=
a6dce"
=20
-SRC_URI =3D "git://git.ideasonboard.org/yavta.git;branch=3Dmaster;protocol=
=3Dhttps \
+SRC_URI =3D "git://git.ideasonboard.com/camera/yavta.git;branch=3Dmaster;p=
rotocol=3Dhttps \
           "
-SRCREV =3D "3bf1c3bfc25a780dda8333653b80932cb1e422a8"
+SRCREV =3D "a6bb840d777a9a5aacce98112251aebd1b3e11f2"
=20
 PV =3D "0.0"
=20
