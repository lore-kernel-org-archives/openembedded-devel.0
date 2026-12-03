Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11632.1796296590131083484
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PYS+sW5Q;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7587902a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296589; x=1796901389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IL/Sih8EnH2bcazBX/reBOYRrG1/vNi6K5GSvDerbzs=;
        b=PYS+sW5Q9juNMBy77KyQV70SaR8uLlV2A4TSR2iuOsP6c0dJeInIW/iKVkFIutjjjw
         ThBNiHEsfWyQD5gtDpjNBRiwCOjIjk3omA4mCUtlZM0aejKxz6SeM92SuZqEcWaUO2Bx
         +7x4x411TuIXUVFU4tVcD1XFdctb8OSHvbkWlWNhVkr0/PbMSkGZV/dU7ck2Cw241srJ
         fa2UNSdvbJP2NK7FEmo+IEhV3F1f6tDJXYeo7BQW2lMdda62nG0/abZjlROVYNzfLbbV
         ybs47HbGxUgVDp1kcN5IjEHTjbxDWaQDz7iuHgzYAWgBWCC3GeSk4vkbCvkxA7hX2M3K
         4+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296589; x=1796901389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IL/Sih8EnH2bcazBX/reBOYRrG1/vNi6K5GSvDerbzs=;
        b=f02Lqi9DIfkS/Mfr7bMnL/Bpc6k+NoiBT601cF5gWqVYb4LRaVpVrZKCd/VF33Of3H
         HjWd3jTNeTMXQPm2ThxYxjNKVpE7xdBs82JxUibb4Ue+Ekh6xMQLVBYal+n6QXUO4yO5
         M3CLCixAk2Xm1lP5gyV9GHMbqLkpd4w6XueN4A2VJT0Xr+T6aYhuv/GPzPfvnGXInF3y
         Sxdt0ve8liGSrgN3csqAjiEoy4jqJaX5vNx5CLYH4862DOkhbkiOo3UhVnJ6lZ0A9GLB
         /NGTCrBtZTLzmjrw8qEFsL/01+uY3/ZuvFU2+xMeJu92I5SRpncyHvcKP0kUYoeUsAVv
         u7rA==
X-Gm-Message-State: APuU4Z9npuYOLZiEKbtjGmLVio4lrkqufZ4j8zShsehut6Ak3fLLr56w
	yrxlPhBVEYpA2Lob//+ZXjiKQtSMWhRW1a4CQRi/6/ZmH6uQiOKjlOhIK4w1mOJf
X-Gm-Gg: AZFdTZcqvbjdHMMbgVAojxgRvvoRdvJrFgcoLy6ZQrNfjZOsjnOtBEjl86aIe1Bu5mm
	Q6yHKF7fDg50auxGPD6eJYvb/LDiKlfQQ5t4R+59JTWF5V1qpdV/Q0wuVMM6zxpgy4eONJ5wa+N
	JmI0xV895Adr6+eqRSA0J4SiFur3tHx780gx7+kN21sEXe65aTdLCd7zfRJq2cwE6KQlu0V1V3X
	FKo3j6itqUJF3FbXew5ylQzQG/3YKjdlzij+ShfdqafoIidEqfv+JjsaX0qGtws7fCGBqJ8cF8k
	/VhA8LCw+evPw8NKrrNeOSu0o1X9zT63Ifo03DivEHVk8dQlM/u5a4gmfKWoaBRHmxWt8Mnb7FU
	fd7RZIaCiAFkxxykvLV+cH0i8tk1BLpslueLb6bkMgu5hVoABQdFB+QbCgZ6w4014/sf8KkM0zW
	hOnXUSaWimVVFKeXUq5m7ilgHvAKhJAI9N48B9w47Lemw1vU54nvgvFjPL9MggzXqhSaXbL/52B
	36x6dVEqsQtLLq0s6rR1glgntdnlQglD3+fu523PjOaKjkTkBwJ3ccDLO2EwMDPBmscw33vaMhU
	KiJHDktLRDWLr0rX9sOGVuGOJkwuU6A7qVJkPK/B7+0MLTEjrhFoAnaWYjIAp7N2blOhpyuMsdR
	PEiLlG8AV5ojWcxwD6uQeSg==
X-Received: by 2002:a17:90b:5843:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b5776fb60cmr14695915a91.65.1796296589387;
        Thu, 03 Dec 2026 03:16:29 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 42/95] usb-modeswitch-data: Upgrade 20251207 -> 20261111
Date: Fri,  4 Dec 2026 00:13:13 +1300
Message-ID: <20261203111406.4182597-42-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133932
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to 20261111 that adds new devices:

- [0bda:1a2b] Realtek Wifi Dongle
- [046d:c26d] Logitech G923 Wheel (Xbox ed.)

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a828ebf65a9fa5bb035cead69497fc1dfe2d749f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...eswitch-data_20251207.bb => usb-modeswitch-data_20261111.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch-data_20251207.bb => usb-modeswitch-data_20261111.bb} (84%)

diff --git a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20251207.bb b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20261111.bb
similarity index 84%
rename from meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20251207.bb
rename to meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20261111.bb
index 3bced56f44..5da108b67d 100644
--- a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20251207.bb
+++ b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch-data_20261111.bb
@@ -7,7 +7,7 @@ inherit allarch
 DEPENDS += "tcl-native"
 
 SRC_URI = "http://www.draisberghof.de/usb_modeswitch/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "0bb12d64aee5e467c31af61a53fb828ff7aa59c54a82ca85eeede4c5690bfa66"
+SRC_URI[sha256sum] = "221507574da7d11debdba94e40cf164b59fb8b19be1a3ecbec76e348b7a4fa73"
 
 do_install() {
     oe_runmake install DESTDIR=${D} RULESDIR=${D}/${nonarch_base_libdir}/udev/rules.d
