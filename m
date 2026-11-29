Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18360.1795980575261149690
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=uW96J84d;
 spf=pass (domain: konsulko.com, ip: 209.85.210.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4551037b3a.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980574; x=1796585374; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MP3AEzWSP+OnmWTPN7mrbJR8VIqNtQDYPwdIne9d16g=;
        b=uW96J84dy5ACUhHfQY1T3YvsqhA+fs5TmRVKIcDMvs9eItZj1xdz91zRR9grl5D84M
         dM7awbnp+dXFNGAZyFcXIIJV/IzmxbMBH7xTEUlar5+leKae91LrSWS0h+jGPj7AJEcR
         VSqCyzQ0bBppxqa7ekxVEvwdUTYQdXP+w/UGE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980574; x=1796585374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MP3AEzWSP+OnmWTPN7mrbJR8VIqNtQDYPwdIne9d16g=;
        b=c6mS07PvETQP1ZiGMT1YLXVixbfEwa1JcVBxF/FpWF0VPGD89UuxYt4WXKQSFJ5nYW
         kExH53evfYBQDk/aTj/Wt8s+fecbf3Rgq8kEn5xRGDvm/H7kYdsKcNzvHDwFGe+CLnIA
         7leRpXxc32zUopEnULDxG335fjq9BTeRap2rhiIRzK3PM4riKfCdOr6sN1N4Bj+Rsyuj
         Nqi1UBiO71JmQoCygvaODY6u3aqs2r05knVHVqSh76/+Cd64KSeOz+eVNwdnLwrpK3WE
         fZA2haXAWaawbuc56lsl1DQD9YJVOemo0NsibKPZgDBltHgFLo0IYHQyHAxoID0vRPIE
         gOFQ==
X-Gm-Message-State: APuU4Z+j7j4i6vBNQYbsPULourEykBzbYDfQrVbYQe+zjQJlfXOifdBC
	PvI0h3gPLyPc/uRRsGDpUEibzGZcte/sNJ1iIYoviWpOfA1ieL1BtnA750aN6Fk7wX8rw2LWVCA
	l7UaSAts=
X-Gm-Gg: AZFdTZcVuWGIrFxDKC+uIrlXAPoNEH+O97pFOa+8xvx4rnMpRY5GZdRuhQIy7ASjARS
	h145MjP/TsnD9Tf2aYdQVExCrEaGmW++AewsNRQPZEMh4YewlEhS9oyGOVBxqh5nmqpt6oHGg/p
	6E/r2Bst+ZKj83IGgg9hfMKQce4xCZlKHYfcVH2ObqL12QMi7npKqBzxzfa+TwSQv1F4cGHTwv4
	Vd3Sd09WpCAnO3onvhlSf7e0MkS0bmKP+RgGp9iApUlJXOysnr986v6KNH2Oq+7AdTK02CQK/Sj
	gV7F96fj1897DyET38qansqIZer1S4jvXw6RBQ4tFI8/5kL4chVS0NTpq/lsbeoE5sZvZDRaNfI
	Iudc9QGEoVYWYugpgsl07nwbycn4qWMOcVZoYwz032OZQFyA3HlO34yrFeFDiM5+giVd4Evee8A
	eupDndqPrs5piALqTgoDlbzu0f31AKvZC5IxQetRJBFM/EXLg8Ckt1LpzdiFUNRF6K6qKP+27/i
	4PEn3j2pvZq+8BEDm2qv6qCotfRTXLPCH3rA5tMJsUTnAHv+CqqzNlzAWQLFtI365P8BkKFvG8R
	88LugM4kgs1+tvuy+oJ9Qi8D4LDgjq6uu0TnSvOOzi6oD2ONXrbNavgRR07n3PgqgV585WVJly2
	eoTg2uYlklymwamUdFn+fgvljzdU84SOmp0w/taEnXoiG1yqqsUUJDx7w1U1LR/W86fw=
X-Received: by 2002:a05:6a00:14c1:b0:897:d037:f3ef with SMTP id d2e1a72fcca58-8c87c3885b1mr30385259b3a.30.1795980574585;
        Sun, 29 Nov 2026 11:29:34 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344058bsm16008115b3a.41.2026.11.29.11.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:34 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 01/26] python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
Date: Sun, 29 Nov 2026 11:28:44 -0800
Message-ID: <20261129192919.14731-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133401
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Simplify get_value to match actual usage.
- TimeDelta raises ValidationError instead of ValueError for NaN.
- Fix Pluck handling of an empty data_key.
- Drop support for Python 3.10, test against Python 3.15.

The build now requires flit_core >= 4, which needs python3-flit-core
4.x from oe-core.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...ython3-marshmallow_4.3.1.bb => python3-marshmallow_4.4.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.bb => python3-marshmallow_4.4.0.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
rename to meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
index 67263d6dd9..61fcef1b60 100644
--- a/meta-python/recipes-devtools/python/python3-marshmallow_4.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-marshmallow_4.4.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "\
                     file://LICENSE;md5=27586b20700d7544c06933afe56f7df4 \
                     file://docs/license.rst;md5=13da439ad060419fb7cf364523017cfb"
 
-SRC_URI[sha256sum] = "fb6b8048af08d4ab061610d5b7d3696a7e4c95337dbda880edb9f95812cabc20"
+SRC_URI[sha256sum] = "9e6ffa8511012ca89732324c1c253efd7b4d35632dcbdf80aa793fe01804af3e"
 
 CVE_PRODUCT = "marshmallow"
 
-- 
2.47.3

