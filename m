Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34386.1798721613642847492
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0yAN78Xb;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso14712432eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721613; x=1799326413; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NErcA12nx3MZqFZygOTuZ0jYZlp4CZk5rKfq7jy7bWY=;
        b=0yAN78XbtbS0YxdCaYzW8NIffbCmJwt3DcB2QLzesgpF2xspKZFXZ4jZuQ1elNYBcR
         CMAz0l+jWo92KmD5IxIQizzBlPjT6t8RnlVXZ3YfVCetdniTuxZ+oG6TqoObBgqN4RF5
         AanNdyj77YCjC7AmHRkHx+syXuZv5/EiqxfR3mZ8iLFqebw2S098QUXIkebcLf5uplkl
         WOPLU/BZb7A5j9aXBU2TLd8bl5jVBXe9JHOKiVcdwxBs0WEtq6WFHjByGOwoBFLnWMB2
         l/pWkHrK/Mm2M1xtAnjpmVw+EoiDL/MTasEYS6XDpFS9nX7z8rN/96Rzj3NPbCrpC3MF
         os4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721613; x=1799326413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NErcA12nx3MZqFZygOTuZ0jYZlp4CZk5rKfq7jy7bWY=;
        b=ZA+64hSOi0aoMVVTRJZPnZo/CmUkPZ84Xa8ey4QL+XKS6/iNvnjXMoMSw6zZSWq4Rr
         5518zIjQlG8o85FWUHNe2uWyHvlG4xBr203pWp5lBWXyzu9/+ZX76Jhphh7FSHafKwv7
         kvAj48goJ4o4BRlDHost9hCBU9y3Zc8MCBtqcj89QwRgTjsO56aCBOCNW07lWvefofUR
         kQUYrnpdhp0jgP8DxLRd3/KJem06miaRdT1Vnj53daEI20aMmLovXyT7gdPUhffLiBl2
         01ksStaxJ3u5+AWTcobinmgcOyuFNGcOx245rDvecJNaf19KReOZGB1DlGZsQxBLY1Ve
         00gg==
X-Gm-Message-State: AB4q+uEJQSpHVRozlMOMV3mNslHC+NvYS7dyv+n8lML23xaJgoUhBkIT
	xw1+ldQE2x7QLgifbphphKl/rkT2cJgojdx2iSRZY5uuO/nbjPZIqG5eVGrjadDS3lc=
X-Gm-Gg: AZFdTZfUkcdOTbYrWDbwo3pgvhR+pqNr4lgcMSIzddiglaylNtf3SGv4CEZkMHu4ydQ
	GIMCGGWS5jcdFABDk39YwbeEivnBikTsiPn8sTeIBhb5N58qukIDeOS+7EkGVoRIcRMpHx0HLgO
	aA57x7tU/Ji+CUnAsL/zKizA8scAG8Az20RQrh9OCsVZWAn3F6ekY8NAP2UfB1FG0JyLZmbWJLM
	Z0q9ExYkhLTFRyo7JvaGa+6vmlRM4Ya2pGac4jMGEnIXoy47pT/c1ErKNXUmuYjxlyHw/AzckDc
	mXrHf7IpYF9fS8DKPeGyPKCIBnnKCkFiQD912cZNyjDrYPAO34ZrAuY0kCRWAQV/4oMvmD6i+Xg
	YWQOur8RE0QX5c361lUPOG1TjhI5WHk7xspc6mZXtMCiMWtpav9Dql5No5LR6JJPYzXwT4E9KZT
	f1uIEFWZt0VdQ4rLU3Y1JObUtpEehqeLAPO3E7Lkb1XRcSG1sHQ9hWCW6T8hDAe81BWj9CUwqMM
	Q59cvv2o+1iWHq8p29aqvBwYpxyq+gM1JjVQde1MVOetw/vxMCOpW67ARom9wYwzWeJNxiG9l8p
	MK63JAjgNxGUFvVso4xNkZJopCozTYlYYeu4+g9e6qtY/5DgJXlTXF05F1wAlmI9p+SXE99UDTe
	AM2QJpyNBCfhcfrwlsCLEbexidASMJ+kpUP0AQiVyQTIWUs8AWdKe+7R9T/5kK6CkRxncB9QonY
	rNwnsUwCtdUqFopRaGOoe84Yi2Offr4jypzgP/OwTQgcmi7ObgH2709GgMtGApTs66ZhP0psHoU
	+tOAsBAA/xTyczzq8T0mqI728kJ2Qy0SYlx/eQp4oey7OtNyg/XWGbpkl4LqZlPyJTVVN6IgOFm
	DV70px4qbsLEeYrMGVRW7t5afA==
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr45952131eec.11.1798721613000;
        Thu, 31 Dec 2026 04:53:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.32
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 08/11] tmux: Upgrade 3.8a -> 3.8b
Date: Thu, 31 Dec 2026 04:53:21 -0800
Message-ID: <20261231125324.167838-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135217
Content-Type: text/plain; charset="utf-8"

Bug fixes only: enforces the SIXEL image size limits while parsing, fixes
several crashes (respawn-window -k, tree mode menu, resizing with
display-panes, wait-for -E -v), kill-window -a killing the window it
should keep, and mouse selection in copy mode.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/tmux/{tmux_3.8a.bb => tmux_3.8b.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/tmux/{tmux_3.8a.bb => tmux_3.8b.bb} (90%)

diff --git a/meta-oe/recipes-extended/tmux/tmux_3.8a.bb b/meta-oe/recipes-extended/tmux/tmux_3.8b.bb
similarity index 90%
rename from meta-oe/recipes-extended/tmux/tmux_3.8a.bb
rename to meta-oe/recipes-extended/tmux/tmux_3.8b.bb
index ea4b21bf0b..5ec073f13f 100644
--- a/meta-oe/recipes-extended/tmux/tmux_3.8a.bb
+++ b/meta-oe/recipes-extended/tmux/tmux_3.8b.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://tmux.c;beginline=3;endline=17;md5=f256b76d52e7b4d02bf
 DEPENDS = "ncurses libevent bison-native"
 
 SRC_URI = "https://github.com/tmux/tmux/releases/download/${PV}/tmux-${PV}.tar.gz"
-SRC_URI[sha256sum] = "fabf29af2d69e2760f3d07aed912f281907290a25ec4459e31e4b8cff154d0c9"
+SRC_URI[sha256sum] = "689bbbcd98b9c70fdca7b40227548ee4d55bf158899a29e9002bdbe011e10e88"
 
 UPSTREAM_CHECK_URI = "https://github.com/tmux/tmux/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+[a-z]?)$"
