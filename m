Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17982.1797503821221437710
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:37:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fjPzU4ut;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso758844eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503821; x=1798108621; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ke+T62+io88F9IrAANhNboUCMV5ue/8d/1PZR8/E41Y=;
        b=fjPzU4uti7YuMubR5CyzCCmoy+3agbsQ4H6yvYFAa70de9R3GGkdUgENUSI6KJRb9Z
         s7SuqA/WRdYMfr1dQgRIx3QWKarscgx2fdvC4JwvhA/Z5LlzOuvPCHlJTwnTtzjqKUcQ
         KqEVzQhzog7nU8kVVmPwGQ7TOTAG5Li7F31wp8Fiou5MehbnEPvn1P2ECacNY0db3Tcd
         3C7NphZwFp12zmzbXlTrd5q2UiSHO8QOn+y7SDkn7exSkvNL6NYdW7/EAmVAws6q6SWa
         cPUOUO5SRwNqFGTGa1Y+2DJtNHwv1AFyXXUfO6ikdrPXoA514xGWAR4yehgJKH4soexI
         Xk3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503821; x=1798108621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ke+T62+io88F9IrAANhNboUCMV5ue/8d/1PZR8/E41Y=;
        b=oMVlJsWBK/WOgcBFr5PM925vV5Rde9GEYaJSbP7QFN7TGeH3vR1AZ1h4rB6YJbg8L2
         s06gsEPnMW5GOmBNlKD2yT+cpru0DMFgV37lLAHxLODM78lNgszb0AeR5xW2D9uXXGtk
         IHLr/tLVxywZ6TmhAmAyNIQWK1KTb6LQ+ZsWPP5dSSVOwGt9+v7u0OVVZXtbq7pTXwi0
         NLRfw5w+Xj8egwaMISpeEKqbxZYwkVhbOPnio1ump69PpnByPOusdLwmai5+bMOkjhqw
         qh3KM/g/cM7GJ49EmYMrizS0BuBGDgvif9o6QnWgsapRzaaBIFHK9Zd0XetoelLqxpgi
         WTgA==
X-Gm-Message-State: AB4q+uGBlfm5Ji6Ld9qqEnkZrP4o5/L6kwpsIxAcOOCw1Fau8JrMyXI2
	VKiLLQUXHbuqvwEGJSjp4CRxHyE9Aa6pfZrbmZpJdfrIH7MAlfCQYmAPvnJAfhZS5Co=
X-Gm-Gg: AZFdTZeAGWyXNmlqFDAt4vYu2HxypHc/rpjXbSp3QveLuhH3yCjBLoZpf3opvnzoH4w
	dY7rz/fl+NcXhpar+aspmFnfikBgAkj4bwsGOH0DzhJ1BYkUR7hxTyk7yFFV1nW6GHIVCftwsft
	piYvFzhjEh9eSXKLj03Bxz/BT5XVJhr5nw0qOGzi0rW+jE6ao63i/qc2GTuDJULPWkw+OLR9cwi
	bG9ncTmhyMnJcOMAZ00uABV22QRqCGo1nfD2T4TXwtEplMJslJlHFYE6l+QvK7G139/QOyS2aTe
	0ghcC4uOoRTPe0o04Duvh3HwPWcLkjq/YrEyit1515o6nmgjWMrJBE91cfocBzzZJyIGIrWqYJ1
	AcvvCae+BClNbJCGjYaeXoLKv+uFvcH8CoCfjnJWFuKDDk4EWAf2ZKMfG2n4Vym5MmBXUd72mOk
	WFg/vS00q0xIwOmpxu+s53t/3UFsGgUP+3F81au9B5BTgYsJStvj0qxsSNUpCctgi6qaoee7PdJ
	/o813CO8p1qozYqEySPcBOhMTfpbYMFeUAyWf63xNU1s8c1bzjEAEJRdwsYjd7jGd7wm0kWXXey
	M4sQvczxWFh8KMww+/VkvF4cMItOMQCaUo217CVXFikoKfdnjgBSvKKvIM17OQdBzxsKMuQ1o32
	cZtwLEnnUI87kkJT9MSfAKhLitB7TQNh98kScVJChzWqh0OfT2XtZi/5UC+KzYAFQyHRnxI8YT2
	fKgqeq3SocbEeIrLl3Q+OvUQkRlgBjndz1PV8piPnPa44a4Vwe3w0VTOpQC7pZQ5KHaGHKW3BPi
	sOZC3owaq56IQOiRokRr8Dg30Dch+LyGAxQc1vpFFYH8Iopx0rYXVJfMFGaeYCkpwuWXGBfITSx
	TN3G3dIyu/OPrEJ2VO15DosgMQ==
X-Received: by 2002:a05:7300:72c6:b0:38a:5f34:8cfc with SMTP id 5a478bee46e88-38a722245b9mr1780952eec.2.1797503820520;
        Thu, 17 Dec 2026 02:37:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:37:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 8/8] thunar: Upgrade 4.21.8 -> 4.21.9
Date: Thu, 17 Dec 2026 02:36:48 -0800
Message-ID: <20261217103648.603687-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134606
Content-Type: text/plain; charset="utf-8"

Fixes "set as wallpaper" on Wayland and invalid characters in
ThunarxMenuItem names, reverts the restriction on symbols in custom
action names, and updates translations.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-xfce/thunar/{thunar_4.21.8.bb => thunar_4.21.9.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/thunar/{thunar_4.21.8.bb => thunar_4.21.9.bb} (93%)

diff --git a/meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb b/meta-xfce/recipes-xfce/thunar/thunar_4.21.9.bb
similarity index 93%
rename from meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb
rename to meta-xfce/recipes-xfce/thunar/thunar_4.21.9.bb
index d6d53ed142..b1737f3c92 100644
--- a/meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb
+++ b/meta-xfce/recipes-xfce/thunar/thunar_4.21.9.bb
@@ -11,7 +11,7 @@ GTKDOC_MESON_OPTION = "gtk-doc"
 
 inherit xfce gobject-introspection mime-xdg perlnative gtk-doc
 
-SRC_URI[sha256sum] = "1251624d9418787a174d1896c231eb9782a2aea31390d4653b811535104c4f79"
+SRC_URI[sha256sum] = "7609b3e0510705a2ad97f99da38dedfda2d5f3d0b6ca72594840618f4bff9152"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'x11', d)}"
 PACKAGECONFIG[pcre] = "-Dpcre2=enabled,-Dpcre2=disabled,libpcre2"
