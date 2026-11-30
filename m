Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28347.1796027301295070536
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:28:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Vm9Mpa8h;
 spf=pass (domain: gmail.com, ip: 209.85.128.44, mailfrom: sympthicode@gmail.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so128958395e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796027299; x=1796632099; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzGuRVa+H60mqjwKuBNWiSuyo43euLmSL2pziNM8zFY=;
        b=Vm9Mpa8h8DtVDxOablchmx2c3Qvn9P8CuDPEoVhJHk8Nm8X+bWGYaJTxj/8VDP/T6E
         okBFOLx/NpharatwynwyOccTj6TcyNUkiPNbUC0GcaaNkjSms+k0sOZO2na0q0w+/28K
         lQZPuCE5LIqDVbssvgOHJnLbZORicU7wAn/Oe2VrEpbSFaGkeKqmlGHGnqwmqhbozpsa
         95uFmRLZdkhM3PFnES0T37oEvZnoO9TdKxsO7MwQqtcxmxtEEa5uIkY4RXlYwnRQZb6y
         KuvETZySvgqoaEiAHl+HYNAni8aatSw/OabyMZ+wId5rfKdmt6X97Dfqqx9plGOOUAw+
         8IHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027299; x=1796632099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzGuRVa+H60mqjwKuBNWiSuyo43euLmSL2pziNM8zFY=;
        b=HegAnbrIhChwfyVlYDbzngxe7LvIbEojxz4kVxih6lxdxqudyxHAwcXlukHKrBtTMW
         xYAzp/xgKR2L85LVXXOr5cWLJw0H/Hq2dX5Z0rFVrsMSBx7skGk9w+s7erXXDDI6L7li
         xEVG84fArt6ChHXhXPAYJieXhpprv0o2/o6/lbqrcK3WVjP/UR/yR2CrBJRVKZtQV7oz
         EeSA9AhJTOEH/xghjq/JQxPiMkm/B3NHwQqQ2X7Fx+e2NRnmrIGbP07GA51eEDqj/kDW
         TSyAMLHMz6AQI5Gk+dCQCbmycW3UnOACmp+UpPTkBp6ImUxxnjkP/d5Bh5cNdyB4uJLU
         vTwA==
X-Gm-Message-State: APuU4Z+9TxZAkqiDMcjQm/d8+boukZkIWaol/gKIdwXvV0xlW+76xaxL
	4Hz5bTq79j6jN13Vi0Xsr0qGL6Fb98dKKAa8czMX8bcG2NqamknZV8YOnm1isw==
X-Gm-Gg: AZFdTZfMHCeAJVp85DMHYX5eAoo3mlb9pkj5lpBGZ6mWzGpQuMTlqgw9+NS3T54Re70
	fctcMrgDq7FIp2/Z8T5dat9QsAWks/lb0ZAuCLhgIJ9Wt0yBU9508UG9GVbvMhJzxu9ZFjYzJ0I
	7ZZJl/meKa8qxediHcWsD2E8/79PhR9fWh4mMOp/PQjSMenbzZWlKj8KxA0W7cHRkFXI3E542RS
	QPLlnK3ppK/9Pk52so7T800bWJvqbvzuH2e3TDIkSEI6bKXORuiRFkN1rvU/r6/gzzlkR0uf+93
	B7GjGBZlRb4JYEEghwzAwwkil7S8d/wmpAHhI5hc/lPXzK2lKh39gE/yWCshkpRAihUmfzHtN4f
	dXKBKUzs7IOvLBvwPPt20UwrVjnsAdQQfeId93aBGBymUIJihxmIIAZ0CLPb4MJVXKrhR3hDflf
	l4urMpQhbF4twdKiBKcDi7p0Gd51Dljl0gmWayfjIhmBRivJsHuOvqYO3I9Tg+yWDNjCW/3TUhT
	garf5+vH2fGP0IfueEWubI7yQHbR9BHbPHZdhQGjdFm/2e/WfNPrSu7pBVwQcbwBNWTdsOCZ42w
	QQr3JImGDfKWKjkhsprAMbzsaDLFqeF4bxJRA6ZC4cL4XDaGU36Ivw+IYp+YVkKUxOMQLJbNuMy
	jx2MbuRweamwY
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr443390075e9.2.1796027299385;
        Mon, 30 Nov 2026 00:28:19 -0800 (PST)
Return-Path: <sympthicode@gmail.com>
Received: from FLK-9XB2VN4.fortive.net (217.97.73.124.ipv4.supernova.orange.pl. [217.97.73.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm241351545e9.0.2026.11.30.00.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:28:18 -0800 (PST)
From: Krzysztof Kaszubski <sympthicode@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][wrynose][PATCH 2/2] gpsd: Fix upstream version check
Date: Mon, 30 Nov 2026 09:28:03 +0100
Message-ID: <20261130082811.124016-3-sympthicode@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130082811.124016-1-sympthicode@gmail.com>
References: <20261130082811.124016-1-sympthicode@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:28:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133436
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Add UPSTREAM_CHECK_URI/REGEX for the savannah download listing.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ceb3fd7abf201f2e2c45184847bc5d354142ad29)
---
 meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb b/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
index bdc8f12bc5..9f7765bb8e 100644
--- a/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
+++ b/meta-oe/recipes-navigation/gpsd/gpsd_3.28.bb
@@ -12,6 +12,9 @@ SRC_URI = "${SAVANNAH_GNU_MIRROR}/${BPN}/${BP}.tar.gz \
            "
 SRC_URI[sha256sum] = "72f7937f36d98fb348e9fa044ad1e72955982ec5938609b18e4ee7c9e04f83f2"
 
+UPSTREAM_CHECK_URI = "https://download.savannah.gnu.org/releases/gpsd/"
+UPSTREAM_CHECK_REGEX = "gpsd-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
+
 inherit scons update-rc.d python3-dir python3native systemd update-alternatives pkgconfig
 
 INITSCRIPT_PACKAGES = "gpsd-conf"
-- 
2.43.0

