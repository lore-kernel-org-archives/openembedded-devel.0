Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36140.1796056344082264259
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wT0FsLNc;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-14394530ec6so5758470c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056343; x=1796661143; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYkI0XIOZvUaIG0DB8H2KBu5dzSibhbp92NEW5ZuKuE=;
        b=wT0FsLNcGwjK28RkPBkGLyQhiv2zo0sbtRubUoX9EEKZ0ourFGTLCcIV/54nkJt8Do
         MnI3GbjUkFJ3XcRgD4qL1DoB//eB0bgYw5H9d+bltAokLk0OMn4R7WFr0ph56A3l+1ta
         x7n2qQBLbgriCmJCsIMukJzseG9jB4vszDsAL+B3yN17gZ0oYqKWtrgy+sxMPV1FWadq
         K/cOKyxxZvEVOdSB+B0P041LAYi+5+TP8IfaYdaluZxUFKjhPiD69Nc/HzfEU4/8eCWq
         LX6a0Rx3cu/MZ4sv9uRzmrTy/Z0scWtzmadLxAYGCPiFBsBRTAHZbz0nq1TKAAxiaX8o
         7MFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056343; x=1796661143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYkI0XIOZvUaIG0DB8H2KBu5dzSibhbp92NEW5ZuKuE=;
        b=INqgaQ8D03arsRqqR0Y2HmzrFEQem8z2ZspTdaBwD0jLTI7gjW6u5vwGOCvpNqdCgk
         ZYgkCadPhZdingMZC61hSc+B8sDqH0/6Z6R53MFMBFFK6ALQ+ivtkWz+y7D5C4tN60kN
         smEUlUSZE/BISMIV9D+DDH99RiTVMXpXnNB2PvJ/jPajOCabnH8IfxI8t/TVVp4H+6X6
         z3Efh+qxm2yilExSMkXqmVN7BpCfxf2qYXumbVuuIeJoE89DuKTjPN3nA9IO0iXA2yTO
         +kSgm1rEAswh4nTV6+jUkq3Rp5RQJNpwj1AWgjbzIOtQb13q6kB8I2R6OdDk2He8k70s
         NYvg==
X-Gm-Message-State: APuU4Z99EUPTlRqq1jCp89CLT2cWBAhI5elR/xk8GHSVfSUCdQtZdOjX
	l35MrErHdtNVqR+CUGur+5bAiHujV1/Dedqqkqw8rbuC23R9EJ18TgbEsiW7/aUB
X-Gm-Gg: AZFdTZddzrSanG8RoWR1CluZ63JNeYF0hxh322G9dyBVz+uN+6cZvKmI1KFzmgX9Dbp
	c8KjnE1FlGXjJTS5/g1kvyQqDUF4NnLdiTBh4gckFmj4x/3cHGDJBdKFL0toGFdNB+UoMGSuxOt
	MqQvs/TFYBnl7eTDxOVGTn9tgBIEK23i45eMY+ntOdt/vkAFtftArTg3Sr1Bo2e3dxMbUQ1ewp8
	aTX993qInLKxfNEICBP7VnNIin5pPsGbyKQx5RkAhCjcLjFvQDNDWZGcaCgz6VnGo/CbswOBULJ
	z2TNx2KOhPL3bykSU1/aQchBKyGHO+jZZidZBUkVp97injD2owwpN+S7d2Of+tqg6IABKD3NNi7
	c/tBmUGtAw4blDkqFjJIN4YH7xyPXRUs3TSkAAP8FSbN1p3PhpyYB/wJE/zyTjd18QgWTW/E8iw
	y6V7T/7xdiEL/Orp1Y53qXY8OHHdIEMuXmcsO4gmsIq+aCZ/YEsiYMyIF6Sebr7udTJMpTzU4LO
	6puQ+k8YzjfO967LDYrrfy9VK+I/cpbpajr/8quQaiGq4HxMv3lVUcxYUL+zwv/XOok2DEdd27s
	+MiyV7FRk3vfrEw8oiIg56ra09m+xvIt62rg8MNk33/siyDiC0sq6OhFgnofE8zZKttEudoXQgJ
	75Uy4rFmj4yG/ShFa4aTBWSJlIUbeG3VI4QYKTv1jFywodgotbLeGPwRHwjXNh73lqxbqPWUXSP
	uDDquKeMNUmQryNKC3Kax6wEXL6BXhFuuqjMGzO05+Sx/pMQdLemSs5ewPMkQ1yVcxSPCoZXjnm
	USn93tTOfXTFof9Rs4fmaY5ckscwk2Aby7ctX823bt7GM1OBjxwwEYNiCkGbA6mpABkheU7AJzp
	mPTk
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr34384164eec.24.1796056343379;
        Mon, 30 Nov 2026 08:32:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 1/6] aravis: upgrade 0.8.36 -> 0.8.37
Date: Mon, 30 Nov 2026 08:32:13 -0800
Message-ID: <20261130163218.1629289-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133557
Content-Type: text/plain; charset="utf-8"

- GStreamer plugin: chunk data as GstCustomMeta, a
  add-reference-timestamp-meta property, sparse stream support, setting
  features on a live pipeline, and an ArvBuffer recycling fix.
- GigE Vision: validate pending acknowledgements, use the loopback
  interface for local cameras, more legacy-endianness cameras.
- USB3 Vision: check libusb return values.
- arv-tool gains a force-ip command; monotonic time is used throughout.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../aravis/{aravis_0.8.36.bb =3D> aravis_0.8.37.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/aravis/{aravis_0.8.36.bb =3D> ar=
avis_0.8.37.bb} (94%)

diff --git a/meta-multimedia/recipes-multimedia/aravis/aravis_0.8.36.bb b/m=
eta-multimedia/recipes-multimedia/aravis/aravis_0.8.37.bb
similarity index 94%
rename from meta-multimedia/recipes-multimedia/aravis/aravis_0.8.36.bb
rename to meta-multimedia/recipes-multimedia/aravis/aravis_0.8.37.bb
index 5404e4c372..c89222987a 100644
--- a/meta-multimedia/recipes-multimedia/aravis/aravis_0.8.36.bb
+++ b/meta-multimedia/recipes-multimedia/aravis/aravis_0.8.37.bb
@@ -16,7 +16,7 @@ DEPENDS +=3D "\
 "
=20
 SRC_URI =3D "https://github.com/AravisProject/aravis/releases/download/${P=
V}/${BPN}-${PV}.tar.xz"
-SRC_URI[sha256sum] =3D "246deaa0042a387ff1bc00332d0fb80537ce14abde2c28d1a5=
4c91f17adc51bf"
+SRC_URI[sha256sum] =3D "231d22a63d3f8bcd0aa7868c05210b6ab532ea73a04c969fa8=
c9c643eff9a60c"
=20
 UPSTREAM_CHECK_URI =3D "https://github.com/AravisProject/aravis/releases"
 # odd minor versions are development releases
