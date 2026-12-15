Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102466.1797348442539648080
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MDJF7HDh;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so1393684eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348442; x=1797953242; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXTeT/rEQg32TEYY6m8y9vz+A33h/ebqBg6OwFMcQ/E=;
        b=MDJF7HDhBkEyuNPJiCVDY2i9fYACO1xDzYqp7nNcKikYKSKad9uK0e4/2WOdnj/VYW
         ZGkmk9RVe4b5JiELwVToiTis4diTW6DUGS6Nbn6hDrpnpU171F4gxfQimZkoZmIBeuCy
         mGvP/KnO7AS7AGYGk9DIXd6tSgcP1s5t4LEGkvh60F5gceAs/peHyKGBMA9DPcNN7JEy
         d8fFFuG1KSWP1pLH2nLrQwT4io0hm1HuwHKQI3g8GMx6ADRymcUSCgWoLBICwdhLqftO
         umYPSxCToNcGQYBjBNGZvLofICEgpG7C0oSyfl4OvJVJQWUKacLyqC+QfFRBINNrJEnH
         2zFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348442; x=1797953242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CXTeT/rEQg32TEYY6m8y9vz+A33h/ebqBg6OwFMcQ/E=;
        b=KqFsSYMabvPUKD4e/+ZTDmiV9VaSiGJ5265Zhvi2EnUR24wfH4a/ZZFjdAjHpCAj8n
         /BmwAQn3Btf8Zzo/zt15MaP6sVFS5KrJvfItBoqF/Rc/ItB7qlrQe++zN/g51qkpzESB
         uFzd6u/TU8vdxUfjYPsdIYYfmshVdyKR+SitIgPInzkebTb8vWWFBW9IVa12EEFZCnDa
         kL9G8ZqrBY/jGgZGmGI7/zW6NZbTd48zNlXMu3V1AxquccCd86ARPV4IIEeFu0DzfCyH
         i8SG8YtxLIGN1haQY5/vj8j+d0BCCo3fYpJHNtbY54ljQ+ZSoi0zb/qLJhmr7u/hcRTq
         uh1Q==
X-Gm-Message-State: AB4q+uFiAZ1lyLOUY//tryOVyfOQEJU9y4zwQbifSy6h5svHaCg8904L
	l3bTEhyz/Q/5L//elrTbK20ZXR1vJh18QRdsfWzuPywg8MfcwYAb6+Aj8RLO0stcXLc=
X-Gm-Gg: AZFdTZeNHEaXLCwMcK81yd/Y7rAsbTZJjlfk8+rc/bWhRx8VpXzDO+uRQ2f3CyYnp3I
	u1sh0nSJT+3GMgt35ChEuJQcTIBOR5Jc+1upMWKrc/WjtzplE9rwJXM7QYAYf/I+5N1WLcrTmPr
	UITf7v8nR/ACAnv5GxrSwg2JoEhoYDKgH+srUPfRISe18FSJVNGylVn/MGMxw3GzNGeHy98frvE
	2AbY+z4PB5RU+cSIMpYjyD6zDjaDW6uwE3Z8Drw8A7TVnh1liSEWcRYsNt7zJwUiIxqpcxam/T1
	qHqyc9z2B+A0DiK9VvIIzyYW1oLDuyXPOHrk5KJmfjm9OOOVZ3EYCkY69yOx3Gr27Le8HXhlXOA
	53jrRAcPSkWVYRqyoV1iDZUr2QdFCRiHnh6OI7AN5oN+70AJRDmw00MKV5tCS8AKluYqfyuqoVR
	e5neCFhfG/6Q7SAN47N2Iw5CIoViZTcjtIUbiazhP9nHfGEJttGlghtRO6t00h6H+drb5ByE3eq
	ZeBcIAC8EWA1QMbczPAq7RZEDhp/DM1N+M9d3J9+BknsY7vliVwdPJeLyd5hsE3wJSE+fV4KfbJ
	V2lzFLfIt4LF0AvQG9RwYN+vWAhaF7uDRkEphjDLEewFSgtwlHFcyQ0qnvb6BC2KLFxgXIyp3aK
	b3xFxOvbFjjdeQy/GmO8op1Kbt1rbibPb6xnkWxubKg217PhgjC2+nUJYZLYFGlHxQ3IpFP8l5G
	txeoUFiWLNWPTYrcFJFrqvyjzz2TjGQhM4s90keEwOEbEBNngdvZSa1yLfq5Wsxsp6b6UWi73rq
	rJN7NoMomGyipr5m1ObfbAKK32dp9iIH30bN6BbQ7p4siQAdp8Wj39wGNCsavzKFYgcEbNUI0eS
	nxn5fqu5pJT29tT3DOrKmoZMIg==
X-Received: by 2002:a05:693c:2295:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a40ac4d36mr3401149eec.18.1797348441440;
        Tue, 15 Dec 2026 07:27:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/6] webkitgtk3: Upgrade 2.54.4 -> 2.54.5
Date: Tue, 15 Dec 2026 07:27:12 -0800
Message-ID: <20261215152713.3934603-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134478
Content-Type: text/plain; charset="utf-8"

Bug fix release: font optical sizing, WebXR jitter, collapsed table
borders under CSS zoom, media loading over custom URI schemes, the
PropertyChanged AT-SPI signal, and several crashes and rendering
issues.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../webkitgtk/{webkitgtk3_2.54.4.bb => webkitgtk3_2.54.5.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/webkitgtk/{webkitgtk3_2.54.4.bb => webkitgtk3_2.54.5.bb} (99%)

diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
similarity index 99%
rename from meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
rename to meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
index e5cb96bbac..c8f7e8dad4 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://www.webkitgtk.org/releases/webkitgtk-${PV}.tar.xz \
            file://0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch \
            "
-SRC_URI[sha256sum] = "de57254e61b024d60f2a17455c7bcee50722a118f2b623afa0ad42ad1d2c0b6d"
+SRC_URI[sha256sum] = "006a84c92c71a7f168d4dce7db8b3cbe7bd92fe6cb5c87565cdbfd56aedbd7b1"
 
 inherit cmake pkgconfig gobject-introspection perlnative features_check upstream-version-is-even gi-docgen
 
