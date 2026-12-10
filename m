Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13811.1796875469343395845
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gM0idVXU;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3354679eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875469; x=1797480269; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBKU0MlWrif2DmU0GpLcpOtADgxb8LBuYxqwHPohDIQ=;
        b=gM0idVXUwzT013A8fuNZUmAYDmjwcmyCpfUYPeGcPEHNHpP6uXwiZe8AgjkzFhmOh6
         v4sFzhl2iUh6vq8oz1beBPXJFEJV/F7FtvEbRHwlmNrRhaTSGwVE4+uTtTrwGmAGxWBX
         ZQ6hcHUkRoRD2f/tvWup6xAaCtm/8HaTWu1Sat83mCmR5ZC3gG9XVIw0HIbVMz6fltOm
         OdupnvUUWwgt4U7YYqEJMcJiREn36DVue02swFi6mkiJHvmoUaqpO/q52zaAIM4fRqdP
         mkejAkTWkXVLFbupKUCbS8ixgjBTDac/4fqbIZcuJGGAbsBZSDq9QT9mN060qbUv3DE9
         ruNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875469; x=1797480269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBKU0MlWrif2DmU0GpLcpOtADgxb8LBuYxqwHPohDIQ=;
        b=GTsoqTvVfV5d4Ku8Ydes7/ScTtFdftkhtf7gJdey243oW4Qq89JY31CaB7U8ll7Lsg
         xT0C8tOLTzBDdynOWrmNKrDAKRZTDt663ctTthg2rXaNfwg/j0zcrcsRQ3iB/Mvf0ndJ
         BVJDcwlZnpYf/hbWo29d/iqjt80EYXSWhfKlby0WZN6DWMOt8mUY6BsqMdtR1GUg0E2f
         6yhDfG9tcne+90o+CC3U+zllMHG6HoSzS0ooeukfNOxYMuQkVhORUmUcStVYT36paJRb
         XnaQheY4zNQzIXnWLC8hB7DMfrwI+zNu6BmTRkJt6M/DSw1Vk+JGF/Ql9NAGrjpMHrRE
         reNg==
X-Gm-Message-State: AB4q+uHevqmECqkmn9KlLn0NW6GG+sQndvxn3kr7yaFaV5MhV5deOLQT
	9Giw47NOfqse8zBauQ8tpxsRQ88esYrInF5a+PzS3gGmlngf5553KydOXzZv2tKwjXuI5A==
X-Gm-Gg: AZFdTZdPE+aWc27yXSedhycbHw9zBOsUv5BVAhxadvrAsflrn4NcCjCfdBpq5GxOJca
	vEkFm8NADOBB7T6qmXgcb8R545dms0CtuCWY71A+8sSiZ6mP65PGcCSGomh3av+CHqDrG3ZfBRt
	+G2aVfT7SHLAy+uGJaniitpscNyf9Yp6UPaGp1NVheHffi0CiC1Orv8N7OEfQga8tSWMz5WHhko
	k7AS8cyI+TL15s/6ohGqz5k5xRumcLoGLpjgCuW5g9lGdg1R314/IFwAiQffhpQLIsE3Q4GyrID
	l6VdbFneumr9Chd+k7FJMuGLoqB8UJwvX6CJlVfrQkT5aJem/yAMRKe+hhnmz0A5Vsg7hadTprS
	kqXMBnwLWkSu+Q0OYsiAP0U3i06AWL5m45xt0ZM0zhGN+CNfU8tcQxaoJWj60K7aS5uERjhn6ne
	DUpPRLSMto/KVwpUmwvNlEu0Q4K3/EMto6mi6sRZzeb0QxaSrW4atSEZZXcGWYFv2T8yQJv9gt0
	HpihL11ilpaA6B58ncYYs9l8Ui21ltPhS7VQUyttMTXFHMU+3cFQ/zCH1nh9L6b2VA0JVhywvIM
	3iU6ZKF7cUTRjU5ov7/AznRSM/PYbtbMDUT07L3g/HtCg1KRNDX8akK5PVVWBRlrK2jrqPqQxV3
	GCobXFj3zo2/mwR/KPnz48PHnQPtntABTd2bU/B1cGkFBjYNYWzhE8fhKsvXCL7tqwtV9DVt1Dv
	zHmoQdjY7+VpaZ3Z7iRtL+noOxAldrXBtSb68sx2HRkTOGZZOuyKboaCNOlS7gM02p/vh3VKInr
	tDM1KNLjP1KMOivtF+FM8KqmavueYjAz/FJGJNu9Aresws/WwFO8sn9yOJYmrC2aoLQGcTuomrH
	wPCX
X-Received: by 2002:a05:7300:e9c6:10b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-389bc5b59dcmr4720072eec.23.1796875468577;
        Wed, 09 Dec 2026 20:04:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm12780318eec.8.2026.12.09.20.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 0/2] meta-multimedia: Upgrade libre and baresip to 4.14.0
Date: Wed,  9 Dec 2026 20:04:24 -0800
Message-ID: <20261210040426.1701565-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134265
Content-Type: text/plain; charset="utf-8"

libre 4.14.0 is a security release (six GitHub security advisories in
the SIP, SRTP and connection queue code); baresip 4.14.0 is the matching
release.

Khem Raj (2):
  libre: Upgrade 4.13.0 -> 4.14.0
  baresip: Upgrade 4.13.0 -> 4.14.0

 .../baresip/{baresip_4.13.0.bb => baresip_4.14.0.bb}            | 2 +-
 .../recipes-support/libre/{libre_4.13.0.bb => libre_4.14.0.bb}  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-connectivity/baresip/{baresip_4.13.0.bb => baresip_4.14.0.bb} (98%)
 rename meta-multimedia/recipes-support/libre/{libre_4.13.0.bb => libre_4.14.0.bb} (96%)

