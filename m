Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13827.1796875490212854879
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EMzjKpue;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso3354961eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875490; x=1797480290; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJP/ni7kRqvR+bXNfJSzHNRouFu2kVL/HF5Rkm/Zb6o=;
        b=EMzjKpueCLo5/SCc9LuX6XA4oNAAkpWeeysg7efodNAcPoJB3vp6Ht6m7zbYoCDNH4
         wRlqNloEi+TaOYFK95gr70S173iO3mL/MlzkLd+esdr6Zy+ewxyfjOsUKkaXZPIZgi0R
         v31QymQbz6eJJ8o2aNc6pIoV0LNjFM2i91ZgYL0fjdTE6shzxQigL7QXnEtLXaoSDzg6
         bvGTnzpOKsjUAZGK1ozuYwRK66ErtFuxi58bIFe0iFC7huPDNjt6U1+W6F3sUrszC2tJ
         peTpktCgjQlt/VoAUDgMKC99T6SqhjFGjvqe1X/BZfxgkJKvlzNQm0Y6+uQZw9BxHyt7
         InfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875490; x=1797480290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJP/ni7kRqvR+bXNfJSzHNRouFu2kVL/HF5Rkm/Zb6o=;
        b=MiK209E0XIbpC3udGOpkYcDaculD39wfT33R7+CdQ+crZH9rCxFZIKnZ6USUVC4+5u
         GRi7xmbKrdP9a4rZTCARAFmurgT85cnBW+wAY6LI1xcCO+BzfHWOmVinY04EOXHCdRTw
         Z2XPu5AHCgZlMuguuC1va63tOrPSH+xwUWf8+rSpWyNvZPkuPuHwt2amSgbfP41XObWA
         sFLlV+Kdy8EGiNleK4pnq03n999jl15KdTSALUiF5yt9452RdJFBWZoBz41GyZLSEn0I
         AZrf2Mzs+VeboPfSRqPlJKTXsh8WsmaokTsYiIYZvI15U+phdMEOhP32ELHZYmkr0dRN
         vlig==
X-Gm-Message-State: AB4q+uHUmLWJRFDKYCmzZOmJ5SlkYoNv8GxA4lFAPCbOtHLu/uhMZ6EL
	YGAbmf2Hn5pkfLhxaWbdVaUiuDRMRyjG8Zmq0gqvxM/MqKLSJ3MiC+K/7102El/hLl/dNQ==
X-Gm-Gg: AZFdTZcEFVSKNJwZe1TdCjPjLdLAGq4HNcfqE5lqiLIKdEGETGcF7WjxTT/fZG7xRyb
	3zd3sboTeXjK2IHkZcez65k6iYsMCkozIZ13AfBmCTWQugnYIb8BqSHB2cirgJPLZRjqX9fprl6
	DlmzLdAqB1QLjABrgyuFJxFfrXp5Ve8FJ3co/xSwCGLWKWpws/Z+Uxs3clBM5FwFs4Rneh93zsh
	S3B63H73o/WMZNZhtMIbKsBBf9pFlZjBbPx6zhyUA0qdF8FkuGmcLyKrUT8clwutff2eptaWcYS
	x0G9nnthl0JOxZuD8ve/CV78jUEdxVBoqodULjh9QTGXLakzGOTeTAS1HBWgoo7Oszn+Hz3aw6B
	BQe2iRPJjY2QFrgBUXw8PgXwpMt6WiSlfV2QnGR3S3XzrzavevOQShazotBkJB6Ge+5rSQ8ZKnG
	NztF3cAY++yo9mIitbSMdXeCuZHQW96LPd1N9NzY0CjviynuHjuDU4uYzLOPs+hc1Ojj7G5LbVR
	hFLnH6ZgQw3yrvisoMIcHxDFPTK4sin4138GkowB+E4Wa3w3ouffTlsiUY+3/kpuwFPwghN4u2x
	n2WXNdraFKE8awCsWXPZq0xyutngvw0iOJ77Q3KasS1gNZYmpGLjWa8VgkHPim2gW59RQUrJXeA
	9qtW2Ur6sFwa8VAgaI2FhopQtgAiFWLBC/0TpwLV6Ed77c09Q4eBExdY5amUM/aRefiYKBmSD4c
	F7ahGaFKNzGMkEXcjHLpGjarzQ8qz+4bvcKBKL8AJPWfgj4l2tQjZyNkflqQKz1zIUQQtQZtQwW
	e9RwX9RNQb5B0hKtif3lPJg5oX9ZNqTQjqVGPmkAPbgL14KxjieyJ8M1gD3fbeFepJh8+NOMWfz
	3I2M
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389bc42a672mr6353358eec.2.1796875489458;
        Wed, 09 Dec 2026 20:04:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/12] python3-filelock: Upgrade 4.3.3 -> 4.4.1
Date: Wed,  9 Dec 2026 20:04:36 -0800
Message-ID: <20261210040446.1701695-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134283
Content-Type: text/plain; charset="utf-8"

- SoftFileLock can share a path with MarkerSoftFileLock or SoftFileLease and
  waits for their live holder instead of evicting it after two seconds
- ReadWriteLock creates a missing parent directory of its database and clamps
  very large timeouts instead of raising OverflowError
- ReadWriteLock logs the SQLite timeout warning once per acquire

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.3.3.bb => python3-filelock_4.4.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.3.bb => python3-filelock_4.4.1.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb b/meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb
index 02e62ce824..a0dddf8c31 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.3.3.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.4.1.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "91d2427a74e2a5e78a1c94fc348dc8803b5f3f64dc5d6e6bab10bad29278650f"
+SRC_URI[sha256sum] = "d56f9fd017c8ca443c70e44615f6c7f02d7396d302520ea9f8af01ce646fc28b"
 
 BBCLASSEXTEND = "native nativesdk"
 
