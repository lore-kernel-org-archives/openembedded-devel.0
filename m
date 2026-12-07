Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19561.1796658990499367771
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:56:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=W7/qyPOd;
 spf=pass (domain: konsulko.com, ip: 209.85.128.45, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so25113895e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 07:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796658989; x=1797263789; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2v0vFcwncscOwpVkKRRP66Pv2az1jQFZhhOg+3cRTc=;
        b=W7/qyPOdiil4HNzUNXmNvVhSc2QdjczWNuxIliGyRsmUOEEX3hL/es37ManlLatwjP
         0Net51FUv2MH1ypoeCbemHH+GseLrZPWFPqrJyGHqD23Zly4RbBm5t6ZDOgXrYdCzRBE
         0C7i0LlyZoD7gJzxp8WSNPW3cw9TRcA6zna8k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658989; x=1797263789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2v0vFcwncscOwpVkKRRP66Pv2az1jQFZhhOg+3cRTc=;
        b=kz0HDGRAHcFvAvYxuO2rgKrQvfNeWmngdQ6795wj3hSJ9pyIx4ucYUC1fjjLopdzog
         DHlf1EdJi4AlugSfC1wy0QpWgkpkl7uINwPpI3/KLrkI5RTVy0jmFeuHsLTxV6FecrA2
         qbitLAtg19M+9KXVinXpQqnenIPmRQZxXPzbd8atEw97PF47DVq0igW+MViy8lmUMqVG
         WBNWr3/jbtPoUSl5iIXZNzY5YU60nlj1W1YQWYQIe+CEWnkUkYfjv1tV7PpUT7D7k8IU
         Jv8XbLkXb5hW57ZfDyrhHgC6s7xET5clvk3BHmaT9AyodPkuteFLwJ4FxCsa3KeApjLj
         Bg5A==
X-Gm-Message-State: APuU4Z80KCK1OHhPWr3IBfIwU/f+l/U4fnhXha5dw5uxrkmNWFlrccXn
	2eqwzH+qoKWM9tZZaIRDwUhL2st1ulhv0HI8yPnAFuI4RrwZOK/m2bMoOvKYupdz/D0xgJIGde+
	dzifd
X-Gm-Gg: AZFdTZfyoRv8XwgyE+oRdNG2ucBWYmtjAwRDisQHgYDQNzPKULgDow2zVZb3zsS/v0w
	d6vviyqra77HhCKJyUOLXjCWZwG7WLhkOwvD60jqxxV1wPTquprtEj+eNGXSoN/1jISuak0rop+
	80bzzq6IddLMNeE+rgsP05NvasRffu/YvqLZi+9KsNgsVG4LSUc+VIwBfBPzSlByUaBUBuMhwLN
	3vVe3cJDFlpYR3UReHvgVIHSYbAHSSLKpbJBL1GX7EqbNNZp7CGq7OkEu2fyTJfNA/ZzRZck0rf
	Ry8bwzRzcchHpA9H0VEeaExHFWIMLF7Ntt0kXFyVWsnW5oEBCFF+wlqpAKgT/aDP+r6EDmKyTPr
	GRq7v4/CPe6z9PMsEpjpuK2ngLvSfRHJskIT4/cZHGa5dHc//1smWbAe9yIQWJhtkLbbhQ1anAV
	DJWhiVc+j3wAE4qJm+LKTFiPa6Ddl4f6eqOhTYjVvdkKzRCXhHobjYYTSimLO/FogeEeqTBlmaI
	+wklnBtnSI2DDYZSukW9Z71Kg6VfvxnY1ARvEfSn+4Y4f+HnGyOj0JMRA9spg6mfkQTsxosHsm/
	UUJvrBFKVFBvBdnWQtD5S4/UY6yv8RqPBCzt7t0CDkwqNPk+raGXqGPTI5LFeIeVuLwZ45E008k
	r/3NpQPdmYvW6zgbeZPliwNYF5EznH3i7ineklDNurz8oHPHXWGboFg==
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr219934605e9.28.1796658989149;
        Mon, 07 Dec 2026 07:56:29 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm25641083f8f.35.2026.12.07.07.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:56:28 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 3/4] ser2net: Upgrade 4.6.8 -> 4.6.9
Date: Mon,  7 Dec 2026 17:56:24 +0200
Message-ID: <20261207155625.3885710-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207155625.3885710-1-leon.anavi@konsulko.com>
References: <20261207155625.3885710-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 15:56:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134199
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.6.9:

- Fix some more printf option handling
- led: Only require transient trigger for transient LEDs
- led: Preserve transient trigger during configuration

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.8.bb => ser2net_4.6.9.bb} (91%)

diff --git a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
similarity index 91%
rename from meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb
rename to meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
index 9b6094e0e6..f9f9861bda 100644
--- a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.8.bb
+++ b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.9.bb
@@ -11,7 +11,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/project/ser2net/ser2net/ser2net-${PV}.tar.gz \
     file://ser2net.service \
 "
 
-SRC_URI[sha256sum] = "e651adcc4cc0d0ceaa36e5997dab9ea7f8aea732b4c87ba6018d2dcc88fbe8e3"
+SRC_URI[sha256sum] = "fe1db70e9d4d1ee425eba01634c6ad3c381968595e32fb6e3ebce15dd1616ccb"
 
 UPSTREAM_CHECK_URI = "http://sourceforge.net/projects/ser2net/files/ser2net"
 
-- 
2.47.3

