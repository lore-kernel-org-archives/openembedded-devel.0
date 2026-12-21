Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51235.1797864956978785042
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hKjD4NHL;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso9410454c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864956; x=1798469756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=POTg/bZ9e6KGf0jlL3cQ2zUAIrnx6hMqIANvbWEovs8=;
        b=hKjD4NHLBqQL7PN5VBoGXr3ywTP7aaXX5oRm+pMsSPew7EJZZnRLP45F4jXwC7+OO3
         Hh2OM9Ysm8Cs50vuh4mbdZAI67FqKaIJ44Q1ZxfSoNKi7/RiLZXDI5vWk1wzffquWtgs
         /xxOBgomCRdwMhJwg3bS3C0b8KfrzQf6JPQk6EA4/mYm0FnNqcegvaQbKrVAKfdHHQBg
         uBEb7hVy+SO/Scw29J+Hv+1bfcsSUVnvF4YC0Z9fGmWuTKlAMn7Ez20C+bNvTP4EURe6
         2wq/PUoe7TZ85X6qetpDruo5WmYoEhEYJMUPUeKN5yLSyYLb1Uo0N8PaA8FUuJq0AHzq
         rKrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864956; x=1798469756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=POTg/bZ9e6KGf0jlL3cQ2zUAIrnx6hMqIANvbWEovs8=;
        b=j9w+N8qZKWhoNVYkZ3TvYAt+/9vsvQTY0FBoST4LiwTFxSOUX2dGZkVCPjN58qVOSo
         l2xGAbBBUf949qitKNySFTbOqdKDNghTpZr+hD3ZaPYaXNLrUHOpkgVJ7BWhG+XoSoxC
         +FD7v56PHl7F5G8u4CEuq7D8XaYXexOz6g3QUngyz5Arnhrm573//ya6tKrJKxTYnwaN
         a8+9lIU7MGfxzSjqbsBRGK74Cbj/fC738ijolexNycVS3VS6QO+TBZTazvhUrERkemA9
         YZSpVLWMzwfJzIQ5Vjn+iwud4PMouqXbQ2qyzYieJozamcL+ehA9UtBSM3MaEqlzVmvt
         7kig==
X-Gm-Message-State: AB4q+uFegh1U35xQxhDzCs0ccUXCeZ7ZUtUCm3q+31WO5j05nbVHAo7D
	xfD9iARHBNrkXNYlGtjEFJbPULvenykDIe2SFIxBJ0p8Uo2osxXI8KMGIgJmaVLriqILG7R8
X-Gm-Gg: AZFdTZf2Izm4/2Ijvl651XcB8WlYTGjG1OZrkk8ryQEtVM03hWeu7nsOIVVD4MaKKWN
	FRwIztuBazUwJB7Jfsl+JTBjUEJnDyjk9j+QgildKk1JcgOQsTTw7i2BoIZ/cnn55ftcEK57bqY
	TlY4YvFvujZf25O0xaRDDiULkPMq/hjK1+EGL26M5/rNEU5F9fgP3D1aIf+miX7j92VARpBIr9v
	/vNjHo6D1lFyMIBHe6I9FBEzIZzKV4vPkn3DWI36AqFnKCe650yKp9UVX2k9BUfhYtrP9OUjSqM
	guhEVC6df9+5v7UBTAQb6iessw7zr8pNetsScxgp7jLyr/rHzzWXyaUdFCFgKJ1r1BnX/1qwcbg
	6VR/0Dqv46RrLHjs4NawRNzoDgT9CuWZincHbMuOtNWsnVQljcAnGfiGArpzSRYrUNgRPzJpNrd
	L6RU9r7M8LAySMd9ciYAV4pdl3cqsbbf41L6SONpXpwr1loBNIouyYI0MfZtkYYPEyaaZodcbGr
	3FHoLriD2BfHkpGZvERrEncTWhUEoUKIq3HRVqY4l7rXLMKnOQAmO9MbL3O7o71x5qhq9MZNLDV
	CX3009kwTFDZMaLnRC0mX7Qpw/ZMGXeyS3FXJyoO4wKYxzuZFZvYzA91pkcP42LiYBDn7bbtJXS
	uKeKfOcZcUj7Da7pEJymfWZu4OS4gH983OqNUEoHD43P7CUWSwofwKJTYRfdhNXZbisG+Ks9B8u
	NGKKabsBENkoRomBfG7vhCnaZOXrVL4z5tCqOldwjxs7lh12ms2e9w214S+U6HSMGThrb8i9chG
	/dDwna48w+3bMrFZ/2dzd+2N7NgRunkUte5AzSHzq2RYKuvh9YHvApUbmmUigojBu0y+RCc2Ryp
	t7hxccUhyItnT/uEBHmHxW7wGA==
X-Received: by 2002:a05:7023:e53:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1c1506b30b2mr7195925c88.27.1797864956130;
        Mon, 21 Dec 2026 06:55:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.55.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/8] meta-oe: Recipe upgrades
Date: Mon, 21 Dec 2026 06:55:46 -0800
Message-ID: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134763
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass. Most recipes also get an
upstream version check (UPSTREAM_CHECK_URI/REGEX or GITTAGREGEX).

Notable:
- libcbor 0.15.2 fixes a heap buffer overflow (GHSA-jjp4-73pq-ppx9) that
  only hits builds with CBOR_BUFFER_GROWTH below 2; the default is not
  affected.
- tesseract 5.5.6 fixes many crashes and memory errors with crafted
  input, found by a security scan and OSS-Fuzz.
- libtatsu 1.2.0 turns TLS verification on by default.
- asio 1.40.0 is the stable release after 1.39.0 and brings new features
  and a behaviour change in io_context::poll(); restinio and crow build.
- v4l2rtspserver 0.3.14 hardens its HTTP server.

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c2ec8e300d.

Khem Raj (8):
  xorg-docs: Upgrade 1.7.3 -> 1.7.4
  libtatsu: Upgrade 1.1.1 -> 1.2.0
  ctags: Upgrade 6.2.20261213.0 -> 6.2.20261220.0
  mpich: Upgrade 5.0.2 -> 5.0.3
  libcbor: Upgrade 0.15.1 -> 0.15.2
  tesseract: Upgrade 5.5.5 -> 5.5.6
  v4l2rtspserver: Upgrade 0.3.13 -> 0.3.14
  asio: Upgrade 1.38.2 -> 1.40.0

 .../{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb}                | 2 +-
 .../{ctags_6.2.20261213.0.bb => ctags_6.2.20261220.0.bb}    | 2 +-
 .../mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb}                | 4 +++-
 .../libcbor/{libcbor_0.15.1.bb => libcbor_0.15.2.bb}        | 3 ++-
 .../tesseract/{tesseract_5.5.5.bb => tesseract_5.5.6.bb}    | 3 ++-
 meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc       | 3 ++-
 .../xorg-doc/{xorg-docs_1.7.3.bb => xorg-docs_1.7.4.bb}     | 2 +-
 .../{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb}  | 6 +++---
 .../recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} | 2 +-
 9 files changed, 16 insertions(+), 11 deletions(-)
 rename meta-oe/recipes-connectivity/libimobiledevice/{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb} (84%)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261213.0.bb => ctags_6.2.20261220.0.bb} (96%)
 rename meta-oe/recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb} (91%)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.15.1.bb => libcbor_0.15.2.bb} (79%)
 rename meta-oe/recipes-graphics/tesseract/{tesseract_5.5.5.bb => tesseract_5.5.6.bb} (84%)
 rename meta-oe/recipes-graphics/xorg-doc/{xorg-docs_1.7.3.bb => xorg-docs_1.7.4.bb} (67%)
 rename meta-oe/recipes-multimedia/v4l2apps/{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb} (82%)
 rename meta-oe/recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} (94%)

