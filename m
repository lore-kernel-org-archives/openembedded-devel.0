Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11594.1796296463424162825
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V9/vXvpn;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f06ff94acfso71277225ad.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296463; x=1796901263; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzVLrBIQf6kDsM8N5wAXNE82dx2GHzfMz2CZD+GLBLs=;
        b=V9/vXvpnlMzT+5GemIFrcsFwB0dWJO8AEcaoVlAunOEGode0AfmnPKn0C/0yv67pv5
         IdXhTxgTuCxmekRyWIsY3wNCwhX/3AEWW26F044aMJrqQhNVl5pC2hHr3l4FzeG8bzit
         ynZhmCzZGAQ7pBXK4xoiLgXcq2Bfy+uEFWi0nYkyevqbGUTQbzktmFEdElyn3Q6tJLEz
         bvNCumdv7TH2B9Wsa320uDP5vx83L1V+AMFhfC4mquzRndGMqKVRFo2I+HLUgCcg36O1
         qp/D8Skkfz7zUYuG0bt3hUu19yGy6F1HcGqnNGtKByk45ROEGGtONv/5ZYdbtcs7c/VL
         AUuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296463; x=1796901263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzVLrBIQf6kDsM8N5wAXNE82dx2GHzfMz2CZD+GLBLs=;
        b=vncYZVrYr23DEnwZbL8zH8QKCBd4OX6fB2XORYoRTjTNBXVH1D0D6wqFHZjZPeg3z+
         IeB5HP4K5UpUtTag7wtWeksmtUDjWmPrB6pzHtsIskNU8P/X89csgfTpKHNUJKvX4PnI
         Od0bupwOLGk81OrywmFM/1LdkXFs1GVDKmN87jXWKAgULwsUBJ3wJBazWoldV0aXA+hQ
         yornqeMN0l6mMMM2HWGWteUubeETjSqjakPvnBEMF80yYq+S0PAz7dhaom+PUUwq/XmJ
         U0yErMAnrQkJSSefsMso3qgt3zgeZ0f/AwoapYyfTWIYdsfQ566VKqjSvKMwIEgs7uMB
         gnfA==
X-Gm-Message-State: APuU4Z8uQRwClcsFNEMHPnYX1zBMFqWzon8KbhE8EOF/yRgAhxNiYKyR
	0UqqVbUozlHgqPj/TaVypp27OhdOCnxeiT27qEN2Xz96Ga3lkrtKmikcpTO/xtVW
X-Gm-Gg: AZFdTZdSj5z1Ha2JZ8l4pJv2oSGZnSWPRAwrwgqCy6UZKy+QfpNENIm9YfM0RuByIjD
	I9yVcNo6IzSy1Lte52yN/NWFjHLbFD+gfinsFlsWqRhk9OOFdt87ycKW6H8gYIYEwSCpiGmKiWX
	1/kjmfxOeVZzk3VGR7jKqpMGchl+UWQPACsiYRhNn/BowKbvbYZw9FIpWmHvWc9kNXQgho98Xh5
	NKvdkT1+yAxtTNnJs/WwQqv8SIH4UP7ZT90ZUbzkeWvgpJHf5pBJswkP5bU5/btjn6ULIE8i/7K
	VIngZ2es5gb2IC4uG+fXm7rxY+asBcYv6BFRg0YAt4lzqZ2hY5AdSrAfNAshymvBzyA1j8TN1wS
	143jfakebjjdlpYtx9b4vhogT/OKOH/BZ1gxQvH90NO/CVTmHAyLaPxJ4QKt7gSnMspC8lopmMb
	VXfgM9yYTv/y/bJHbE4HjXnl674da5H79+wpIvm7nLayTOLyEezfc7qDMswK76j03JbGVv4u9W9
	NJl1n7y6DYOmXM47AfWrs0Z/9KiwYqcWnGiXMDjVtoCOFrsBFJ1MdcNS/EyowYjtto260gjTWpY
	iXcqP+NaoXh3a5uBcGs4lEkAHGqvN2rOJJ5KVZxy5lCQb4mMVydPIGwnlmEvCvIFp/kr6DjnDlE
	F+ZuRtzmuO0HoCsqGft1IyClJi+25vvrpqwayWNrby2o=
X-Received: by 2002:a17:90b:2cce:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b41c982ee6mr43457423a91.46.1796296462661;
        Thu, 03 Dec 2026 03:14:22 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:22 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 2/95] evince: upgrade 48.4 -> 48.5
Date: Fri,  4 Dec 2026 00:12:33 +1300
Message-ID: <20261203111406.4182597-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133892
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release:
- Fix use-after-free in the synctex parser (CVE-2026-63729)
- DVI backend: fix heap/stack overflows and out-of-bounds reads and
  writes in the PK, TFM, OFM, GF and VF font loaders and in DVI color
  specials; detect short reads; fix an endless font search
- Escape field codes in arguments passed to ev_spawn and escape
  annotation text in the annotations sidebar
- Fix bounds checks of accessible children in the view

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 96505fc968f34e31b6c57b6f590321960ebdf0e5)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-gnome/evince/{evince_48.4.bb => evince_48.5.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/evince/{evince_48.4.bb => evince_48.5.bb} (95%)

diff --git a/meta-gnome/recipes-gnome/evince/evince_48.4.bb b/meta-gnome/recipes-gnome/evince/evince_48.5.bb
similarity index 95%
rename from meta-gnome/recipes-gnome/evince/evince_48.4.bb
rename to meta-gnome/recipes-gnome/evince/evince_48.5.bb
index 5756fa5fcb..8883ff80e5 100644
--- a/meta-gnome/recipes-gnome/evince/evince_48.4.bb
+++ b/meta-gnome/recipes-gnome/evince/evince_48.5.bb
@@ -33,7 +33,7 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'open
 def gnome_verdir(v):
     return oe.utils.trim_version(v, 1)
 
-SRC_URI[archive.sha256sum] = "f296c5c662886635d4cd597e8ac0afcde7982be4486533c2b7f095b268be8668"
+SRC_URI[archive.sha256sum] = "0c7aba9485d0b6fb9f3e0ee75be916544744dc2ed9d58a2f9936a2e0434ac4a6"
 
 GTKDOC_MESON_OPTION = "gtk_doc"
 
