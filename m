Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71937.1797931799970261873
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=eRcMuhch;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=Cz82/3Nz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BB1b3962756
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mzNuPP1aiN0NdlEMjY5UmMgG13LmA2bnqaZTrU9A1wM=; b=eRcMuhchax4YssjV
	ZwsoMCBzZLl+HRDF7YFTgdJC/4Sq2kh8ceeAlGjMS6LKNDfEb8lczkGezyAAhJVC
	8IiJp6poa3HLrI1oVxUiP1t3VYtRunDZilICm3+6AvY0379a3j8Pj6HgTNmW/n/q
	26dO5PL5NKJOaPg7SXoFE+2cKeq45/SHSDO5DViD4uJ9QceTaVfnXRv8KyZSzJK1
	GwgSZd+fGS6UrcPFkixTs+0A6C6G10M06AJ4eeKf2aAVos5njERNMKIBirRYSHdB
	nZrIl59dr+v2JHa1pCC/dIhDbCfNGNnX8wcr+kciezc7r9gfCAwFQsNU+SCLuujB
	/0XyUQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:59 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so1639777c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931799; x=1798536599; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzNuPP1aiN0NdlEMjY5UmMgG13LmA2bnqaZTrU9A1wM=;
        b=Cz82/3NzHE06bgMZCKhXkGCri0u+SnyqlS/ScsVXXVaSMjjj8GFu2P6eYqW63XPHqF
         wh+K+7gtomffWPWcwJbjUQNRF4PYR2lhos/m6Ig7zuHUxyZLFhGmWfTL7Z3zIJ8fdXyA
         eZEZk9kzc6Is86ReVI8kcEmS73VStQMDPOoqdYIyl67bAgu5gvjhFQKSWmUzZDAmBoAx
         we1Adj8RSt6bLFyvtXVc6yuqF6Pi02p/wu8HheKGav5TpADmUMyjkcaS7q8KzLTFd/Dr
         fe2jwYFn5Bd2WZw35+F++72tmkHkilCMAQ8VK2KC/UywuJizrNHW6DB1Cm+IzNkm3z2B
         C/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931799; x=1798536599;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mzNuPP1aiN0NdlEMjY5UmMgG13LmA2bnqaZTrU9A1wM=;
        b=iq1vCtmxPYccGeBmDcn6IzfkjntXLhqUyboAJTwPapB6VGn0IyRDe34Lv7LTWsGcgi
         xKkctbyS12h423dp7NUV7yFwPoS0K3uZV6t7mHZb+Vyx+ARm8kbzR987J5L71nT9ISSD
         9BzyG6ye3e9X4lgs4ZgrxGO5atIqCBTLyJ/qK5K6E3h8lJfrCyh6on3DqKkFBIF/nyeB
         e9WBNo/tUiGXYfIloer8/mSNogRCb5Vkx77Y8NTpQo3yrbt6LGryA7sd9lGZK55WO2Gt
         F0JdL1Y5kRS2owZ6sVw5qJzhiLWV+towTjLlrEvDImcdf3I3NSetKz2y/cdGVKgLyLTR
         pFmQ==
X-Gm-Message-State: AB4q+uG8n8SO4Fq/DMb/WjfIv+dIBgN4Qi0uzavbc3bRuLHX7ukcGKTD
	bHEK2BALQzvsxACkoXqrMj1bjjaEKuE6guiYt9aop4ZQp6w9DrEVV38L9PD9z7/KIXeq57Sc4ur
	6tb24RFHOxR/IJG8Y5p8x/nCjhkKQniKgnwRF+9WeTZ75yBIpqY/DmLkkkeFWMYQWpUvjAqARYj
	IJSPIByYj3tEpZZS61gKMyTw==
X-Gm-Gg: AZFdTZcw9zx0/a75nHyIIqnrCe9xs419GzEu999QcvxM5tw0fgnsjbFS/7nuIlAyI2w
	IBNW5ScGJf/3q4qP1DSBJL+85hHFSnL49B6mFJ8xmPSDupdrOwVe0FENatY9Wb0uurLMVJwJGFl
	myj6fWsMGHbQx6wjrGLXNwXQ8x9lwL60fapNvQ1Y71l+kq3kQK74ZFPE2sjf9Kim/hoZeEn48f4
	nc9+Lfid833gNU2gbZNfp+QaI0Gx7gJA6JkCHA0mmEyBni3osyXsVkpYLmcXQKhmJSn+7GfF/oM
	miWpzHhJSoiY5L2WwXQeQBBTQSg2sOzEhG0gYnirQqed3FVMt5u3gnIIny+7j+bxQXYlX1qE/Au
	Lf/uLYn8/M+2aRCXW22FB8vZM9nKirDgeqxNmZKIp58MLz3yRWVM3A4W3z7iEqxwtM8Sea5vGQJ
	4IOxGy2t/z6uZjDM8=
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c9b741404amr1259944c88.6.1797931798686;
        Tue, 22 Dec 2026 01:29:58 -0800 (PST)
X-Received: by 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c9b741404amr1259923c88.6.1797931798049;
        Tue, 22 Dec 2026 01:29:58 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:57 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 41/56] gupnp: Keep events that arrive before the SUBSCRIBE response
Date: Tue, 22 Dec 2026 14:58:37 +0530
Message-ID: <20261222092853.1254691-41-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwlehzZ29cXV5
 vhONM7Tew6qxJmJxE3oE9rBwCQC3dSZrDDeuDiUV1Nwthk/lq/qPh+eUfyIN3n/yFDHuHdWJ2zC
 7t76XWiwmeXfECYIJChXYW0Obhz1H28=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzjuufLfOTBM0
 MoDHg4q0mTjdV1tRZuhXUUDog3+4/BgA7mF6iBcq8I2TrzASkpSu18fI1hs1087OBRxQvWqlUrp
 Tod8zPbjTfpYRA8uz0THFLRnkgu6DNPSNjAnGECYprnplu3BwVUWifO9IfTzdwDt5VwxwYscYXS
 iK5zOGhLXFZj39GvSoUBhKKchWK0xBtnDQxmpuMvOb9wnIQ1oU8j75rcqR+MhQt5QPHTffMA+Sh
 rVg1UvDGNE1o6vVxRo5mcZJnyTZCShNgCyQPw7KB4nNlgv/g+ZV7XmOJFzIWBaA3BkYQyw6dI0b
 f6JP0Z6sVyHTBZMKJkMmcAz88JSzxxMWfC8aB39BBuemjhoLvp+ClDkJp0l4tBXix0orXpfnYEU
 g2B3N6Bj1NapEkym/+j0ie/lm98LQOlOxi84wHQnJb0Ttzhw3rCsjbzM+rSWDoTzt7s5BDN6Daw
 +yRJmJGeAXMHOmFhL+A==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a4317 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=GNzqqXfBLtWwT_xY8qAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: 2ErdkPCo79x8FPWa-UNo40wHbOs15TpP
X-Proofpoint-ORIG-GUID: 2ErdkPCo79x8FPWa-UNo40wHbOs15TpP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM9BB1b3962756
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134837

From: Khem Raj <khem.raj@oss.qualcomm.com>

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

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c781ab41ad2fc8bd2943006d011a012d3e277204)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...ep-events-that-arrive-before-the-SUB.patch | 167 ++++++++++++++++++
 .../gupnp/gupnp_1.6.10.bb                     |   4 +-
 2 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 meta-multimedia/recipes-connectivity/gupnp/gupnp/0001=
-service-proxy-Keep-events-that-arrive-before-the-SUB.patch

diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-servic=
e-proxy-Keep-events-that-arrive-before-the-SUB.patch b/meta-multimedia/re=
cipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-events-that-arrive=
-before-the-SUB.patch
new file mode 100644
index 0000000000..04276e4d51
--- /dev/null
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy=
-Keep-events-that-arrive-before-the-SUB.patch
@@ -0,0 +1,167 @@
+From d8805729fa5589ba507048d4c73471be71b59c18 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sat, 5 Dec 2026 21:42:24 -0800
+Subject: [PATCH] service-proxy: Keep events that arrive before the SUBSC=
RIBE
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
+diff --git a/libgupnp/gupnp-service-proxy.c b/libgupnp/gupnp-service-pro=
xy.c
+index b30e1e4..216afbc 100644
+--- a/libgupnp/gupnp-service-proxy.c
++++ b/libgupnp/gupnp-service-proxy.c
+@@ -105,6 +105,8 @@ static void
+ subscribe (GUPnPServiceProxy *proxy);
+ static void
+ unsubscribe (GUPnPServiceProxy *proxy);
++static void
++schedule_emit_notifications (GUPnPServiceProxy *proxy);
+=20
+ static void
+ callback_data_free (NotifyCallbackData *data)
+@@ -905,11 +907,12 @@ emit_notifications (gpointer user_data)
+         g_assert (user_data);
+=20
+         priv =3D gupnp_service_proxy_get_instance_private (proxy);
++        priv->notify_idle_src =3D NULL;
++
+         if (priv->sid =3D=3D NULL)
+-                /* No SID */
+-                if (G_LIKELY (priv->subscribed))
+-                        /* subscription in progress, delay emision! */
+-                        return TRUE;
++                /* No SID yet: keep the events queued. The SUBSCRIBE re=
sponse
++                 * schedules the emission again once it has set the SID=
. */
++                return G_SOURCE_REMOVE;
+=20
+         for (pending_notify =3D priv->pending_notifies->head;
+              pending_notify !=3D NULL;
+@@ -918,6 +921,11 @@ emit_notifications (gpointer user_data)
+=20
+                 emit_notify_data =3D pending_notify->data;
+=20
++                /* SEQ counts per subscription: ignore events that belo=
ng to
++                 * an earlier subscription */
++                if (strcmp (emit_notify_data->sid, priv->sid) !=3D 0)
++                        continue;
++
+                 if (emit_notify_data->seq > priv->seq) {
+                         /* Error procedure on missed event according to
+                          * UDA 1.0, section 4.2, =C2=A75:
+@@ -936,12 +944,8 @@ emit_notifications (gpointer user_data)
+                 else
+                         priv->seq =3D 1;
+=20
+-                if (G_LIKELY (priv->sid !=3D NULL &&
+-                              strcmp (emit_notify_data->sid,
+-                                      priv->sid) =3D=3D 0))
+-                        /* Our SID, entertain! */
+-                        emit_notifications_for_doc (proxy,
+-                                                    emit_notify_data->d=
oc);
++                /* Our SID, entertain! */
++                emit_notifications_for_doc (proxy, emit_notify_data->do=
c);
+         }
+=20
+         /* Cleanup */
+@@ -953,9 +957,28 @@ emit_notifications (gpointer user_data)
+                 subscribe (proxy);
+         }
+=20
+-        priv->notify_idle_src =3D NULL;
++        return G_SOURCE_REMOVE;
++}
+=20
+-        return FALSE;
++static void
++schedule_emit_notifications (GUPnPServiceProxy *proxy)
++{
++        GUPnPServiceProxyPrivate *priv;
++
++        priv =3D gupnp_service_proxy_get_instance_private (proxy);
++        if (priv->notify_idle_src !=3D NULL ||
++            g_queue_is_empty (priv->pending_notifies))
++                return;
++
++        priv->notify_idle_src =3D g_idle_source_new ();
++        g_source_set_callback (priv->notify_idle_src,
++                               emit_notifications,
++                               proxy,
++                               NULL);
++        g_source_attach (priv->notify_idle_src,
++                         g_main_context_get_thread_default ());
++
++        g_source_unref (priv->notify_idle_src);
+ }
+=20
+ /*
+@@ -1074,7 +1097,14 @@ server_handler (G_GNUC_UNUSED SoupServer *soup_se=
rver,
+         priv =3D gupnp_service_proxy_get_instance_private (proxy);
+         /* Get root propertyset element */
+         node =3D xmlDocGetRootElement (doc);
+-        if (node =3D=3D NULL || strcmp ((char *) node->name, "propertys=
et") || priv->sid =3D=3D NULL) {
++        /* A device may send the initial event before we have processed=
 its
++         * SUBSCRIBE response (UDA forbids it, but the two travel on di=
fferent
++         * connections, so they can also be reordered locally). Queue s=
uch
++         * events while the subscription is in progress; dropping them =
would
++         * make the next event look like a missed one and force a
++         * re-subscription that loses it. */
++        if (node =3D=3D NULL || strcmp ((char *) node->name, "propertys=
et") ||
++            (priv->sid =3D=3D NULL && !priv->subscribed)) {
+                 /* Empty or unsupported */
+                 xmlFreeDoc (doc);
+=20
+@@ -1091,16 +1121,8 @@ server_handler (G_GNUC_UNUSED SoupServer *soup_se=
rver,
+         emit_notify_data =3D emit_notify_data_new (hdr, seq, doc);
+=20
+         g_queue_push_tail (priv->pending_notifies, emit_notify_data);
+-        if (!priv->notify_idle_src) {
+-                priv->notify_idle_src =3D g_idle_source_new();
+-                g_source_set_callback (priv->notify_idle_src,
+-                                       emit_notifications,
+-                                       proxy, NULL);
+-                g_source_attach (priv->notify_idle_src,
+-                                 g_main_context_get_thread_default ());
+-
+-                g_source_unref (priv->notify_idle_src);
+-        }
++        if (priv->sid !=3D NULL)
++                schedule_emit_notifications (proxy);
+=20
+         /* Everything went OK */
+         soup_server_message_set_status (msg, SOUP_STATUS_OK, NULL);
+@@ -1252,6 +1274,9 @@ subscribe_got_response (GObject *source, GAsyncRes=
ult *res, gpointer user_data)
+=20
+                 priv->sid =3D g_strdup (hdr);
+=20
++                /* Deliver events that arrived before this response */
++                schedule_emit_notifications (data->proxy);
++
+                 /* Figure out when the subscription times out */
+                 hdr =3D soup_message_headers_get_one (response_headers,
+                                                     "Timeout");
diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb b=
/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
index 6ba8a0689c..632d2b3eb2 100644
--- a/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp_1.6.10.bb
@@ -6,7 +6,9 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D4fbd65380cdd25=
5951079008b364516c"
 DEPENDS =3D "e2fsprogs gssdp libsoup-3.0 libxml2"
=20
 inherit gnomebase pkgconfig vala gobject-introspection ptest
-SRC_URI +=3D "file://run-ptest"
+SRC_URI +=3D "file://run-ptest \
+            file://0001-service-proxy-Keep-events-that-arrive-before-the=
-SUB.patch \
+           "
 SRC_URI[archive.sha256sum] =3D "a1ee07b7b12673c32d7fc73ca158a50c1a4dc69a=
b35b65e94d24d38ac875345e"
=20
 SYSROOT_PREPROCESS_FUNCS +=3D "gupnp_sysroot_preprocess"
--=20
2.55.0

