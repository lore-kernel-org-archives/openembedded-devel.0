Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32573.1797073471440299473
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GnmBzaqD;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4311709eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073471; x=1797678271; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKz/fB0jEeVBIS3N9KwSw++nBbDDVt++g5debxwXVuY=;
        b=GnmBzaqDIq+L1EoWkDcnX97ZLa8lzX15m/ZD7b7QF//v08GQR7JRFkz764XwMElSky
         OkI/wXxoYa78a4qYY55OV4AYGSrHCzJg00HHq0/ehsGpXRDLOiIRpzuFVD0UvodTuqgy
         pIiMf16LBBiK41wf5639xnKCXorVA7zWt2UYtmvZwvwo/6BPpMqDz0KWUvkyQbtz3Ly7
         oCwMmYl8dIGid7CG/7hdiKQfsl1Wn4zYKOLrOpnC9+4QeTnAOw2v6Y+pFDsUR73w8o92
         k1WtIl29X9hIXAwYFnFv2F8qjOUryRQyLCBrBEoZ5hfwde3LhOhkcc0ZwmSx+ms4MTrD
         wGnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073471; x=1797678271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKz/fB0jEeVBIS3N9KwSw++nBbDDVt++g5debxwXVuY=;
        b=hpQRvBIYlMQppTYa2lCup+Pggk8bKE6DSrXxWQ19j75mHuhqMyIZAjYwL5uLApQKJ2
         FOsPta/0qdtFAlrX6yUhj5TzD11dOi9+LofY69QTQs10PbG/cl8WBj2r4IZWRzNWZj9U
         VeMOk6qFpUiRg3pywMKTM/j9lXNLmSaAc5K0vZrFsqGX8KmI0ihiJSAqAvsAV04p4sw2
         EGBSxVwJH1f8TC5QrqFVbP16aK0QcMF14K/TRkZiA/jkNPUMKCZUVq4i9HV5eIAw+Sk2
         rxV1jxCJpOOZLPybmAwqZlesR6kzpdJH7Vj8yjuvbi4qBUUGy3Sz51OmDATw47Jicc9U
         MM2Q==
X-Gm-Message-State: AB4q+uETwozMVuS71z1FLQjQ9XopTawaAYy2uZGiph7vmwlhRNA0whXS
	7dVQ6aCu+9XOfxWVQr1+84AQgqfL0+ze8jJlMX9IqlKV8uJ20qAnYnqSHDntvcOlP3U=
X-Gm-Gg: AZFdTZd7e2caPJnQVtyHjOQPATOFPyrOCKWt9vnl3fRT/0wC8rDmGtDXWKYAeF85QKn
	wTj0cT1EBUQdYvxwasf6Yjyq8n5BKaoPrFJCFjQshVJZaZfDy4WFzwkQdh+dtSWVYvJ4L7Uy2JK
	CV/t1mdTCKx55zWGbL3rw1M9LCxv3c2Vrv/0SWWChCquo1Q6iZXmccJ7oxBtSJLVfAHW9byd6k0
	wQQdpAaK9RTVAz6SlPXdC0AdBjIJC/7I5ffhJKyobElfv/Ng8gd2N7kQz9oHqK9kt/dKeMr6N0V
	7QBnOsh9QUSzdM+Xq0q7r8iurD8BUmPL73T/JTRLrfKr3oRCYFP/pyx5V4FXSjosnTZRA9A1Yb3
	Yi9bg/lDdMIKcWPxcECcSlh8qO9OF9lWR6qo1RD2+areh4TC1BYbK+RHV1h/4UtlahghFpSQ4wO
	sSOcDmSSH4wTXuoNm+aPyF2gmvSm5TC/r56QD7T6oZgPzH1HLFnNTaC44p/PZ1drazzo6KyJyLF
	mqufy2lYxA2JVLMGl3zqbRgW35Eiy9EelnFKtI7ht858cqknmDYRjawNJWKq6tZgIj5/sU1sULu
	UXqAVJMXUrLSLN4kkpGZyleACexkG6MQutcbyYamlvyBiY5eeKAvNY21u+QcLTOlG5+92IFeEKj
	RXMjiS/m5BXzO3f0y6yRJaXrFOGF4qhzJIe2xcGzpEZbqANoKFyFB0Zf46p4Ah2XRLdNxZEm0aQ
	4oRPzK9GsPLFHVG11AnZZCf6uOY2r05c3Xz5rS0iG8Uqzc/4ir85pebOd6NP0FByuBvQxxgeITw
	T/CutUuGHDsCvvAuIa1kU4w8BnyZ/mu/3XpWIcZEGdJzsnVidZM7SSoznMTDsCsPsZQNOFtYAP0
	BoM3wWARXlLjyPQlFF5SIRawCg==
X-Received: by 2002:a05:7300:3b07:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389fc909177mr698436eec.12.1797073470820;
        Sat, 12 Dec 2026 03:04:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/5] vulkan-cts: Upgrade 1.4.7.1 -> 1.4.7.2
Date: Sat, 12 Dec 2026 03:04:24 -0800
Message-ID: <20261212110424.3650877-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
References: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134364
Content-Type: text/plain; charset="utf-8"

Maintenance release of the Vulkan CTS 1.4.7 series with test fixes.

vulkan-cts-sources.inc regenerated with the refresh_srcuri task.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc       | 2 +-
 .../vk-gl-cts/{vulkan-cts_1.4.7.1.bb => vulkan-cts_1.4.7.2.bb}  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/vk-gl-cts/{vulkan-cts_1.4.7.1.bb => vulkan-cts_1.4.7.2.bb} (95%)

diff --git a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
index 9be5f4a3ed..541df5512a 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
+++ b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
@@ -6,7 +6,7 @@
 RECIPE_UPGRADE_EXTRA_TASKS += "do_refresh_srcuri"
 
 python __anonymous() {
-    if d.getVar("PV") != "1.4.7.1":
+    if d.getVar("PV") != "1.4.7.2":
         bb.warn("-sources.inc out of date, run refresh_srcuri task")
 }
 
diff --git a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.2.bb
similarity index 95%
rename from meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb
rename to meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.2.bb
index 63827ac6a1..6ece3596ca 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb
+++ b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.2.bb
@@ -2,7 +2,7 @@ DESCRIPTION = "Vulkan CTS"
 
 require khronos-cts.inc
 
-SRCREV_vk-gl-cts = "0d18b347943e5e843529a05c95220e27fe30c538"
+SRCREV_vk-gl-cts = "bd3cef040530c66b56a7ad0dbb4d853e44588d5b"
 
 require vulkan-cts-sources.inc
 
