Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.499.1796519039149413484
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KkKtAcEo;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2392077c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519038; x=1797123838; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hs3ITvujE/hWtWCcO3USiy4GnOzdiD8xvroRbwkYWIc=;
        b=KkKtAcEovoaSgtaUdRVFmXJs8n/joRe5XaxNDIVh7+LK+m1jZ20qJr6mmFz+rZ9yfv
         S0pmiDdIit8m2YqqqeMlujIBtluoDgzlcl07u5LuObB8T4mbAqVBQu3oabAg3tuPv+64
         cn1VGaP5zBoM2XKZehweRUL3eHet1cIgtM4n+IbF3aV190Hj+F4rmyRCqWd26380T8dw
         B63/GRX6/9wUrb77U6kGhAoTBovwvqAs17DP3sS8n0eEU3QC2iXrkOxCxl0L49ym/OQW
         5KjG5kwnRYbn+l3zWwaZnXaqD1fhFBpTbmQgu+fY7exvWLgNCYtnDVDN41WmMEtBNOLi
         jyAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519038; x=1797123838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs3ITvujE/hWtWCcO3USiy4GnOzdiD8xvroRbwkYWIc=;
        b=qdu1GPRtsOFfRNQNbBL6aPd7PKIxK2zezA8TE5b2PDCul6yrugfzWk0QPMUxX+uHGA
         Tw3W7a1Srjjnlgn6id/fRDQyPfsjV50XBBHpuPUpLQsnwYN97f1qML1KLySqL0f5G2HV
         hRs8720YqJ1WKR8EnSF/sQ9E78SSfxHvkdR10PkVML5YtLHaJnfA4ghOUArai4LmBRii
         fz0eKOP/ELIQGu/dX8CYW0oRN/ydc8Z/Mj7R0wgr8a0aU9phI+HSaaLwQJIOz0CfMTGS
         i55ESd1zkZpbR3k4pb9GjUtZyyTMWpsqFSD1YTofvrFCfMBoOGDSZ2yt0If0Zk/XU9hX
         vXtQ==
X-Gm-Message-State: APuU4Z+mr19altsovPcebdXh5rm3p7STJW/lR9reYzS2gRjSJqU6sxBt
	P0dLFOFOVtZTrtNl/2WLoD1uRyE0EV9pOhESTZFKZsR2mvDI9ZNbAcujtArBjzojSYUsCg==
X-Gm-Gg: AZFdTZeBLGsjvMgKGG5CXbRkSMyWKjoKqGz9ZMY7SIiDVnQKsSZRjyH6e5D6zed1ar0
	+mAf/xiYezSqSgZT3V+683l9Tf3L2FslD399c8oc3aXk7JDVDDJLemxp3adcJFZjxXtLF6ukJlA
	K3ADIVKEZBbCF0T1ajeXW+vqofYjW5k7AilStETEuSs098w+D2rUYcH8xm77XqXJBmB1F689dnp
	rxBRQ4RqYuRnmsws2nmU6tjb4hsiHtrvB7PzUD57EePg5pwzcHwo7/UHAHshe1Dl46+nQS3s0gR
	lipT8ko84od2YfvGPkNMt/AoabQIqU9gVB6Uqwxo5rTurLdUKcOv4do4alPPe/7tz9ZJ/CFK1co
	dWK6ua/Sotcu07ljTxATEasu8egeCcr7hrfqE53WT7nF9r3coPjAyLo2KjcV0lkQJQJciyha8t8
	E6ETTt/p6FmySr8eWut44BQMQAJbVi+CAHI1lic/BiZCfxfcq6RPanNGB1yRdFcdkH+zu0weqSW
	jgohIdVpuLrlWkoMy+/n21KuWeuLuknm9cpwfUZu4sKoZi8qWpgABDEaa30ad9B94/022wHHK2T
	OQMvpdB5EolybaXUDJowR5YCGOc2byn3XVBtCaVjlF+UjdZVNC+H+ncDI86cCJL79dDqTh1v3Jz
	dZ0oH7Yr2Op37T4/rgvrsqh9zyMjihg2US/hJGRh72vg9rViAgr9QknRatGMKpPlylfEweFyCXT
	Cey5a4H7FFELkrcoF7IS8A4Gg8olMiEFezTC1MuQVBREAmtyTjWV9MwsdrnicSsKPVmb0t95vD0
	oAeiSJSIQKEr7WL7YzjTfeF7ed+xuuu/6TNZnWELpSn3f0hnbwrbQBAgPfiAF8bhffIMbbH+2mH
	dFRNotVEzP3lzQtp5Z95jVz6HA==
X-Received: by 2002:a05:7023:e4b:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5d706415amr5929232c88.4.1796519038436;
        Sat, 05 Dec 2026 17:03:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm20716454c88.13.2026.12.05.17.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/4] meta-oe: redis, qpdf, minio upgrades
Date: Sat,  5 Dec 2026 17:03:52 -0800
Message-ID: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:03:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134127
Content-Type: text/plain; charset="utf-8"

- redis 8.12.1: upstream urgency HIGH, fixes a TLS handshake hang.
- qpdf 12.4.3: two security fixes (GHSA-248r-xqc3-9538,
  GHSA-xx67-gh88-599v); adds an upstream check regex.
- minio and minio-client 2026-12-06 (PGSTY forks): go-mods and licenses
  regenerated with update_modules.

Khem Raj (4):
  redis: Upgrade 8.12.0 -> 8.12.1
  qpdf: Upgrade 12.4.2 -> 12.4.3
  minio: Upgrade 2026-11-12 -> 2026-12-06
  minio-client: Upgrade 2026-11-12 -> 2026-12-06

 .../minio/minio-client-go-mods.inc            |  46 +++----
 .../minio/minio-client-licenses.inc           |  54 ++++----
 ...26-11-12.bb => minio-client_2026-12-06.bb} |   2 +-
 .../recipes-extended/minio/minio-go-mods.inc  | 111 ++++++++--------
 .../recipes-extended/minio/minio-licenses.inc | 125 +++++++++---------
 ...inio_2026-11-12.bb => minio_2026-12-06.bb} |   2 +-
 ...-hiredis-use-default-CC-if-it-is-set.patch |   0
 ...ile-to-use-environment-build-setting.patch |   0
 ...003-hack-to-force-use-of-libc-malloc.patch |   0
 .../0004-src-Do-not-reset-FINAL_LIBS.patch    |   0
 ...RCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch |   0
 ...-not-build-the-test-modules-from-all.patch |   0
 .../init-redis-server                         |   0
 .../{redis-8.12.0 => redis-8.12.1}/redis.conf |   0
 .../redis.service                             |   0
 .../{redis_8.12.0.bb => redis_8.12.1.bb}      |   2 +-
 .../qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb}   |   3 +-
 17 files changed, 168 insertions(+), 177 deletions(-)
 rename meta-oe/recipes-extended/minio/{minio-client_2026-11-12.bb => minio-client_2026-12-06.bb} (97%)
 rename meta-oe/recipes-extended/minio/{minio_2026-11-12.bb => minio_2026-12-06.bb} (98%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0001-hiredis-use-default-CC-if-it-is-set.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0002-lua-update-Makefile-to-use-environment-build-setting.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0003-hack-to-force-use-of-libc-malloc.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0004-src-Do-not-reset-FINAL_LIBS.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0005-Define-_GNU_SOURCE-to-get-PTHREAD_MUTEX_INITIALIZER.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/0006-src-Makefile-do-not-build-the-test-modules-from-all.patch (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/init-redis-server (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/redis.conf (100%)
 rename meta-oe/recipes-extended/redis/{redis-8.12.0 => redis-8.12.1}/redis.service (100%)
 rename meta-oe/recipes-extended/redis/{redis_8.12.0.bb => redis_8.12.1.bb} (98%)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb} (89%)

