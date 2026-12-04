Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3871.1796409143581863792
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bvM/sbDJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2216788c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409143; x=1797013943; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nd7RkpB/ijOXHUGuzO2J5mzRZrtj6FamrLyZGJPA1M4=;
        b=bvM/sbDJ/cHbCPGkV2HHEeaXCwPhnGypIf5/7yBSO3bS2yuxyw13dee6ifTSkMzxcL
         oOb9lPFoRXsEUXPpVj8ALkkBJKkyc7BLy0GvZsHyvDXFtTG50PX6klq4z3xLAO1433b1
         sT97BpS8+JOvj850MkRB0oEAbabAeZ3QY2EbGLl5Pmd+YP3VwX/58RuM4uzHFL8tYPGh
         RDnsWKKIn8lyqbO1/nMazaqsuDzHPXycy/OZsiim0hV4zewuN9nhfQ3410H7EQA9UksG
         5N+AWPT1EFUDXs0UwgrDqOdtSPzfBGl9nZ/uXWjB0nh3yc6FRQGNA6PJjkyovDS0YwqP
         4zWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409143; x=1797013943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nd7RkpB/ijOXHUGuzO2J5mzRZrtj6FamrLyZGJPA1M4=;
        b=GTWsJ6GTnqPAJnoEc1+Oje5DAgC5YhYit/VHgnaniQcgXnDCwX8uXPmzDWU45k5mft
         /7jaV6BhA0q3D3Bg8hJYy9A6dwcGZ1i97Rw/gaq74SoAdFFTzBsd8fP51TekTEysoUAp
         MMOzTOWPa4at5o9UqaO0X5mloUQJOX1nicnHmSij5QFKagAy+ouI5gk5HMFAyG92AbNJ
         kEXp/tug/QUOa9ywoAsLdYmbTQ/d1fJyA0JhHFuJbAie1f4z+N9zLBGR4lO28Wtky4hw
         KQx/hiaWETi67LJG8eH8bZ0wjqaJzT4AYuMhfHo0RkkPAX9z05tGUlEjpNBgM/j4skoA
         eFlw==
X-Gm-Message-State: AB4q+uEkelrQOxelLZ/emFDaI6SL3qZOAQb9IbUjXEIxMIr0KMhpDK0Q
	WHmUVy4o+kc3CoDhr47NWrnyCJkp6PaBCAJoUVKZ8mngXIdqOhMkd6RPjUEfuOoy
X-Gm-Gg: AZFdTZd5eYmkN7wbVfzJFMI2blUzjhxue+Ng9m5Ct75f2yDd1q8zjqPgHwVFCOiWnud
	cFkWKi3TS1KzFi3tzvIpfoqWdKSnoUe5n0SYFv5rgfaF5vYktqv0HNOlOIEHGnnEnM2/tGD4L4D
	oGj5ijrMJTm9Os49gnq0JIkRaG6bGC34FVViwl9bxk5cOvB5Ht6is4DMDot38jhe6+aV6ZV/28S
	0/FU2XJHyTX4omd0Hhass8x7RsrjWgmAuX332SuvoVZc0uPEEHExYSuwGfHFPB+KXGsEcjbBsq2
	ZX2ZSv+q8GeniehO9Vw0HlO25ahdGwiaHVdFO4K6GHDiCGs/q3wcBWR5KjxRgzHKfFDlyXksEHk
	BaQBpHoSBfcBfaxTDZEhBSlDuaxLhrJxKHb1fC3Bbj41hWfLtRjDzfVW5AIL8/ZmcOl3XQd2KdE
	Bqrh8GsVJLE2q0mWqaXXnIw32usPCYPQYhcyheVzAmELbjKQTHNBzAii4xEuc1D5ReuQJa91Xtv
	1W0xVMCYB11RFHl8i/JqZfG39bAC8VlaVPqrJsQsg1xShD6M63whr8DD4pzfTdDO4vlxUei1I3p
	uVZtNYKasuk7koM8pIpJvP+R2gO2mrxf1Z5EskbdkzuY28Il56xepxuXIPqo6nyLoSF4RGm0Eao
	b7Nf2aUMoFdfDTjCgU3do9tGuC+dbA5Dts77W+MJTl3rYMBopQLAU/b5HN7jVSAMOQ67ExB+9MV
	qA1XQsYQYgx1twn8PWIPYoMGGbVksKtrWpiq0pSxuJLh523F04rytvKip/xy0WlKCbHZR3AKqGG
	EYPtIxWSm2wdGi3RV4/cABfGOEkf0yjZCqI6CnxbD6Vs6xQIa4AI9faK6hS46lwFfYLVpsTXKFq
	qN6F
X-Received: by 2002:a05:7301:4712:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38752157413mr2574685eec.19.1796409142887;
        Fri, 04 Dec 2026 10:32:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 07/13] kmscon: Upgrade 10.1.2 -> 10.1.3
Date: Fri,  4 Dec 2026 10:32:05 -0800
Message-ID: <20261204183211.546018-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134045
Content-Type: text/plain; charset="utf-8"

Bug-fix backports: redraw the frame if a page flip fails, avoid
assigning one plane to multiple displays, recreate the shared hardware
cursor on activation, and pass unknown issue escapes through. The PAM
config is installed to /usr/lib/pam.d instead of ${libdir}/pam.d.

10.1.3 is tagged on the v10.1.x branch, so fetch from that branch, and
add UPSTREAM_CHECK_GITTAGREGEX to skip the old kmscon-N tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kmscon/{kmscon_10.1.2.bb => kmscon_10.1.3.bb}            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/kmscon/{kmscon_10.1.2.bb => kmscon_10.1.3.bb} (95%)

diff --git a/meta-oe/recipes-graphics/kmscon/kmscon_10.1.2.bb b/meta-oe/recipes-graphics/kmscon/kmscon_10.1.3.bb
similarity index 95%
rename from meta-oe/recipes-graphics/kmscon/kmscon_10.1.2.bb
rename to meta-oe/recipes-graphics/kmscon/kmscon_10.1.3.bb
index 8bb54d1c7a..6c09b262f1 100644
--- a/meta-oe/recipes-graphics/kmscon/kmscon_10.1.2.bb
+++ b/meta-oe/recipes-graphics/kmscon/kmscon_10.1.3.bb
@@ -20,8 +20,9 @@ DEPENDS = "\
     zlib \
 "
 
-SRC_URI = "git://github.com/kmscon/kmscon;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "bd3efdf5c33e2a7049621fb4973e25f72f83cfe8"
+SRC_URI = "git://github.com/kmscon/kmscon;protocol=https;branch=v10.1.x;tag=v${PV}"
+SRCREV = "690243bc900a5c27d2ac2562514b868fc37ba155"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 SRC_URI += " \
 "
