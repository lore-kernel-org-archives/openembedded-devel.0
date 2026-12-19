Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10322.1797657081305598844
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G0CUaBMs;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so4054532c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657081; x=1798261881; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQn35Sh+MOXmjmkI3vI5v+4aUaVNnF/kIkP4Vc9pldA=;
        b=G0CUaBMs7yEUfSoCmekDn8YgdZSZclUhb4/yfj7HXX9YInc9mpBcYV2Ps07JyGCyNy
         LgZIWB1GqfbueYvO2MxzS4WOLTM1y00uGawIUxHqvU6Pl0hAfZEeCcP9Z+b3qZxs0Pos
         XwGrJ81haZvHNEzfuNiwnDS6nE/HR0QPEbxU2gUjwXonGJsoxYZvn8ctXMJd8+uLuToN
         ozwczoIgxUB5PkceulxWDUjR+8oCqC8dibDx1gf99E1Wk9nUcWVs8DwCoVWUudVhjVli
         X7siIN3xeKkdlucyKYqTpq0Ti4CR1ShEQWpuNHtUDc4hub5cyRErbZJxuH+EUkgtYMwv
         1pLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657081; x=1798261881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQn35Sh+MOXmjmkI3vI5v+4aUaVNnF/kIkP4Vc9pldA=;
        b=ddB/9okLxfCWse4jXjMhNiDDYgaIl7gUsLh6pXUYLa8QKLXaHd0vwEurMuQFPkmtU3
         tol+Ch7bRdHwjfnpC1BDM4bafWMcFzpWmsya4ncfLCGQ7wj2SfL1HUmJUlVS4MXaZaN/
         U9Do7ZL0EWvEz9pH/gad5NQ/ASF54vwPEUpEfefcze7AmIqzJgJM8QABIuYMjiuHPKK1
         NzdQK2T4ZFhpOH9QrxZwYkkvLvYqGVmUeedKWH4F83rXFVFm3yFz+YM8l/hsse05iY4n
         x/g28xV7leWwZULmWZERrqYEoUDmvavIQBWW5H9ox/WTxPHwT2sKU/uESeOYpwVlqLuQ
         UcEA==
X-Gm-Message-State: AB4q+uFAWh15/eiHIB6lFzgq8y3/22ieDJzEYdprhcuLWs9HAdrdFlof
	bgvBYqNmhs1tkYNHPRejFm9cJHbHcRzUxWgJmqj2beYmaEbXDJlLA0FjfPUn9csAEiI=
X-Gm-Gg: AZFdTZemR/rdYcxDhWCsrEuk4ljIZaqh1zWTVZn7fNhfnR5UxNTeiNjmrUQRVIu1lFh
	t1gj4DobE9ipyvKGR4s/v/hdELTXo9XqgYK1uBV+R2JK7OP74ZGCMW3UE8lxWLCpzm6V4ckvRlN
	/mBil39uY0Ek5dwIQlJVm2i/Tp49oDP1HhioGfx048XYVFiRN/fQ5URhvIbyvxqF1/YsZBdnD9W
	7K2vYondkTIa5Q0RcRc4bOAnTHrs57uyuclug/gI9rmMF1WE7XpF6vIavnjt16VEVZWvxP1ronw
	9gGaPGW9vz6NuIBTc5bWLUXRt9AstdTfiP4sidarcSn0LVnvJhhxdLsIvDnDW/YMIzc+9FMCsYq
	GjOZJ02bD09DIZvrKSqTkE2MlEZ/BYrniPYvVIXZMKSf+XIr5sMvcbrq++vIhm32mNijEJYCbZd
	XkSYL/GFpIEDmCexydwz4CMBCYDObBE/wZY0SfBvHslT5fL06DnZ6DvUXhEruehrk5eY+9tXzgW
	ojcYbEaEo+Iw9GDRdIHSufWCKoNbJcf2DqjoSMg3HKL4kGvRh61zjiwzFS3Bq6w5KqrrXHFS+ru
	ph2hPsn1LQh6fIs/di3lK8MgJsr/Psk7UpPsm6Bo5HiY0xGhga/cl2F88tTIO+d2Ehu3OcJAcLV
	jBiVxoLjNGq5DHNgtKZEc6EIcTFXTsOk8+Kr7SJFh6GwKvl74LNuCEE5yOyRWGlBNmzyRoeWYxu
	1/u1mup8GOVxpugKWKEuo5Hu4Tt2S0vt+ocubhZeNKjGglIVFY+1WSXYbfQZQASfkB5FkCriKMT
	KTPHAdPZ6iyj5ettB9bpE6VHV+7gkOwVlWDnYq5oe/ZmivbFOfMBeGOX+R+K21eiCXTCg53y0xD
	dlOIIPEyAR0LCEMf3mEGrNkewg==
X-Received: by 2002:a05:7022:41:b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1c14fd14ac6mr1625132c88.17.1797657080498;
        Fri, 18 Dec 2026 21:11:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/9] meta-networking: Recipe upgrades
Date: Fri, 18 Dec 2026 21:11:09 -0800
Message-ID: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134644
Content-Type: text/plain; charset="utf-8"

Point and security releases for cloudflared (two releases), libiec61850
(MMS/R-Session/IED server security fixes), libtalloc (security:
CVE-2026-151236), mtr, proftpd (5 CVEs), samba (security: 15 CVEs, needs
libtalloc 2.6.0, so libtalloc comes first), tailscale and miniupnpd.
The mtr upgrade includes a musl build fix (0.97's braille display needs
_XOPEN_SOURCE_EXTENDED for addwstr()), submitted upstream as
https://github.com/traviscross/mtr/pull/669.

libiec61850 1.6.3 applies on top of Tanguy Raufflet's "libiec61850:
make python bindings optional" (2026-12-15), which is not merged yet.

Built in Yoe CI on stage dacc3405: qemux86-64, qemuarm64 and
qemuriscv64 world builds with musl, and qemux86-64 ptest images with
glibc and musl.

Khem Raj (9):
  cloudflared: Upgrade 2026.12.0 -> 2026.12.1
  libiec61850: Upgrade 1.6.2.1 -> 1.6.3
  libtalloc: Upgrade 2.5.0 -> 2.6.0
  mtr: Upgrade 0.96 -> 0.97
  proftpd: Upgrade 1.3.9f -> 1.3.9g
  samba: Upgrade 4.25.3 -> 4.25.4
  tailscale: Upgrade 1.106.6 -> 1.106.7
  miniupnpd: Upgrade 2.3.13 -> 2.3.14
  cloudflared: Upgrade 2026.12.1 -> 2026.12.2

 .../cloudflared/cloudflared-go-mods.inc       |  6 +--
 .../cloudflared/cloudflared-licenses.inc      |  6 +--
 ..._2026.12.0.bb => cloudflared_2026.12.2.bb} |  2 +-
 ...c61850_1.6.2.1.bb => libiec61850_1.6.3.bb} |  4 +-
 ...iniupnpd_2.3.13.bb => miniupnpd_2.3.14.bb} |  2 +-
 .../{samba_4.25.3.bb => samba_4.25.4.bb}      |  2 +-
 ...lscale_1.106.6.bb => tailscale_1.106.7.bb} |  2 +-
 .../{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb}  |  2 +-
 ...c-Add-configure-options-for-packages.patch | 14 +++---
 ...{libtalloc_2.5.0.bb => libtalloc_2.6.0.bb} |  5 +-
 ...are-wide-character-functions-on-musl.patch | 46 +++++++++++++++++++
 .../mtr/mtr/CVE-2026-14461.patch              | 32 -------------
 .../mtr/{mtr_0.96.bb => mtr_0.97.bb}          |  5 +-
 13 files changed, 74 insertions(+), 54 deletions(-)
 rename meta-networking/recipes-connectivity/cloudflared/{cloudflared_2026.12.0.bb => cloudflared_2026.12.2.bb} (96%)
 rename meta-networking/recipes-connectivity/libiec61850/{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb} (93%)
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.13.bb => miniupnpd_2.3.14.bb} (95%)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.3.bb => samba_4.25.4.bb} (99%)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.6.bb => tailscale_1.106.7.bb} (98%)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb} (99%)
 rename meta-networking/recipes-support/libtalloc/{libtalloc_2.5.0.bb => libtalloc_2.6.0.bb} (91%)
 create mode 100644 meta-networking/recipes-support/mtr/mtr/0001-curses-declare-wide-character-functions-on-musl.patch
 delete mode 100644 meta-networking/recipes-support/mtr/mtr/CVE-2026-14461.patch
 rename meta-networking/recipes-support/mtr/{mtr_0.96.bb => mtr_0.97.bb} (81%)

