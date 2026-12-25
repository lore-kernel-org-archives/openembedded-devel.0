Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20105.1798162784717253484
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 24 Dec 2026 17:39:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CCmpH8ve;
 spf=pass (domain: gmail.com, ip: 209.85.128.169, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7d5547177so27533767b3.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 17:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798162784; x=1798767584; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSxSvGY5r8JxbvtwL6YuiI+XfdVc3o7RClGGeY/Tp0c=;
        b=CCmpH8veGtsnl4QV6NMq4NyOuz+GcuSlReI8uI23U+bGqFQeXlUZ1qxDwOSSbJI5ug
         m0QdBAE1z6TQoWU7WW1WEDe+LYFcr90MsNt/fAbLRFst1UrB2wBX2ETB6zDU1OuZ0U/F
         yI2OM7mvvNyi5qx1rMEz/K5rpF02XxhpL3EU1nB7gHTx5qUlEbHeDu7hf731YpxdRLTD
         u7F+eEsMH7tvBOWaslM0NfK8Luf7mz0+kCnaW1SHjUM9Px34GNXDY0zDq5ofN4EhDVZu
         0tIQMN0vHQKaXqur76X0HfgWeBCD6sawWYti7KnIdxdaFgp2fxDjRsCpRq7dKOjzv8Jl
         lj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798162784; x=1798767584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSxSvGY5r8JxbvtwL6YuiI+XfdVc3o7RClGGeY/Tp0c=;
        b=vWuCXiS7+Brwr+caG61yhq/dV+XWWZgjHLHAZRl+ocvykoSvgladgRmaZ1KJWKON4E
         1ZTsZ0iVt15AdT+eg4NruW/Po2dd75QMwQNX015yACTlrKpfSU1vBy4n/PNt9iB3mcVO
         lvxrOxf1D8z39fYPuISWShh6BH0tQDhKY4cyCI2owibkkTsICA7w+ofSunO7zMxWvu54
         8KjmYEjCf/vkCnxEozdQfDWkPwvuFRptdeFtTepwI8zKgvev51tOXLQ58Hjojr6GN4xq
         Gc7URuODXgKc0iuEzkYvdMnWQkbl0PueEzZN9lQKQ520ViByZmzQC5UzDsYASxpSDZal
         9Z5Q==
X-Gm-Message-State: AB4q+uH/Nl8l1XZLsxkgOHwJXTEwAIPgdXQv6AqaNtIRy2cHZWxsEzuD
	jepjLGDdkgCy7teCwyMjyFCey7PquO3t3lOaisuYeH4sq/eXKB8Mgjc5LJpE+Yhv
X-Gm-Gg: AZFdTZcFu9L26FJ8i6aVVJHRycXNDUQLkMS+EOy9kcA+4wAUig0E+ZyBBnGKn8bAMPd
	FNuTBcbR1zGUCjs5hw1n5sNEOKUsFMsPFFH8mAuHoZxqE9MtK3+HhguMJoaR52kXExLfoCyUuj1
	2iy5/rwrkxcxdd3msi1c7GCtdm5SHYF7FMKppfY4H8fxqHH5dNjEyxn8gmj4T9bYMGaQbWfVCpS
	ervbaRM2jYChPWSkep7l/s0jffYaka7X1k6IJrMYCiQmFqRJOw+J3cIrgO1ydT6Vp434kF7wK/1
	hYl3yzIVx3Kw8IX8N9jI2DL2N5Od3NykzQFcCqFKEqZvTg3ygtTT9XRLxW4RFUeFmBrVBpfsqad
	1NySDf5YQBiw/iYQ4m/08kqTS551Z8BZL8ozewAuah6YE+tTsKBz3iqj0ZH61n1+feoHsNFJ/SE
	4SAHRzVqqfYtR7ub7qT12Xi2TImqV4l8wR4+ni54a7U4KFBoUa+9YlgiQQ9VdMH7KVVrzANCLFH
	hUVGxjDM8LxSr6LbYk7CokH2Za+WJCJB6WxHyjwJF8wLxWBP09q3GVfykOkpx8Jo2k1WvX3dnde
	0UnQiurLwSD2xJO8c2T810Y/Ec4ETzHFXdx6msZ9/uRhMh0aZFpQCaUiezUPvngfQ/+PETOhMVu
	0/0uYQq4Su7MuvTT4bThstF/vTkf8vQWk2FATtyfDZuOKB+O/Bg5xwGBHG/rc1Sz6m75jGEU=
X-Received: by 2002:a05:690c:3481:b0:8b9:228f:15d9 with SMTP id 00721157ae682-8b9228f1829mr24210267b3.13.1798162783724;
        Thu, 24 Dec 2026 17:39:43 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31f5a45sm83650697b3.42.2026.12.24.17.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:39:42 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-xfce][PATCH] xfce4-terminal: upgrade 1.2.0 -> 1.2.1
Date: Thu, 24 Dec 2026 20:39:20 -0500
Message-ID: <20261225013921.4312-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135022
Content-Type: text/plain; charset="utf-8"

The two backported patches are now included in this version.
  https://gitlab.xfce.org/apps/xfce4-terminal/-/commit/b07d9546a08a3cd70b7e9aaad7a86256fbe32b8b
  https://gitlab.xfce.org/apps/xfce4-terminal/-/commit/c1b15e5249fa975308c75f5f9791a444a44f05bc

Changelog: https://gitlab.xfce.org/apps/xfce4-terminal/-/tags/xfce4-terminal-1.2.1

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 ...splay-full-path-in-generated-headers.patch | 36 -------------------
 ...01-build-Properly-guard-wayland-code.patch | 35 ------------------
 ...minal_1.2.0.bb => xfce4-terminal_1.2.1.bb} |  6 +---
 3 files changed, 1 insertion(+), 76 deletions(-)
 delete mode 100644 meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Do-not-display-full-path-in-generated-headers.patch
 delete mode 100644 meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Properly-guard-wayland-code.patch
 rename meta-xfce/recipes-apps/xfce4-terminal/{xfce4-terminal_1.2.0.bb => xfce4-terminal_1.2.1.bb} (66%)

diff --git a/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Do-not-display-full-path-in-generated-headers.patch b/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Do-not-display-full-path-in-generated-headers.patch
deleted file mode 100644
index ef4052af51..0000000000
--- a/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Do-not-display-full-path-in-generated-headers.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From c1b15e5249fa975308c75f5f9791a444a44f05bc Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ga=C3=ABl=20Bonithon?= <gael@xfce.org>
-Date: Mon, 16 Mar 2026 16:48:25 +0100
-Subject: [PATCH] build: Do not display full path in generated headers
-
-Upstream-Status: Backport [https://gitlab.xfce.org/apps/xfce4-terminal/-/commit/c1b15e5249fa975308c75f5f9791a444a44f05bc]
-
-Signed-off-by: Zhang Peng <peng.zhang1.cn@windriver.com>
----
- terminal/meson.build | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/terminal/meson.build b/terminal/meson.build
-index e0e109f7..5ff7b1ee 100644
---- a/terminal/meson.build
-+++ b/terminal/meson.build
-@@ -50,7 +50,7 @@ terminal_sources += gnome.mkenums(
-   install_header: false,
-   sources: 'terminal-preferences.h',
-   fhead: '#ifndef TERMINAL_ENUM_TYPES_H\n#define TERMINAL_ENUM_TYPES_H\n#include <gtk/gtk.h>\nG_BEGIN_DECLS\n',
--  fprod: '/* enumerations from "@filename@" */\n',
-+  fprod: '/* enumerations from "@basename@" */\n',
-   vhead: 'GType @enum_name@_get_type (void);\n#define TERMINAL_TYPE_@ENUMSHORT@ (@enum_name@_get_type())\n',
-   ftail: 'G_END_DECLS\n\n#endif /* !TERMINAL_ENUM_TYPES_H */',
- )
-@@ -59,7 +59,7 @@ terminal_sources += gnome.mkenums(
-   install_header: false,
-   sources: 'terminal-preferences.h',
-   fhead: '#include "terminal-enum-types.h"\n#include "terminal-app.h"\n#include "terminal-preferences.h"',
--  fprod: ' \n/* enumerations from "@filename@" */',
-+  fprod: ' \n/* enumerations from "@basename@" */',
-   vhead: 'GType\n@enum_name@_get_type (void)\n{\n\tstatic GType type = 0;\n\tif (type == 0) {\n\tstatic const G@Type@Value values[] = {',
-   vprod: ' \t{ @VALUENAME@, "@VALUENAME@", "@valuenick@" },',
-   vtail: ' \t{ 0, NULL, NULL }\n\t};\n\ttype = g_@type@_register_static ("@EnumName@", values);\n  }\n\treturn type;\n}\n',
---
-2.51.2
diff --git a/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Properly-guard-wayland-code.patch b/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Properly-guard-wayland-code.patch
deleted file mode 100644
index 4f46e8a8d7..0000000000
--- a/meta-xfce/recipes-apps/xfce4-terminal/files/0001-build-Properly-guard-wayland-code.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From b07d9546a08a3cd70b7e9aaad7a86256fbe32b8b Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ga=C3=ABl=20Bonithon?= <gael@xfce.org>
-Date: Sun, 8 Mar 2026 22:23:34 +0100
-Subject: [PATCH] build: Properly guard wayland code
-
-Closes: #383
-Fixes: ab0136ac39d1eb0849dcfca84bbd91e8562a7176
-
-Upstream-Status: Backport [https://gitlab.xfce.org/apps/xfce4-terminal/-/commit/b07d9546a08a3cd70b7e9aaad7a86256fbe32b8b]
-
-Signed-off-by: Zhang Peng <peng.zhang1.cn@windriver.com>
----
- terminal/terminal-window-dropdown.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/terminal/terminal-window-dropdown.c b/terminal/terminal-window-dropdown.c
-index 6f9e3b48..074a6ce0 100644
---- a/terminal/terminal-window-dropdown.c
-+++ b/terminal/terminal-window-dropdown.c
-@@ -567,11 +567,13 @@ terminal_window_dropdown_finalize (GObject *object)
-   if (dropdown->animation_timeout_id != 0)
-     g_source_remove (dropdown->animation_timeout_id);
-
-+#ifdef HAVE_GTK_LAYER_SHELL
-   if (dropdown->set_monitor_idle_id != 0)
-     g_source_remove (dropdown->set_monitor_idle_id);
-
-   if (dropdown->monitor_removed_idle_id != 0)
-     g_source_remove (dropdown->monitor_removed_idle_id);
-+#endif
-
-   if (dropdown->status_icon != NULL)
-     g_object_unref (G_OBJECT (dropdown->status_icon));
---
-2.51.2
diff --git a/meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.0.bb b/meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.1.bb
similarity index 66%
rename from meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.0.bb
rename to meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.1.bb
index bf31ae516e..17a56fc448 100644
--- a/meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.0.bb
+++ b/meta-xfce/recipes-apps/xfce4-terminal/xfce4-terminal_1.2.1.bb
@@ -9,11 +9,7 @@ XFCEBASEBUILDCLASS = "meson"
 
 inherit xfce-app
 
-SRC_URI += "\
-            file://0001-build-Properly-guard-wayland-code.patch \
-            file://0001-build-Do-not-display-full-path-in-generated-headers.patch \
-            "
-SRC_URI[sha256sum] = "6874c7b975cc3dc3bd636d57ffec723de7458202defe65377593d3a7e0734b94"
+SRC_URI[sha256sum] = "6bf71b63bab1b0c65171b28efce56934510323f46a1f1a806d1feebd1f2a6ece"
 
 FILES:${PN} += " \
     ${datadir}/xfce4 \
-- 
2.43.0

