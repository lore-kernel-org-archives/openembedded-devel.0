Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.503.1796519047356767470
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lVKBqCdO;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so3533641eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519047; x=1797123847; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3AGUU4TuA1oLTFbzGDit8tr7rRbVj7p2hq7HKFZBmo=;
        b=lVKBqCdOz4hzfvWSlq4iX8jBIINJ1eFVN/DlEFMepxNreXvybLbsg/xjdx2FNOa0H+
         etkfqmQUf5iw+cRKQSXpQtmivE5Sk7yUiyuTheDPp6iJSN3qdEE8MZT3Oi8/wdXe3XBI
         yuDF+azjDBgBG9j7L94f6nAxYXAuqyFvsG0WpCsD6Lflv1PufvnFMLOZoxMgjCr4OWtT
         KYnPZkaK6OB3ql9NgZx5+x/917s9SRUbM4bVUy6jGWQCFIBgCNplJqDkSp1fxzU9+G9y
         SOIC8nXlcB+mRskeIenGoYRriA2PJlMHAIj7WOYCzho5bYI1mAOcgdcXNoEV0UnfQAzG
         ziZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519047; x=1797123847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l3AGUU4TuA1oLTFbzGDit8tr7rRbVj7p2hq7HKFZBmo=;
        b=d0IqDHsAUWO0LvAggs5EBaUz45q+4owZenj0Bley9NvnQMikiiQBo96dm9LiV8LN1o
         wKge0HfyD15SUfEYXDbYJs69QvQKdRhweGI0+Iu2Q+g4183Gh991cmXLHEj2cdmYJ8EJ
         EoZhCgGdXaM7/9JY8/2jK75GMYDGLzd4BOC0ThKJv+nofOI9HZaIkpA0i2qxsrdueUhx
         OKEOk0vd8vSDN2k2mJHuxn3qiVpDsceWOHXH0thizx08wPBu4xosBv7j9XNLkRzuip9S
         2FWwAGuQ/iAhuSs3E+cOMX3eGnaGnX+4SUvQOhIUkwlTbQJW7GnR5dia5lh+qS8vAgjB
         pIGg==
X-Gm-Message-State: AB4q+uGrcZzjD3mDGkdBzxI9juDDumOKVMMu/oMHvAa9hXWPdc3jc2Ig
	Ykxe+t6MVanugIxFcZOuDc32WE68Nv7eGYNZDSb6BD8add/VJkW24MoJFQrU6C5qosyaOA==
X-Gm-Gg: AZFdTZfgiECjeHt4vKSl1JpDGVW8H6J29dhMDJUnnHjmtcv28w/ZeglEabSYlfKFcl2
	paIbryODnwX8Hd/alsXZIvSkEUAPMTyx9q9yzXoyTR7QVBkE0iDyUWge4wUFdaw087lAg9Jm1J5
	kXmAGwVOwUix+zJsJcspQSW3JsaES7M5zIdMvPpzIeWLOz5glCfOOy6juhv6pnNlpIcQYCA1tFv
	CO74gNAJsfi72zvrY9fNg0LPx+ekEkuxKv9KXFWIehVl6+jIAwPTqOjZ7O0NuN65rMWI9nqN5NJ
	kQb4vPFtYg2K72R1m7Rt26U4DNQOa7Amwz0jJ0bRj57qTYCYouaMrU2w90Aghp0xdpUqO2uY+DR
	CnDWvIgvj862j8jhe9hcW/r8ExkzPsGopsJtAk6/aLfgVUImy4HtjA++9K1u0xjSAQR1uGQWRyv
	auQedTIpQejBonUC2p4UTbgcXW6CerFxV7dkD973qfGmGacJWbYOJoljiY3+bMCzPuSmuzZxL5b
	kryFfSelKf7BoxL4TQ9fSEiu6x4HhLmSJnQ8+fAKm2X292GUolnNexvo/ws9yBDDwaJk4zEx5jm
	Zn/dSVZT1RYwG3dxDTJBFCalj9WkriWuge33gE4ggrduXXFuRr0c6LMjTB6Dr/BRbaq5MgmgUmd
	lgMkZjDVs8nLhbUe2nJ07G2btX1gUhhYUq/5SsnuWxqRD9aCVxyzG96VkRyQvditxiJsbIrWQER
	VyBsA4u0ypMClrOG9lSEE0bt3Z9DQOq/i+ffLPnVI5plFcXMscvxwmsAkgxD3qWhauKQ5MQgeTE
	IdMGVUAl3SoSDe5dLvsgnqbSFbvATZvHZOxRqAHcp9vSpgh8KuWFNrUdX83IZ4o7QhiCTKHxLzr
	nrvJ
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr8324538eec.13.1796519046669;
        Sat, 05 Dec 2026 17:04:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm26164742eec.25.2026.12.05.17.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:04:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/2] packagegroup-tools-bluetooth: Use PipeWire for Bluetooth audio
Date: Sat,  5 Dec 2026 17:04:03 -0800
Message-ID: <20261206010403.1254310-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010403.1254310-1-khem.raj@oss.qualcomm.com>
References: <20261206010403.1254310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134134
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the PulseAudio Bluetooth
modules cannot be installed. Pull in PipeWire's Bluetooth audio plugin
(pipewire-spa-plugins-bluez5) instead, when both the bluetooth and
pipewire distro features are set; PipeWire only builds the plugin with
the bluetooth distro feature.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../packagegroups/packagegroup-tools-bluetooth.bb        | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/meta-oe/recipes-connectivity/packagegroups/packagegroup-tools-bluetooth.bb b/meta-oe/recipes-connectivity/packagegroups/packagegroup-tools-bluetooth.bb
index f976ca109c..8dbb7003bf 100644
--- a/meta-oe/recipes-connectivity/packagegroups/packagegroup-tools-bluetooth.bb
+++ b/meta-oe/recipes-connectivity/packagegroups/packagegroup-tools-bluetooth.bb
@@ -15,12 +15,5 @@ RDEPENDS:${PN} = " \
     bluez5-noinst-tools \
     bluez5-obex \
     bluez5-testtools  \
-    ${@bb.utils.contains('DISTRO_FEATURES', 'pulseaudio', \
-        'pulseaudio-module-bluetooth-discover \
-         pulseaudio-module-bluetooth-policy \
-         pulseaudio-module-bluez5-discover \
-         pulseaudio-module-bluez5-device \
-         pulseaudio-module-switch-on-connect \
-         pulseaudio-module-loopback', \
-        '', d)} \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth pipewire', 'pipewire-spa-plugins-bluez5', '', d)} \
 "
