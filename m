Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1954.1796453659823890139
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ce1Axa3v;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so2348000eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453659; x=1797058459; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOZukzeTvBbd/Bpmf64CIw2waKruxN87HDv/0Pk/ly0=;
        b=Ce1Axa3v54HCD72HMQl1M8kWFTOLQkBfFQjCn03DJedejgYXc+6uU5I3dLHsjD/mpk
         WlA4zOdrH+EeLzqc+Kode51D2tbyShNfq1R1GY5JE7kRYG6OEA4yqZgMtZ1jkwIzSBEa
         7uLv4pLcLIzpr/kA2Cg7E0wu3V9iHmEVcp4thH2SOrnk2ROFyNHsy/Pd8rsGOpotyeTa
         XwAfM8NBG4DTpII9n1BWmq78w5CUA03dukqpVTpIMaeY6rJ6K8EMuUYSQNnwSa83Zj20
         EOVhowMtTKmeycIYybr94lPzcB8ZLsxWZOXoKy2vwVWzmBCmhhOB9iNX0VgnInMBfR83
         OL4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453659; x=1797058459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOZukzeTvBbd/Bpmf64CIw2waKruxN87HDv/0Pk/ly0=;
        b=p4h8mYfWKjZZsuI+g+XE7+4lPIYRZ96QiNRGBBP45qUeMmKNXHIAR4dvE0hAWjjp34
         vadUJRI61e+vTfMVy3qzME1Q+GSEhytlemcLz8b53uL9LBPPc4QxC03ZqVIREzIgfTuq
         oBzHYRmHyU2Sp+CxfKsB9J/xlIyToNBHG/Ww+cbKetbY+Qe/dUirIsxPNYHLJ7B0auYX
         afpChZqQxF9N5ObYYK0TB0Y8eTWZ5Hlwizsf2hCHFYcfudjTaDQVf1KkDCF5w2a+IkZU
         ap/Q0Wk7yt+PBoupoQuZ5e+gY2z3Mwar1nn6VjiogWOXHSQHuHENvL13m90swbbBS68a
         Hk3Q==
X-Gm-Message-State: AB4q+uFvMyvUtTU6euYev+cgNMEZsM5XGPU8Qj/q9C9+6ZTpOdphHMGH
	+7Ch1hGp6PZaJPLsqe7DB/vM+/1AZFTPvbwh+XMSXawtjtQmAQqECK9x+NfTsrFd760=
X-Gm-Gg: AZFdTZeSHKjSm+YN9i1g9Hs0p0gWG1PcoweuDiiRze0sBuygdhm4UoVJdA6m9ZqMinv
	xpPwYUQbfzOU7X9L9BnhnAPvbbtu9IiEYe91VOsRvUd5dktKvrR9fjRPj0twrOZmKGUmgD0saz0
	hbsE1L40h59H/202TwzpqjqQO05MwKrVt1f4hIypI50RBrXBeLONBF5vV5ZG7ue/QQpwdXTqPL6
	JKA8JoIte2u8zHZ0DCBF9l/OyZyb5J7jJnB/RPRiEue4FkjkpAhjEOT4iseq38hogvC/Sl5yLPQ
	7pjRvaYDmmpVv4tOP5yAMEIbo0PA8DvmgwxpUJJbrhW08BGqOViwscF874KwFsfqwi0p9b+FyIB
	kK8jIBKomtf6HpN5GruxdYAHJ/BAZAY+x20opHUCvZPVa0Ohp8j74832uu6gnmBLnRYRY+4e4yG
	IeyLyyXaAw26sbZpr+j6cYT9p8jpfq+CYFZ7zRY0KsdAkW3hhXGclZ1HWMqw/Dk9Z/y+HLNEfKj
	Vdd4i4CeIIZG/nTaNL19RL7rahXShQLbKyQWYpj+OvU447RC14MMujgqRwKeoEYCwo+vcTxQA6A
	9D4o/E6JzC35RftWqkJz/IHWoq0+3/VJtQYV1BhkEdDArGkJicx0JyvKr8irIpd/7T35nt36EFh
	XgAKGEGg0jjyKcGd0kAgdatMrPBKOLje/S+Ja34XXTuSAHBR08YGA0Ik2XSYmCzOLvoTzbJ0CGC
	okgMzP0QgjqQGYZgutPXOAnRrJruLRzy+O2yr1NWrQK4+719tlFk+kMQkqsTVnCwMqgfWSvzVvX
	A/nzerg3dC0/GcqlzI7N1OQjhOLXNV4hevpTOln8rnUQq7elKjAlGKUPardlBMM0WwkLSOci0tb
	hnKr
X-Received: by 2002:a05:693c:87d2:20b0:385:8aea:11bf with SMTP id 5a478bee46e88-38752191203mr3985279eec.41.1796453659181;
        Fri, 04 Dec 2026 22:54:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/6] meta-gnome: Use libpulse for PulseAudio support
Date: Fri,  4 Dec 2026 22:54:10 -0800
Message-ID: <20261205065413.1022724-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134093
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the pulseaudio
PACKAGECONFIG of gtk-vnc could no longer be satisfied. Depend on
libpulse from meta-oe, which provides the PulseAudio client libraries;
at runtime they work with pipewire-pulse.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-gnome/recipes-connectivity/gtk-vnc/gtk-vnc_1.6.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-connectivity/gtk-vnc/gtk-vnc_1.6.0.bb b/meta-gnome/recipes-connectivity/gtk-vnc/gtk-vnc_1.6.0.bb
index cd2fdda8c9..b4fb57adf8 100644
--- a/meta-gnome/recipes-connectivity/gtk-vnc/gtk-vnc_1.6.0.bb
+++ b/meta-gnome/recipes-connectivity/gtk-vnc/gtk-vnc_1.6.0.bb
@@ -18,7 +18,7 @@ VALA_MESON_OPTION = "with-vala"
 VALA_MESON_ENABLE_FLAG ?= 'enabled'
 VALA_MESON_DISABLE_FLAG ?= 'disabled'
 
-PACKAGECONFIG[pulseaudio] = "-Dpulseaudio=enabled,-Dpulseaudio=disabled,pulseaudio"
+PACKAGECONFIG[pulseaudio] = "-Dpulseaudio=enabled,-Dpulseaudio=disabled,libpulse"
 PACKAGECONFIG[sasl] = "-Dsasl=enabled,-Dsasl=disabled,cyrus-sasl"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'pulseaudio', d)} sasl"
