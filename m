Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3877.1796409151899501553
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SKwfv+4+;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so1696123eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409151; x=1797013951; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJbhaLC/fELGydN56uPAPiBkLSNB7YCg99DwsCg+otA=;
        b=SKwfv+4+1xQp6+eunPVVPJelRBEr/4dn2oCXq/65HCZKZvTdBC6/0ACjGtK7bDJmbW
         7YlMq44GpEXhrn2aQLTPU4sFulih/1rZOO3GPZqdN0RvhMna1Smd8vavyYs0lLzlMLPN
         cPXvo4jzFChDGPR4qZF67Q6/Tv+iHPs7X5Y6PBm7GNPqVjvf7pk++FkESjLFmn6tUyU4
         GOEyp8BKcoP70WtfGHjVxmmdKO6+Z0LMD7PUA6wWfQnnMQyQIoy2g+Zp6D8UclLSwoW7
         fw0nzeLq9SVgCCwVawcX8HRDWexp7SSvMbH8v1+Lr0Vd8R+xVBL2Z0AykoQ512q3plVS
         GH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409151; x=1797013951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJbhaLC/fELGydN56uPAPiBkLSNB7YCg99DwsCg+otA=;
        b=Vf6EjxmujLURzsi5h31FjtjWXaWcrgOS+iaGDjE+AKcYv5zzN2Ri1LxjlfYWH1nqEr
         p2wG2Ygmvq5hKnRxYaCV7n5u1YhRmcrjKj6GpHZ7esN3dDdDL4VF5lqjYwK+/HcLdNNk
         HOBVk35eI4OlWnqQbycTcZ5g8eDw8MdG/8mLKV5WO0bPFwW6bjYZHwr3TRS2gKtDrXnx
         1sWGlN82sProQabeNgy+pb2qGzr2RmQ8zOFE40MVfYXk3+W6sq8aRrTopQscLaSZpOIS
         Rm/KpOgIq6+bdR8Spb31s5XM7kZsVFQIbhQSusFVvfZoFL94gi/dQU7HCPF/KeCaH1Pp
         Kb+A==
X-Gm-Message-State: AB4q+uHBX+NcG8zyTQNH8Zn+2HV2O2BSu1K42Q0Qe+AgWSuxgcxwi50m
	CsBWWh/7c68DTbfmdV4VZemzc0ULa6zaorgdqPOFakRTuKoOAXxHp5epfGQpyp99
X-Gm-Gg: AZFdTZfoCAxAhFMbBvCXJiSjgMbV3ugWFHOClpZklbbfWqjvis99WXbMavnJ/rY2+GC
	9gJbk+c8FtdL1MGfy7toGh/VieTZhNHcHLcW4wAt9HP11UWhgNSC20ZoxKjTCgYmFFM5Fuldr4R
	b6TnHabNESevvfVrWsE/xtth2kLOL7Fi3+3Fxx000gWclvtY3A967N1y//IZfbcKfrmL8JBwYkF
	o+/8lRAWAD5kd5vycz/9aW4KlF3MJHdViaoMakXJk5dfxuHAOmclB6nMEuRDcAtlCA/F4vYpwb2
	dSgAJbW4SdH0xKVYaPn7i03eLtcuqpQ4yS1f642WiapEgHz3SrMaomLHpvzO4kuKuIL/whmndzv
	BKHtSVu2YxL3fl1h5CNqiK0UwFYetN6bMPAw9jVt+6jxRmdy3I5OsME7drhmUFPMvw6++j5Mzxy
	32YH9N9C6igegbkCoCot8pST/25zCIZMdWeTWx/8nvH+fpHXKsWODsCFOckCe4tgVo4BylIoijj
	qHwF8FgkzxHsi7Qf9oyTr27lrIAsEgzV2VKGjk6EX4MDEHG0dfLL2eweT1YtDAsuQk4AW4HS5j7
	DSWaeyJZmYolYw+2UaOTFQdVIC7KAg8qnbYg+BaVmDZovvmXRfLDMlW7/j0dLzmd7SYO3TJjxNh
	IXsdqMHzhpoaQLZDk3iFTKx+t+ZjmmFOpCFx9raGo0fVv2CMncu4HQi4ZKunbdrpn8wL2rQU4dR
	0/pOF+lo6lVQI3uJiEDEkmxZtXY6cA5M+MMXxyN/0f76m6LAI37cQlOkIz56DTxIGj8VGzxn1Qg
	mIUMLUtNsVRoysvwQz+vmqHD7GcWT3CO6oPycCQQFzM++FzNYtZg0r6HiIYhsCKrwsDGq0k94CC
	aYbt
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr2181198eec.37.1796409151266;
        Fri, 04 Dec 2026 10:32:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10664135eec.19.2026.12.04.10.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 1/4] gnome-shell: Upgrade 51.1 -> 51.2
Date: Fri,  4 Dec 2026 10:32:25 -0800
Message-ID: <20261204183228.546082-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
References: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134053
Content-Type: text/plain; charset="utf-8"

Bug-fix release: the keyboard backlight level is remembered, the lock
screen no longer relies on AccountsService for the user name, the
password entry shows again after suspend, and stuck notifications and
blocking network deactivation are fixed.

Drop 0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch,
shell-app-usage.c no longer includes the X11 headers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...c-only-include-x11-headers-if-HAVE_X.patch | 30 -------------------
 ...nome-shell_51.1.bb => gnome-shell_51.2.bb} |  3 +-
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 meta-gnome/recipes-gnome/gnome-shell/gnome-shell/0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch
 rename meta-gnome/recipes-gnome/gnome-shell/{gnome-shell_51.1.bb => gnome-shell_51.2.bb} (93%)

diff --git a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell/0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch b/meta-gnome/recipes-gnome/gnome-shell/gnome-shell/0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch
deleted file mode 100644
index e9cee8e91a..0000000000
--- a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell/0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 2ae299419ec7b15a59e2b2b8a5b266b9f29df5a4 Mon Sep 17 00:00:00 2001
-From: Markus Volk <f_l_k@t-online.de>
-Date: Thu, 22 Jan 2026 12:52:34 +0100
-Subject: [PATCH] shell-app-usage.c: only include x11 headers if HAVE_X11
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
-
-Upstream-Status: Pending
----
- src/shell-app-usage.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/src/shell-app-usage.c b/src/shell-app-usage.c
-index 9e57a91b2..77adcf6a2 100644
---- a/src/shell-app-usage.c
-+++ b/src/shell-app-usage.c
-@@ -5,8 +5,10 @@
- #include <string.h>
- #include <stdlib.h>
- 
-+#ifdef HAVE_X11
- #include <X11/Xlib.h>
- #include <X11/Xatom.h>
-+#endif
- #include <glib.h>
- #include <gio/gio.h>
- #include <meta/display.h>
--- 
-2.52.0
-
diff --git a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.1.bb b/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
similarity index 93%
rename from meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.1.bb
rename to meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
index ae803b7da2..149b575897 100644
--- a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
@@ -31,8 +31,7 @@ GIR_MESON_OPTION = ""
 # gobject-introspection is mandatory and cannot be configured
 REQUIRED_DISTRO_FEATURES += "gobject-introspection-data"
 
-SRC_URI += "file://0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch"
-SRC_URI[archive.sha256sum] = "c1eb08d9651a567ed5d9b2791371f1898e657cf45e75e1d88adefbab807977d6"
+SRC_URI[archive.sha256sum] = "70c9439d8f1956acafa92e301c3d95f4f113757db2c1273561d046d2eb5f5399"
 
 PACKAGECONFIG ??= " \
     camera-monitor \
