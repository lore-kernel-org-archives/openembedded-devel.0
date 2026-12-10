Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13700.1796875471381299531
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yobuiFbf;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso274118eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875471; x=1797480271; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mTkWy5v4ZXTromSDd0CM0ZZP5te3k1i8kzFIQfd7w0=;
        b=yobuiFbfdHaLqWoZh3zLNnnyIJLeZ1D4+6dv4rMDxVSFX/jw7EpRp8b2w2Ke8WCqKl
         j7i+k5slbRINUWLQVuuyVrDJn1u8LO6Ae3BXHQe2t2DGK83pC/p21R01wyiQCSVTGq+R
         4tIBJJ58Oz21SvPnS4KaldWu/xz5YpmevIXQrYgdibMai25aFmzEfbnvp5JOv7X46YaF
         sbXiMpz3Nth4UK2w7VKKd9gyvYYqnyXP7HzoL1+EW43Y9VXtkzEHjEtBt+Q23w6enns/
         MKj5TwWCOv7iQmoHThgDPWdzu5NJXMLZS71KgjYASk9Wr75bHRiDKmodyIOANf+RmT1Q
         isEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875471; x=1797480271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mTkWy5v4ZXTromSDd0CM0ZZP5te3k1i8kzFIQfd7w0=;
        b=S6GfktJWnfxwFOTugjhoFMrJesUhajWHekcKjFQRHWtJgU9MEprgUOnOh1m+6HQoEv
         JF5AQUwlpGOoKaYdhEUJ4Ww+ImCg/nS/5GvGjq1RXt539+CMaXnce2YJhqAugctAuYAQ
         w+NKVhHfo26u8pd7G3OoarvdDm3o1UJTpEDiYFc2QUgR8MI/vo2FJ20qKZbGf/fFMmjM
         6dP4m4KQkGKZQRx7KzaavkD0ZWX7bNZuNf3RY1Mai70h19J2s0SM4aj3REmh3VpmKE8n
         SYpU9vcsfuRKqYIouWcZbtGi8n0u4t+e6yYU4xU1VDNT6CKh5gfjZokXoUmp/ca0gIIa
         on8g==
X-Gm-Message-State: AB4q+uGDrZWwWJack3goWG5H/rtcziBts8Mt4p9cKM8uQKdGKbnJpvfa
	DpbDJdIZ7Dpn4FJlrdymuedOBeS9/0976uJPZr/BbDboVXy77hol79nOvjFzjRGFB/b2Mw==
X-Gm-Gg: AZFdTZfljeu5h/+jzmkrWwk9WCCOQTezG2+4ZemQoWA3I2J7VexZdW/6QyMgdg1QDsH
	4AKeAbzKxZblggy6BYhgWfdfg02fuBB5Paz1Nx9qVMK7nVKbK7ecKl0YVLDZ2R2CUGjwCoSDsPP
	CgFq+lxGDA9pUTQQ9we4Cq/w5ej4OCUywbsPRR8SXXbRa1lM82kcbXwadtw2MYocaX+F13qhfal
	xvJBSSrfZL47AneA8X8kEhCfju6XMJHXlkKlE+MlX+wTdJPpTBQ9UsI2B3Vb1Dzm0sjzb7XqQ/y
	xqbwHWuv4VtoJjLwWKhEiNC/cV034Fwf1+onGN8W2QRZizDQx2sLDvndeV8DTmspDi8A5XNMCFU
	7ZCVlNHCCNVgJAUewqBfI85MzlOD16y2oQUexKeD1Sr+kTOwrk0RIiXh+38q8ItQ5lRu+eGxvNI
	6o10I8go3wmDDAGzNrM0ceGKuQoM5FkO6kvEZzgqa3pDXzI+emAe3TYjDkbpqo58Mm6b9//n5Z+
	0ClrwxJn8noWHvHecwikI0XhhIJP1DvKd4gAgUW809MJCosBfd+0NUf/ARDzvP65574wPr1LxdO
	jKMm7EVs0ojJs6KbeP7hemSVGRAHVBF+MjMlvNxkcHqEiM3yxFKDC84Cwwuhx6NUpKhEE065hJF
	i99UO5SiA9wGlMR5iCv6RCYA7Vrr9UJ0hH4edSxQKyfxq7tXG4/ZZl0PlCFLZtddNwU9QWZvAId
	T9lRz1aFtQtfWNdxAhXWYs9MoPY82RkkGPaNdgAiZxkKt7kAKsa1waTWP471x+1thf6cG1OENeX
	5WjFDHAORSxa9j5454lAiseCEyePulIqEv8YZhup5l8xJ/kgnMcMP/wKb1MveDyYWHrr5R6yK6C
	tz3Nrp0/iQXkLiUqnSiLvYC3EQ==
X-Received: by 2002:a05:7301:188e:b0:386:b494:8642 with SMTP id 5a478bee46e88-389bc363069mr4054493eec.13.1796875470609;
        Wed, 09 Dec 2026 20:04:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm12780318eec.8.2026.12.09.20.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 2/2] baresip: Upgrade 4.13.0 -> 4.14.0
Date: Wed,  9 Dec 2026 20:04:26 -0800
Message-ID: <20261210040426.1701565-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040426.1701565-1-khem.raj@oss.qualcomm.com>
References: <20261210040426.1701565-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134267
Content-Type: text/plain; charset="utf-8"

Goes with libre 4.14.0.

- sdp: fix off-by-one in fingerprint decoding
- audio: restart the transmit thread when the encoder is set, adapt the tx
  pipeline when the source parameters change, offer telephone-event per codec
  clock rate
- call: start RTCP after the media NAT connects with SDES-SRTP, defer
  Replaces dialog termination until a successful answer
- ice: keep the selected pair after a re-INVITE
- sipreg: Contact rewrite from Via received/rport
- account: map tel: URIs to SIP URIs with user=phone

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../baresip/{baresip_4.13.0.bb => baresip_4.14.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/baresip/{baresip_4.13.0.bb => baresip_4.14.0.bb} (98%)

diff --git a/meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb b/meta-multimedia/recipes-connectivity/baresip/baresip_4.14.0.bb
similarity index 98%
rename from meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb
rename to meta-multimedia/recipes-connectivity/baresip/baresip_4.14.0.bb
index e95d90adcf..d09d21b075 100644
--- a/meta-multimedia/recipes-connectivity/baresip/baresip_4.13.0.bb
+++ b/meta-multimedia/recipes-connectivity/baresip/baresip_4.14.0.bb
@@ -9,7 +9,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5c9d769bd5f2f792b52518bcf6961f69"
 
 SRC_URI = "git://github.com/baresip/baresip.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "8a4f18c1c1b5331daa026236dcdd108deff601e8"
+SRCREV = "96a5de241db5f6a57fab30e8b73f9f54bdf9be53"
 
 DEPENDS = "libre"
 
