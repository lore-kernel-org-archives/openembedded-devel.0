Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12583.1796634906604154454
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pjXLl+dH;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso5378015eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634906; x=1797239706; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7D4kzZD/IAgSavIQSNKhgJ6xSt14MLxIvuLuz1z3pk=;
        b=pjXLl+dHNvCMMZ9f7V+O/gFj12yHyoRvMPdN+9lJHxWbcUf5z05jmO+q54dc3QZv9k
         R2iCv8nEvaqOR22LGPOpRUWqMNFdRTVBbGZaTiDEGCgw4zesuwQmxE69SkwSEQrxKyP2
         yqC5fdFTfF0FuRKsvvB9EmmF2StqGUlYMHoAep7Zn2lMS3iY57Yyke1XWWAAseGNYIga
         oPhP1C4hzugL4CJOwUq5l0S59V7WNmnw6dFBvNtKML5a95NQ+NoiETnNZNyF0cqVkCc3
         dEiSWUO0RoGJ+PAFezrQy9/HhxkZldWEPXuWMk96qvpFJDnfQ2sR5F2kR3nsi6Ff25/j
         jpdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634906; x=1797239706;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7D4kzZD/IAgSavIQSNKhgJ6xSt14MLxIvuLuz1z3pk=;
        b=mHD1qRMGYzsUe9K2nAVPxVrmaX3mcqtWCZ8TdMDXGFgzjfrYHrhyqWduHhBKUL7Bqr
         bv+qqkNHT6GI6qt/XAEZwBy1EJ8PIJIt7skaLu7EjPcuFo5D849+rFOQvHn6BTJtv3vv
         NxoS6SuWUc7+FWh9GwjHy3nB8uyIeV1Jo3E1/v1VpD8fmALQwky4RoCkHaR+NARsCWIH
         YsYs1slMtwxvoTOxU9H2/g2z70DDl1On9TE2070Ft3vpZ5uThqS7vHs0FE5Fg9chrR73
         m5fA2s8lGVXKsIy5iee1e42dfOc2C5agDle1jPNYV+zfU3qjNE55xjAreHxQqxfFJ/Lm
         qDcg==
X-Gm-Message-State: AB4q+uERp9ts9btFalJTgUZODxArS42G1uZyIcTHDke2ScsSdh8O3HaZ
	wz1qYyy6sBzGZj7ZazXd8eseCr/lhveru86ScGTWQ5cfsUJnqbEpEkwnwqP578xTuno=
X-Gm-Gg: AZFdTZfrM1XW+8ljsqT7iSEKbUVw8wZblSL9+1do7PUF1uYoFalWniDsWuj8si7fCce
	MCvOYQ7qGjLJueZ5oqXc34ERTT0JPqHOmFtvnyx9Pl3yDKL00Zoi6H9QnF9pzXV0n1vkqiBBKDX
	iFGnez5dWiPtQoxRcTfvXKGiK2E9Ln4vpzAWK1MWECoFLS+reFVtZd1m3tWg8EKSbfFykY8q86Q
	BrpGlxqh83q/38JxC3heR5fAOPr6KId6DORMuBl2sUiXboE5DVt88uf8GHBXqliKigKQsUgKcwf
	OBvABZsdgyOkUc+/Gyj3RQ43pB2H0RMKhh47pKgzWAL+1pDOhgDD1b9aJ4BrSx6ny23sOquVPKm
	xYujrEtq/RZ1EyaM0O/i8KgQextTJfOW5DGSXYsXXWJtIjhFAGjSbEhlVRb5swPz3uRFdRbjtM2
	jmFxxt6+NySro0tDGyIVTTjzPzMh8cCU8cJLVugogiFWXDdn1LuwlBYJlRZN4GSJwek+AfoslFM
	uWfr9FYVGr5N0a6dXaZpUVVnjMWILB4b17L3t9RwnuHrbhkVWpfL+PmvsVSRuvwgVBJUkBwMGyX
	SPc1pMPF/1jRN6YJ7Mml/ounRLtIrERNJ6ghxerIeBaH211gChPSmkz/D/bmFZM2qATl1fqwsYL
	Y/+1SvG0mSld8Vf7R7nwGqcrI+A0QrJp1b2wcQDzOgTpviNul9oYmnW5FCmK7iTjvXx4XK7lzet
	KkAZShRBjw4WodoHl+5BrX5OvETrK+SIQlNj7jhze9OzDqqnd+utxf1MmfJJaYs5ExdZKnqmhBq
	yqrz1HW6bnvj0+rHj0nSA8y1NJsO8iiiI4HwP+dUXAUXoD37JCuABOrqRhojJdT2gUnJ4+Spajv
	sYbs
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr10139184eec.13.1796634905804;
        Mon, 07 Dec 2026 01:15:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm38407119eec.9.2026.12.07.01.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:15:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH] gupnp: Keep events that arrive before the SUBSCRIBE response
Date: Mon,  7 Dec 2026 01:15:03 -0800
Message-ID: <20261207091504.3768327-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134193
Content-Type: text/plain; charset="utf-8"

gupnp-igd's ptest hangs in /simpleigd/dispose_removes/thread until the
300 s timeout. It failed in 3 of the last ~57 CI rounds on debian13-ci
(qemuarm64, musl and glibc), and it hangs in about 9 of 10 runs in a
chroot of the musl qemuarm64 image there.

The bug is in gupnp's service proxy, which drops every NOTIFY that
arrives before the SUBSCRIBE response has been processed (since upstream
26259bd). When the initial event (SEQ 0) wins that race, the next event
(SEQ 1) looks like a missed one, so the proxy unsubscribes and
subscribes again and the ExternalIPAddress change the test waits for is
lost. A packet capture shows the SUBSCRIBE response and SEQ 0 within the
same millisecond, then SEQ 1 followed by UNSUBSCRIBE/SUBSCRIBE.

Queue such events while the subscription is in progress and emit them
once the SUBSCRIBE response has stored the SID. With the patch, gupnp's
own ptest passes (7 programs, 56 subtests) and the gupnp-igd test passed
40 of 40 runs in a qemux86-64 chroot.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ep-events-that-arrive-before-the-SUB.patch | 167 ++++++++++++++++++
 .../gupnp/gupnp_1.6.10.bb                     |   4 +-
 2 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch

diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch b/meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch
new file mode 100644
index 0000000000..04276e4d51
--- /dev/null
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch
@@ -0,0 +1,167 @@
+From d8805729fa5589ba507048d4c73471be71b59c18 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sat, 5 Dec 2026 21:42:24 -0800
+Subject: [PATCH] service-proxy: Keep events that arrive before the SUBSCRIBE
+ response
+
+Commit 26259bd ("service-proxy: Fix endless loop on early notify") drops
+every NOTIFY that arrives while the SID is still unknown. That also
+drops the initial event (SEQ 0) when the device sends it right after the
+SUBSCRIBE response and the two messages, which travel on separate
+connections, are handled in the other order. The next event then has
+SEQ 1 while the proxy still expects 0, so it is treated as a missed
+event: the proxy re-subscribes and the new value is lost, because the
+initial event of the new subscription does not have to carry it.
+
+gupnp-igd's gupnp-simple-igd test hangs this way in
+/simpleigd/dispose_removes/thread: the ExternalIPAddress change it waits
+for never reaches the callback. A packet capture shows SEQ 0 and the
+SUBSCRIBE response within the same millisecond, then SEQ 1, then an
+UNSUBSCRIBE/SUBSCRIBE instead of the callback.
+
+Queue events that arrive while a subscription is in progress, as before
+26259bd, but do not schedule the idle handler while the SID is unknown,
+so nothing spins. The SUBSCRIBE response schedules the emission once it
+has stored the SID. Events of an earlier subscription are skipped before
+their SEQ is compared, since SEQ counts per subscription.
+
+Upstream-Status: Pending
+
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ libgupnp/gupnp-service-proxy.c | 71 +++++++++++++++++++++++-----------
+ 1 file changed, 48 insertions(+), 23 deletions(-)
+
+diff --git a/libgupnp/gupnp-service-proxy.c b/libgupnp/gupnp-service-proxy.c
+index b30e1e4..216afbc 100644
+--- a/libgupnp/gupnp-service-proxy.c
++++ b/libgupnp/gupnp-service-proxy.c
+@@ -105,6 +105,8 @@ static void
+ subscribe (GUPnPServiceProxy *proxy);
+ static void
+ unsubscribe (GUPnPServiceProxy *proxy);
++static void
++schedule_emit_notifications (GUPnPServiceProxy *proxy);
+ 
+ static void
+ callback_data_free (NotifyCallbackData *data)
+@@ -905,11 +907,12 @@ emit_notifications (gpointer user_data)
+         g_assert (user_data);
+ 
+         priv = gupnp_service_proxy_get_instance_private (proxy);
++        priv->notify_idle_src = NULL;
++
+         if (priv->sid == NULL)
+-                /* No SID */
+-                if (G_LIKELY (priv->subscribed))
+-                        /* subscription in progress, delay emision! */
+-                        return TRUE;
++                /* No SID yet: keep the events queued. The SUBSCRIBE response
++                 * schedules the emission again once it has set the SID. */
++                return G_SOURCE_REMOVE;
+ 
+         for (pending_notify = priv->pending_notifies->head;
+              pending_notify != NULL;
+@@ -918,6 +921,11 @@ emit_notifications (gpointer user_data)
+ 
+                 emit_notify_data = pending_notify->data;
+ 
++                /* SEQ counts per subscription: ignore events that belong to
++                 * an earlier subscription */
++                if (strcmp (emit_notify_data->sid, priv->sid) != 0)
++                        continue;
++
+                 if (emit_notify_data->seq > priv->seq) {
+                         /* Error procedure on missed event according to
+                          * UDA 1.0, section 4.2, §5:
+@@ -936,12 +944,8 @@ emit_notifications (gpointer user_data)
+                 else
+                         priv->seq = 1;
+ 
+-                if (G_LIKELY (priv->sid != NULL &&
+-                              strcmp (emit_notify_data->sid,
+-                                      priv->sid) == 0))
+-                        /* Our SID, entertain! */
+-                        emit_notifications_for_doc (proxy,
+-                                                    emit_notify_data->doc);
++                /* Our SID, entertain! */
++                emit_notifications_for_doc (proxy, emit_notify_data->doc);
+         }
+ 
+         /* Cleanup */
+@@ -953,9 +957,28 @@ emit_notifications (gpointer user_data)
+                 subscribe (proxy);
+         }
+ 
+-        priv->notify_idle_src = NULL;
++        return G_SOURCE_REMOVE;
++}
+ 
+-        return FALSE;
++static void
++schedule_emit_notifications (GUPnPServiceProxy *proxy)
++{
++        GUPnPServiceProxyPrivate *priv;
++
++        priv = gupnp_service_proxy_get_instance_private (proxy);
++        if (priv->notify_idle_src != NULL ||
++            g_queue_is_empty (priv->pending_notifies))
++                return;
++
++        priv->notify_idle_src = g_idle_source_new ();
++        g_source_set_callback (priv->notify_idle_src,
++                               emit_notifications,
++                               proxy,
++                               NULL);
++        g_source_attach (priv->notify_idle_src,
++                         g_main_context_get_thread_default ());
++
++        g_source_unref (priv->notify_idle_src);
+ }
+ 
+ /*
+@@ -1074,7 +1097,14 @@ server_handler (G_GNUC_UNUSED SoupServer *soup_server,
+         priv = gupnp_service_proxy_get_instance_private (proxy);
+         /* Get root propertyset element */
+         node = xmlDocGetRootElement (doc);
+-        if (node == NULL || strcmp ((char *) node->name, "propertyset") || priv->sid == NULL) {
++        /* A device may send the initial event before we have processed its
++         * SUBSCRIBE response (UDA forbids it, but the two travel on different
++         * connections, so they can also be reordered locally). Queue such
++         * events while the subscription is in progress; dropping them would
++         * make the next event look like a missed one and force a
++         * re-subscription that loses it. */
++        if (node == NULL || strcmp ((char *) node->name, "propertyset") ||
++            (priv->sid == NULL && !priv->subscribed)) {
+                 /* Empty or unsupported */
+                 xmlFreeDoc (doc);
+ 
+@@ -1091,16 +1121,8 @@ server_handler (G_GNUC_UNUSED SoupServer *soup_server,
+         emit_notify_data = emit_notify_data_new (hdr, seq, doc);
+ 
+         g_queue_push_tail (priv->pending_notifies, emit_notify_data);
+-        if (!priv->notify_idle_src) {
+-                priv->notify_idle_src = g_idle_source_new();
+-                g_source_set_callback (priv->notify_idle_src,
+-                                       emit_notifications,
+-                                       proxy, NULL);
+-                g_source_attach (priv->notify_idle_src,
+-                                 g_main_context_get_thread_default ());
+-
+-                g_source_unref (priv->notify_idle_src);
+-        }
++        if (priv->sid != NULL)
++                schedule_emit_notifications (proxy);
+ 
+         /* Everything went OK */
+         soup_server_message_set_status (msg, SOUP_STATUS_OK, NULL);
+@@ -1252,6 +1274,9 @@ subscribe_got_response (GObject *source, GAsyncResult *res, gpointer user_data)
+ 
+                 priv->sid = g_strdup (hdr);
+ 
++                /* Deliver events that arrived before this response */
++                schedule_emit_notifications (data->proxy);
++
+                 /* Figure out when the subscription times out */
+                 hdr = soup_message_headers_get_one (response_headers,
+                                                     "Timeout");
diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb b/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
index 6ba8a0689c..632d2b3eb2 100644
--- a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
@@ -6,7 +6,9 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 DEPENDS = "e2fsprogs gssdp libsoup-3.0 libxml2"
 
 inherit gnomebase pkgconfig vala gobject-introspection ptest
-SRC_URI += "file://run-ptest"
+SRC_URI += "file://run-ptest \
+            file://0001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch \
+           "
 SRC_URI[archive.sha256sum] = "a1ee07b7b12673c32d7fc73ca158a50c1a4dc69ab35b65e94d24d38ac875345e"
 
 SYSROOT_PREPROCESS_FUNCS += "gupnp_sysroot_preprocess"
