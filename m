Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19558.1796658989915373927
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:56:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=YJNIxxXb;
 spf=pass (domain: konsulko.com, ip: 209.85.128.54, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21603345e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 07:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796658988; x=1797263788; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKXTmOJ6WBQGDpQBXnqY7zJFUL19iczl4368yroSbGs=;
        b=YJNIxxXbfRaIyQUxGlig8BcMS+ST4ZONTiqwZhBKG7Hla0pxrDe/DTRyCK2M4z+sfH
         +vIMHbNNk5h9pkSHf/TTouSixHplWDehd/qXdGJO4+W82cfq3Do6Zd/pN3Fuy9OBWnDt
         sDDrvXpU+AcRh367CyAnVOLxEuIvbojFLF3Z8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658988; x=1797263788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKXTmOJ6WBQGDpQBXnqY7zJFUL19iczl4368yroSbGs=;
        b=c7KIb8a+coWO5SZufITUOPSH8Tle3MFJk7wFgyzCQ5nn1UmYflv2TsZ7TTra3AVpTI
         WlS2ERY3lq5oWy6NoaYMOG/2m+Xx2bcpv7Qr3t8DCk3W4AVo/cjswNlCPVpehuL3Rd36
         LWpCvaWcddeq7VYY9+1p502A7nY/HjRHhvE28POqgnGk7oH7pRCCDhPgbFMyi2oH4TMg
         V7SbdcY58oECqVMahHohPB1ucuxJkaRADcvw7LdZrVH/fWGmajgzamhl2OYBpTcx1lxQ
         nfgKjQJfUcWrnmQUyTihb3dRzZgCIf/x6s4ulL/62aEKzak/XkYbe4X/22F5ohf7E9Om
         lyyw==
X-Gm-Message-State: APuU4Z8GmVLNAalnwIwEqpJAHL44ctV6jUBua0M9Oc131XddBUoTJtvF
	h9aY7YPrVQss+a006KQcfrRJ8o5VVKU3o8h/wcBW/VNdfF6UZ/6R8w3KGZcb6Xwz+w8GyhtQY6a
	jphrW
X-Gm-Gg: AZFdTZc8lgG2AdG/9y/O1wiZuLTXoya9xSugNN0hqGjLjpDkjYhHJpocPrHUpYSQVu6
	K8FCDyIb+tTZuz/k2Uw+kFPz7MDuFTL4xj3TUoLYsmKhg4ddund/EzihJM6JQS+bccuc0CBDrw9
	++DXitcJ+/VBOkj2HfYCxXVlI7Zsb20rzVONI4GO3qFGsirAuSOtyHhbEgqeTjerUeHmnl2D9Nt
	WuT6T6JXokDJAKJpDeURqJU/unFfP3SIQb2K3ZlBLCYm+LbPHpjpiU8UkDuq/d2dijdP8hc9uaJ
	fsNtXWDQdxWGxOIzBuzqm4FHCWNjUL1mu5fhnouaBYwa3RBq8z7yv2ggbFKZegFeQQKlrhl6nmt
	QbQrrUSYjOJ6qUWa/dQ2O1ci3hlLKp9xr5tiiXox8V/40thVIjLb1+7ELVwjzQkdW7wrfSWehaq
	9DEGqIog4C9tXWJapm8tsODPyaea3t0t1T50uTnpDkjwBWDXnso47FrfD90Tnl3mn8q7KrQ7Y7g
	djdyU5iWxl9Sef3/uhN2BOw0n04Evv7lIfK0VGmqoUXIhhNtzPVaJ+md+EHZO0+ctR0miKfdyeX
	MfuMoE3JvQ+UBDbgfMCaIcizEZ7nl79BMk4CkHHDLuS5SFkPRmAmmeWRfYJIgbGpWwP/SBp9k0l
	sKUmvLTwbB1n8+OOHOMlF7Sac8ZJwziPg8vwl6cUB5NghG7lGk2m6IQ==
X-Received: by 2002:a05:600c:1396:b0:4bb:6a5a:782d with SMTP id 5b1f17b1804b1-4bbeb8de4admr228103585e9.17.1796658988339;
        Mon, 07 Dec 2026 07:56:28 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm25641083f8f.35.2026.12.07.07.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:56:28 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 2/4] pcsc-lite: Upgrade 2.5.4 -> 2.5.5
Date: Mon,  7 Dec 2026 17:56:23 +0200
Message-ID: <20261207155625.3885710-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207155625.3885710-1-leon.anavi@konsulko.com>
References: <20261207155625.3885710-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 15:56:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134198
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.5.5:

- Fix use-after-free when an SCard call races the destructor

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.4.bb => pcsc-lite_2.5.5.bb} (97%)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
similarity index 97%
rename from meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
rename to meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
index c9f41b5e21..80faaba98b 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.4.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=9637dc508442c2f458df6444fca97e09"
 DEPENDS = "autoconf-archive-native flex-native"
 
 SRC_URI = "https://pcsclite.apdu.fr/files/${BP}.tar.xz"
-SRC_URI[sha256sum] = "23b1c644ab4f13269d3a9ff26734f473f622deff6ed60492171a9a25f603f078"
+SRC_URI[sha256sum] = "388142b5908763afacbe8fff25f50f025c30a45697e1314e0a113f2e7e6eee4d"
 
 inherit meson systemd pkgconfig perlnative useradd
 
-- 
2.47.3

