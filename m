Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77462.1797261572684108211
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=UAGda+U+;
 spf=pass (domain: konsulko.com, ip: 209.85.128.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc36889656so16210095e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797261571; x=1797866371; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2O8HDegRH+/uYmV/uqySUfQ5/bi+oWdlZ1nYNWL582Y=;
        b=UAGda+U+99vtib1+TM2I8kvToI8khiHgRigKj7IsTjfe02jTSyWjM5XoRqSO7f4PR1
         p/y2/RHZNpfnUQyptv8L2D4jVT5oUZ20JMJUX4sPAS5z3XB713QraGmflkoXciwVjCq+
         ZQiSdIl5mfNxfw//+iBHLc5bMPpueFAcWBHtM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261571; x=1797866371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2O8HDegRH+/uYmV/uqySUfQ5/bi+oWdlZ1nYNWL582Y=;
        b=r6TX1lY8vN/mbz0UXaWhFf5NJI44lmyujdJBzSKMAnn/vnS3VLNSyFMzNoYsenEgAj
         ZdAdrqQQXbeczXtbv58k1rkOWhYaAOxLdCM1g2582UjhvuKT9T28myjttTEtnWgLY+vR
         3EgfV+popmAdJq34sARWtcawtiqDD6iHSNdbq7SWFPpxX6IXUykuzrqQMKzkM6X24QlB
         FvPF8xVAGBsTFEuGeUvqfSDVe1PKwxflzB3+3/qPXKsmGOx6Sd+BOlQ+jgNgfeoGty28
         7Kf1gPezmnI5z1WI5N6KanJYvY4n0pZGmRvlbAkUoLUiH8yovZj1D/Yc1rktYDSm0gDK
         cjsQ==
X-Gm-Message-State: APuU4Z/E6OothDa3lrRbdz0VGgBC5przfU0lXW2XxFRAmEbGXJStqtkm
	/07wwockd2ovJ/LS+MI1boHsTiRPOUzCWubvHNupmBgouhJblQ7iZM0ULq7EF3Oy20cTuOs1+fW
	Tlje5
X-Gm-Gg: AZFdTZfH/DcH0sycNy42AmmVnE6yqphMBbQd2IatUIcEb/n/xSYQOB0VYHWjXBshtyf
	mID3o78qXz/6djOAZAbRotiZGzDSksJ9fzR79qD/dDtwbPVV6cSI9G2efKalDT/HeZuQgcHUJLl
	W7ZsVA8eiKn8iEsPOWwL/adhpF6ewQlj3+nyAwaalB6WwHESa+JhAHMvhk2E1iqQo7mpHdlFUHi
	nqy5+Lm+To5MzfrSHihXbmLwXcjUTS2QVhVidBfMFfhiwCeMF+AK1d8+NMDjPZ+i/9WnmQr0XJF
	yZREQVt2Ltn+5vBRpBFHpnvpEYIK5tH46pFy2r40Tbr13wzTan84EycRhNk0atzxd4yW8acSyim
	Sx7k2erpkOfRlwVM8bEBPmrgnkhIfDXXo9q3fNms2bZraZ4VGoSSSfscqklefAUiWsAiv03vfma
	SiVL5KspuVuc6I8Jlb6BUrpqyUsBpiAVapkpzEfw7VxNJ4oAcKbinCs9esuH42Cma1iF6sRJMsK
	p/ypBGaC/pOLr4L9M002jkPTsmsZhF1pA8AnOmY8OueNZAYfa2CKtkuX47SchzhCzwVChbctB4Y
	cq4yN0pPRhNWw4xdb+CdmHesU4ChrF5xLdvMTROl/DXuDYktRDMI/b8ozXGJC1RTEaNbOiB6ZGE
	Yvh7V0PFG6tkGe4sxEAr6fVsIu+XPMeRYwb5eYjQ1YDHay4y1/TTjjSO+cm2bRJYnaBuv4P1HT1
	g=
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr111741145e9.29.1797261571275;
        Mon, 14 Dec 2026 07:19:31 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm5788065e9.3.2026.12.14.07.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:30 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 5/5] upower: Upgrade 1.91.5 -> 1.91.6
Date: Mon, 14 Dec 2026 17:19:24 +0200
Message-ID: <20261214151924.3509364-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151924.3509364-1-leon.anavi@konsulko.com>
References: <20261214151924.3509364-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134434
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.91.6:

- Feature: Get and set the system charge strategy
- Remove: Deprecate CapacityLevel D-Bus property
- Fix: Fixes for charge threshold settings
- Fix: Reorder the sequence of charge `start` and `end` threshold
  settings
- Fix: Add Dell quirk to disable charge thresholds when
  BIOS-enforced
- Fix: Sync state on external keyboard backlight brightness changes
- Fix: Clamp out-of-range keyboard backlight brightness values
- Fix: Improve handling Logitech `online` and `status` attributes
- Fix: Destroy keyboard backlight I/O watch before closing its fd
- Fix: Migrate the enum definitions to the client library
- Fix: Watch all detected lid switch devices
- Fix: Improvements to upower's CriticalAction handling w/ logind
- Fix: Show or hide composite KbdBacklight object based on device
  availability

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../upower/{upower_1.91.5.bb => upower_1.91.6.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/upower/{upower_1.91.5.bb => upower_1.91.6.bb} (95%)

diff --git a/meta-oe/recipes-support/upower/upower_1.91.5.bb b/meta-oe/recipes-support/upower/upower_1.91.6.bb
similarity index 95%
rename from meta-oe/recipes-support/upower/upower_1.91.5.bb
rename to meta-oe/recipes-support/upower/upower_1.91.6.bb
index 859527f371..e9704fad74 100644
--- a/meta-oe/recipes-support/upower/upower_1.91.5.bb
+++ b/meta-oe/recipes-support/upower/upower_1.91.6.bb
@@ -13,7 +13,7 @@ DEPENDS = " \
 "
 
 SRC_URI = "https://gitlab.freedesktop.org/${BPN}/${BPN}/-/archive/v${PV}/${BPN}-v${PV}.tar.bz2"
-SRC_URI[sha256sum] = "c465a1c7fc05d00ac2bc7321c19b9b7e479410d8392bd7eb3e714275729629fd"
+SRC_URI[sha256sum] = "dc86cc0ce71cc76f8b9bdab1dbdab4c2d3ca467444d483f4135fe4e7ee9e7dec"
 S = "${UNPACKDIR}/${BPN}-v${PV}"
 
 UPSTREAM_CHECK_URI = "https://gitlab.freedesktop.org/${BPN}/${BPN}/-/tags"
-- 
2.47.3

