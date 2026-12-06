Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.503.1796519045464466615
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZmdIkvsl;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso3129132eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519045; x=1797123845; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNYGNmZYRjlc7hYEhPb+vp9JBaI/QedqqOvVvJ5iJF4=;
        b=ZmdIkvslSD8Uf2lmfpaYW6z8ylyyA8+yKsCxG3Tzg9hCJqfa8scDvd0EydhRwbhOv4
         GVIQJgw+g/4zaXLANh+A3+32hX6jYYsON6gR0OJx9pK5NDIudfdJMgs+OAeEihdhTZVZ
         SiLO6/WduN+wD14Q8T32zvj50CCNF5hDesYADrTCQECm03pwnOl/MccFEuMknZqwGhLb
         u1v2QaHCvlorROLT2P+Atm2itbNHatz8AQma/DRaBSpuWzAR3qWygGCsxCjdnkeaCcBZ
         dOycvw9I7/TZojGh8mqhdi3NNja/41Nz0oy/xa+jfMwZv4Ixtks21fgQ9Du7tzWJJdlJ
         4ZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519045; x=1797123845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNYGNmZYRjlc7hYEhPb+vp9JBaI/QedqqOvVvJ5iJF4=;
        b=j1GFzJColNcIHYGR0jkcRGm2enP9nIGBZBM7i7JwlQ31FXhfArwX+iGM3GNzSvhRQ6
         VzD+24uuWc+jgiEYzdoLWaz/VkQry8VQ60dp9jTm+yTQUKMT8j1nhYrBP7euCDEIgJ8R
         48xzMYycrW3gDfHRESBydys8mlImNlCOrdVD+NuW3fABJZfbTYaZPUAD61MV/eJMG1Yu
         8Se7Bu8GxZhxmzBtz2Q/MY45ysHQcBvjPaOEs0axPFJhSR8tr4d4ejIvHIFQBBhJI0PK
         3wNsHIscLXvrXcx9OZnfV2xyVz+xddItyx4xY6REo25as0UzWP/K17zD12wIKXjye+XJ
         8m2Q==
X-Gm-Message-State: AB4q+uGpLRHVZvV4RvMhReZz/rQOo7aoM0EkgaFfK4K3vwJUt4eOTZ5w
	lC2+6VodgnE3JtdZkadKpQ/Beb2w7QMf6yUtsfy/fDphgxhMKxxdsDvrHJcIXdCb61cP6A==
X-Gm-Gg: AZFdTZcJlD6JYVW07s6a4YHgI7v72y404QNkg2YYQudltXCqxyveUaVeV1EL+NAfbwH
	ytUtxm4FXkA8BWh2pxU+VY7UV3Ra/FRg0rMoeFMeIaetoiBu504Pcnm0UyTa6WqP7c+wjvnGy5Q
	50CS8dQNhEW3SViUTOZPA/oweT1koIGBWCcA0vinPa/CrMhvD2ScP7J73cxFR48Zbe2SA4POyJT
	btYEDwjWzny1ELRGeDNRjMCC+7Z7Q3gNoCYSVSxhKOEQ759kArRdO1ggHc6rmUh+M0rJ3OCgkSN
	BZGo2eZhGezbjmOCWapcgJEvdiB2vI1ErmpYDi3MJX6P9tkkxwag8dly5j4/p8vfkQNiI3FJfRF
	eQ1nqYxsPb9SGT1nEeZc00DvsQF8W6InT18iqxSfNSb6x8ecvZLunGjylqaSlglfKMzTuICI353
	olZ82F7wrkuP1FNoEUlbIpdAIDJdWqR9Y9Ohpag16DfJIY1lPqDez+USSwWYFQ+rNClBq3UHiGZ
	CcxzouiUM6LOZQxjR69eLxJ003wEiBq3sEvCBqN0xvGPoD5Qywa0Av+RB1dz3h2D0DioYAzyOrC
	LAsY+e1BVh+zT2Zg8aOS7ojOZR1cttRZTpqSamGCgQKaBl9TRdSHs+cody05QkTQnfzJf1Wa7pZ
	qo7owK85MAsehxbjU5iZ2AjTNwF2yFEkV/pLwA9EiQRFpzEcBt1lpSH30XnT+lxvLHTxcV22FQw
	2ro2xqtMATP4lxvjCvOphrp9E4deKlJW/nte891PJIyHUhzWVb9pJrPRckUhIHJTtDAo47YxO0x
	MS/wx59gSEHPfKcnPNHbpaKT6VhY2FI9Zk4YxvMPF/F2ySVS5L5tHZ3CRGB+QL586bllAKztPY9
	TtdmZA==
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr6245987eec.10.1796519044839;
        Sat, 05 Dec 2026 17:04:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm26164742eec.25.2026.12.05.17.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:04:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/2] Use PipeWire for Bluetooth audio
Date: Sat,  5 Dec 2026 17:04:01 -0800
Message-ID: <20261206010403.1254310-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134132
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe, so the PulseAudio Bluetooth
modules that gnome-bluetooth and packagegroup-tools-bluetooth pull in
cannot be built. Use PipeWire's Bluetooth audio plugin instead, when the
bluetooth and pipewire distro features are both set.

Khem Raj (2):
  gnome-bluetooth: Use PipeWire for Bluetooth audio
  packagegroup-tools-bluetooth: Use PipeWire for Bluetooth audio

 .../gnome-bluetooth/gnome-bluetooth_47.2.bb          | 12 ++----------
 .../packagegroups/packagegroup-tools-bluetooth.bb    |  9 +--------
 2 files changed, 3 insertions(+), 18 deletions(-)

