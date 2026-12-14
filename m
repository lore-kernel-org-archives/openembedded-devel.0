Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77492.1797261570001247161
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=KZ7kYkBk;
 spf=pass (domain: konsulko.com, ip: 209.85.128.41, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso28213725e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797261568; x=1797866368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gly6Xk3HkutNqOJU50vTlMYWepaHUm/s9XzloIHgIBQ=;
        b=KZ7kYkBk9KdpgMWyFds6yjsB8dwTshvQNQa6j689IsW8MmjJs8uEoL/ZGEvC4uSKiV
         Jd+83veg5TGQ1oEYbR74yxVOI4sSmFUKjJLn/9NAWmfbV6RgUUIQ5MtRR2Rlom7YIx9u
         hlKwgOtNGl+sAPF6ZZ6TV1gxJma3HBYRlEwsE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261568; x=1797866368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gly6Xk3HkutNqOJU50vTlMYWepaHUm/s9XzloIHgIBQ=;
        b=2Ny/q9RgKJXLVfyxNdq24Uk3qU6GJXJQxounRSyhgjA5J9EEM+i7XO/AeVTAngc10R
         YXWOdVDwRd1ggPsYanxLH4IAzagE/GDcd0hGJXfGu1S7PQh6ZnLcrQgjML1bcvVG0gV6
         7OEVHV8iUVQ91wuXs0znFpS+ZbXSd5z9yppnNnC2ZF6wfdUylyLqPNMMfa0ETeEn3AbY
         HCZjwwRkCtfDAWKioFQYx9XvUghcuc3t2i1noP4Ez3NuoKfgFzohk4noNAS1us764nMh
         1BAbDMkCw7z/+jgnDXlthu3zekXGeHZQZUaOgms2jDK4uMOQ5+57EaYjdLx6M3USw+nP
         ImoA==
X-Gm-Message-State: APuU4Z/bUm3WwZNbN8LBPZ85AgDpoQb/dHNPVhDiyvHpflb0auA9yWNs
	zkRNFeQ5+b6CXR2qHcNKOWuoWWj0+kYx9KCzHvrvW0/dJZCI6UEkJq+/0kjNfRjN13+dMZDT6Tm
	THA9x
X-Gm-Gg: AZFdTZeRuzuRjM+HvczhZKYHUYILshgJFlqeijQk28qipJmdfoKprTaI4f4XT+mFxn8
	tudrIC7Swa9A6ScYuIl7cGiX1Yd9A7v4aKbxjBa0kLLYN75KNeqZmzIZyCsfrJirmYa6znrgzMx
	I6OCRLCU8FEDhjlaoYwPNqiOqhNQJpTjraJJ7C3WyzlKkfZ6ZdvR4/BxV3F9uss9IMXh9Nefn/1
	nJzy7FDmfdZBEB0XQL1/2eCqD0zRjLIpoXbBLnBQl2iI7GYwzV7TiOjYbOPBWqH7jpHxogD55Ry
	ntSaSve12QMxSHfUdDTQLE1zuuAd98tyxDyzYyDBOIBSFYFxRFreqNxdKn83V31/2/XbivCv9Vj
	z50a/3CE4xUn+t8eJdYNGxdONTqXasvWovjtuwVftY3UNU0L/1G4H0b5wC8lKaGIjW6K2XoTf2Q
	tRfAXflL+cpapHKhT4PSFntRCxJrVXPR8SCtYms9E0ASBKzrE7zPemJMgJZ9McrYvlECug9Xh5t
	ohBHjawkJxCTi0kFqfOdH000xphk5/Ftd6yApCe7M6qjOmtfp2pY2V3vlaJFiZWd0G/SGrzmgSJ
	mrBgVDJtBMPfw94/kegEe9Pe/4EET1qBsHuy+dgPW2J1xJenHIyquPtrrCXQYfY7ymNDVAjK6bo
	6JCNDVf4qYqAIUhxYEpseppe5FaJ2T/jVC7JXy/lQ8ZCJV75s8gjxUquM9ExGCXfI8wMdPzlyQM
	Um42tV9bq7QWoFi27u01Vr
X-Received: by 2002:a05:600c:3b88:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc36786968mr135667115e9.0.1797261568523;
        Mon, 14 Dec 2026 07:19:28 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm5788065e9.3.2026.12.14.07.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:28 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 2/5] gst-editing-services: Upgrade 1.28.9 -> 1.28.10
Date: Mon, 14 Dec 2026 17:19:21 +0200
Message-ID: <20261214151924.3509364-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151924.3509364-1-leon.anavi@konsulko.com>
References: <20261214151924.3509364-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134431
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.28.10:

- Various security fixes and playback fixes
- Fix gapless loop with matroskademux and other QoS enabled
  demuxers
- audioconvert: Fix positioned to unpositioned conversion with
  matching channel count
- glcolorconvert: fix incorrect alpha with 10-bit WebM/VP9 files
- matroskademux: Repair empty FLAC metadata blocks at the end of
  CodecPrivate (fixing regression)
- qt6/qml6 crash fix and other stability improvements
- videoflip: Fix passthrough not working by default
- applemedia fixes for macOS 27.3+
- av1enc: respect libaom 64 threads limit
- cuda: fix race conditions in cuda memory handling, plus various
  cudaconvert fixes and improvements
- dtlsenc regression fix
- faac: support build against faac >= 3.0
- spandsp: support build against spandsp 3
- Fragmented MP4 muxer fixes
- rtp: Add H.263+ RTP payloader/depayloader in Rust
- rtpsmpte291depay: Preserve PTS on all ANC packets from the same
  RTP packet
- speechmatics: expose replacements property and fix disconnection
  issues in transcriber
- webrtcsink: fix race when a new session is created while shutting
  down
- webrtcsink: add support for x265enc and improve H.265 level/tier
  negotiation
- Python bindings improvements and a regression fix
- Various bug fixes, build fixes, memory leak fixes, and other
  stability and reliability improvements

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...iting-services_1.28.9.bb => gst-editing-services_1.28.10.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/gst-editing-services/{gst-editing-services_1.28.9.bb => gst-editing-services_1.28.10.bb} (92%)

diff --git a/meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.9.bb b/meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.10.bb
similarity index 92%
rename from meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.9.bb
rename to meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.10.bb
index b389faaf8c..a1bb7eb2fd 100644
--- a/meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.9.bb
+++ b/meta-oe/recipes-devtools/gst-editing-services/gst-editing-services_1.28.10.bb
@@ -18,7 +18,7 @@ inherit meson pkgconfig upstream-version-is-even gobject-introspection features_
 EXTRA_OEMESON = "-Dvalidate=disabled"
 
 SRC_URI = "https://gstreamer.freedesktop.org/src/gst-editing-services/gst-editing-services-${PV}.tar.xz"
-SRC_URI[sha256sum] = "23caf8439ba063091da226e7a1774915848105ff47ebdbe7773fffa21a094692"
+SRC_URI[sha256sum] = "c3a0deecd43ccf74078c4e04bcbc257ce7a123c2bf0645f2301b9e7270dc4755"
 
 PACKAGES += "gst-validate-launcher libges"
 
-- 
2.47.3

