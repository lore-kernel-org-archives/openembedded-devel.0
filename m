Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9286.1796284340862330218
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WNuS3qVm;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso450792a91.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284340; x=1796889140; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RCSoziC86AeAh5K165Wbg9LtX5RlokyL11wDAwNLdaU=;
        b=WNuS3qVmLBe9sQ7ZHuyzEsSYcwdbqdx+/fV2k/jZHPT6RZzmFZ7Omxa1rJZSeI7xfd
         /+RND02zU6NubcLx0i1ZC7XlD8S9WDwRfCr+ry2OPE5RJvWfBuPIuGtPp4CIFGMsbw0j
         WFx+72s5rn3T4gUFO9pYdC1NGNnXrU3pb6ll+/csusuVoMWyusbBprlELdn/aZGuGGZ0
         FqQF/lCz0gGpCaGPI83yaaa2DVwgXme8Gms2n2TbiheEWRSdIGpzYVE5LMEITvCcGtKf
         08OQtVVvy/4o9s7xOLPiD77zREKhCaDJrwRcmBMbU7/uSX1pMyL1ooFE2lHMKFDsTvE1
         DKFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284340; x=1796889140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCSoziC86AeAh5K165Wbg9LtX5RlokyL11wDAwNLdaU=;
        b=zRab38rqUGmsk4Roj4JFUYzDsRlBEDZFzTAnWrh79NkYhhQGzhH8awICC25QDRoAaG
         h/5dI0yzKbAU266uA1d5f13AXFh4GeJwc498Q/6mR8fTgeYwIPkZjsFoSHoWUpy7x16K
         rRTjgOTYjMT3q3WGuMF96Z3BA6J7Dt8BrA7OLhjb0y6H4URqmfsQ0N4FZD2Yly0Zg932
         Rjfb5/pWyIU3glLdFQn5m1dOZfz6Uvs/o8OKCiUkIcLTlWEsepuNlH8nsaRLHY69IhZF
         3V6b9efxHNviDrRZhMiujKtbjDBZoRdul382h6OOLsF4AqnkHZog5O3r9Kz9uLjTCrd/
         35mA==
X-Gm-Message-State: APuU4Z/3FgmKmZJhS7a9orWU0JMqMpjP46zBaHa/bi+iGse1vJFgcFwT
	xTFmgAnxe4IeBXHtoKnbUaEqN2E+aiykYc5PwLvHmz+M0ov6zZO1mUxJ4EkUss5W
X-Gm-Gg: AZFdTZdnlBjYpxOE4o20teTWuimKy/YhAc0Ewau2Ojmr8aKA1jlhspCRwGZFejoHpCd
	2iFn2mTtCL8WuOZe9VVnFReC20cd1H51C0oa13bnr/cgX2oc9K5I/MmXm3Xmw/3crK5qE6tx07J
	F9Uy05LgidnqW4M7eimtc++YpC/gFCZcVVixf0+UZti/JquiqOGt5i8Q3zSE1sWiyr6Va84Wci0
	rwRJ8volRjcsI8yOr+VFBMdlE48J5VoUGIMpXcLbAXlO4eoEQi7L2oEDsjoEcCPw1WAUiwwRguh
	tiSt7/WyMRyu6EqldLwsPfoBlzuiEPMAIAxKrRumbzavraKDNLwEmDnO1kb0cy/emrg2DfFNteN
	xySEnChATAuSycby5UthKVfN9ON9eTRv6QBRelzxAF5Q0hkZqJ90jZlbFpbBzrfWU2Kors7a8Mq
	4593g7OUJoiEZRBkFkweQTa2PI4gaAEyJyVA0Z6yIy1qu0/RE5EG7Y5ESITuZ9H1M/hCbgL11Gd
	BKHslu1BMfJoPbp2UPDpgC51RK9A6MnzBRcvPN5Uz/I0+9dRVNukud2a+4anvm/38QSvXiFuJ13
	Psv38OAlbKdo5aTxO5A8oBVdR22qWRgNH9+vubt6SWz+O+h1enUfKqmQXs6Nh1g2+Yjk2iJxHax
	2PSUkLe2P6N0wu0vzS55GCfGp7dTUUgiGjWoW5ZOi0gJpSRhMCnuWglJX46LNMW2hCKej3WKmur
	gLiuNLLjXCQFntdlfEKyGakjP2PsBsnn1tS+kE3ioOGqcnTIBYSELnaUUtPZU4ghidI6HMq4che
	s+Te+8UAH71YUA0RaU3OvaFEoiGNWCDGO3s9jF4WY97T3b3cAfoMuEmHUsSBT0hft7Iiprvnbcz
	O/AftZqF7aAqKmC1CVt1D80fsQ==
X-Received: by 2002:a17:90a:c883:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b5cb89fa36mr950952a91.41.1796284340178;
        Wed, 02 Dec 2026 23:52:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/5] Recipe upgrades for meta-networking
Date: Wed,  2 Dec 2026 23:52:13 -0800
Message-ID: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133878
Content-Type: text/plain; charset="utf-8"

Mostly security releases:
- open-vm-tools 13.1.10: CVE-2026-123917, CVE-2026-123918 (VGAuth, not
  built by the recipe's default --disable-vgauth).
- ot-br-posix and ot-daemon 2026.12.0: bundled Mbed TLS 3.6.5 -> 3.6.8,
  with the CVEs listed in the commits.
- samba 4.25.2: CVE-2026-120377 plus hardening fixes.
- tgt 1.0.99.

Bansi Raychura's samba CVE_STATUS series (CVE-2026-125627/125633/
125634) touches the same recipe; it applies before or after the samba
upgrade.

Khem Raj (5):
  open-vm-tools: Upgrade 13.1.0 -> 13.1.10
  ot-br-posix: Upgrade 2026.11.0 -> 2026.12.0
  ot-daemon: Upgrade 2026.11.0 -> 2026.12.0
  samba: Upgrade 4.25.1 -> 4.25.2
  tgt: Upgrade 1.0.98 -> 1.0.99

 ...backtrace-Reference-sCrashCallback-on-non-gli.patch |  8 ++++----
 .../openthread/ot-br-posix/default-cxx-std.patch       |  8 ++++----
 ...-br-posix_2026.11.0.bb => ot-br-posix_2026.12.0.bb} | 10 +++++-----
 ...backtrace-Reference-sCrashCallback-on-non-gli.patch |  8 ++++----
 .../{ot-daemon_2026.11.0.bb => ot-daemon_2026.12.0.bb} |  8 ++++----
 .../samba/{samba_4.25.1.bb => samba_4.25.2.bb}         |  3 ++-
 .../tgt/{tgt_1.0.98.bb => tgt_1.0.99.bb}               |  6 ++++--
 ...pen-vm-tools_13.1.0.bb => open-vm-tools_13.1.10.bb} |  2 +-
 8 files changed, 28 insertions(+), 25 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_2026.11.0.bb => ot-br-posix_2026.12.0.bb} (94%)
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_2026.11.0.bb => ot-daemon_2026.12.0.bb} (88%)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.1.bb => samba_4.25.2.bb} (99%)
 rename meta-networking/recipes-extended/tgt/{tgt_1.0.98.bb => tgt_1.0.99.bb} (95%)
 rename meta-networking/recipes-support/open-vm-tools/{open-vm-tools_13.1.0.bb => open-vm-tools_13.1.10.bb} (99%)

