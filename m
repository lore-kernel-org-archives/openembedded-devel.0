Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1870.1798313990930947529
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 26 Dec 2026 11:39:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zgl1Ubem;
 spf=pass (domain: gmail.com, ip: 209.85.128.179, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b903d98bf6so40551807b3.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 11:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313990; x=1798918790; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mgGNodI8nKe3t7P313fJ8X9OvyIiHMVjG26ewxRTnUc=;
        b=Zgl1UbemGNpUon9ATbnBSvjNC6Q5mNYrGfoonyNy9ZQW8JFcQrvw79onsaV0LSPBJS
         amwg2F2UrU6fQ+DjxSX30iGQDKUtZm3wAkBqpQG18c0dgi42D8yGpHdMA0mcGhOdnoy6
         1YfoLbenyNH5w+qWsGV64Az6CgSuoT7B+J9IORfZBfsBVIA7L29lFwqQbmynPL+bGDk3
         xSGzrSzA1LL157Av9PDvCts6KdDxhV3MnYBhctL+zrBH2aobyh4v5hoEtgX/e5Ho0Y2t
         v4jkQlUdlSFtdTD/YlS5omIifKlrUnwYkTOs1hx+oSltqZ3GpdED/BSzjIcQFo+pP39h
         lH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313990; x=1798918790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgGNodI8nKe3t7P313fJ8X9OvyIiHMVjG26ewxRTnUc=;
        b=XLOdJip+22DE6axzYe4bvYsuuqYmS/udBQQIpy9/S7NS5K3RZWw2Tjuk8RXOgABcEQ
         vwbGdFLOjheB0oZifp4Q49axmnZD8u2ASTbGpgN7eXq13oU1zXoMaVf1Vd//uY1TIqdv
         It+zg64dXKpHogi+meSBBhg0ZQiaM6tLhcWQXbfQyoUl0fPWAlFuMyd1bzOB5EVE4CV6
         zSTxRaL3oGg78qIwEfbfCEMdnkRec/Jbkv7RMHBaZ/pl4MiJMze86j+TCYgG707sqkSX
         bc3ASNERPFWDdHcAPe2xHarM4ekAkpDwi6QUILKg0EVY8bdmsxiqk1PLxBc6bMv+5VU3
         OizA==
X-Gm-Message-State: AB4q+uEuT2qdUqyvsNYrLIbFNkLZayoTDYBTNz7vzsu30fUjgRY8SkHa
	oDkssk6/K3xpwQU1LOhQ4mLB4FTTsqpbS2igvnZjcNQ9tEwv20G98w2yib27M2Y7
X-Gm-Gg: AZFdTZcs1FI+xzTzAg/hqyuGcmKi8lEtdxDuFsTS6qvle1d9rM7KeZ0BfcKpYHGPPnJ
	V+GeYJtoorEcxfDX21cR3X3eTm0EPwTnTP9a5G1NYqoEyinfGIpOQXjNrUbnrIEKtmKRST5wo6b
	WGxcg39suIqZwDYUf0o3DIXsIHKNi4aj6o3Y6Jydf0tCkae8CQC8akO0GsaHPaPltwBNML5T+GD
	pQr1Pk7xk4k9LF8bwSWOCyLrvpqHLg/wAcsOIVb8f+1TEP7ui+HRGR2YjRaJJgvXDUeaZ+1IJMI
	QFXHbgQzmvD6oIK7/h4GTeX6Oy/M4Qv2LYv8LOBZyuh54TLpwXwKHGWM1mToZQyg6Gj7QurAUnQ
	KTCjkQbHCqSZa/rBncZUxN6eCihd9elDV7iVKQu2PnBwnGGix+qCo7OVKykh47pALbf2ZRvHLH2
	SpBW5yOhXXU1V/B2kwE38bFjRBm+A0ZamChNZMzu2fVKDF4TlEXsG3RuVyX7K3QYn31GmttjJ7V
	3B/bZwPf1qB2PmYiPeHyKB6shHs4Stz9VUPhjkToE6/3uqJDXaKKiivzBCvJVBMEFF5nTc03v/8
	7Mm7WIrHjajAOGXFCqts/zhmBbFv/toxq/IaLKJS+lyCRAGMvZHhRatchBliJJiSuBLbacmihbq
	FZSBL8qWPRs4ijKdwkGpx9XsE6qZNy8uWGkYIvOitL1XMhQUSpi5RN2k43C7ej9ss0mY4r6Q=
X-Received: by 2002:a05:690c:c61a:b0:8b9:2244:dc09 with SMTP id 00721157ae682-8b92244e101mr25303557b3.5.1798313990026;
        Sat, 26 Dec 2026 11:39:50 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b905024d7esm80477117b3.3.2026.12.26.11.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:49 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-xfce][PATCH] xfce4-session: upgrade 4.21.2 -> 4.21.3
Date: Sat, 26 Dec 2026 14:39:43 -0500
Message-ID: <20261226193943.222179-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 19:40:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135080
Content-Type: text/plain; charset="utf-8"

Changelog: https://github.com/xfce-mirror/xfce4-session/releases/tag/xfce4-session-4.21.3

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../{xfce4-session_4.21.2.bb => xfce4-session_4.21.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/xfce4-session/{xfce4-session_4.21.2.bb => xfce4-session_4.21.3.bb} (94%)

diff --git a/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb b/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
similarity index 94%
rename from meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb
rename to meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
index 6052d8a283..8b5f2767b2 100644
--- a/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.2.bb
+++ b/meta-xfce/recipes-xfce/xfce4-session/xfce4-session_4.21.3.bb
@@ -14,7 +14,7 @@ inherit xfce update-alternatives features_check gobject-introspection
 SRC_URI += "file://0001-meson.build-hard-code-path-to-iceauth.patch \
             file://0001-meson.build-Make-gdk-pixbuf-csource-available.patch \
 "
-SRC_URI[sha256sum] = "1809216cb1c658cba50c56b70bcdc1bd073bd357980a4dc335d442eb559bf18a"
+SRC_URI[sha256sum] = "8ef048da84c44692f7d36fb13f3205c0419f1e6f8d752e0f0b92485b76771f4d"
 
 REQUIRED_DISTRO_FEATURES = "x11"
 
-- 
2.43.0

