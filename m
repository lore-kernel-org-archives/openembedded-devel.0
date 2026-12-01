Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20826.1796157116494127899
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:31:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jIW3pLj3;
 spf=pass (domain: konsulko.com, ip: 209.85.128.51, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so112614985e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157115; x=1796761915; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q57p/4Ikxls5NtnWfaMTBWU3jldxFYO7xKby/H5dxvo=;
        b=jIW3pLj3iEOmfJ1rYkLLhhzwUzIwmROMLysSzMSoe36WeP2rVoue+UX4wRcK6SLXHW
         XETtwtVk/Zt5NUzbT/fvREeG3coyNOTms2fq6Kk27rB5KtYe+vtitxwIs6LDD/7uGQt7
         PqBC8ehY/OT4zO6LuoHjReU5qKvqAvzqFtYvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157115; x=1796761915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q57p/4Ikxls5NtnWfaMTBWU3jldxFYO7xKby/H5dxvo=;
        b=guzjSh0pABaaSh8FTQTkxx/7vJtozCxKZZJC1eps2FbZoDyycKCwBcKU998H+2PIGv
         VIf76jhgF0y5H98UZkPWtZJDDfj5UjHYPt+wKrkMLUCQ1+7nvAO71DizDxPabIWBuRUH
         PpthiPn8cKeOr2nt8u0f7yMBgL4YuIs/lIM7+340r3Vkp7cEWbi/+GDJJYwykngGMz5j
         ZxH0OUCx1PJ7k6PX6yapsvnazolpStYLjzW8M26j366djgCvgJHOBylJXwYlyq0un4SP
         4z31LjwBO8VSdUYWbDzVpGcVuGCRtHpzGVdfVyR+OyZso4Nonu5Gu+JyGe6poJu+X1Ux
         T6yA==
X-Gm-Message-State: APuU4Z+iprdyYH6KetLnIM/C9svyXPG7vnqclTmmmG73C8etVmREx+oS
	colNjZ2WAs/bP7K7VvgjwQDGdgxNnwMOLDVL3V5p7c3Rt4Y7CUTWps1cuU9HZu1d9yurjtPAilu
	QFI3y
X-Gm-Gg: AZFdTZc6ImrcJb2ZyLvcSJOwLsBpvdZhEuIVZFrKH2900UuSXPtqhReWAgzEw8RDRZE
	tMaH6Z+RClCJbgXAhDWD8qU3V4b4E0Yi0CI3s2nEHIT+QK2VV/NqmzN7WZXJDvClR7r5+ZAaFw5
	dv50U42tsDu4nf/to5GEfhlaSIjieNooRveVsNhZYiHiDlEci/GU9QyLTRU4dxcfenGzyzpSvkP
	xJz7EIV8RFJlyxgx8sMtCN6YSlFoDcN2E+AU03BWACzufxEd7gZVr47CxTBaXTPPDOaaANi4lyx
	jyz36smzfQVDY6j6MxBEvKQxLHbC+3KjLNYG633vXtcYKLP9hujymekahgMf6mxyaRxRdARvPwM
	khK58UWulEXjoGZEXBS1AKMnMIqYhjvqkC2lA28o9/JAMI4aYyDWXH13OzMY8bAoP54UnoU5up+
	vZeC//beQ1K2eO0tgfgqb7dl/KAz8ae9AYNLF97CzSsde/s7TPTvUhHiTQAOkjDGkX6EBDUKSiL
	gXaZqjZ1x53NEJhp7hjAQxU33AqxfxHhNXiryBWfsi1btO+PD/KLpTBFOOTDFzA+TdSHp+KFXQ3
	5wGHGZ7bM/gswBC6bO9RrWyTClpruX84N86bQaMlYauVYXxfsfCb3knemZPIzQozUDn9D7jJPpz
	XdYVspmlOzsMWhIIwWTKhmXunVOhjKueebKyEO+6eNE1kiUp3Ss7ZVw==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr767926315e9.14.1796157114783;
        Tue, 01 Dec 2026 12:31:54 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:31:54 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 05/18] python3-grpcio-channelz: Upgrade 1.85.4 -> 1.86.0
Date: Tue,  1 Dec 2026 22:31:32 +0200
Message-ID: <20261201203145.3954930-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133768
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.86.0 with the following Python changes:

- Fix GIL deadlocks: Release GIL during
  grpc_channel_destroy/grpc_shutdown in Channel close.
- Fix ARM64 Windows compiler patching wit- setuptools 84.
- Fix the ordering of status and details in
  _NON_OK_CALL_REPRESENTATION.
- Raise ValueError instead of crashing when credential factories
  receive None.
- Added Python API to retrieve library version of grpcio-status.
- grpcio-tools , grpcio-observability: drop setuptools from
  install_requires.
- AIO Part 6 - Type Hints fixes and add Pyright for all aio files.
- AIO Part 5 - Type Hints fixes and add Pyright for all aio files.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...cio-channelz_1.85.4.bb => python3-grpcio-channelz_1.86.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-channelz_1.85.4.bb => python3-grpcio-channelz_1.86.0.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
index 47178c4015..47ad9a2ae8 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=fe8c552b7748e45c00ac55ac0257f6c9"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "c3214e0ca13e56b05157b7954dd1811937dfab9d0bd4b0ca2dc6452397d89e5f"
+SRC_URI[sha256sum] = "c7342a2ca5ab821051b04ec23e82d4e384a36b2fc2c6f5f0f8fca662268645fa"
 
 DEPENDS += "python3-grpcio python3-wheel-native"
 
-- 
2.47.3

