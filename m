Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102464.1797348441074336016
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QBdGDBNv;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1564782eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348440; x=1797953240; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lZuHwAKM3FREDe0AYzR/funv/fpXzBEeiErkQZ+Ono=;
        b=QBdGDBNvZhIZ4UjSJVPiX7GdtmPg412G+XuKK0KObtsbXuJi54boimqwfT/HAFDrtc
         peqFBmfa6WHxUiO9Rd6PJpobX9FNVgiKwhy6+gNXO8bDF9IjiZRwD3/Wv5XQkWcl33Xm
         mdBxSoeCXBWv+qgl3wd2SU+CfHB3SVp6soZ0fPjW0LT/fwEvOyBottWt9GjNulpcWXYl
         /7bWnwRTGugEGoj/3iWTSubeBfjDYQnoD3VRyqSglaxJHej1th+e0KXb2zLANQqF0tA2
         pjc1BNe5KBYi1l4gCfghCxcckY1r4XnyRSlscAQcS8e8P7NSiEPArCq2H98cmQ5dy4N9
         hUoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348440; x=1797953240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lZuHwAKM3FREDe0AYzR/funv/fpXzBEeiErkQZ+Ono=;
        b=lGHEwdIwHGVAueLpF+M+HrnVSWL2anMhbtyWSylAnQTQVShc6iq8Gu/6nLWSJfimhj
         PCiTnLhrMpW4QHSyTVKEW0zmNxxyi5iYRfJ7jAktaK7c3ZWTFv/3aJLOCtugnPJFehub
         if4wl8c4Zlsxe4kzC3zX9uePfev631joX/WyE4mmRqHc85i5eK+Y6Yr2m1wFWdTDxygg
         bgqUjQbPcRsw5M7YTAtvEjF4KRd4KNn/hTIhgVGkTyMosQixXdHFh6/WHuUk9TCT3zL1
         qsvayBIe2XXpeLYTYk1fILJHv3BsJLTsd4nU6SJBG5T/lsrsfA7BCheVmu2GXMWgFWQ8
         LhXA==
X-Gm-Message-State: AB4q+uE4axIctO1YfUB4BUaDBZZKCxAiWRxRlTsvXc6zNJfeVh1pbMD4
	xHR0jKmU7Lb9sEBDGOlINooIwhGodwef1nnyioUUcezl/zFPcF2UNkVv7w8aGDvWcpo=
X-Gm-Gg: AZFdTZfP25yv916DEuX4Ph0Cm5InJrAsQztpc4afG3U3B5hp9I5d54HNXx/7Y6efafW
	wHvBAmfUt7JhnrBO3xEBqDhwOza6xDI3T1m9q4OqLyw//8Rv1AysYSJnkPNV+fyd8NpSXhXEMvT
	uqJnhZbvgy/alV2yRt9DM6p3WByM9AukpxoRZcjwUtpfvoX094YuHhcBp/14TDoYgfG1qbH7E4d
	I4AOaty5QA7zliorxhiHa0HICfetG7ftQyrIu8vPeYYgui2CiAkoOVN65Q4dP0vp/r75mv3a9nM
	Fk9GI/tPhgjv09uWFNMZ9NIVpvi2p2hvXfaOQ7n4t8G7A+JjWPOuwlgW0Ki332nUwfEsE2XxwJR
	nNn8HzAO7ANoY6b5kVf1p3xQLSI7vpAcANydIUm56uCLQWFk8i0ndm0JPtJOEGhp+eJmBC38hbW
	LwUQgPN3Wo6UvH7mK3o7/U3tvN6NGqXLETxpodSg7Evfq5CoiR3SwQwRiat+qjoZ9cBiMLkfNh6
	0u6rtZpPCvJ/BPP0KSZ1FZ3Bl/z8ooLW33ekEaiyncxITxgChSESIqgn+anvSev58EMN4gVrvqX
	T34X+wDSCA+RoddyYUmJSZkXvIhKgRNPqqgyRdK44MPx7rTrLXS/v2ATQW+CTMei5J5BiIL8RrS
	BtXPIvGIIfWBs0kDBy/XkHYBr1FxpCugsuqzEHoaVMowJTaliO3bPDmzRw3MzYwBEJIVyTncWFt
	IJYBTezVroPPYQovkJdVSZVj4HHoJ/lc/d6DHcOPMbcZUPHs9Y2oKQVESyoheAnZly2hC+VMAlZ
	iJTbJfxn01w8VtMJArdW9QiZjo9kwvjhkLEnS3+m3aoBTSGSpyXTwqioml+5qgKu6mpB/pxhytH
	htX652HGUL7TXoy1BI0QUgz0JlcwiyTNqFMfBl3TQZVmJVE=
X-Received: by 2002:a05:7300:2384:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a40b117c1mr3271663eec.23.1797348440310;
        Tue, 15 Dec 2026 07:27:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/6] paho-mqtt-c: Upgrade 1.3.16 -> 1.3.17
Date: Tue, 15 Dec 2026 07:27:11 -0800
Message-ID: <20261215152713.3934603-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134477
Content-Type: text/plain; charset="utf-8"

Asynchronous client: outstanding subscribe and unsubscribe requests and
partly written QoS 0 publishes now fail with
MQTTASYNC_OPERATION_INCOMPLETE when the connection is lost, and
persistQoS0 is read only from MQTTAsync_createOptions version 3 or
later. With OpenSSL 4.1, hostname verification no longer falls back to
the certificate CN (an OpenSSL change).

Add an upstream version check for the v-prefixed tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb}           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/paho-mqtt-c/{paho-mqtt-c_1.3.16.bb => paho-mqtt-c_1.3.17.bb} (90%)

diff --git a/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb b/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
similarity index 90%
rename from meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb
rename to meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
index 607a44d9a4..c374fd4e21 100644
--- a/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.16.bb
+++ b/meta-oe/recipes-connectivity/paho-mqtt-c/paho-mqtt-c_1.3.17.bb
@@ -14,7 +14,8 @@ SRC_URI = " \
     git://github.com/eclipse/paho.mqtt.c;protocol=https;branch=master;tag=v${PV} \
 "
 
-SRCREV = "4a939ddb01eea581a32fd6f0adcfee51b91d2601"
+SRCREV = "3d4c01fa50d96e62f13e8a3634105d90379e79a5"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "openssl"
 
