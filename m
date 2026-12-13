Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49613.1797142150627737631
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CUcxGCRh;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2901431c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142150; x=1797746950; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqYTquqMyR+17PHfKZmkgsRDsopFsDuPbucI7HpR68Y=;
        b=CUcxGCRh4D0sQdOSfyua4OQje4qYF8RYQBXtGeZEZi98TMrClwiMdBNYKpUeTiOFUO
         tAhC1bC5UCLjy4pc5+Kc00dKh6gVBATP5FC957LRh9xZB3aGf6+RSQ2TQW/goUL5yUpX
         tOpG6n1+5gf+K0orffnqpSEqTBuGB35NwyVmk8WsjS6lK686uYxLnL9PlBmxKYWNHMRj
         8Oudsb8zRbb+1xGQVp6tMk3HZovcnq3QpNbwGnLQQxGOhJ6g86lge9BUG4NUqxF/Vz9o
         8LsnV4IyHHgRbZDolfIR2wZPSJR0biT/3ZBYhYkqTPTXi7Rg2vDRDli4o4yH69XW95eu
         Gn5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142150; x=1797746950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqYTquqMyR+17PHfKZmkgsRDsopFsDuPbucI7HpR68Y=;
        b=VIYJu6isrrQNKPlPXG/EUBt/eIMgv2aREidRh+La0+rbwaqkugk8jyrvCpVZA0u1hk
         6GSE7gWo1GqPhnwLdvvtS2zXyRNhiMfVy9Mrp2jKEMKxXTK/qjCxBMK1uNEYiZEWjKin
         tWrz4IRGQ2YjLKI+KEnNTRHHgcOuv7m/lwbuvEzNHMN55QfeEDrpSX+UAXBN1fGsAGf0
         WphjqCKkUw8mK9qYXrZQgasLGFxxBpdxdvGe3dVpYsj5SrnQOVCrKxwQPAyHMMjjaeBG
         RmrhGGbChOcFSWMIJKTLga+CfyQR1qF42LEgjQGu5+fZ7qwLk9R/h+UE0mkjWfYjfpsq
         /6Zw==
X-Gm-Message-State: APuU4Z8xwfWvOOSuiIfT/w1oROqcLwYUHR6ZArRuw57IuKa4rfnibwhi
	2WLIF57pcH7JZLi5WUoCTMLo1jnbq0kkWy8jm/QISbJhbLzX8cT5NjXgBHhhpc5z4iM=
X-Gm-Gg: AZFdTZf5RSMzzhbshR7KCYlREgGA/98ipTZOVvaip/9662SX+jbBoNa5zaSEzOqzf+0
	lRetzs+mI1Z8qmWguefTR1h5meUDaAEO3/3TbKKKpp6QiPpEielLJNuH6/XaCc1EDSZqqVeRXqP
	eBmN/kW5A05M/1wtQvg7ElQ5XWJFedgf6i7aMXrHNMs+II1Z4GVamUzegG85+ytUzuIKBhXaE94
	sLcSB1rXXZlK7AU+5hGHIqMtr78UaTf+xNraLV417FmKGvQciSqaq68x2hp3jr7k8f05/Y+Zp0+
	yjcFpD8eBWhrIiRpuLI17FwOITSlnwyY2bfBIvI1UpReIXlyAE6XfyPncl137cixz+VJMFrcj32
	wvzmw29J3erfzgnO4VpsP5fK/rk20XfHL6wM2dFRiFocrUr+07zMdXg78B9kyHoAX5EInYcbg8a
	kf0E4zEjxh6Bne8vAE+a3AyGj7r032sTnZuEs8ehDWPcY6lBHBI09xZWt0QKnaIikViUhuUdQ9V
	lynk+zPCDp2eLxDBpoQa4zDeku0IFE+k+OrGtQHXcVcBhJfl3QvhvVA9yrsHM8O2sfMChJEGgPJ
	d5N4tcfbMUhxo69QjxaJ579EQudDnF77kk7+E3bQETf5U3CsdsDbxbuUSnZwy0KEtu3fD9hm7HR
	fVJe37nSsDwxPu4YiFpJQ/6WQS7UaZ23jG+WAol4QVKvR8t7fpb6Blv5fDNMP9+4F37lA5qcn4r
	u305MNPiI0s+MBg3fCRTV1z5OG8cV7hbD++cDVaNy7l5QWNMaI8RT2u3gLxPR0vR3mTOGLcSX0p
	CNOIJjrT36vU22zzFyCkd2kDbxOD5c0H3ULbDMjRKnG2KElod6tSQpKOvNaOe090kVyuaoDnDGe
	7PMkcwwQoF7JlzoMRV6evb2Oxw==
X-Received: by 2002:a05:701b:458e:10b0:1b2:6eef:3f32 with SMTP id a92af1059eb24-1b6252ecdecmr1741280c88.37.1797142149798;
        Sat, 12 Dec 2026 22:09:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221374e9sm13599787c88.8.2026.12.12.22.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH] thunar: Upgrade 4.21.7 -> 4.21.8
Date: Sat, 12 Dec 2026 22:09:08 -0800
Message-ID: <20261213060908.1403266-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134407
Content-Type: text/plain; charset="utf-8"

Development release: checkmarks for multi-select, remount lost or remote
locations on reload and navigation, extension menu items in the location
toolbar, a configurable password saving preference, Wayland image drops
from Firefox and Chromium-based browsers, a more stable tree-view side
pane, and fixes for uca submenus, tab bindings and a crash on file
select.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-xfce/thunar/{thunar_4.21.7.bb => thunar_4.21.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/thunar/{thunar_4.21.7.bb => thunar_4.21.8.bb} (93%)

diff --git a/meta-xfce/recipes-xfce/thunar/thunar_4.21.7.bb b/meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb
similarity index 93%
rename from meta-xfce/recipes-xfce/thunar/thunar_4.21.7.bb
rename to meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb
index 4e663a692d..d6d53ed142 100644
--- a/meta-xfce/recipes-xfce/thunar/thunar_4.21.7.bb
+++ b/meta-xfce/recipes-xfce/thunar/thunar_4.21.8.bb
@@ -11,7 +11,7 @@ GTKDOC_MESON_OPTION = "gtk-doc"
 
 inherit xfce gobject-introspection mime-xdg perlnative gtk-doc
 
-SRC_URI[sha256sum] = "fcb196b2f89cbcb8a3f5130fa9a1a11bc49d66a6403bc91aff7676648d95d51f"
+SRC_URI[sha256sum] = "1251624d9418787a174d1896c231eb9782a2aea31390d4653b811535104c4f79"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'x11', d)}"
 PACKAGECONFIG[pcre] = "-Dpcre2=enabled,-Dpcre2=disabled,libpcre2"
