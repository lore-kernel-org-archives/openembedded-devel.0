Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1779.1796362152348073930
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 21:29:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RZ0zxmz6;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so488069c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 21:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362151; x=1796966951; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JhT09xFsW+Myub6Z1vofVjb2kbgLbRTbHel0M4Bp5E8=;
        b=RZ0zxmz6PYCXzKmBVJ6eyYDaMnd/IoCOlZE9WPTEJp95cp8D/pWeGhoswZ2MgMsiMu
         VtUaC4Ant8kflbRlXIItgnTwhspfFmS7IQYAV47w+XpOvefKlbWu6iqr6Gh2DsYE5aJC
         mAEiRN0Fxw3818pFQ3DxterE5++uAjeGg8g1YkE3eaBy9U9+KVQL6h9gtKQuO2cJe9RQ
         F08xJt6Xoox+pmdOc7sfZzomDgqE4ytCgWcDRHYK66JqXMRSc4+QBZY22l7UmQIxdsla
         xqzxd/yRT5CrFnpJT3l6d3O58gvlvwRLwd8JY2v4bMwY2wz4aFPmBUmrEVsUvvGP7QgZ
         AHig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362151; x=1796966951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhT09xFsW+Myub6Z1vofVjb2kbgLbRTbHel0M4Bp5E8=;
        b=NUMRnVVSfy57BIteX5jVK5YNUcrS0yynEg/K5P723Ip4cp+IK1h1lzSyN4vplZeMRs
         6lfGfhVEUVFBO1nHR5DzwsAB41Q5IKz1E1/FIGuowd5yDw95LrgsinuthgMihFjGp7FJ
         2YZld8u+UEHIGqh7vlmxodfDjQTgXVvpxfwlB8C79nfSWLyHDtptObzVgW3I9/32TzBm
         a+9egGt59v7DEC1mgqvPLeXzccqmENLoHr+QWt4tFkwcTfdjcOhSpU3qbqJG2T6irNem
         6pDazMxOE59PsrNJcVNR4YfAo1opUdhj5qu8wZ1dZVYI5zrL8cewF5AD6h0uQRSZdtHP
         tH/A==
X-Gm-Message-State: APuU4Z9cqOLVn5LdJkH3r9Qm7/XgJcfPNsk0PX81Z4luK/1E75ppthVS
	i18sr4T/vgPwtKklRLP6Ag0BbkvXo9Md/p2rlqqX3vAKbnIdKLHB0ejvfEmFQN8v
X-Gm-Gg: AZFdTZcN7d4HeUGCRbQg5YbE2ws575KtygnV08yJLFv2iX1VYjxlGV/xU/VhBhOpB9h
	seSveJF2tEJfIGU5JV8xYUTUYiEhBLq0Qq/B0N6y8w1iP7MlE9qr8rvoOHzUeV+v+YKKsHaMCZ4
	v2Jj4eugR42FeyzdLLi8lw/TUXIIlseJdi8PRUYrV2de90Cd/a/Lz2AH6xVlXx76q9UteehxmiO
	Kfa0oqtZMwx9t67Eh3ENnTbpbT7ADgrFq5dzek+gB2HszfYfS2qbWdXbEEs2iwdMEqiuEptEIn/
	7t+tCsJ3Suv1dNZt+n47oIGm1WVv+RpB3QUlD14qEafFC5kVdMwpBlQe127sUjyl5RWp11eOsbW
	tgRFbVqrCtqV+r3QpK5Y0l0Gad2VzlDPfjIkT/vAhrq8WoX1s8kIKyLQQM9jgiT3KUw7ZJLmrvH
	6kOVcE6ucWptj5G9HGreIHDZq4cdw1mcLF0NzCfv7ErqJVIOoOeOvS8yeAz0t65zpAFHAb9EvwY
	C4JPwQj+u2Rc+MwVzj5JNVlPfAK8/knjQD3kzejGlCUB36iQ0zdxAxFYTYc+75m/1jToTG9KTkd
	2vE77DAqRL4GMSlmHjLrfwpl4L6aVuJkyYRqLzoyd0QbGtlxRLo/gjOoSnnl2zixDdWMGDsgj8o
	4V4tbPtGZ/WBaFWWiqxhEaP1NHbjoEaAho8p1OWmG2k9l40GTZczDayB/ouX5zZyF3f5j4BdRrs
	kRHlIkrTXv7YQjEyWhqwuIfwgEsBW+mrGyXxwj4G1CDBbOiTykoXBOE2kwnXXa//PtsYwSPY0aa
	46J+Slsbp6Muj6lylTK51PdcCf+3qkMzgjXnPsjAubcn5mFO6+Dfwa62SEfGqw7abIa/RWVzcFT
	dd6U
X-Received: by 2002:a05:7301:b05:b0:386:3e56:d039 with SMTP id 5a478bee46e88-387520f0939mr1073734eec.9.1796362151349;
        Thu, 03 Dec 2026 21:29:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm3200438eec.17.2026.12.03.21.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:29:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH] xfce4-pulseaudio-plugin: Drop the pavucontrol recommendation
Date: Thu,  3 Dec 2026 21:29:07 -0800
Message-ID: <20261204052907.2195244-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 05:29:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134002
Content-Type: text/plain; charset="utf-8"

pavucontrol was removed from meta-oe ("paprefs/pavucontrol/
python3-pulsectl: remove the recipes"), so nothing provides it any
more. It was only recommended as the mixer that the plugin's
"Audio mixer..." menu entry starts; without it that entry has nothing
to launch, the volume control itself is unaffected.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb                 | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb b/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
index 2fa76351a4..e9080898fc 100644
--- a/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
+++ b/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
@@ -18,5 +18,3 @@ PACKAGECONFIG[libnotify] = "--enable-libnotify,--disable-libnotify,libnotify"
 PACKAGECONFIG[libcanberra] = "--enable-libcanberra,--disable-libcanberra,libcanberra"

 EXTRA_OECONF = "GLIB_COMPILE_RESOURCES=${STAGING_BINDIR_NATIVE}/glib-compile-resources"
-
-RRECOMMENDS:${PN} = "${@bb.utils.contains_any('DISTRO_FEATURES', 'opengl vulkan', 'pavucontrol', '', d)}"
