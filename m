Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43062.1796073588420753411
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DkoA7mM4;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so65424225ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073588; x=1796678388; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=//+ewqnISJDLOejZ1eHRPCipNdELj6IdWneHPBqXIWI=;
        b=DkoA7mM4M/5P8EdHrk7lKG36HQ2oqIRzVMphPe/EHJ78IoyMuVMQPfFCrrW62ZijS8
         t4ogemWykc4IH+JcvZdcxGEl6QvFSGh1bhD5/dzQnNgD3tArP1kTYOjueKLgWVvIhrx8
         6kPLa2G5OaCf4sY2NI0Frqp+xY3an9fCbyJupkkrGVbG8EfO04I+ArDSeUXUMhJBJoRL
         gj2KzfCClZ8fN7UsXnVL1t07ZHU9cxEcnslVMij6UUOlECjnze2Sk1fylZQ68fI31DYK
         C7+J0u4Fn7pyAUB8EB+w0jiV3bpk+q8hPYxapCa6a74CVxvz9Zdh03jOPDwyQgsBQGQX
         f1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073588; x=1796678388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//+ewqnISJDLOejZ1eHRPCipNdELj6IdWneHPBqXIWI=;
        b=LApX0Kud1K3wq2GpuVHJVxUcD8qF9/G9hONwLDAx3ZTaITAQ55HeBEE/4HZe8bXSrA
         w5MaqahJ7XVWSIJGn11wMHD9RVMiL34uvSZAc3l/mEylrUZT+1gTXnmofDtjEy/2y9rS
         DLEI/mtwBRpKVsRAPASh7tnC1UA4okkBjQ2Oq4X4YvNvkEaHYv1d2FdiUu/b1cNU0quS
         Tjk/YOqAZM0QTG3JI+IiXKH/RkzMo2kPFD6CpJTu/UrxmdGcZuw/ANiKDAY3wB0hPYoe
         TmwWXT1SQ793koN8E14YcKQuP9iBMYn3qx9C6NEsBACb2FAPP/6TNrQkf3JYnEnN4nQ8
         hwBQ==
X-Gm-Message-State: APuU4Z/+geDAVNl0cgTxvlX+aNtKNKVBzh8cmfbA41aTCNQF1Vb23KuN
	vutDt1PsORKaQ7h9ntinxYc0sN5a1pseaU1WOoBKDJzxVP+gwgjz7e1lRZZxzg==
X-Gm-Gg: AZFdTZcU+UZ8khUG1SbP6rDPCNAHg6VFlWFDxC5MNp0yj7eXNiMLDMrUY6iNQXAsFGq
	pddZv6W1JS5nxTKHEsqzbpPxMpGJ/gQjDT2F0M+Yw2IKtWfe7d/32tP+67xdDX7MlOeNr4c4sD8
	uqG7r8G3DgFsFhhscRRGhlKU8mE4c6J4PQdI4Qqvyop+4tmZCDqjA2BmAr7oa85ul+cuhVsX5FG
	o/mYzKiSkAROakUzPEw5ZF2i9D/AHqCv+dBlv4Q4N0u/4BaH2xAFOS2siJucUOgXeVyz33jAJgb
	d/jBJiAql44WAgghCCDGhky3pyMYhCQdW9MOxOT6EY23qTg6Q3Bl3OkRh1EYXsVhM6POCPG5UOt
	jfVGNqcyqvjCOflJ/exyz4O2beNukZL57Q9KEB/PlpxNchOZu9fli2e9ajTHJm4rESnlaWHTMg6
	WR80CL5515tVEKV9CG8kQ+BebicmnQ3131D+vKfFa9xLXquqBa7gyPBE0BWJ8UN8fFPPQFpmyBa
	mV0xgJ1yR8J+Odt1ELYPRNo5AxVUJeqFwCKV8mHUIeLjYSewI8QaYDhW2S0VNhq9NRpc+8LO+8p
	xQtvYOE/Piu0pl38OKlI3C2Jh0i30sZO463vY4rfsiUnDXaiuoJEGNL8At4U8aE+NvvpkWrIGXR
	o9ZiUwLyqMr5mWUNDBLmkydQWcPmBHsZjX+yOqfeoOB29L/C9ofGY5pzmlSSKHSeo8t4qFyx1EO
	aNM5KUEHdBhZwNWIDDlejRXT7uKOGfazcF8mGEX1EvbNlbAucnqutEqnKNKdfeRq2QBW0vs2s1Y
	hLC3RpTSvsYfo+WX58mkOZrTUg7FEtNCLgnc+qSbtFKPUT2O8a5QkFhbCwAF9LFhyz8tSHNvhJb
	FbZDDuPNVQpTnydbY+V2KbIwDQ==
X-Received: by 2002:a17:90b:2e4b:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b41c55f771mr35375906a91.0.1796073587742;
        Mon, 30 Nov 2026 13:19:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm56993233a91.11.2026.11.30.13.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH] libwacom: upgrade 2.20.0 -> 2.20.1
Date: Mon, 30 Nov 2026 13:19:44 -0800
Message-ID: <20261130211944.1887476-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133613
Content-Type: text/plain; charset="utf-8"

New device data: Samsung Galaxy Book 12 and Book3 360, Wacom
DTH142/DTH142E, H3C MegaBook 14, ELAN 9008 (ASUS ROG Flow Z13 GZ302EA)
and the LetSketch WP9620 pad buttons. Fixes the Elan class to ISDV4 and
the stylus assignment for the Galaxy Book3 360.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libwacom/{libwacom_2.20.0.bb => libwacom_2.20.1.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-support/libwacom/{libwacom_2.20.0.bb => libwacom_2.20.1.bb} (93%)

diff --git a/meta-gnome/recipes-support/libwacom/libwacom_2.20.0.bb b/meta-gnome/recipes-support/libwacom/libwacom_2.20.1.bb
similarity index 93%
rename from meta-gnome/recipes-support/libwacom/libwacom_2.20.0.bb
rename to meta-gnome/recipes-support/libwacom/libwacom_2.20.1.bb
index 6068379da8..226bb0984d 100644
--- a/meta-gnome/recipes-support/libwacom/libwacom_2.20.0.bb
+++ b/meta-gnome/recipes-support/libwacom/libwacom_2.20.1.bb
@@ -8,7 +8,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=40a21fffb367c82f39fd91a3b137c36e"
 
 SRC_URI = "git://github.com/linuxwacom/libwacom.git;branch=master;protocol=https;tag=${BP}"
-SRCREV = "d4efe9342a6da4c9b8e288d29bc19b1140d93a36"
+SRCREV = "067ee03a4a9aa2ba21f359d8563a0b492c9ac395"
 
 DEPENDS = " \
     libxml2-native \
