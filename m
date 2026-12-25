Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33397.1798233544553685284
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JwAAWlTF;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2948444c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233544; x=1798838344; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYypmAC0uBDWnXViYM5ZxiLu3qj6Qcosp/2X3jWLdJ8=;
        b=JwAAWlTFRh3ghegtRLJbqnCxHf8kxDSVX/UmkEwp2TE1lpux5Pbcae3vhtALEoiKaj
         FrDrWvCBZX7Y+KydIgvomyv713clTL+U6oOscbks96blyvjSeF0QgvMAR82v1u21zSYL
         c0Tjwn3MdvVLE4Oh9/Nnjz5W3sAzfJIYkfvQ+SRrr6Jlut7ytAuXEveG6Z/8HNjQTGgu
         zn+azbAhvxS8QFUbJ3rYZd4Bskg3XaO5xCy2HlVn663xPDyo8kTsSoF0n2KMRq9dh2yf
         6diBzEBgbW82hABaBtyJiGDu+fxipHZqbw5zUw9Jxj2UkyqrlwCsI0c4BXzB4wdve5fO
         Z9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233544; x=1798838344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FYypmAC0uBDWnXViYM5ZxiLu3qj6Qcosp/2X3jWLdJ8=;
        b=pEhpUWfzVJpmDo15OhZv8fY0Ud9hAg/7YUs72lQQIBVLHU4hsWv/D7ZL4z1gdJYe4f
         TyTSaUTVFIWHluWDST7w6SznY7kRUMvBdKO+3EHK11gLU1tV8tCe4kqCcYXWL6zeCADt
         SC3l+aqFuldL6sRYrVHPrxFDSE+AyO5OKW4L2ZMUT9psANEe3jBvq6XSsum7yK5m4ZFt
         BH2xBgMgHj+UUK1NGR1jhgBkZDgBWVizipocCJbtTKoA24EhPhRWhSjDVaUx1Fv7iksS
         jhvB9zvx7w6TAh25fYNyKQP2weuxNGkkLH9zECMDz3RGz+SZMwgKxfvLSbVRHOaCKDhc
         EpuA==
X-Gm-Message-State: AB4q+uEtGUdyk1FVCxdpI82BiAu2bMZkXg2Zti7d+VzBHf3qb1mbh435
	o18xX5pk+WXaPSK1wlApJXHysAlWQ+FJZbMtoKOxMriAvqYCIs+UnvhpJZbgqvrl944=
X-Gm-Gg: AZFdTZc+gRJiFMcaOFKvX/esekn0n7En9GZvitXeE5xofanVPGH99ceHUMg9Ksrhqso
	UeOcS6WGnHT3Eem5sTn+pvUKkKZE9ZvzQnYSyuZufW8yqHV1rBFYzUiW1GNaZzczftfvvLUB9fX
	2vCSAtw458SJX9adLvjFSEXmL6nrhlAvE22/vVopQi9MZ1ZfH3DmppdX6YcSZhOBCSHJ7O2zOxa
	AnBRfRQHw8U3PPtN+Kgkxp1Nze5aRYcCV3DDYz6/lvMfyp5ojMjJNYlw79PHz2kUJLJ7gc0xVaE
	Mn1fGk27XlAYLz6qEeuu9rZRSTSMjCkhQzDQEbx5SKxILC9v9qTSUP48ZnLIvXoRJ2flytPYbnk
	htljGGjUPfHSc1roCfUmLizJgOjxP7WYu4qX8gccaaXetSCpnE2949aW7+LU/TOc69yc4fYDpz3
	RdPHRZe+n5QNUYn6nsWSM/TIbrukfYLzgdd/qktwDUNbKGhjX47HjiN0WHXWWCtsVf+tEnyYguc
	t1bKCKwwcR6iHI7BRqnZ/Wvcs3UuOOQyB55/ITsBwJ8ID0aVN2t5symyuLv95Qsw9AsTVi9wWj9
	uaHpiflK0bidGR2L73ZdsM3BpJdhK3K/VF4mXpwKaeijE+poUYemiMrMyVr7nCOh6M7jBXmYemO
	zsdErVP0JG7B4Ghgi6/LocxNLBNhRJAKwn6OyvOsDj0D8XhTMJbrLNL2K+Jxg6ayxKlhOCBpIuq
	AcrYGPSDDh+dfCXGHmYvRxW0rsxQsk8BBpp2LhaKQlVeUpNIE3uDEoaNtngbm611HvSSJFUcytL
	b8QGZZPgmaPDm5YqC/qhyoJXksRhNAQ3hSisWHXRX2xbFAvP3YjXXPx9Eyy4cL3zewwB/9r0XM8
	ScY8aZH2u+4B/0i4XwmUj3Q1YVIpweaj76w/m64VFJQcKZ8=
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c9b741404amr11438001c88.6.1798233543678;
        Fri, 25 Dec 2026 13:19:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm51130685c88.2.2026.12.25.13.19.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-gnome][PATCH] libgsf: Upgrade 1.14.61 -> 1.14.62
Date: Fri, 25 Dec 2026 13:19:01 -0800
Message-ID: <20261225211901.3868188-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135035
Content-Type: text/plain; charset="utf-8"

- limit tar and zip archives to 4000-element deep paths
- GObject introspection fixes

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libgsf/{libgsf_1.14.61.bb => libgsf_1.14.62.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgsf/{libgsf_1.14.61.bb => libgsf_1.14.62.bb} (85%)

diff --git a/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.61.bb b/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.62.bb
similarity index 85%
rename from meta-gnome/recipes-gnome/libgsf/libgsf_1.14.61.bb
rename to meta-gnome/recipes-gnome/libgsf/libgsf_1.14.62.bb
index d79acc7988..87e985f45e 100644
--- a/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.61.bb
+++ b/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.62.bb
@@ -9,7 +9,7 @@ DEPENDS = "libxml2 bzip2 glib-2.0 zlib"
 GNOMEBASEBUILDCLASS = "autotools"
 inherit gnomebase gobject-introspection gettext gtk-doc
 
-SRC_URI[archive.sha256sum] = "59698b8fdf3db2dae03bb492826168dd9073ff762ccc11e980306aabe97087aa"
+SRC_URI[archive.sha256sum] = "2d6fa7887b7081e0391af6532c23c9cbb6d4ab10ee8bfe7f7ee503668dcc6de5"
 SRC_URI += " file://0001-configure.ac-drop-a-copy-paste-of-introspection.m4-m.patch"
 
 PACKAGECONFIG ??= ""
