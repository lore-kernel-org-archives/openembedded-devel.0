Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33404.1798233559828999906
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VYU5FjDC;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d03109f4cso1649527eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233559; x=1798838359; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TaKRyGrHN1bBPSGSo7mFn8nA2f9kkdnxM795SXvurBw=;
        b=VYU5FjDCQNDlYDk4qLaKPJYx6j9ds4LnHEINyfvrsK7DKXiZJutiZl0+I/sM6YvzwP
         5CR5EmpS8HGBHTaB9ETIh450J827z5uzBLw/UOuJXLW/QlG66tSHlj3lX760pbwgHbau
         2yCo5SlQa+e69RGzmcBjI3xtP1qNMqB2tsAWjOAb1a3K1aKOUj8TiqfS7hWDqXGnC+iZ
         hesPTNz19hm/zyGwedg6lzh1oaNQkSeBRaiPK1AtPQgphNJL4j2yiqztpID+HohN/lOV
         ujM7Vz5pNKLvk5dU+BfHUdBRhXBTNpsO48B91CEIb3Wt3eBLBsk+C+6wK4vgxPQb5VSt
         /bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233559; x=1798838359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TaKRyGrHN1bBPSGSo7mFn8nA2f9kkdnxM795SXvurBw=;
        b=xioV4SXr11gy+GmWo+UPna9hFVM0FIReuV8gZSOYRhIY6mBT0B/2oTnRvQkBgQCDtQ
         qbd8E5WpX/9SeLXbTzIVI5g9aN4ztVUg+uta9H7/nlCqfO6BXxCuI6nsyTzt+VetpzJF
         Z/uqLmIIMkkiRMkveRn8/lXoV1wWu3Ca3xrePHrM7KQ1RR8E0J6T/kgrly6+6iWCdw/Q
         rQ0kqfdRYZZ1+dsJt+ZQmfojq0hTrE3RnT07lwwd8SHUf5eepGs9B1mNzE23IKqjscWn
         Pae5Lgq08cdpyVmUWGjZUb4DuxpTrB6hwB8QnQwciZJ/nonhmg95y3eNB56YLRvHQ/BM
         TsrA==
X-Gm-Message-State: AB4q+uHLAj3QyKehH8PlYS0pFMlNhXnIieKWEMp8JmkRQoiM6sp55a/Y
	085ms6AbK/jPTRI3LHOHwuo6hUXOeg3tu2pIYuP3m0e+w+UA66yRQKN7Sxg4ABmWDh8=
X-Gm-Gg: AZFdTZe2m8umhUTquxTMI+5iN+JeLquOOD+jaaKXMjNCgsvcvmQJJ4uNMr0sZDwW9M8
	RD+gs7axtAWHhjzmZJABUfcT5IOg1WPq8+H8R9/uc8ZKxB7UdmFZQ+YB0f8yub4X6kEKXvLrR09
	J9RU7GNzIeEIBQBOEp2I2gE3MJECXT1GAVmoVAe2N8NbtgIOvt98zFFGfXpk8uN+3PDnlzaOvsk
	7SHn2+Xp4diieSEdpQIFQ26bCL7t3EuCLiNiid4EooItvOx5ltYqSs01WoV60QdpL6V0pL/un5f
	Nn5TFwcBvvB6xbeUx39AhQV8shnt23kugCsWnPbI92MUiAIfCtPtvYnOzeK7fz78iN5hiiVO8kz
	T7nIgRIoLKS0P1iGgc8w3VHyTr4Lhox0mK6VTVAD7kTrAFgkOZTDjjXUD8pN7aNny+kTw5JXHMm
	sJeNyrC9mtx/bXBJdAuzRO384k52RbzyFseONDvf0Gomd5S45WDs7+8puKnpAmpcEPX56VXE94Q
	i7sSLwS4V9h4TtLfzT9XPdWvgBvrtTf0r9H2FuFnuriXN6ZJcTUdnUXxRdkBnDCmwi1Mm+FkLAt
	vPh5c1GAjTcacWjQRQsPFmTpAUn7eB1xC2XumI+tnIlA3XsA6UfqGfb6bo9FE+zl3UoF5Y4T8OC
	HF/m5ouj6pZrJPhuntgA34OWSLnPWdTnnvvIj6Ffd+aINtV6MRUwLM8BO7YBsYmTDIfuK0s/wje
	4j5sSzF7GPLXYvcUbVF5HmNmi/lWNhc7iETw9y6/KQ9QEWgU8Vwri/44OnSgDrW+uy261bHP5xy
	PmpGFgLjLQ88fpm2RvSZ7n0sRqY+kDXt9LO62087dm/YFR2CMVgKtkjj+MHUb9bCfP8/X8MXoVA
	TFdogMKvIbB7G0hsOwF33zAxbA==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr19472244eec.27.1798233559175;
        Fri, 25 Dec 2026 13:19:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/7] python3-autobahn: Upgrade 26.11.2 -> 26.12.1
Date: Fri, 25 Dec 2026 13:19:09 -0800
Message-ID: <20261225211914.3868265-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135048
Content-Type: text/plain; charset="utf-8"

- new WAMP-Cryptosign2 authentication method, which removes the
  pre-authentication signing oracle of cryptosign (GHSA-c6c2-36h5-gwm3);
  cryptosign remains for migration
- Python 3.12 and cryptography 51.0.1 are now the minimum versions
- support CPython 3.15

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-autobahn_26.11.2.bb => python3-autobahn_26.12.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-autobahn_26.11.2.bb => python3-autobahn_26.12.1.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-autobahn_26.11.2.bb b/meta-python/recipes-devtools/python/python3-autobahn_26.12.1.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-autobahn_26.11.2.bb
rename to meta-python/recipes-devtools/python/python3-autobahn_26.12.1.bb
index dbf3ecef1b..a4ecf5bb1a 100644
--- a/meta-python/recipes-devtools/python/python3-autobahn_26.11.2.bb
+++ b/meta-python/recipes-devtools/python/python3-autobahn_26.12.1.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=49165a577911c4178e915dc26e2802a3"
 
 SRC_URI += "file://0001-Skip-march-guessing-for-external-cross-toolchains.patch"
 
-SRC_URI[sha256sum] = "01565594de3e1d1aaec7145ef7d6d67ec1c1f51412f6aa426e33f8b787b17bef"
+SRC_URI[sha256sum] = "50456a64c107b92684f1238bd1be73b0a64ba06127f67efdebcf6ac8a892b928"
 
 CVE_PRODUCT = "autobahn"
 
