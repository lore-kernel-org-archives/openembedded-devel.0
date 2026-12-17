Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17795.1797503820283030850
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:37:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zSohDk9k;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so1523421eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503820; x=1798108620; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hxg0QExssWWgZjm1UiHDiDXEIIgTOn00VE8cgn41/I=;
        b=zSohDk9kzq6dv0Yy0qeR8X9UvZ/iDt/ehdyhzdkkSUh5CtpolJDkJW3m/AwWf+7/MW
         NyEhJaW+NH8M9HA3//eT11tMGUmyXclPHYalu2+KTeLXYeXVQNU4RwnqrkjQIgsXcK6h
         7wK7hA8es4VG3sAzZ4hYdk1jcDTjRsKWRl2J8mKpV2kGzsFcqeq1rpdJgItUqptpPv5H
         8yXMukuqz1zhtXSBWmfXerpPAKMD5FUNC1Xqxp0l6G31nAx36VkWb7rhKNBqbOikbwln
         IWVxM1FGYrq7PG3j/D6k8BKpZScPnBjMH32f3zlV7ngiHcDQwByibvnjh3HFN5b5R5rp
         FEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503820; x=1798108620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hxg0QExssWWgZjm1UiHDiDXEIIgTOn00VE8cgn41/I=;
        b=pa9oWWXaOJFA6aUWnOMaf1FTVF2r3xAGwgCPUAYHL+/K1IreJiLCTgR4+KlgvrxLUK
         iNFEHcZFRsO61rkyRiiZ16vc35sjf99vTGRJ4+IAZCiOX0bSHYmoXUbxo18MWNjLo2Lp
         nTPMtotwCfjoHBm6w+6wbmmi0KiKGD5v7maGs5hvkYKqQbDzr/TOqX00CiBaJ+PtFhu1
         4XavYyiE/mxQ83V+R6+sQ3DU6JcTui3HOmCMH24xQaEvJ3XnEel5zMC+uQGNj1hBavn0
         RQemDIITIF4JiDGrXJcbg8ay0z7L3oQi5RcwavZdrpPjOqr0HTsxKE9XSewVheLhCegs
         P7vw==
X-Gm-Message-State: AB4q+uElKRe45ChkmTJRPiFBhdam6/XVvtQnPCBAlm5eBjOhiht/zqum
	RLqy3wo/6HwlhbDLxKeyWvHvmXyOmEQIlBqTPj8pwVULBed11GHHwO3fp1yYRTw35/8=
X-Gm-Gg: AZFdTZd8FYr4k3X0CDyYqs4ojNHTcUkZO671BIsjlWLyShWUa4z4dfDeQUntBspKPld
	DCMOExcZWDskBe/W+zTiljCmN45EzZL9Xlso10SOdYpyHNPqOQKHFRIYK8+BKaAU69XpgXrZD79
	NGyL+ChTilHJfWW+d8IM8NkgSvaBC9NZXEooOmY6MoavAH/a9deKRm7PdNMaN6nqJrg4kIZLBdH
	QHiIWWQKmoqr5TzuGG8fJCpqm8sZqMiUD16G/fHN+Z3C6uEt4RgPhTac10e+L/5PbpS6JX2Iwmy
	DXXvhKKawYAkOGPfWaufBN+e+J2midEfBl6eOWnde0Z/XGjHEfpIHB/j7PVoAqVz76bMq7EEst8
	CYQNLsk5A9mxVWBrD33zDif16KxcPFS8d+6XRmiRhDJbQOYFSKqpkbtuqQsFJRjc4dl6EJ1qF4I
	AR5MNr57XWU8cTIvzstm3NiI1wXpKtNqieLZ3RWLYrjY39aHguYG+v+YsFWTXBPlhjVBs9gRP3V
	S1GBOf6uSpZeUleMpUu+RtwTCi0Y7O06xZJjl12Dpo+3Ul54ZMmuRXGtmwdGT8SjHwE+Kkj/8XQ
	oL4tfArXVHT3rKKdFDRAaZ9iXJ8GQtQ5etWLpvomty2N7OJk6svGV7pGDlgx2LqIH4EimQMW3ld
	zkQJw8lB4x/Vl/e2IpGI0H4HZ2xGG/6RXpmBf7K2cN2P5KpJ8VTFaGgRICVNOfhlKMKV8RBStmA
	pjCHP5WaotDe2nqRbUkHOxREO0GG14ozeMNnkdnDjwJ8fsD02jT9I8JKo17KaYF9rwN0jA4dOvj
	V7pCbxqTCdFgVvVe81qn9WkryTo/yrNwOwHeKCu71lV/2rlnl2glmUSl0e8w0QUroWfK0yWfJ10
	dwASIQA0KX0RopzVyXnOpNx5/Q==
X-Received: by 2002:a05:7300:3b2b:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38a725f4ea7mr1782262eec.22.1797503819502;
        Thu, 17 Dec 2026 02:36:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 7/8] tumbler: Upgrade 4.21.1 -> 4.21.2
Date: Thu, 17 Dec 2026 02:36:47 -0800
Message-ID: <20261217103648.603687-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134605
Content-Type: text/plain; charset="utf-8"

Adds Canon CR3 and new Matroska MIME types, calls gsf init/shutdown in
the ODF thumbnailer and raises requirements for Xfce 4.22.

Drop 0001-Handle-cases-where-there-are-no-plugins-gracefully.patch,
included in this release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...here-there-are-no-plugins-gracefully.patch | 57 -------------------
 .../{tumbler_4.21.1.bb => tumbler_4.21.2.bb}  |  3 +-
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 meta-xfce/recipes-xfce/tumbler/files/0001-Handle-cases-where-there-are-no-plugins-gracefully.patch
 rename meta-xfce/recipes-xfce/tumbler/{tumbler_4.21.1.bb => tumbler_4.21.2.bb} (94%)

diff --git a/meta-xfce/recipes-xfce/tumbler/files/0001-Handle-cases-where-there-are-no-plugins-gracefully.patch b/meta-xfce/recipes-xfce/tumbler/files/0001-Handle-cases-where-there-are-no-plugins-gracefully.patch
deleted file mode 100644
index 3a3eb2fd64..0000000000
--- a/meta-xfce/recipes-xfce/tumbler/files/0001-Handle-cases-where-there-are-no-plugins-gracefully.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 95244ee0d1f3184e2c2cae9d33095dc03829b10e Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ga=C3=ABl=20Bonithon?= <gael@xfce.org>
-Date: Fri, 20 Feb 2026 17:07:56 +0100
-Subject: [PATCH] Handle cases where there are no plugins gracefully
-
-Not sure it makes much sense to allow the cache plugin not to be built,
-but then again, why not? It could be replaced by a customized
-implementation, and it has always been possible not to build it, so we
-might as well leave it as it is.
-
-Fixes: #109
-(cherry picked from commit b4f4db4bfc1a45f0a405c4516e38394a44c90fcf)
-
-Upstream-Status: Backport [https://gitlab.xfce.org/xfce/tumbler/-/commit/95244ee0d1f3184e2c2cae9d33095dc03829b10e]
-
-Signed-off-by: Zhang Peng <peng.zhang1.cn@windriver.com>
----
- tumbler/tumbler-cache-plugin.c | 5 ++++-
- tumblerd/tumbler-registry.c    | 7 ++++++-
- 2 files changed, 10 insertions(+), 2 deletions(-)
-
-diff --git a/tumbler/tumbler-cache-plugin.c b/tumbler/tumbler-cache-plugin.c
-index 50700a3..e308638 100644
---- a/tumbler/tumbler-cache-plugin.c
-+++ b/tumbler/tumbler-cache-plugin.c
-@@ -188,7 +188,10 @@ tumbler_cache_plugin_get_default (void)
-       g_object_add_weak_pointer (G_OBJECT (plugin), (gpointer) &plugin);
-
-       if (!g_type_module_use (G_TYPE_MODULE (plugin)))
--        return NULL;
-+        {
-+          g_object_unref (plugin);
-+          return NULL;
-+        }
-     }
-
-   return G_TYPE_MODULE (plugin);
-diff --git a/tumblerd/tumbler-registry.c b/tumblerd/tumbler-registry.c
-index 705dbc9..b58e831 100644
---- a/tumblerd/tumbler-registry.c
-+++ b/tumblerd/tumbler-registry.c
-@@ -534,7 +534,12 @@ tumbler_registry_update_supported (TumblerRegistry *registry)
-
-   /* abort if there are no thumbnailers */
-   if (thumbnailers == NULL)
--    return;
-+    {
-+      /* we need NULL-terminated arrays for the _get_supported() dbus call anyway */
-+      registry->uri_schemes = g_new0 (gchar *, 1);
-+      registry->mime_types = g_new0 (gchar *, 1);
-+      return;
-+    }
-
-   /* clear visited flag of all thumbnailers */
-   for (lp = thumbnailers; lp != NULL; lp = lp->next)
---
-2.50.0
diff --git a/meta-xfce/recipes-xfce/tumbler/tumbler_4.21.1.bb b/meta-xfce/recipes-xfce/tumbler/tumbler_4.21.2.bb
similarity index 94%
rename from meta-xfce/recipes-xfce/tumbler/tumbler_4.21.1.bb
rename to meta-xfce/recipes-xfce/tumbler/tumbler_4.21.2.bb
index 7ab4b59416..20849e2eb5 100644
--- a/meta-xfce/recipes-xfce/tumbler/tumbler_4.21.1.bb
+++ b/meta-xfce/recipes-xfce/tumbler/tumbler_4.21.2.bb
@@ -11,8 +11,7 @@ GTKDOC_MESON_OPTION = "gtk-doc"
 
 inherit xfce gtk-doc systemd
 
-SRC_URI += " file://0001-Handle-cases-where-there-are-no-plugins-gracefully.patch"
-SRC_URI[sha256sum] = "0f499f79a2a7ee49726a433584dd8a680d514101b72bd1b003360611ce1dc244"
+SRC_URI[sha256sum] = "bde729f23b80c9e021211978da8fe7628b64a04908ea461b826c234dae428705"
 
 INSANE_SKIP:${PN} = "dev-so"
 
