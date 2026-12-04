Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4230.1796376399110508920
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=g2wQ+Uib;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso422517a91.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376398; x=1796981198; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0bXHgP9GE3GCcjKk5bx3w9eo+eOuCOz0uu73+z6bm0=;
        b=g2wQ+Uib9yfsxl5WP6TH7liDajJUUmrKuQALOWbctbtce/XofTH/bHwWXehLN9SB/j
         LGqpAMBhsfwI4x3GpnrlEClmepJRQuH041ZrS53zMy9r9QrOPQeund2/JHdq0SYqpZXl
         xSXAaf+vCo98gULJxAeqUvyC2oI1bzkcDT062fJXHZeppkUXzv3wSTkbDaxJg0Z5dqD4
         jLg3si377jd8Qg7sBQ4Z2NGqI42ujLxf3wNdEzxb1AhvrFrrwTpEdH0KDwUGjnSqSGFj
         h5VhVxJPmDlKnduqIrF8vv/tN8gCpXKDbqlBZVpFJAczH/yXOqK62T8h8cu4oZ7LZtVm
         MSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376398; x=1796981198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0bXHgP9GE3GCcjKk5bx3w9eo+eOuCOz0uu73+z6bm0=;
        b=hwtcYM+HijPidR/FBwDJWxp87y7YaO7kJsbwlj8xgC5Aa0mzTPwpIkUfg4P1Xnwl0R
         FI8cuLSHf+3L22me3me/JYMYxaDyG4EUndfKcrKAESIu+eq0PjrlcClG31OdYrVGXKus
         yepAq38li7W4uylb+e+uuYA1TAhsdSnOPpx3lTdKUeNn84MNmo39eIYOWhVjWsgvuiz6
         fglTQ8NliqzNb7+8LQzH3XnUEH1o0WUm9Cmq75hsvAEcH5Zx+jYPfEWr787w/xS/uSDo
         UWeWT0DcjxqxpMMIjunZiWgrhwDFi8gxOLtNpo8HNgYha8ITTFVR5Tnp6G/WhYyNuVaA
         KBlw==
X-Gm-Message-State: APuU4Z+yRUd1QOE0rCuPn6FtxMsWVTZ0PZJleRnjaIMAQMTIfssoafhW
	OFRdhzA/5zIFjZBTGTzAwzu8zm129ac8n+w/q3Kzg+1S7fMMFFm2xdNLiCx2563Y
X-Gm-Gg: AZFdTZcZwTGkNCNeOm22aryhjnV5J0OELgoi98LrD3udYkNn44BIczaU7ril9SDTwa6
	v98MbNa7pQbpAe9yNSNIeR5j9kL9rmQ5k9WHvHyfeltkVtur+0avUghkzRyjISkQkbmAPONQsIu
	wpRxQ/9RGk63TiOIyarLTEeTthVF6vVCWmIR5Ga8Y8n/EqiEodN7kVqyDGPT+iBgHm6i9te1L/k
	QNpoaxgSGL61Vp7b4AxPXfW7hM+1UlVPPyJE0BM1Uak3NobDUf+opqSsHNbiX9bQVWYs97WmRj4
	dpa+VhhBcAmVF1vsG2dhcvjMCptH0gc/DlXVTZISojQKSwAIxMGv/8QQAht30TeHJNi/NriKc/L
	PVJk1W/44jlpkkOEl/4fHvFkikFkC4opVQQ6snPxcDhoWCoAqR3Ipv2xUEzc5lSvO9086vD4R9z
	E8tfxGP49ZRbZaaaTnRaxg0eVCZhtgXMgxF4ovvSMZQwzFRr/iajXXMqi9bsRSXml67W5RD/9Ri
	66nv2YTQrbNM8O8CGBDBlYASG5ojQAITvVWnoDv1y1D8nLi9qTLGcR5VQlZ8ugezrzUfJKD1n+I
	ewL909nGdXg0m0Hgq9Z4SQGpL10TrLzBsZnQ5833kYSB/IZ7SBUIz/t3SPijxo2xLlegIH1Eq1Y
	CJ7n3W8D1OQsb9OKDxXTXrg==
X-Received: by 2002:a17:90b:35d0:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b5e0567a64mr1189777a91.4.1796376398474;
        Fri, 04 Dec 2026 01:26:38 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:38 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-multimedia][blacksail][PATCH 9/10] libheif: upgrade 1.23.5 -> 1.23.6
Date: Fri,  4 Dec 2026 22:26:08 +1300
Message-ID: <20261204092609.2479561-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134025
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/strukturag/libheif/releases/tag/v1.23.6

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 045c4788d2c2b189c91d0773303b4d2318fc62f9)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libheif/{libheif_1.23.5.bb => libheif_1.23.6.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/libheif/{libheif_1.23.5.bb => libheif_1.23.6.bb} (96%)

diff --git a/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.5.bb b/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb
similarity index 96%
rename from meta-multimedia/recipes-multimedia/libheif/libheif_1.23.5.bb
rename to meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb
index 49802780c3..1bffe00fbc 100644
--- a/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.5.bb
+++ b/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb
@@ -8,7 +8,7 @@ COMPATIBLE_MACHINE:powerpc64le = "null"
 
 SRC_URI = "git://github.com/strukturag/libheif.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "413e2a87e6a70b3eccc3a3adc5801179dd2d9e00"
+SRCREV = "f81f28ac014b1c28dee483ac45b72c6b05bc421a"
 
 inherit cmake pkgconfig
 
