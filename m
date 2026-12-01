Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21200.1796157124155587355
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=XbqCQyRr;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10292392f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157122; x=1796761922; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olTzHiq97Z/vwLL1iQAeSQQtO0gUEHS66XonnhU5VHE=;
        b=XbqCQyRrhGYEMk9bLofSTZy4bQRMZMCuNI/Nhs13i/HIpgGrMEconKN+/pbO8vu2yK
         FiX5VIX49xy5NKi8duP+gmWjzR8mInaP662pFL620Kiw6yJa42CK7BT8kNGJFZtgyc+f
         /5sq+i0uMh6roKaxC4GQCqlJe4PJWrDgIO/ms=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157122; x=1796761922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=olTzHiq97Z/vwLL1iQAeSQQtO0gUEHS66XonnhU5VHE=;
        b=jFOfl355FGPm9ekS1oOsNV5BwcXT9tYDFO8yxObk3lNpeGYQzLUBifeWtxwUrVdW0H
         FZf2ixMW3muKfJrZf2j7F4yLiIVZx93he55Y1y/nAlL7/+F/KgW4BCg7X0QekxzyH3lA
         rAqNFbgWd80Ts1Kz/g3r68dOS7g6mwObiqUslIcEdQrK24N02s+tHS/imbjmz7GR7Z3J
         of64VUY4LaFC0CMUYBU2WpS5et+Q7LEPNywuSUl0XVjnOcdjRIhj/Ffvyk5aTI22VPIT
         Hvv1k6Vh8ZKj9JjxC1KDIb9+D4ppSSfxlhcml1UBUbyTxaLHM6mjm8+8HrH6+WvAVks+
         6ukA==
X-Gm-Message-State: APuU4Z94NlUjeHCk9W6FHD2uY7q2kMD33TLOqC9i886NYq//MmCGc6fD
	EBxY39BruRipHz2xwUu3y0sZMnlIy1Akx1d/4J3YhrvMD54g2ybrfP+BwA+onBdnX4u4XB9jnTT
	7wgv9
X-Gm-Gg: AZFdTZeqgg8zXRwclFG0g39OwtxJCAL1War1tlAPlUy4rd8vXJuilj82043oukI0Q6r
	WV9NMznrDg6W1HbvR9I0+dIGRB9nZxdvQmQ9/fSYhiV7BD9sE/DO60rTtpNU+fsGeTf/H86Tk6K
	RJjeMvyrx2UEEjeq6TAOXfXlR7igJTJbecrfBxmqt63wVyejKJwi0sVRXGs1H5i4qPR0KCw4Vva
	bL1mf8s48kRSb0NDtj/3nSGTRmGhINCMbGQ0egnEjyLK1x+ZnMI8jweFceVBAHhRJiPRUbhd5ZE
	3ybT+hv+DJqZR9YZVM8hYMoL+165I9PLH7b4nt3cHuygtd9acdxeU8BSnxsjG/fk7FPTdgMI1K7
	IMJg/CwSxzz+wdMzf+/ZISXow50j79GFv6lJrXIPYq2jhorez2y3jaAuUxYbfNaSnEoyel5wo+h
	pE5nGV2VKtz5lCK//bm/4almyMXLkxu8aSM5Ou8ckn0SWA816Wq2uhXlgBICt4l4AWNTJUCpSj8
	x+kJE6dkWT8p+8iFkWC9FwgCZjYAYd+2CLn0PfOuZvHA5DQwwJM+fxAQzm0ohqq95XAMxluPzlt
	8yWx9rlVAnYa2/TxONKWaq7MhaDy4Rn0itgDMGBGTHLOg6/EqmnUQ5DJevKjM77LB31fLzzFzoC
	25iqoqN4Hd8oJsSGVqnwV/dzNNUwmL/ray80Nmc+/o015J0rblaS6Mg==
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr29961334f8f.39.1796157122445;
        Tue, 01 Dec 2026 12:32:02 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:01 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 10/18] python3-opentelemetry-api: Upgrade 1.45.2 -> 1.45.3
Date: Tue,  1 Dec 2026 22:31:37 +0200
Message-ID: <20261201203145.3954930-10-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133773
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.45.3.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...emetry-api_1.45.2.bb => python3-opentelemetry-api_1.45.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-api_1.45.2.bb => python3-opentelemetry-api_1.45.3.bb} (78%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.3.bb
similarity index 78%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.3.bb
index 50d0ce77a4..989cec10a7 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-api_1.45.3.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "d7b0008e21e5fd61cbe7a7f34ca3b6905a78ab677d9bc395e299359c75cda6b4"
+SRC_URI[sha256sum] = "3b8b2769fffe5118a310c93639da9c02cbbcfde488866c721b0e7bc0d67a4ab5"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

