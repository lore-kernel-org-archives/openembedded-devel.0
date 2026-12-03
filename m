Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9278.1796284324777284239
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IJN3c5xx;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb2893531bso7566484a12.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284324; x=1796889124; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1AbVzTh3Ll84CDraVuSy88/F8VaPS3L+F5wtmBTkEo=;
        b=IJN3c5xxjmJVndkf/D0u4r5OO3C2fUkSYragN6yWyrGCcA8VQYx8HweHDIRGA8raOh
         SuLg+BY0RIuFQ+/eYuVmi+rPGpT2VDO0iSTiJnE9cQUwegcy8LAdN9G9bfIGOGceypN+
         kH3FFQt7QNf39lDsAlpJM4WLDskUrWqVzM1EZztD1UNQ5XxkMBfTxDi6MZwyPiwXR7yW
         DwT5w3R94QrB+vrHPrWeWTDptgmxdbHlFyfWZLiZzEIrchXm+vu0CeeYmv8wKj/sq+2m
         mAML8N8Oy96kIyAjticR/QaZrLUybo/sNCx9I8Qj6PlWs5ewtbQU52D/LUjQR98W/cCK
         IC8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284324; x=1796889124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1AbVzTh3Ll84CDraVuSy88/F8VaPS3L+F5wtmBTkEo=;
        b=rkhTyujMU4/1krdjUn16iJLmKPakIYLTHc+GvIGeFmxHFHRdtdrZ77LW+YMkSOctn8
         n12eJ8sIWHs97vc1HdkvxBpQhun4dMfHz2b292StgAXIMVDXLsNjEMMnMYXfSs2yAfH8
         FYmUI4b4/DYy43uS1XyJK00bYMRN3m3OAWOMxHlWQI3Mt+/6YnSrVNCNBA6mMLu4YjKC
         ZS4fOvCpc4o86PqTMkm3LoYBYJ9vh+rh53wt9e7Te6ghGtyxwBuMM76rdQDyaH8llpBl
         fpGjzQYoYvIVkqNRcEKfI5R1E9/hynB/SO5iq3rlhKUSx5VnhhVOT6ARyZCPG5081jAS
         +LTQ==
X-Gm-Message-State: APuU4Z8t96qSYTeUqGlWTVgoowOcIAFJ29VbBxc7j4iJpf2Ntb02uvy4
	i7yl68GU1rR4Tw89cs0TDTarOF2PMuLweV3qX0uBVkn8+Fs7V30t+vwJNFPS4S8Z
X-Gm-Gg: AZFdTZfS56ZdRTey8Bg2mIOC7mekU3wmYpFhNKfns+DBlu0GKcUllq4azqm17xM7ghv
	eqsGFfFs3Tp6dWEhOX6jJoTk0I03zN8eY+AVpg9lfbwpNfw+1pLG7F/1leEAltnQsDxLzG6z1gB
	DPkSLnumfxc0lQixmT4ngFqVnQUB0O/+/wasD9b/laiMzWqZb02B2DR36xtstbv4tgcIxcE296c
	tzqfqF3r+5kBe3lL6bgkBcxxYG3F3cJLBKX2ekRVM8JfqTo8+sQqgIByh/rp3kLFl/ZiFdab2kb
	6a87m1TkRaiZSuGvPL/FsIuX8eJQ1LkB17piuve5jtZucd7jFBLKGBFm+YiZx2bhO7o2Ti5P5Kr
	AFBJSv6fH21xyIJZA1HuOk+hYbOhIdDYvEOA/IGMAASHQt9Wo//Hy3FYwKZbZ5nqPXd/5dxhfKK
	sy8/kPDI3hWQpo1DVRwL52gscpFXPB0jv7xLmfzQZxy7Tpj4Su2jKQQIlr8qVwmNZZMjwuJabm2
	x1GC4wRAK11tOwbZeBStZgUI5OB2TnmmX6zMfeY50ieUg8GvP6pFW+r5XDM23TXUfuV4udr5W7R
	GarblQ1Wis4RT6BaZapO4xHMIQSWVJKHNcPcCms70MLyqjD3pQo43Nq5Dq0hGOHKqtA312rzAhz
	CgW4F8UOhophkjPll73y0rfXi+5R6jktttKrMTlYnJJy39fTA6fR7/joQZhuD4a0wz/4kwXBk5D
	5CVDCQ1oW7PAn2nn5AsNbozlaTTOjAdClIhFky2X+tI/swIz7v4GP23hCcBDFMs0M+jrCqbJTcf
	XZ9uWkgksw9laqeNl0G6OyKcDb5GHiBxJMN+edBBaFU0SaMlV2OCllwcCkekLLghi3M0AvcxEh8
	4VGThOeO7aggunhlte5LDuEMfQ==
X-Received: by 2002:a17:90b:17cd:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b41c900b24mr43653308a91.24.1796284324112;
        Wed, 02 Dec 2026 23:52:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 00/13] Recipe upgrades for meta-oe
Date: Wed,  2 Dec 2026 23:51:48 -0800
Message-ID: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133864
Content-Type: text/plain; charset="utf-8"

Version upgrades, most with upstream-check fixes, and a note on why
libflux is not upgraded on its own.

Security relevant:
- liboauth2 2.4.1: GHSA-7x8v-4x57-72gj, a cached token verification was
  shared across verifiers (no CVE assigned).
- mercurial 7.2.5: vendored zstd 1.6.0 for CVE-2026-124851, plus Rust
  dependency advisories.
- neovim 0.12.7: trusted path and rmd syntax code injection fixes.
- freerdp3 3.34.1: many robustness fixes; upstream will publish CVE IDs
  later.
- libsdl3-image 3.4.10 and libsdl3-mixer 3.2.6: bounds checking and
  stack overflow fixes in image/audio loaders.

Khem Raj (13):
  bpftool-native: Upgrade 7.3.6 -> 7.3.7
  cmocka: Upgrade 2.0.2 -> 2.0.3
  freerdp3: Upgrade 3.33.1 -> 3.34.1
  libdeflate: Upgrade 1.26 -> 1.27
  liboauth2: Upgrade 2.4.0 -> 2.4.1
  libsdl3-image: Upgrade 3.4.8 -> 3.4.10
  libsdl3-mixer: Upgrade 3.2.4 -> 3.2.6
  mercurial: Upgrade 7.2.4 -> 7.2.5
  neovim: Upgrade 0.12.6 -> 0.12.7
  thingsboard-gateway: Upgrade 3.8.6 -> 3.8.7
  wtmpdb: Upgrade 0.76.0 -> 0.80.0
  simpleiot: Upgrade 0.36.3 -> 0.36.9
  libflux: Document why it is not upgraded on its own

 ..._3.8.6.bb => thingsboard-gateway_3.8.7.bb} |  4 ++-
 .../recipes-dbs/influxdb/libflux_0.200.0.bb   |  4 +++
 ...-ssl.HAS_TLSv1_2-as-authoritative-wi.patch | 26 +++--------------
 ...{mercurial_7.2.4.bb => mercurial_7.2.5.bb} |  2 +-
 ...{libdeflate_1.26.bb => libdeflate_1.27.bb} |  4 ++-
 .../simpleiot/simpleiot-go-mods.inc           | 10 +++----
 .../simpleiot/simpleiot-licenses.inc          | 10 +++----
 ...impleiot_0.36.3.bb => simpleiot_0.36.9.bb} |  2 +-
 ...-basics.h-Include-stdbool.h-for-bool.patch | 29 +++++++++++++++++++
 .../{wtmpdb_0.76.0.bb => wtmpdb_0.80.0.bb}    | 10 +++++--
 ...image_3.4.8.bb => libsdl3-image_3.4.10.bb} |  4 ++-
 ...-mixer_3.2.4.bb => libsdl3-mixer_3.2.6.bb} |  4 ++-
 ...ative_7.3.6.bb => bpftool-native_7.3.7.bb} |  3 +-
 ...{freerdp3_3.33.1.bb => freerdp3_3.34.1.bb} |  3 +-
 ...{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} |  4 ++-
 .../{neovim_0.12.6.bb => neovim_0.12.7.bb}    |  4 ++-
 .../{cmocka_2.0.2.bb => cmocka_2.0.3.bb}      |  4 +--
 17 files changed, 81 insertions(+), 46 deletions(-)
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/{thingsboard-gateway_3.8.6.bb => thingsboard-gateway_3.8.7.bb} (96%)
 rename meta-oe/recipes-devtools/mercurial/{mercurial_7.2.4.bb => mercurial_7.2.5.bb} (96%)
 rename meta-oe/recipes-extended/libdeflate/{libdeflate_1.26.bb => libdeflate_1.27.bb} (78%)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.3.bb => simpleiot_0.36.9.bb} (98%)
 create mode 100644 meta-oe/recipes-extended/wtmpdb/wtmpdb/0001-basics.h-Include-stdbool.h-for-bool.patch
 rename meta-oe/recipes-extended/wtmpdb/{wtmpdb_0.76.0.bb => wtmpdb_0.80.0.bb} (75%)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.8.bb => libsdl3-image_3.4.10.bb} (81%)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-mixer_3.2.4.bb => libsdl3-mixer_3.2.6.bb} (93%)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.6.bb => bpftool-native_7.3.7.bb} (87%)
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.33.1.bb => freerdp3_3.34.1.bb} (98%)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} (87%)
 rename meta-oe/recipes-support/neovim/{neovim_0.12.6.bb => neovim_0.12.7.bb} (94%)
 rename meta-oe/recipes-test/cmocka/{cmocka_2.0.2.bb => cmocka_2.0.3.bb} (93%)

