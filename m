Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.627.1798569897452790321
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:44:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n3nKHNap;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so1105244eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569897; x=1799174697; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxE5s0OSWifnGNE/DPfhlUy+difeZdPIGD3aGuCyh0U=;
        b=n3nKHNapAfSJm1ORoxV1RYleHL63bTPq48t0NGx+YmX2U+A1CwFNYFVTIboaxRIRFS
         cBd/SWRqLvNx2mrLDSFTn71jo6IUH0uudKvaFyCueV3CTv6mwO9y+BBbmA/lte2c1Gha
         aN/Yhndy5CYt8hNkMoUn79odgYx5i1AXs5QyKeagFrM8ZnBsOCBtZindvYFiGpTsEr7e
         /iHIues0MWc34DQCNX2c9Npwujv7hnHJypfOjH/JiJl8Vr3+cc8VRI7UFTlsGDAh+3N3
         Ye3B2WcOG/s2B6tZqFctazGU+29Iz2gYcPCoG26pSOVxtgUDbBX1ehGF3j2c0CCHABX8
         OsQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569897; x=1799174697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lxE5s0OSWifnGNE/DPfhlUy+difeZdPIGD3aGuCyh0U=;
        b=IEkcHSWCDF2iUX8V44mE/mBpJ3YhnDVQ7NWIOhTd9EmD5UqUQZQHFOsva2UZyRaOEh
         8Ql7+LuVa7/6qYJbuD8fSZqEQ2oA/icgMUaUO2Tnl1yfNRV/h/zGNF1X8UEXsuTqdIHl
         zV7VMUiwG8C/UhTR7Qly6fM3RfGT6hsx4170yuGOvkqYQBqMYp3z9XlOPuU6y1QHTPCL
         1JtlE17pHQ2Pp5kYzA4d01ruIK2U10FIyRV3N+VqgkwTodzoXyePRamKefveLIpsupfR
         bTN5XT5Q13OtAu3jd6bFtZ//nvuYC+/B7hZgwGzYLJTPogFWX5BBpYD6u++zZ1eKHD+T
         mEGg==
X-Gm-Message-State: AB4q+uH4FQoz6VpLvp3kfetiLDiwjRZlsWnyR7FNrQOg1ua+AC9Nr9Ad
	qt74gn96VRICfDogMkbXVS7C/ztlhLzemve9j5HYBvKfz1oDv1yV0GYou68Eid6NNus=
X-Gm-Gg: AZFdTZcxeoL3vNjeyjlxQu7GHluKmnZKV8RkpezlY5C7T3YeiuteirRpaALxue88I/D
	4WoxzPDtLTckgFpabuIBbMFF2r6o8kdHQHlyUFLcEQAqbNfJKn2o1kvwdcP07FLd+E6YPIaQzQZ
	XZagi6SV3yxmIn/KvjrLT4vFR2/gDgK6fVKc35PfLGYwvXDNCNF6S1b0+QBNIlhfGX75JC6hmFN
	K480nIDlLwjfHNxENT28dALYWnCfwqi4FZ1u4BWuTcb2mA4MBBB8njM9tZeBLzCDt/wGLFKgrjQ
	B8nLfCn0iZUHc+n+AO4gMsptwG2KKlTwRGLgo+V4mHBe4EiY7tBb6fvPo62YsVWJdDb/sxqceyv
	I0y3eq2oWN2lGGyZHpVLRaPBKXreQYqY/lBxHVAaFhPQMNfBSbsJW1PBfikU9SHh911LEp5KigI
	Zwmn+bSkg0uxHWQ99zmnbKPftT7dPjJEM84iocLUytT96LP+tn4U13p3oxu+n1hA7YqwSvKbg2O
	Jq+t40FNSi4L+EILCyUSjsDpuPrOyB6NKRSJc9BEEohrkyVjYiht/vXQeifOh1a/DDLVwyN2ws/
	gRd0CEYv0naZcuznDhZmdMiuyq9HvxeUgK7FGKvOuo0v0iPT4vulaH4StHMSt1W9bX5yRmGNVmw
	5f9tcxDGBbKEZsgu3qVsoDrTjMI8oUNjvLfSw2BS6+6YUaqyxJYAw2hjGfPvPNyBEeH69N6zynE
	ffKhuqUqXw0XqKlzmoqZ3M0ZGzrWzjQkPYQtAjBGcZGLI7bTYlluxFWx5YLjxZgbvrP+Gvjjk2T
	XIDHFyk0UwPxpU3R9en0IsZiesaSnsWJE3YYYio7JV+BgLF/7kYsJNiYQIKbIdDdUMu3PyVvbSb
	j1gAA/rG1xA8qS9/TA==
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr35135412eec.20.1798569896435;
        Tue, 29 Dec 2026 10:44:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm52662048eec.2.2026.12.29.10.44.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:44:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH] gupnp: Fix use after free in the context manager
Date: Tue, 29 Dec 2026 10:44:54 -0800
Message-ID: <20261229184454.3644209-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135128
Content-Type: text/plain; charset="utf-8"

gupnp-simple-igd from the gupnp-igd ptest crashes now and then in
g_ptr_array_remove_fast(). An object that outlives its context manager,
such as a control point with a pending description download, runs a weak
reference callback that uses an array the manager has already freed.

That a pending download caused the ptest crash is inferred from the log
and the code. A small test that keeps an extra reference shows the use
after free under ASan every time, and is clean with the fix.

Drop the weak references when the manager is disposed.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ager-Drop-weak-references-on-dispose.patch | 59 +++++++++++++++++++
 .../gupnp/gupnp_1.6.10.bb                     |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 meta-multimedia/recipes-connectivity/gupnp/gupnp/0002-context-manager-Drop-weak-references-on-dispose.patch

diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp/0002-context-manager-Drop-weak-references-on-dispose.patch b/meta-multimedia/recipes-connectivity/gupnp/gupnp/0002-context-manager-Drop-weak-references-on-dispose.patch
new file mode 100644
index 0000000000..15a9947288
--- /dev/null
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp/0002-context-manager-Drop-weak-references-on-dispose.patch
@@ -0,0 +1,59 @@
+From d1ac7f1bc7055130faf58162c0eff459dcc806b7 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Mon, 28 Dec 2026 04:35:05 -0800
+Subject: [PATCH] context-manager: Drop weak references on dispose
+
+The manager adds a weak reference to each control point and root device
+it manages. The callback removes the object from an array owned by the
+manager. dispose() frees the arrays but leaves the weak references, so
+the callback uses the freed array when an object outlives the manager.
+A control point with a pending description download can do that.
+
+Remove the weak references before freeing the arrays.
+
+Upstream-Status: Pending
+AI-Generated: Claude Code, Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ libgupnp/gupnp-context-manager.c | 20 +++++++++++++++++---
+ 1 file changed, 17 insertions(+), 3 deletions(-)
+
+diff --git a/libgupnp/gupnp-context-manager.c b/libgupnp/gupnp-context-manager.c
+index d82933a..7fbce0b 100644
+--- a/libgupnp/gupnp-context-manager.c
++++ b/libgupnp/gupnp-context-manager.c
+@@ -454,6 +454,20 @@ gupnp_context_manager_get_property (GObject    *object,
+         }
+ }
+ 
++/* Objects can outlive the manager, e.g. a control point with a pending
++ * description download. Drop the weak references before freeing the array
++ * they point to. */
++static void
++release_managed_objects (GPtrArray *objects)
++{
++        for (guint i = 0; i < objects->len; i++)
++                g_object_weak_unref (G_OBJECT (g_ptr_array_index (objects, i)),
++                                     (GWeakNotify) g_ptr_array_remove_fast,
++                                     objects);
++
++        g_ptr_array_unref (objects);
++}
++
+ static void
+ gupnp_context_manager_dispose (GObject *object)
+ {
+@@ -475,10 +489,10 @@ gupnp_context_manager_dispose (GObject *object)
+                                               on_context_filter_change_cb,
+                                               NULL);
+ 
+-        g_hash_table_destroy (priv->contexts);
++        g_clear_pointer (&priv->contexts, g_hash_table_destroy);
+ 
+-        g_ptr_array_free (priv->control_points, TRUE);
+-        g_ptr_array_free (priv->root_devices, TRUE);
++        g_clear_pointer (&priv->control_points, release_managed_objects);
++        g_clear_pointer (&priv->root_devices, release_managed_objects);
+ 
+         g_list_free_full (priv->filtered, g_object_unref);
+         priv->filtered = NULL;
diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb b/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
index 632d2b3eb2..d7fac8bb3d 100644
--- a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
@@ -8,6 +8,7 @@ DEPENDS = "e2fsprogs gssdp libsoup-3.0 libxml2"
 inherit gnomebase pkgconfig vala gobject-introspection ptest
 SRC_URI += "file://run-ptest \
             file://0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch \
+            file://0002-context-manager-Drop-weak-references-on-dispose.patch \
            "
 SRC_URI[archive.sha256sum] = "a1ee07b7b12673c32d7fc73ca158a50c1a4dc69ab35b65e94d24d38ac875345e"
 
